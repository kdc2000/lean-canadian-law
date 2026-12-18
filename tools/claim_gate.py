"""Event-scoped GitHub issue gate. No writes unless explicitly run with --apply."""
import argparse
import json
import os
import re
from pathlib import Path

if __package__:
    from .claim_cap import api, pages, in_review, excess
else:
    from claim_cap import api, pages, in_review, excess

LAYERS = ("text", "rules", "logic", "meaning")
PREFIX = {"review":"rules", "text":"text", "claim":"rules", "lift":"logic", "meaning":"meaning"}
CHAPTERS = {"B-3","C-46","C-8","E-5.6","E-15","I-3.3","O-9","P-24.501","S-22.7","L-2"}

def parse(title):
    hit = re.fullmatch(r"(Review|Text|Claim|Lift|Meaning):\s*`?([a-z0-9_-]+)`?\s*", title, re.I)
    # Federal site-data also reads a Claim title with text after the ID.
    if not hit:
        hit = re.match(r"(Claim):\s*`?([a-z0-9-]+)",title,re.I)
    if hit:
        return PREFIX[hit[1].lower()], hit[2].lower()

def load(path):
    return json.loads(Path(path).read_text())

class Registry:
    def __init__(self):
        self.blocks = {b["id"]: b for b in load("docs/rules-blocks.json")["blocks"]}
        self.stages = load("tools/federal-picture.json")["blockStages"]
        report = load("semantic/coverage.json")
        if report["schema"] != "calaw-semantic-coverage/2":
            raise ValueError("Unknown coverage report")
        self.proofs = {b["block"]: b for b in report["blocks"]}
        self.catalog = load("docs/claim-catalog.json")
        self.reviews = load("docs/regional-reviews.json")
        for key, entries in self.reviews.items():
            if key not in self.catalog or set(entries) != set(LAYERS[:len(entries)]):
                raise ValueError("Unknown or non-contiguous regional review")
            if not all(re.fullmatch(r"[0-9a-f]{40}|[0-9a-f]{64}", v) for v in entries.values()):
                raise ValueError("Invalid review receipt")
        if self.blocks.keys() & self.catalog.keys():
            raise ValueError("Ambiguous claim id")

    def regional(self, key, layer, login, review=False):
        task = self.catalog[key]
        if task.get("holder") and task["holder"].lower() == login:
            return "The draft needs an independent reviewer."
        if not review and task["review"] and layer == "rules" and task["draft"] in ("claimed","done","inherited"):
            return "This draft is already reserved, complete or inherited. Use the independent review track."
        if task["missing"]:
            return "A necessary building review has not been registered yet."
        for dep in task["requires"]:
            if self.regional(dep,"meaning","") != "Already accepted.":
                return f"Prerequisite · Finish the four reviews for {dep}."
        for name in LAYERS:
            receipt = self.reviews.get(key,{}).get(name)
            if not receipt:
                return None if name == layer else f"Prerequisite · Complete {name} for {key}."
            if name == layer:
                return "Already accepted."

    def federal(self,key,layer):
        b = self.blocks[key]
        if layer == "text":
            return "Text is tracked through source indexing."
        if layer == "rules":
            if b["status"] != "unclaimed" or b.get("holder") or b.get("pr"):
                return "Rules are already assigned or complete."
            if b["act"].split("(")[-1].rstrip(")") not in CHAPTERS:
                return "Prerequisite · Verify both source texts."
            for dep in b.get("dependsOn",[]):
                if self.blocks.get(dep,{}).get("status") != "done":
                    return f"Prerequisite · Complete Rules for {dep}."
            return None
        lifted = self.stages.get(key) in ("logic-lifted","bilingual-m3-verified")
        proof = self.proofs.get(key,{})
        if layer == "meaning" and proof.get("verified",0)>0:
            return "Meaning is complete." if proof["verified"] == proof["encoded"] else None
        if b["status"] != "done":
            return "Prerequisite · Complete Rules."
        if layer == "logic" and lifted:
            return "Logic is complete."
        if layer == "meaning" and not lifted:
            return "Prerequisite · Complete Logic."

    def decide(self, issue, issues, pulls, new_target=False):
        target = parse(issue["title"])
        if not target:
            return None
        layer,key = target
        review = issue["title"].lower().startswith("review:")
        if review and not self.catalog.get(key,{}).get("review"):
            return None
        login = issue["user"]["login"].lower()
        n = issue["number"]
        if key not in self.blocks and key not in self.catalog:
            return None  # e.g. jurisdiction and findings issues
        if self.blocks.get(key,{}).get("claimIssue") == n or in_review(issue,key,pulls):
            return None
        for other in issues:
            if (not (other["title"].lower().startswith("review:") and not self.catalog.get(key,{}).get("review"))
                    and "pull_request" not in other and other["state"] == "open"
                    and other["number"] != n and (new_target or other["number"] < n)
                    and parse(other["title"]) == target
                    and not (review and self.catalog[key]["draft"] in ("claimed","done","inherited")
                             and other["title"].lower().startswith("claim:"))):
                return f"Reserved by issue #{other['number']}."
        for pr in pulls:
            title = pr["title"]
            prefix = re.match(r"^(Lift|Meaning|Text|Claim)[:\s]", title, re.I)
            kind = PREFIX[prefix[1].lower()] if prefix else "rules"
            if kind == layer and re.search(rf"(?<![\w-]){re.escape(key)}(?![\w-])",title+" "+pr["head"]["ref"],re.I):
                return f"Already in review in PR #{pr['number']}."
        if key in self.catalog:
            return self.regional(key,layer,login,review)
        reason = self.federal(key,layer)
        if reason:
            return reason
        for candidate,_,_,held in excess(issues,{k:b["status"] for k,b in self.blocks.items()}):
            if candidate["number"] == n:
                return f"Two active claims already held on this layer · #{held[0]} and #{held[1]}."

def enforce(event, apply=False):
    issue = event["issue"]
    if event["action"] not in ("opened","reopened","edited") or "pull_request" in issue:
        return
    if event["action"] == "edited":
        previous = event.get("changes",{}).get("title",{}).get("from")
        if previous is None or parse(previous) == parse(issue["title"]):
            return
    if not parse(issue["title"]):
        return
    n = int(issue["number"])
    registry = Registry()
    def check():
        current = api(f"issues/{n}")
        if (current["state"]!="open" or current["title"]!=issue["title"]
                or "pull_request" in current):
            return None
        issues = pages("issues")
        if not any(i["number"]==n for i in issues):
            return None
        return registry.decide(current,issues,pages("pulls"),event["action"] != "opened")
    reason = check()
    if reason and apply and reason == check():
        api(f"issues/{n}", "-X","PATCH","-f","state=closed","-f","state_reason=not_planned")
        api(f"issues/{n}/comments","-f",f"body=Claim unavailable. {reason} No earlier reservation or submitted work was changed.")
    return reason

if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply",action="store_true")
    args=parser.parse_args()
    print(enforce(load(os.environ["GITHUB_EVENT_PATH"]),args.apply))

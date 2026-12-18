"""Reconcile regional PRs using trusted GitHub reads. Dry run unless --apply."""
import argparse
import base64
import json
import os
import re
import subprocess
from pathlib import Path

if __package__:
    from .claim_gate import Registry, LAYERS, parse
else:
    from claim_gate import Registry, LAYERS, parse

CENTRAL = "richardsondx/lean-canadian-law"
LEDGER = "docs/regional-reviews.json"
PILOTS = {"on-esa-20-2": "OnLaw/ESA20", "tor-813-12f": "TorontoLaw/Ch813F"}
CLAIM = re.compile(r"^Regional claim: https://github\.com/richardsondx/lean-canadian-law/issues/([1-9][0-9]*)[ \t]*\r?$", re.M)
SHA = re.compile("[a-f0-9]{40}")

def read(path, many=False):
    cmd = ["gh", "api", "repos/"+path]
    if many:
        cmd += ["--paginate", "--slurp"]
    env = os.environ.copy()
    token = env.pop("REGIONAL_READ_TOKEN", "")
    if token and not path.startswith(CENTRAL+"/"):
        env["GH_TOKEN"] = token
    result = json.loads(subprocess.check_output(cmd,env=env))
    return [item for page in result for item in page] if many else result

def destination(task, sources):
    # Independent Markdown reviews can live centrally until a city has a repo.
    if task["review"] and task["repo"] not in sources:
        return "lean-canadian-law"
    return task["repo"]

def artifact(registry, repo, files):
    sources = json.loads((Path(__file__).resolve().parents[1] / "docs/regional-sources.json").read_text())
    # Only the reviewed diff can specify the task, never the event or PR title.
    expected = {}
    for key, task in registry.catalog.items():
        if destination(task,sources) != repo:
            continue
        for layer in LAYERS:
            if key in PILOTS:
                path = PILOTS[key]+layer.title()+".lean"
            else:
                ext = "md" if layer=="text" or task["review"] else "lean"
                path = f"contributions/{key}/{layer}.{ext}"
            expected[path] = (key,layer)
    rows = [f for f in files if f["filename"] in expected]
    if len(rows)==1 and rows[0]["status"] in ("added","modified") and rows[0]["additions"]>0:
        return expected[rows[0]["filename"]]

def independent(reviews, pr, holder):
    decisions = {}
    for review in sorted(reviews,key=lambda r:r["id"]):
        user = review["user"]
        if (not user or user["id"]==pr["user"]["id"] or user["type"]!="User"
                or user["login"].lower()==(holder or "").lower()
                or review["author_association"] not in ("OWNER","MEMBER","COLLABORATOR")
                or not review.get("submitted_at") or review["submitted_at"]>pr["merged_at"]):
            continue
        if review["state"] in ("APPROVED","CHANGES_REQUESTED","DISMISSED"):
            decisions[user["id"]]=review
    return (not any(r["state"]=="CHANGES_REQUESTED" for r in decisions.values())
            and any(r["state"]=="APPROVED" and r["commit_id"]==pr["head"]["sha"]
                    for r in decisions.values()))

def reconcile(registry, repo, number, get=read):
    full = "richardsondx/"+repo
    path = f"{full}/pulls/{number}"
    pr = get(path)
    if (pr["number"]!=number or not pr.get("merged") or not pr.get("merged_at")
            or pr["state"]!="closed" or pr["draft"] or pr["base"]["repo"]["full_name"]!=full
            or pr["base"]["ref"]!=pr["base"]["repo"]["default_branch"]
            or not SHA.fullmatch(pr.get("merge_commit_sha") or "")
            or not SHA.fullmatch(pr["head"]["sha"])):
        return "not a verified merge"
    sha = pr["merge_commit_sha"]
    if any(sha in entries.values() for entries in registry.reviews.values()):
        return "already recorded"
    refs = CLAIM.findall(pr["body"] or "")
    if len(refs)!=1:
        return "missing or ambiguous claim"
    files = get(path+"/files?per_page=100",True)
    target = artifact(registry,repo,files)
    if not target or len(files)!=pr["changed_files"]:
        return "missing or ambiguous evidence"
    key, layer = target
    claim = get(f"{CENTRAL}/issues/{refs[0]}")
    if ("pull_request" in claim or claim["number"]!=int(refs[0])
            or parse(claim["title"])!=(layer,key) or claim["user"]["id"]!=pr["user"]["id"]
            or claim["created_at"]>pr["merged_at"]
            or (claim["state"]!="open" and claim.get("state_reason")!="completed")):
        return "claim mismatch"
    review = claim["title"].lower().startswith("review:")
    task = registry.catalog[key]
    if review and not task["review"]:
        return "invalid review track"
    reason = registry.regional(key,layer,claim["user"]["login"].lower(),review)
    if reason:
        return reason
    if not independent(get(path+"/reviews?per_page=100",True),pr,task.get("holder")):
        return "no independent approval of final revision"
    registry.reviews.setdefault(key,{})[layer] = sha
    return "accepted"

def collect(registry, repos, get=read):
    pending = []
    unavailable = set()
    for repo in repos:
        path = f"richardsondx/{repo}/pulls?state=closed&sort=updated&direction=desc&per_page=100"
        try:
            rows = get(path,True)
        except subprocess.CalledProcessError:
            unavailable.add(repo)
            continue
        for pr in rows:
            if pr.get("merged_at") and CLAIM.search(pr["body"] or ""):
                pending.append((pr["merged_at"],repo,int(pr["number"])))
    for _,repo,n in sorted(pending):
        try:
            result = reconcile(registry,repo,n,get)
        except subprocess.CalledProcessError:
            unavailable.add(repo)
            continue
        print(f"{repo}#{n} {result}")
    if unavailable:
        print("::warning::Approval scan incomplete, retrying next run for "+", ".join(sorted(unavailable)))

def run(apply=False, get=read, put=None):
    registry = Registry()
    before = json.loads(json.dumps(registry.reviews))
    sources = json.loads((Path(__file__).resolve().parents[1] / "docs/regional-sources.json").read_text())
    if not set(sources) <= {task["repo"] for task in registry.catalog.values()}:
        raise ValueError("Unregistered regional repository")
    collect(registry,sources+["lean-canadian-law"],get)
    if before == registry.reviews:
        return
    output = (json.dumps(registry.reviews,indent=2,sort_keys=True)+"\n").encode()
    if not apply:
        print(output.decode())
        return
    # Optimistic concurrency. Never replace concurrent approvals or edit a claim.
    path = CENTRAL+"/contents/"+LEDGER
    current = get(path+"?ref=main")
    if json.loads(base64.b64decode(current["content"])) != before:
        raise RuntimeError("Ledger changed. Retry from updated main.")
    payload = dict(branch="main",sha=current["sha"],message="Record independently approved regional merges",
                   content=base64.b64encode(output).decode())
    if put is None:
        subprocess.run(["gh","api","repos/"+path,"-X","PUT","--input","-"],
                       input=json.dumps(payload).encode(),stdout=subprocess.DEVNULL,check=True)
    else:
        put(path,payload)
    if os.getenv("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a") as handle:
            print("updated=true", file=handle)

if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply",action="store_true")
    run(parser.parse_args().apply)

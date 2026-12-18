"""Project the same protected claim registry into the public site feed."""
import json
import sys
if __package__:
    from .claim_gate import Registry, LAYERS, parse, load
    from .regional_merges import PILOTS, destination
else:
    from claim_gate import Registry, LAYERS, parse, load
    from regional_merges import PILOTS, destination


def snapshot(issues):
    registry = Registry()
    sources = load("docs/regional-sources.json")
    held = {}
    for issue in sorted(issues, key=lambda i: i["number"]):
        target = parse(issue["title"])
        if not target or target[1] not in registry.catalog:
            continue
        layer, key = target
        task = registry.catalog[key]
        if issue["title"].lower().startswith("review:") and not task["review"]:
            continue
        if task["review"] and task["draft"] in ("claimed","inherited","done") and issue["title"].lower().startswith("claim:"):
            continue
        user = issue["user"]
        held.setdefault(target, dict(name=user["login"], layer=layer,
            account=dict(login=user["login"], id=user["id"], avatar=user["avatar_url"])))
    gates = {}
    for key, task in registry.catalog.items():
        receipts = registry.reviews.get(key,{})
        accepted = [dict(layer=l, digest=receipts[l]) for l in LAYERS if l in receipts]
        layer = LAYERS[len(accepted)] if len(accepted)<4 else None
        blockers = [dep for dep in task["requires"] if registry.regional(dep,"meaning","")!="Already accepted."]
        if task["missing"]:
            blockers.append("missing-review")
        gate = dict(accepted=accepted,work=held.get((layer,key)),blockers=blockers,next=None)
        gates[key] = gate
        if not layer or registry.regional(key,layer,"",review=True):
            continue
        repo = destination(task,sources)
        if repo not in sources and repo != "lean-canadian-law":
            continue
        prefix = dict(text="Text",rules="Review" if task["review"] else "Claim",logic="Lift",meaning="Meaning")[layer]
        ext = "md" if task["review"] or layer=="text" else "lean"
        path = PILOTS[key]+layer.title()+".lean" if key in PILOTS else f"contributions/{key}/{layer}.{ext}"
        gate.update(next=layer,repo=repo,path=path,title=f"{prefix}: {key}")
    return gates


if __name__ == "__main__":
    print(json.dumps(snapshot(json.load(sys.stdin))))

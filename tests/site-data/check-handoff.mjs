import assert from "node:assert/strict";
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { fixture } from "./fixture.mjs";

const dir = mkdtempSync(join(tmpdir(),"handoff-"));
const { generator, commitHistory } = fixture(dir);
const registryFile = join(dir, "docs/rules-blocks.json");
const registry = JSON.parse(readFileSync(registryFile, "utf8"));
registry.blocks.push(
  { id: "unclaimed-estimate", title: "Sizing only", act: "Test", status: "unclaimed", notes: "About 43 rules (sizing estimate)." },
  { id: "unclaimed-export", title: "Exported rules", act: "Test", status: "unclaimed", notes: "About 43 rules (sizing estimate)." }
);
writeFileSync(registryFile, JSON.stringify(registry));
writeFileSync(join(dir, "results/unclaimed-export-rules.json"), JSON.stringify([{ id: "R1" }]));
const repo = "https://api.github.com/repos/richardsondx/lean-canadian-law";
const user = { login: "writer" };
const created_at = "2026-12-12T00:00:00Z";
const item = (number,title,body="") => ({number,title,body,user,created_at,updated_at:created_at,head:{sha:"abc"}});
const claims = [item(1,"Claim: cpp-adjustments-admin"),item(2,"Claim: ei-self-employed-fishing"),item(3,"Lift: ita-cwb")];
const prs = [item(4,"Verify cpp-adjustments-admin","Claim #1"),
  {...item(5,"Rules block cpp-core","Claim #1"), draft:true},
  item(6,"Rules block cpp-core","Earlier claim #99\nClaim issue: #1\nReferences #1"),
  item(7,"Verification: ei-self-employed-fishing")];
const mark = "I am Steward. I review claims and pull requests for this project.";
const comment = (n,login,body,date=created_at) => ({issue_url:repo+"/issues/"+n, user:{login},body,created_at:date});
const ok = data => ({ok:true,status:200,json:async()=>data});
globalThis.fetch = async url => {
  if (!url.startsWith(repo + "/")) return {status:404};
  const path = url.slice(repo.length);
  if (path.startsWith("/commits?")) return ok(commitHistory);
  if (path.startsWith("/issues/comments?")) return ok([
    comment(4,"writer",mark),comment(6,"richardsondx",mark),
    comment(6,"writer","Fixed", "2026-12-13T00:00:00Z")]);
  if (path.startsWith("/pulls?state=open")) return ok(prs);
  if (path.startsWith("/pulls?state=closed")) return ok([{...item(8,"Lift ita-cwb","Lift claim issue #3"),merged_at:created_at}]);
  if (path.startsWith("/issues?state=open")) return ok(claims);
  if (path.startsWith("/branches?")) return ok([{name:"rules/ei-first",commit:{sha:"tip"}}]);
  if (path === "/commits/tip") return ok({author:user,commit:{message:"Rules block ei-first (claim #2)",committer:{date:created_at}}});
  if (path.startsWith("/commits/")) return ok({check_runs:[
    {name:"publish",status:"completed",conclusion:"failure"},
    {name:"build",status:"completed",conclusion:"success"}]});
  return ok([]);
};
try {
  process.argv[2] = join(dir,"out.json");
  await import(generator);
  const data = JSON.parse(readFileSync(process.argv[2]));
  assert.equal(data.blocks.find(b => b.id === "unclaimed-estimate").rules, 0);
  assert.equal(data.blocks.find(b => b.id === "unclaimed-export").rules, 1);
  const parent = data.blocks.find(b=>b.id==="cpp-adjustments-admin");
  assert.equal(parent.status,"in-review");
  assert.equal(parent.pr,6);
  assert.equal(data.submissions.open.find(p=>p.number===4).stewardReviewed,false);
  const review = data.submissions.open.find(p=>p.number===6);
  assert.equal(review.authorReplied,true);
  assert.equal(review.checks,"green");
  const branch = data.submissions.claims.find(c=>c.number===2);
  assert.equal(branch.branch,"rules/ei-first");
  assert.equal(branch.pr,null);
  assert.equal(branch.lastProgress,null);
  assert.equal(data.federalPicture.blockLiftClaims["ita-cwb"].liftPr,8);
} finally {
  rmSync(dir,{recursive:true,force:true});
}

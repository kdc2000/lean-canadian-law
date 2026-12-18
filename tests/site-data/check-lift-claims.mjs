import { fixture } from "./fixture.mjs";
// Run with node tests/site-data/check-lift-claims.mjs. No network or token needed.
// Pins the Layer 3 lift state rule: a block reads "claimed" only
// while a lift claim issue for it stands open, or an open lift pull
// request names it. A closed lift claim never claims a block, and a
// block with nothing open against it reads "unclaimed".
import assert from "node:assert/strict";
import { mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const repo = "https://api.github.com/repos/richardsondx/lean-canadian-law";
const created_at = "2026-12-13T00:00:00Z";
const claimant = { login: "muzammilrahimi", avatar_url: "" };
// A closed lift claim for cc-murder-manslaughter stands in every
// scenario: on its own it must never make the block read claimed.
// The two fixture blocks are finished blocks that stand unlifted:
// a lifted block reads "lifted" whatever stands open against it.
const closedLiftClaim = {
  number: 900, title: "Lift: cc-murder-manslaughter",
  user: claimant, created_at, closed_at: created_at,
};
const openLiftClaim = {
  number: 988, title: "Lift: cc-parties-defences",
  user: claimant, created_at, html_url: "issue/988",
};
const openLiftPr = {
  number: 991, title: "Lift cc-murder-manslaughter: type the conditional rules",
  body: "Block: cc-murder-manslaughter", user: claimant,
  created_at, updated_at: created_at, draft: false,
  head: { sha: "def", repo: { full_name: "muzammilrahimi/lean-canadian-law" } },
};
let scenario = { openIssues: [], openPrs: [] };
const ok = data => ({ ok: true, status: 200, json: async () => data });
globalThis.fetch = async url => {
  const path = url.slice(repo.length);
  if (path.startsWith("/commits?")) return ok(commitHistory);
  if (path.startsWith("/issues/comments?")) return ok([]);
  if (path.startsWith("/pulls?state=open")) return ok(scenario.openPrs);
  if (path.startsWith("/pulls?state=closed")) return ok([]);
  if (path.startsWith("/issues?state=open")) return ok(scenario.openIssues);
  if (path.startsWith("/issues?state=closed")) return ok([closedLiftClaim]);
  if (path.startsWith("/commits/")) return ok({ check_runs: [] });
  if (path.startsWith("/pulls/")) return ok([]);
  if (!url.startsWith(repo + "/")) return { status: 404 };
  return ok([]);
};

const dir = mkdtempSync(join(tmpdir(), "site-lift-claims-"));
const { generator, commitHistory } = fixture(dir);
const run = async name => {
  const out = join(dir, name + ".json");
  process.argv[2] = out;
  await import(generator + "?lift=" + name);
  return JSON.parse(readFileSync(out, "utf8"));
};
try {
  // Nothing open: the closed claim alone claims nothing.
  scenario = { openIssues: [], openPrs: [] };
  let data = await run("none");
  let blc = data.federalPicture.blockLiftClaims;
  assert.equal(blc["cc-parties-defences"].state, "unclaimed");
  assert.equal(blc["cc-murder-manslaughter"].state, "unclaimed");
  assert.equal(Object.values(blc).filter(e => e.state === "claimed").length, 0);
  assert.equal(data.federalPicture.layers.lifting.blocksLiftClaimed, 0);

  const meaning = { ...openLiftClaim, title: "Meaning: cc-parties-defences" };
  scenario = { openIssues: [{ ...meaning, number: 999 }, meaning], openPrs: [] };
  data = await run("meaning");
  assert.equal(data.meaningClaims["cc-parties-defences"].issue, 988);
  assert.equal(data.federalPicture.blockLiftClaims["cc-parties-defences"].state, "unclaimed");
  scenario = { openIssues: [], openPrs: [{ ...openLiftPr, title: "Meaning cc-murder-manslaughter: proof" }] };
  data = await run("meaning-review");
  assert.equal(data.meaningClaims["cc-murder-manslaughter"].pr, 991);
  assert.equal(data.meaningClaims["cc-parties-defences"], undefined);
  assert.equal(data.federalPicture.layers.lifting.blocksLiftClaimed, 0);

  // An open lift claim claims its block, and only its block.
  scenario = { openIssues: [openLiftClaim], openPrs: [] };
  data = await run("claim");
  blc = data.federalPicture.blockLiftClaims;
  assert.equal(blc["cc-parties-defences"].state, "claimed");
  assert.equal(blc["cc-parties-defences"].issue, 988);
  assert.equal(blc["cc-parties-defences"].claimant, "muzammilrahimi");
  assert.equal(blc["cc-murder-manslaughter"].state, "unclaimed");
  assert.equal(data.federalPicture.layers.lifting.blocksLiftClaimed, 1);

  // An open lift pull request with no claim issue claims its block.
  scenario = { openIssues: [], openPrs: [openLiftPr] };
  data = await run("pr");
  blc = data.federalPicture.blockLiftClaims;
  assert.equal(blc["cc-murder-manslaughter"].state, "claimed");
  assert.equal(blc["cc-murder-manslaughter"].pr, 991);
  assert.equal(blc["cc-murder-manslaughter"].claimant, "muzammilrahimi");
  assert.equal(blc["cc-parties-defences"].state, "unclaimed");
  assert.equal(data.federalPicture.layers.lifting.blocksLiftClaimed, 1);
} finally {
  rmSync(dir, { recursive: true, force: true });
}

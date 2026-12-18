import { fixture } from "./fixture.mjs";
// Run with node tests/site-data/check-claim-credit.mjs. No network or token needed.
// Pins the claim credit rule: the person who claimed a block
// first holds the block, and their pull request carries the
// credit. Four shapes, one per run of the generator against
// stubbed API data modelled on the real record:
// - history: claim #756 ("Claim: oas-pension", a parent the
//   registry no longer carries) was completed by PR #874, whose
//   body names the claim and the sub-block that replaced the
//   parent. The claim must land in the sub-block's history with
//   pr 874, not vanish. A second closed claim with no pull
//   request and no ruling stays state closed with pr null.
// - fifo: two open claims on one block, listed newest first as
//   the API returns them. The earliest filed holds the block's
//   claim entry, for block claims and lift claims alike. A claim
//   with no pull request keeps pr null.
// - lifter: a closed lift claim whose PR carries the claim
//   reference in its title, plus a later PR that merely mentions
//   the claim after the claim closed. The lifter record names
//   the title-reference PR, not the mention.
import assert from "node:assert/strict";
import { mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const repo = "https://api.github.com/repos/richardsondx/lean-canadian-law";
const user = login => ({ login, avatar_url: "" });
let scenario = { openIssues: [], openPrs: [], closedIssues: [], closedPrs: [] };
const ok = data => ({ ok: true, status: 200, json: async () => data });
globalThis.fetch = async url => {
  const path = url.slice(repo.length);
  if (path.startsWith("/commits?")) return ok(commitHistory);
  if (path.startsWith("/issues/comments?")) return ok([]);
  if (path.startsWith("/pulls?state=open")) return ok(scenario.openPrs);
  if (path.startsWith("/pulls?state=closed")) return ok(scenario.closedPrs);
  if (path.startsWith("/issues?state=open")) return ok(scenario.openIssues);
  if (path.startsWith("/issues?state=closed")) return ok(scenario.closedIssues);
  if (path.startsWith("/commits/")) return ok({ check_runs: [] });
  if (path.startsWith("/pulls/")) return ok([]);
  if (!url.startsWith(repo + "/")) return { status: 404 };
  return ok([]);
};

const dir = mkdtempSync(join(tmpdir(), "site-claim-credit-"));
const { generator, commitHistory } = fixture(dir);
const run = async name => {
  const out = join(dir, name + ".json");
  process.argv[2] = out;
  await import(generator + "?credit=" + name);
  return JSON.parse(readFileSync(out, "utf8"));
};
try {
  // --- history: the #756 / #874 shape, plus a claim with no PR ---
  scenario = {
    openIssues: [], openPrs: [],
    closedIssues: [
      { number: 756, title: "Claim: oas-pension", user: user("gdevenyi"),
        created_at: "2026-12-12T00:03:19Z", closed_at: "2026-12-12T19:31:36Z", html_url: "issue/756" },
      { number: 801, title: "Claim: bia-surplus-income", user: user("someone"),
        created_at: "2026-12-11T00:00:00Z", closed_at: "2026-12-12T00:00:00Z", html_url: "issue/801" },
    ],
    closedPrs: [
      { number: 874, title: "Rules: oas-pension-eligibility-amount (O-9 Part I ss. 3-7.1, 48 rules, 10 typed formulas)",
        body: "## Block\n\n- Block ID (from docs/rules-blocks.json): `oas-pension-eligibility-amount` (split from `oas-pension` per Steward decision on Claim `#756`)\n- Claim issue: #756\n\nCloses #756",
        user: user("gdevenyi"), created_at: "2026-12-12T05:42:12Z", merged_at: "2026-12-12T19:31:35Z", html_url: "pr/874" },
    ],
  };
  let data = await run("history");
  const landed = data.claimHistory["oas-pension-eligibility-amount"].filter(e => e.issue === 756);
  assert.equal(landed.length, 1);
  assert.equal(landed[0].state, "completed");
  assert.equal(landed[0].pr, 874);
  assert.equal(landed[0].claimant, "gdevenyi");
  const orphan = data.claimHistory["bia-surplus-income"].filter(e => e.issue === 801);
  assert.equal(orphan.length, 1);
  assert.equal(orphan[0].state, "closed");
  assert.equal(orphan[0].pr, null);

  // --- fifo: earliest filed claim holds the block, both layers ---
  scenario = {
    openIssues: [
      { number: 800, title: "Claim: ei-self-employed-fishing", user: user("hopeful"),
        created_at: "2026-12-12T00:00:00Z", html_url: "issue/800" },
      { number: 700, title: "Lift: cc-parties-defences", user: user("secondlifter"),
        created_at: "2026-12-12T00:00:00Z", html_url: "issue/700" },
      { number: 600, title: "Claim: cpp-adjustments-admin", user: user("second"),
        created_at: "2026-12-12T00:00:00Z", html_url: "issue/600" },
      { number: 690, title: "Lift: cc-parties-defences", user: user("firstlifter"),
        created_at: "2026-12-10T00:00:00Z", html_url: "issue/690" },
      { number: 500, title: "Claim: cpp-adjustments-admin", user: user("first"),
        created_at: "2026-12-10T00:00:00Z", html_url: "issue/500" },
    ],
    openPrs: [], closedIssues: [], closedPrs: [],
  };
  data = await run("fifo");
  const bc = data.blockClaims["cpp-adjustments-admin"];
  assert.equal(bc.state, "claimed");
  assert.equal(bc.issue, 500);
  assert.equal(bc.claimant, "first");
  assert.equal(bc.pr, null);
  const noPr = data.submissions.claims.find(c => c.number === 800);
  assert.equal(noPr.pr, null);
  assert.equal(data.blockClaims["ei-self-employed-fishing"].issue, 800);
  const blc = data.federalPicture.blockLiftClaims["cc-parties-defences"];
  assert.equal(blc.state, "claimed");
  assert.equal(blc.issue, 690);
  assert.equal(blc.claimant, "firstlifter");

  // --- lifter: title reference beats a later mere mention ---
  scenario = {
    openIssues: [], openPrs: [],
    closedIssues: [
      { number: 670, title: "Lift: ita-cwb", user: user("lifter"),
        created_at: "2026-12-10T00:00:00Z", closed_at: "2026-12-13T00:00:00Z", html_url: "issue/670" },
    ],
    closedPrs: [
      { number: 666, title: "Lift ita-cwb (Claim #670)", body: "Lifted fields for the block.",
        user: user("lifter"), created_at: "2026-12-11T00:00:00Z", merged_at: "2026-12-12T00:00:00Z", html_url: "pr/666" },
      { number: 876, title: "Generator: site data join", body: "Fixture case: claim #670 named as an example of the join.",
        user: user("richardsondx"), created_at: "2026-12-13T00:00:00Z", merged_at: "2026-12-13T12:00:00Z", html_url: "pr/876" },
    ],
  };
  data = await run("lifter");
  const cwb = data.federalPicture.blockLiftClaims["ita-cwb"];
  assert.equal(cwb.state, "lifted");
  assert.equal(cwb.liftPr, 666);
  assert.equal(cwb.lifter, "lifter");
} finally {
  rmSync(dir, { recursive: true, force: true });
}
console.log("check-claim-credit: all assertions passed");

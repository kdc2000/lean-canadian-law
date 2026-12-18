import { fixture } from "./fixture.mjs";
// Run with node tests/site-data/check-comments.mjs. No network or token needed.
import assert from "node:assert/strict";
import { existsSync, mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

const repo = "https://api.github.com/repos/richardsondx/lean-canadian-law";
const user = { login: "richardsondx" };
const created_at = "2026-12-10T00:00:00Z";
const pr = { user, created_at, updated_at: created_at, title: "Test", head: { sha: "abc" } };
const claim = { user, created_at, closed_at: created_at, number: 3, title: "Claim: bia-surplus-income" };
const comment = (n, body, date = created_at) => ({
  issue_url: repo + "/issues/" + n, body, user, created_at: date, html_url: "comment/" + date,
});
const mark = "I'm Steward. I review pull requests";
const later = "2026-12-11T00:00:00Z";
// Two full pages. Include unrelated threads and a claim ruling after page one.
const rows = Array.from({ length: 200 }, () => comment(4, mark));
rows[0] = comment(1, mark);
rows[100] = comment(3, "This claim is released.");
rows[199] = comment(1, mark, later);
const pages = [];
let failPageTwo = false;
const ok = data => ({ ok: true, status: 200, json: async () => data });
globalThis.fetch = async url => {
  const path = url.slice(repo.length);
  if (path.startsWith("/commits?")) return ok(commitHistory);
  if (path.startsWith("/issues/comments?")) {
    const params = new URL(url).searchParams;
    assert.equal(params.get("per_page"), "100");
    const page = Number(params.get("page"));
    assert.equal(page, pages.length + 1);
    pages.push(page);
    if (failPageTwo && page === 2) return { ok: false, status: 403 };
    return ok(rows.slice((page - 1) * 100, page * 100));
  }
  assert.doesNotMatch(path, /^\/issues\/\d+\/comments/);
  if (path.startsWith("/pulls?state=open")) return ok([{ ...pr, number: 1 }, { ...pr, number: 2 }]);
  if (path.startsWith("/issues?state=closed")) return ok([claim]);
  if (!url.startsWith(repo + "/")) return { status: 404 };
  return ok([]);
};

const dir = mkdtempSync(join(tmpdir(), "site-comments-"));
const { generator, commitHistory } = fixture(dir);
const out = join(dir, "data.json");
process.argv[2] = out;
try {
  // If a later page fails, publishing the first page alone would hide rulings.
  failPageTwo = true;
  await assert.rejects(import(generator + "?failed"), /page=2 -> 403/);
  assert.equal(existsSync(out), false);
  failPageTwo = false;
  pages.length = 0;
  await import(generator);
  const data = JSON.parse(readFileSync(out, "utf8"));
  assert.deepEqual(pages, [1, 2, 3]);
  const prs = data.submissions.open;
  assert.equal(prs.find(p => p.number === 1).stewardUrl, "comment/" + later);
  assert.equal(prs.find(p => p.number === 2).stewardReviewed, false);
  const history = data.claimHistory["bia-surplus-income"];
  assert.equal(history.find(c => c.issue === 3).state, "released");
} finally {
  rmSync(out, { force: true });
  rmSync(dir, { recursive: true, force: true });
}

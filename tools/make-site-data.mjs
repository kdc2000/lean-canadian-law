#!/usr/bin/env node
// Generates site-data.json: every number and status the public site
// (law.nshipyard.com) shows, in one file. Run by the site-data GitHub
// Action in this repo, which publishes the file to the site-data
// branch. The site reads that file at page load, so the site stays
// current with no site deploy and no commit to main.
//
// Sources: this repo's own files (results/counts.json,
// docs/rules-blocks.json, docs/judgement-queue.json), its git history
// (commits per day), and the GitHub API with the Action's own token
// (pull requests, Steward review comments, check runs, claim issues,
// and the other jurisdiction repos).
//
// Two sections exist for the Activity section on each block page:
// - claimHistory: a map from block ID to that block's claim events,
//   oldest first, each {claimant, issue, opened, closed, state, pr,
//   reason}. opened is the date the claim was filed (every entry
//   shows when the block was claimed); closed is the date the claim
//   issue closed, or null while it stands open. state is one of
//   held, completed, released, duplicate, closed; pr is the merged
//   pull request that completed the claim, else null; reason is one
//   sentence from the Steward comment that released or duplicated
//   the claim, else null. The derivation is documented above the
//   claimHistory code below.
// - judgingHistory: a map from block ID to that block's judging
//   events, oldest first, each {judge, pr, date, kind, cleared}.
//   kind is second-reading or cross-family, from the registry
//   verification's layer; judge is the GitHub login named in the
//   verification's who text, else null; pr is the merged
//   verification pull request for the block merged on the entry's
//   date (or the block's only verification pull request), else
//   null; cleared is true only on the earliest cross-family entry
//   of a block that no longer stands in the judgement queue.
// A block whose status reads "in-review" also carries pr (the
// open pull request that submitted its work) and prRules (the
// rule count counted from that pull request's own changed
// results files), so its tile can show the pull request chip and
// the count in the pull request. Its rules field stays the
// merged-only count from main.
//
//
// One more section is derived from the claim issues, not the
// registry:
// - blockClaims: a map from block ID to the block's Layer 2 claim
//   state, each {state, claimant, issue, pr, lastProgress}. state is done when
//   the registry marks the block done, claimed when an open claim
//   issue names the block, and unclaimed otherwise; claimant and
//   issue name that claim and its author; pr is the open pull
//   request filed under the claim. This is the same derivation
//   federalPicture.blockLiftClaims applies to the Layer 3 lift
//   claims, so a block shows as claimed the moment its claim is
//   filed, with no registry write in between. The derivation is
//   documented above the blockClaims code below.
// Run: node tools/make-site-data.mjs [out-path]
import { execFileSync } from "node:child_process";
import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const OWNER = "richardsondx", REPO = "lean-canadian-law";
const headers = { Accept: "application/vnd.github+json", "User-Agent": "lean-canadian-law-site-data" };
if (process.env.GITHUB_TOKEN) headers.Authorization = `Bearer ${process.env.GITHUB_TOKEN}`;
// GitHub returns an empty 204 for contributors of an empty repository,
// so get() treats 204 the same as 404: no data, not an error.
async function get(url) { const r = await fetch(url, { headers }); if (r.status === 204 || r.status === 404) return null; if (!r.ok) throw new Error(`${url} -> ${r.status}`); return r.json(); }
// Paginated form of get() for list endpoints: follows ?page= until a
// short page comes back, so a list longer than one page (100 items)
// is never silently cut to its newest page. The open-issues list
// passed 100 items on Dec 10, 2026, and every open claim older than
// that page fell out of the published data (claim #129 among them),
// so blocks with a live claim showed as unclaimed on the site.
async function getAll(url) { const out = []; for (let page = 1; ; page++) { const d = await get(`${url}&page=${page}`); if (!Array.isArray(d) || d.length === 0) break; out.push(...d); if (d.length < 100) break; } return out; }
const readJson = p => JSON.parse(readFileSync(join(root, p), "utf8"));

// --- counts (federal shape) ---
const fc = readJson("results/counts.json");
const instrumentsTotal = fc.instruments && typeof fc.instruments === "object" ? Object.values(fc.instruments).reduce((a, b) => a + b, 0) : fc.instruments;
const counts = { sections: fc.sections, subdivisions: fc.subdivisions, internalRefs: fc.internalRefs, externalRefs: fc.externalRefs, defRefs: fc.defRefs, refsChecked: fc.internalRefs + fc.externalRefs + fc.defRefs, instruments: instrumentsTotal, acts: fc.instruments?.["en-acts"] ?? null, regs: fc.instruments?.["en-regs"] ?? null, liveSections: fc.sections - (fc.tombstoneSections ?? 0), repealedSections: fc.tombstoneSections ?? null, dangling: (fc.faults?.internal ?? 0) + (fc.faults?.externalBreakdown?.notInIndex ?? 0), defFaultsLocal: fc.defRefsFamily?.scope_local?.faults ?? fc.faults?.defRefs ?? null, defFaultsFamily: fc.defRefsFamily?.scope_family?.faults ?? null, shards: fc.shards ?? null, tombstoneRefs: fc.refsToTombstones ?? null, tableUnresolved: fc.tableRefs?.unresolved ?? null };

// --- blocks registry ---
const reg = readJson("docs/rules-blocks.json");
const regBlocks = reg.blocks || reg;
const rulesCount = b => {
  try {
    const data = readJson(b.id === "ita-cwb" ? "results/stage1-cwb-rules.json" : `results/${b.id}-rules.json`);
    const list = Array.isArray(data) ? data : data?.rules;
    if (Array.isArray(list)) return list.length;
  } catch {}
  // Unclaimed registry notes can contain sizing estimates rather than rule counts.
  if (b.status === "unclaimed") return 0;
  const lead = (b.notes || "").match(/^(\d+)\s+rules/);
  if (lead) return parseInt(lead[1], 10);
  for (const v of b.verifications || []) { const m = (v.scope || "").match(/of\s+(\d+)\s+rules/); if (m) return parseInt(m[1], 10); }
  const any = (b.notes || "").match(/(\d+)\s+rules/);
  return any ? parseInt(any[1], 10) : 0;
};
const blocks = regBlocks.map(b => ({ id: b.id, title: b.title, act: b.act, status: b.status, holder: b.holder ?? null, claimedOn: b.claimedOn ?? null, landedOn: b.landedOn ?? null, updated: b.updated ?? null, verifications: b.verifications ?? [], dependsOn: b.dependsOn ?? [], rules: rulesCount(b) }));
let blocksSummary = {
  total: blocks.length,
  done: blocks.filter(b => b.status === "done").length,
  claimed: blocks.filter(b => b.status === "claimed" || b.status === "in-review").length,
  unclaimed: blocks.filter(b => b.status === "unclaimed").length,
  rulesWritten: blocks.reduce((n, b) => n + (b.rules || 0), 0),
};
// --- the home page challenge record (docs/challenge.json): a sponsor
// naming a challenge, and the standing example block, live in this
// repo so the public card updates on the next publish with no site
// deploy. A missing or malformed file publishes as no record, and the
// site keeps its baked values.
let challenge = null;
try {
  const chRaw = readJson("docs/challenge.json");
  if (chRaw && typeof chRaw.exampleBlockId === "string" && chRaw.exampleBlockId) {
    const cur = chRaw.current;
    challenge = {
      current: cur && typeof cur.title === "string" && typeof cur.sponsor === "string" && (typeof cur.blockId === "string" || cur.blockId === null)
        ? { title: cur.title, sponsor: cur.sponsor, blockId: cur.blockId } : null,
      exampleBlockId: chRaw.exampleBlockId,
    };
  }
} catch { /* no challenge file yet: the site keeps its baked record */ }

const jqRaw = readJson("docs/judgement-queue.json");
const judgementQueue = (jqRaw.items || []).map(it => ({ id: it.id, kind: it.kind || "block", title: it.title, claim: it.claim ?? null, writer: it.writer ?? null, writerGithub: /maintainer/i.test(it.writer || "") ? OWNER : (/^[A-Za-z0-9-]+$/.test((it.writer || "").trim()) ? it.writer.trim() : null), writerFamily: it.writerFamily ?? null, sinceDate: it.sinceDate ?? it.since ?? null, briefUrl: it.briefUrl }));

const calendar = new Intl.DateTimeFormat("en-CA", {
  timeZone: "America/Toronto", year: "numeric", month: "2-digit", day: "2-digit",
});
const torontoDay = value => calendar.format(new Date(value));

// --- activity from git history ---
let activity = { total: 0, days: [] };
try {
  const out = execFileSync("git", ["-C", root, "log", "--pretty=%aI%x00%H%x00%an%x00%s"], { maxBuffer: 64 * 1024 * 1024, encoding: "utf8" });
  const entries = new Map();
  for (const line of out.trimEnd().split("\n")) {
    const [authoredAt, sha, name, ...subject] = line.split("\0");
    if (!authoredAt) continue;
    const date = torontoDay(authoredAt);
    if (!entries.has(date)) entries.set(date, []);
    entries.get(date).push({ sha, name, title: subject.join(" ") });
  }
  const days = [...entries.keys()].sort().map(date => ({ date, commits: entries.get(date).length, updates: entries.get(date) }));
  activity = { total: days.reduce((n, d) => n + d.commits, 0), days };
} catch { /* shallow checkout in some runs: activity stays empty, site falls back */ }

// --- pull requests, Steward reviews, checks, claim issues ---
const stewardMark = /^I(?:'m| am) Steward\. I review (?:claims and )?pull requests\b/i;
const knownBlocks = new Set(blocks.map(b => b.id));
const blockFromText = (title, body) => {
  const text = `${title || ""} ${body || ""}`;
  for (const tok of text.match(/[a-z]{2,}(?:-[a-z0-9]+)+/g) || []) if (knownBlocks.has(tok)) return tok;
  const t = (title || "").match(/`?([a-z]{2,}(?:-[a-z0-9]+)+)`?/);
  if (t) return t[1];
  const m = (body || "").match(/Block\s*(?:id)?\s*[:#]?\s*`?([a-z]{2,}(?:-[a-z0-9]+)+)`?/i);
  return m ? m[1] : null;
};
const kindOf = title => /^(?:(?:cross-family |add \w+ )?verification|verify|judge)\b/i.test(title) ? "verification" : /rules block/i.test(title) ? "rules" : "other";
// The claim a pull request names, read tolerantly: contributors
// write the reference in the title as often as the body, and with a
// colon or backticks as often as bare ("Claim issue: #756",
// "Claim `#756`", "(claim #69)"), and a plain "Closes #69" is a
// claim reference too. The strict body-only form this replaces
// missed PRs #874 and #168 entirely, so their blocks showed In
// review with no pull request chip. Safety: the result is only
// ever matched against real open Claim: issue numbers
// (openPrForClaim), so a broader match cannot attach a pull
// request to a claim that does not exist.
const claimFromText = (title, body) => {
  const text = `${title || ""}\n${body || ""}`;
  const m = text.match(/^\s*(?:[-*]\s*)?(?:Lift )?Claim(?: issue)?\s*:\s*`?#(\d+)/im) ||
            text.match(/[Cc]laim(?:\s+issue)?\s*:?\s*`?#(\d+)/) ||
            text.match(/(?:^Ref(?:erences)?|\bCloses?|\bFixes|\bResolves?)\s+#(\d+)/im);
  return m ? parseInt(m[1], 10) : null;
};
// The open pull requests filed under a claim issue, for the claim
// card's pull request icon and the claim clock. A claim binds to
// its pull request by explicit reference first: a pull request
// whose title or body names the claim (the claimFromText match:
// "Claim #756", "Claim issue: #756", "Lift claim #988", or a
// closing reference). Failing that, a pull request that names the
// claim's block and whose author is the claimant counts as filed
// under the claim: a reference by block and claimant, the way the
// registry notes record work in prose. Defined once here; the
// open list itself is built below, so this only runs after it.
const prsForClaim = (n, block, author, lift = false) => {
  const eligible = open.filter(p => !/^Meaning[: ]/i.test(p.title) && p.kind !== "verification" &&
    (lift ? p.kind !== "rules" : !/^Lift[: ]/i.test(p.title)));
  const explicit = eligible.filter(p => p.claimIssue === n);
  if (explicit.length) return explicit;
  if (block && author) return eligible.filter(p => !p.claimIssue && p.block === block && p.author === author && /^Lift[: ]/i.test(p.title) === lift);
  return [];
};
// Show a ready submission before a draft, then the earliest in that tier.
const openPrForClaim = (...args) => {
  const ps = prsForClaim(...args);
  return ps.sort((a,b) => Number(a.draft) - Number(b.draft) || a.number - b.number)[0]?.number ?? null;
};
// The rule count a pull request itself carries: the lengths of
// the results/*-rules.json files the pull request changes, read
// from the pull request's head repository at its head sha (both
// In review heads live in contributor forks, so the base repo
// does not hold these files). Counting the changed files, not
// the registry block id, is what makes split blocks work: PR
// #874's file is results/oas-pension-eligibility-amount-rules.json
// while its tile block is oas-pension. Returns null when the pull
// request changes no results file, so non-rules pull requests
// publish no count. Called only for the pull requests of blocks
// that read In review, a handful per run, not for every open PR.
const prRulesCount = async pr => {
  if (!pr.headRepo || !pr.headSha) return null;
  const files = await get(`https://api.github.com/repos/${OWNER}/${REPO}/pulls/${pr.number}/files?per_page=100`) || [];
  let total = 0, found = false;
  for (const f of files) {
    if (!/^results\/.+-rules\.json$/.test(f.filename)) continue;
    const fc = await get(`https://api.github.com/repos/${pr.headRepo}/contents/${f.filename}?ref=${pr.headSha}`);
    if (!fc?.content) continue;
    try {
      const data = JSON.parse(Buffer.from(fc.content, "base64").toString("utf8"));
      const list = Array.isArray(data) ? data : data?.rules;
      if (Array.isArray(list)) { total += list.length; found = true; }
    } catch {}
  }
  return found ? total : null;
};
async function checksState(sha) {
  const d = await get(`https://api.github.com/repos/${OWNER}/${REPO}/commits/${sha}/check-runs?per_page=100`);
  // Publishing the board is independent of validating the contribution.
  const runs = (d?.check_runs || []).filter(r => r.name !== "publish");
  if (runs.some(r => ["failure", "timed_out", "action_required"].includes(r.conclusion))) return "failed";
  if (runs.some(r => r.status !== "completed")) return "running";
  if (!runs.some(r => r.name === "build")) return "none";
  if (runs.every(r => r.conclusion === "success")) return "green";
  return "failed";
}
// The open pull request list passed 100 items on Dec 11, 2026, so it
// goes through getAll like the open issues list below: a single page
// silently cut the published list to the newest 100 and every older
// open pull request fell off the site.
const openPrs = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=open&per_page=100`);
// Pull requests and claims share the repository issue-comment feed.
// Page through it once so each open PR and closed claim can look up
// its own thread without spending an API request per item.
const issuesUrl = `https://api.github.com/repos/${OWNER}/${REPO}/issues`;
const commentsByIssue = new Map();
for (const comment of await getAll(`${issuesUrl}/comments?per_page=100`)) {
  const key = comment.issue_url;
  if (!commentsByIssue.has(key)) commentsByIssue.set(key, []);
  commentsByIssue.get(key).push(comment);
}
const commentsFor = number => commentsByIssue.get(`${issuesUrl}/${number}`) || [];
// Last recorded progress on a claim, for the claim clock on the site.
// The claim lease (CONTRIBUTING) renews for 48 hours from each
// recorded progress event: a commit on the linked work, a rising
// rules count, a filed check. On the claim issue itself, those
// events arrive as comments by the claim's holder reporting the
// work, and as activity on the open pull request filed under the
// claim. So lastProgress is the latest of: the dates of the holder's
// own comments on the claim issue, and the last update date of the
// holder's open pull request under the claim. Every value traces to
// a GitHub timestamp already fetched above (the shared issue
// comment feed, the open pull request list); nothing is estimated.
// What does not count, on purpose: the claim filing itself (that is
// createdAt, already the clock's base), comments by anyone else,
// and Steward's comments. A Steward decision or feedback post is
// the maintainer starting or judging work, not the holder's
// progress; counting it would renew a lease the holder let lapse,
// and a waitlist or question comment by another contributor is not
// the holder's work either. Null when the holder has recorded no
// progress since filing, so the site falls back to the filing and
// registry dates it already uses.
const lastProgressFor = (issueNumber, holder, prUpdatedAt) => {
  let last = null;
  for (const c of commentsFor(issueNumber)) {
    if (!c.user || c.user.login !== holder || !c.created_at) continue;
    const d = torontoDay(c.created_at);
    if (!last || d > last) last = d;
  }
  if (prUpdatedAt && (!last || prUpdatedAt > last)) last = prUpdatedAt;
  return last;
};
const prUpdatedAtForClaim = (n, holder, block, lift = false) => { const ps = prsForClaim(n, block, holder, lift); return ps.length ? ps.map(p => p.updatedAt).sort().slice(-1)[0] : null; };

const open = [];
for (const pr of openPrs) {
  const comments = commentsFor(pr.number);
  const steward = comments.filter(x => x.user?.login === OWNER && stewardMark.test(x.body?.trim())).sort((a, b) => (a.created_at < b.created_at ? 1 : -1))[0];
  const reply = steward && comments.some(x => x.user?.login === pr.user.login && x.created_at > steward.created_at && !stewardMark.test(x.body?.trim()));
  open.push({
    authorReplied: !!reply,
    number: pr.number, title: pr.title, author: pr.user.login, avatar: pr.user.avatar_url, url: pr.html_url,
    createdAt: torontoDay(pr.created_at), updatedAt: torontoDay(pr.updated_at), draft: !!pr.draft,
    block: blockFromText(pr.title, pr.body), kind: kindOf(pr.title), awaitingDetermination: /awaiting determination/i.test(pr.title), claimIssue: claimFromText(pr.title, pr.body),
    headRepo: pr.head?.repo?.full_name ?? null, headSha: pr.head?.sha ?? null,
    stewardReviewed: !!steward, stewardReviewedAt: steward ? torontoDay(steward.created_at) : null, stewardUrl: steward ? steward.html_url : null,
    checks: await checksState(pr.head.sha),
  });
}
const closedPrs = await get(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=closed&per_page=30`);
const mergedRecent = (closedPrs || []).filter(p => p.merged_at).slice(0, 10).map(p => ({ number: p.number, title: p.title, author: p.user.login, avatar: p.user.avatar_url, url: p.html_url, mergedAt: torontoDay(p.merged_at), block: blockFromText(p.title, p.body), kind: kindOf(p.title) }));
const issues = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/issues?state=open&per_page=100`);
const claims = (issues || []).filter(i => !i.pull_request && /^Claim:/i.test(i.title)).map(i => {
  const m = i.title.match(/Claim:\s*`?([a-z0-9-]+)`?/i);
  const block = m ? m[1] : null;
  return { number: i.number, block, author: i.user.login, avatar: i.user.avatar_url, createdAt: torontoDay(i.created_at), url: i.html_url, pr: openPrForClaim(i.number, block, i.user.login), lastProgress: lastProgressFor(i.number, i.user.login, prUpdatedAtForClaim(i.number, i.user.login, block)) };
}).filter(c => c.block);
// Layer 2 block claim states, derived from the open block claim
// issues above the same way the Layer 3 lift states further down
// are derived from the open lift claim issues: an open issue titled
// "Claim: <block-id>" claims the block, the earliest filed claim
// naming a block holds it (the person who claimed first holds the
// block; the claims list arrives newest first, so the holder is
// picked by filing date, never by list position), and the claim's
// author is the claimant. A later claim on the same block does not
// take the block's claim entry or its credit line; it stays
// visible in claimHistory as a later claim. pr is the open pull
// request filed under the claim, from the claims list itself,
// the same prsForClaim join the claim cards use. A block the
// registry marks done reports done even if a claim stands open
// against it; claimant, issue, and pr still name that claim, as a
// lifted block's entry still names its open lift claim. A claim
// naming a block the registry no longer carries, a parent replaced
// by its sub-blocks or a jurisdiction claim like "Claim:
// lean-yukon-law", keys to nothing here: the map covers exactly
// the registry's blocks, keyed from the registry side.
const earlierClaim = (a, b) => a.createdAt < b.createdAt || (a.createdAt === b.createdAt && a.number < b.number);
function firstOpenClaims(rows) {
  const held = new Map();
  for (const c of rows) {
    const cur = held.get(c.block);
    if (!cur || earlierClaim(c, cur)) held.set(c.block, c);
  }
  return held;
}
const blockClaimByBlock = firstOpenClaims(claims);
const blockClaims = {};
for (const b of blocks) {
  const c = blockClaimByBlock.get(b.id) || null;
  blockClaims[b.id] = {
    state: b.status === "done" ? "done" : c ? "claimed" : "unclaimed",
    claimant: c ? c.author : null,
    issue: c ? c.number : null,
    pr: c ? c.pr : null,
    lastProgress: c ? c.lastProgress : null,
  };
}
// Lift claims, recognized the same way as block claims: the lift
// claim template (.github/ISSUE_TEMPLATE/lift-claim.md) files an
// issue titled "Lift: <block-id>" with the lift-claim label, so the
// title carries the block and the author is the claimant. The
// earliest filed open lift claim naming a block holds it, as with
// block claims.
function layerIssues(prefix) {
  const pattern = new RegExp("^" + prefix + ":\\s*`?([a-z0-9-]+)`?\\s*$", "i");
  return (issues || []).flatMap(i => {
    const block = !i.pull_request && i.title.match(pattern)?.[1];
    if (!block || !knownBlocks.has(block)) return [];
    return [{ number: i.number, block, author: i.user.login, avatar: i.user.avatar_url,
      createdAt: torontoDay(i.created_at), url: i.html_url }];
  });
}
const liftClaims = layerIssues("Lift").map(c => ({ ...c,
  lastProgress: lastProgressFor(c.number, c.author, prUpdatedAtForClaim(c.number, c.author, c.block, true))
}));
const liftClaimByBlock = firstOpenClaims(liftClaims);
// Open lift pull requests: an open pull request titled "Lift
// <block-id>" (the lift pull requests drop the colon the claim
// titles carry) holds its block even when no lift claim issue
// stands open for it, so a lift already written and waiting in
// review never reads unclaimed and cannot be claimed a second
// time underneath its author.
function layerPulls(prefix) {
  const pattern = new RegExp("^" + prefix + "[:\\s]", "i");
  const pulls = new Map();
  for (const p of open) {
    if (!pattern.test(p.title) || !p.block) continue;
    const cur = pulls.get(p.block);
    if (!cur || (cur.draft && !p.draft) || (cur.draft === p.draft && p.number < cur.number)) pulls.set(p.block, p);
  }
  return pulls;
}
const liftPrByBlock = layerPulls("Lift");
const meaningIssues = firstOpenClaims(layerIssues("Meaning"));
const meaningPulls = layerPulls("Meaning");
const meaningClaims = issues ? {} : undefined;
for (const b of blocks) {
  const issue = meaningIssues.get(b.id), pr = meaningPulls.get(b.id);
  if (meaningClaims && (issue || pr)) meaningClaims[b.id] = {
    claimant: issue?.author ?? pr.author, issue: issue?.number ?? null, pr: pr?.number ?? null
  };
}
// A pushed branch is a hint only. Never reserve a block, renew a lease
// or award credit from a branch name. Require the holder's signed-in
// GitHub identity and an explicit claim in the tip commit subject.
const pending = new Map([...blockClaimByBlock.values(), ...liftClaimByBlock.values()]
  .filter(c => knownBlocks.has(c.block) && !c.pr)
  .map(c => [c.number, c]));
if (pending.size) {
  const repo = `https://api.github.com/repos/${OWNER}/${REPO}`;
  const branches = await getAll(`${repo}/branches?per_page=100`);
  for (const { name, commit } of branches) {
    if (!/^(rules|lift)\/[a-z0-9-]+$/.test(name) || open.some(p => p.headSha === commit.sha)) continue;
    const tip = await get(`${repo}/commits/${commit.sha}`);
    const subject = tip?.commit?.message?.split("\n")[0];
    if (!subject) continue;
    const c = pending.get(claimFromText(subject, ""));
    if (!c || c.author !== tip.author?.login || name.startsWith("lift/") !== liftClaims.includes(c)) continue;
    if (tip.commit.committer.date < issues.find(i => i.number === c.number).created_at) continue;
    c.branch = name;
    if (!liftClaims.includes(c)) blockClaims[c.block].branch = name;
  }
}
// Closed lift claims, for the lifter record below: merging a lift
// closes its claim, so the person who lifted a block is found on the
// closed claim, not the open one. Fetched with getAll like the open
// issues list; a single page would silently drop older claims.
const closedIssuesForLifts = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/issues?state=closed&per_page=100`);
const closedLiftClaims = (closedIssuesForLifts || []).filter(i => !i.pull_request && /^Lift:/i.test(i.title)).map(i => {
  const m = i.title.match(/Lift:\s*`?([a-z0-9-]+)`?\s*$/i);
  return { number: i.number, block: m ? m[1] : null, closedAt: i.closed_at, author: i.user.login, openedAt: i.created_at };
}).filter(c => c.block && knownBlocks.has(c.block));
// Merged pull requests, for resolving which PR closed a lift claim.
// The contributors section below fetches its own capped list; this
// derivation needs every merged PR, so it paginates with getAll.
const mergedPrsForLifts = (await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/pulls?state=closed&per_page=100`)).filter(p => p.merged_at);
// The PR that closed a claim, resolved in tiers, explicit
// reference first:
// (1) a merged PR whose body closes, fixes, or resolves the
//     claim, or whose title or body names the claim (the same
//     claimFromText match the open PR list uses): an explicit
//     reference to the claim issue itself.
// (2) a merged PR that names the claim's block and whose author
//     is the claimant: a reference by block and claimant.
// (3) failing both, date proximity alone, and only as this last
//     resort: a merged PR for the claim's block, the one merged
//     closest after the claim opened.
// No tier binds a pull request merged before the claim opened: a
// pull request cannot complete a claim that did not exist when
// it merged. Within a tier, a pull request merged after the claim
// already closed cannot be the one that completed it, so the
// candidates merged at or before the close compete first, and
// the winner is the one whose merged_at sits closest to the
// claim's closed_at: the merge is what closes the claim, so the
// closing PR merged at the moment the claim closed, while a
// later mention (PR #876 named claim #670 as a fixture case)
// merged later and completes nothing. If every candidate in the
// tier merged after the close, the earliest merged of them
// stands, so the record still names a PR from the claim's own
// lifetime rather than none.
const closingPrFor = (claim, explicitOnly = false) => {
  const openedMs = Date.parse(claim.openedAt || claim.createdAt || "");
  const closedMs = Date.parse(claim.closedAtFull || claim.closedAt || "");
  const afterOpen = p => !(openedMs >= 0) || Date.parse(p.merged_at) >= openedMs;
  const pick = tier => {
    if (!tier.length) return null;
    const atClose = closedMs >= 0 ? tier.filter(p => Date.parse(p.merged_at) <= closedMs) : tier;
    if (atClose.length) return atClose.slice().sort((a, b) =>
      Math.abs(Date.parse(a.merged_at) - closedMs) - Math.abs(Date.parse(b.merged_at) - closedMs) ||
      Date.parse(a.merged_at) - Date.parse(b.merged_at) || a.number - b.number)[0];
    return tier.slice().sort((a, b) => Date.parse(a.merged_at) - Date.parse(b.merged_at) || a.number - b.number)[0];
  };
  const explicit = mergedPrsForLifts.filter(p => afterOpen(p) && (
    new RegExp(`(?:Closes?|Fixes|Resolves?)\\s+#${claim.number}\\b`, "i").test(p.body || "") ||
    claimFromText(p.title, p.body) === claim.number));
  const byReference = pick(explicit);
  if (byReference || explicitOnly) return byReference;
  const byBlockAuthor = mergedPrsForLifts.filter(p => afterOpen(p) && claim.block && claim.author &&
    blockFromText(p.title, p.body) === claim.block && p.user.login === claim.author);
  const byBlock = pick(byBlockAuthor);
  if (byBlock) return byBlock;
  const near = mergedPrsForLifts.filter(p => afterOpen(p) && claim.block && blockFromText(p.title, p.body) === claim.block)
    .sort((a, b) => Date.parse(a.merged_at) - Date.parse(b.merged_at) || a.number - b.number);
  return near.length ? near[0] : null;
};
// The stage overlay's note text, for the fallback below: a block
// lifted before the lift claim track opened (ita-cwb, PR #652) has
// no lift claim at all, closed or open, but its paragraph in the
// overlay note names the pull request that lifted it.
let overlayNote = "";
try { overlayNote = readJson("tools/federal-picture.json").note || ""; } catch { /* no overlay file: no fallback text */ }
// A block's paragraph in the overlay note: paragraphs begin with the
// block ID at a sentence start, so a block's paragraph runs from its
// own sentence-start mention to the next block's, or to the end.
const noteParagraphOf = blockId => {
  const starts = [];
  for (const id of knownBlocks) {
    let idx = overlayNote.indexOf(id);
    while (idx !== -1) {
      const atStart = idx === 0 || overlayNote.slice(idx - 2, idx) === ". ";
      const after = overlayNote[idx + id.length] || "";
      if (atStart && !/[a-z0-9-]/.test(after)) starts.push({ id, idx });
      idx = overlayNote.indexOf(id, idx + 1);
    }
  }
  starts.sort((a, b) => a.idx - b.idx);
  const mine = starts.find(s => s.id === blockId);
  if (!mine) return "";
  const next = starts.find(s => s.idx > mine.idx);
  return overlayNote.slice(mine.idx, next ? next.idx : undefined);
};
// Lifter per block: the author of the merged PR that closed the
// block's lift claim. When a block carries several closed lift
// claims, the one whose closing PR merged holds the record; failing
// that, the latest closed claim, with no person attached. A block
// with no closed lift claim falls back to the PR its overlay note
// paragraph names. No resolvable PR, no person: the fields stay null
// rather than guess.
const lifterByBlock = new Map();
{
  const byBlock = new Map();
  for (const c of closedLiftClaims) {
    if (!byBlock.has(c.block)) byBlock.set(c.block, []);
    byBlock.get(c.block).push(c);
  }
  for (const b of blocks) {
    const claimsForBlock = byBlock.get(b.id);
    let rec = null;
    if (claimsForBlock && claimsForBlock.length) {
      const sorted = claimsForBlock.slice().sort((a, b) => (a.closedAt < b.closedAt ? 1 : -1));
      for (const c of sorted) { const pr = closingPrFor(c); if (pr) { rec = { lifter: pr.user.login, liftPr: pr.number }; break; } }
    } else {
      const m = noteParagraphOf(b.id).match(/PR #(\d+)/);
      if (m) { const pr = mergedPrsForLifts.find(p => p.number === parseInt(m[1], 10)); if (pr) rec = { lifter: pr.user.login, liftPr: pr.number }; }
    }
    lifterByBlock.set(b.id, rec || { lifter: null, liftPr: null });
  }
}
// The summary counts a block as taken the way the site shows it: a
// block with an open claim issue or an open pull request against it
// is taken, even while the registry still calls it unclaimed.
// A block whose work is submitted reads In review: an open pull
// request that is not a draft names the block. The claim stays on the
// block, so the block stays reserved against duplicate work; only the
// state moves. Derived here from the pull request list, so no registry
// bookkeeping has to run for the state to show.
// A split PR may name only the new child, absent from main until merge.
const readyBlocks = new Set();
for (const [block,c] of blockClaimByBlock) {
  const p = open.find(p => p.number === c.pr);
  if (p && !p.draft) readyBlocks.add(block);
}
for (const p of open) if (p.block && !p.draft && p.kind !== "verification" && !/^Lift[: ]/i.test(p.title) && !blockClaimByBlock.has(p.block)) readyBlocks.add(p.block);
for (const b of blocks) if (b.status !== "done" && b.status !== "in-review" && readyBlocks.has(b.id)) b.status = "in-review";
// An In review block also publishes its pull request and the rule
// count that pull request carries (pr and prRules), so its tile
// can show the chip and "N rules in PR #X" instead of the merged
// count, which is still 0 for work that has not landed. b.rules
// stays the merged-only count, so blocksSummary.rulesWritten
// keeps counting merged work only. The pull request is the
// earliest-filed open, non-draft pull request naming the block;
// prRules is counted from that pull request's own changed
// results files (prRulesCount), and stays null when it changes
// none, so the site can fall back to the plain chip.
for (const b of blocks) {
  if (b.status !== "in-review") continue;
  const holder = blockClaimByBlock.get(b.id);
  const ps = open.filter(p => !p.draft && (holder ? p.number === holder.pr : p.block === b.id && p.kind !== "verification" && !/^Lift[: ]/i.test(p.title))).sort((a, b2) => a.number - b2.number);
  if (!ps.length) continue;
  b.pr = ps[0].number;
  b.prRules = await prRulesCount(ps[0]);
}
const takenBlocks = new Set();
for (const cl of claims) if (cl.block && blocks.some(b => b.id === cl.block)) takenBlocks.add(cl.block);
for (const p of open) if (p.block && p.kind !== "verification" && !/^Lift[: ]/i.test(p.title)) takenBlocks.add(p.block);
blocksSummary.claimed = blocks.filter(b => b.status !== "done" && (b.status === "claimed" || b.status === "in-review" || takenBlocks.has(b.id))).length;
blocksSummary.unclaimed = blocksSummary.total - blocksSummary.done - blocksSummary.claimed;

// --- federal picture (Design Plan Stage 1): the four layers the site
// shows for the federal jurisdiction, computed from results/counts.json
// and docs/rules-blocks.json, per docs/federal-picture.schema.json.
// A block's stage comes from the overlay in tools/federal-picture.json,
// never from the registry: the registry does not gain a stage field, so
// block pull requests cannot conflict with it. A block with no overlay
// entry is prose-encoded, the starting stage of every block. A block's
// lift claim state comes from the open lift claim issues above, the
// same source the block claims come from.
let stageOverlay = {};
let layer1Closure = null;
try { const ov = readJson("tools/federal-picture.json"); stageOverlay = ov.blockStages || {}; layer1Closure = ov.layer1Closure || null; } catch { /* no overlay file: every block is prose-encoded */ }
const stageOf = b => stageOverlay[b.id] || "prose-encoded";
const blockStages = {};
for (const b of blocks) blockStages[b.id] = stageOf(b);
// Lift state per block, for the Layer 3 cards: a block at a lifted
// stage reports lifted even if a lift claim still stands open against
// it; a block with an open lift claim reports claimed, with the
// claimant and the issue; a block with an open lift pull request
// and no open claim reports claimed on the pull request alone, with
// its author as the claimant; every other block is unclaimed. The
// claimed state has no other source: a closed lift claim never
// claims a block, so the count can only name work that stands open
// right now. A lifted entry also carries lifter and liftPr, the
// author and number of the merged PR that closed the block's lift
// claim, both null when no closing PR can be resolved. Every entry
// carries pr, the open pull request filed under the block's lift
// claim, for the card's pull request icon: null when no such pull
// request stands open (a lifted block's pull request has merged,
// and liftPr names it).
const liftedStage = s => s === "logic-lifted" || s === "bilingual-m3-verified";
const blockLiftClaims = {};
for (const b of blocks) {
  const lc = liftClaimByBlock.get(b.id) || null;
  const lp = liftPrByBlock.get(b.id) || null;
  const lifted = liftedStage(stageOf(b));
  // A plain claim reference does not auto-close the issue on merge.
  const landed = lifted && lc && mergedPrsForLifts.find(p =>
    /^Lift[: ]/i.test(p.title) && blockFromText(p.title,p.body) === b.id &&
    claimFromText(p.title,p.body) === lc.number && p.merged_at >= issues.find(i => i.number === lc.number).created_at);
  blockLiftClaims[b.id] = {
    ...(lc?.branch && !lifted ? { branch: lc.branch } : {}),
    state: lifted ? "lifted" : lc || lp ? "claimed" : "unclaimed",
    claimant: lc ? lc.author : lp ? lp.author : null,
    issue: lc ? lc.number : lp ? lp.claimIssue : null,
    pr: lc ? openPrForClaim(lc.number, lc.block, lc.author, true) : lp ? lp.number : null,
    lastProgress: lc ? lc.lastProgress : lp ? lp.updatedAt : null,
    ...(landed ? { lifter: landed.user.login, liftPr: landed.number } : lifted ? (lifterByBlock.get(b.id) || { lifter: null, liftPr: null }) : {}),
  };
}
const blocksLiftClaimed = blocks.filter(b => b.status === "done" && !liftedStage(stageOf(b)) && (liftClaimByBlock.has(b.id) || liftPrByBlock.has(b.id))).length;
const stageCount = s => blocks.filter(b => stageOf(b) === s).length;
const proofCount = layer => blocks.reduce((n, b) => n + (b.verifications || []).filter(v => v.layer === layer).length, 0);
const federalPicture = {
  schemaVersion: 1,
  generatedFrom: { counts: "results/counts.json", registry: "docs/rules-blocks.json" },
  layers: {
    structural: {
      sections: fc.sections,
      // The Layer 1 closure overlay in tools/federal-picture.json
      // carries the confirmed Stage 5 / Stage 5C closure counts under
      // the wider federal scope (tables resolve in the instrument
      // they name; definitions defined anywhere in federal law in the
      // same language, exact, folded, or prose form). Without it, the
      // counts fall back to the original scopes in results/counts.json.
      tablesResolved: layer1Closure?.tablesResolved ?? ((fc.tableRefs?.total ?? 0) - (fc.tableRefs?.unresolved ?? 0)),
      tablesTotal: fc.tableRefs?.total ?? 0,
      // A definition is closed when the term is defined somewhere in
      // its Act family, the F2 family scope in results/counts.json.
      definitionsClosed: layer1Closure?.definitionsClosed ?? (fc.defRefs - (fc.defRefsFamily?.scope_family?.faults ?? fc.faults?.defRefs ?? 0)),
      // Richardson's ruling, Dec 13, 2026: the references with no
      // federal definition (definitionsOpen in the overlay) were
      // never closable inside federal scope, so they do not sit in
      // the bar's total. With the overlay, the federal-scope total
      // is the closed count itself, and the open count rides on its
      // own field for its own line on the page. Without the overlay,
      // the total stays the raw counts file total.
      definitionsTotal: layer1Closure ? layer1Closure.definitionsClosed : fc.defRefs,
      ...(layer1Closure ? { definitionsNoFederal: layer1Closure.definitionsOpen ?? 0 } : {}),
      duplicatesFederal: fc.faults?.duplicates ?? 0,
      danglingRefs: (fc.faults?.internal ?? 0) + (fc.faults?.externalBreakdown?.notInIndex ?? 0),
      refsToTombstones: fc.refsToTombstones ?? 0,
    },
    coverage: { blocksDone: blocksSummary.done, blocksTotal: blocksSummary.total },
    lifting: {
      blocksLifted: stageCount("logic-lifted") + stageCount("bilingual-m3-verified"),
      blocksLiftClaimed,
      bilingualVerified: stageCount("bilingual-m3-verified"),
    },
    coherence: {
      // Proofs on record in the registry under the M3 layers. No
      // verification carries one of these layers yet, so both counts
      // are 0 until the first M3 run lands.
      crossRegimeProofs: proofCount("m3-cross-regime"),
      bilingualProofs: proofCount("bilingual-m3"),
      // A finding enters this list when it carries a found-by label
      // (plan rule 5). No finding in the source files carries one yet.
      findings: [],
    },
  },
  blockStages,
  blockLiftClaims,
};
// Retired parents remain visible for reconciliation without claiming siblings.
for (const c of claims) {
  if (knownBlocks.has(c.block)) continue;
  const landed = regBlocks.filter(b => b.status === "done" && Number(b.claimIssue) === c.number);
  if (landed.length) c.landedChildren = landed.map(b => b.id);
}
const submissions = { counts: { open: open.length, unreviewed: open.filter(p => !p.stewardReviewed).length, reviewed: open.filter(p => p.stewardReviewed).length, mergedRecent: mergedRecent.length, openClaims: claims.length }, open, mergedRecent, claims };

// --- claim history, for the Activity section on each block page ---
// One entry per claim issue per block, oldest first, so a change of
// hands has a clear record: who claimed the block, when, and how the
// claim ended. The derivation is mechanical, in this order:
// (1) An open claim issue is a claim that stands: state held, with
//     closed, pr, and reason all null.
// (2) A closed claim issue first looks for a Steward ruling on the
//     issue itself: a comment by the repo owner carrying one of the
//     tight ruling forms below, latest first, duplicate tested
//     before released. A Steward ruling on the issue is the
//     authority for released and duplicate claims, so this step
//     runs before the closing pull request step: a pull request
//     body can reference a claim for many reasons (a registry
//     update, a history change) without completing it, and claims
//     #129 and #26 were first published as completed that way, by
//     pull requests #869 and #877 naming them, though both claims
//     were released on their issues. The ruling forms are tight on
//     purpose: the loose word tests this step replaces read a
//     waitlist sentence about a possible future release as a
//     release ruling (claims #605 and #650). The duplicate forms
//     are "closed as the duplicate", "is the duplicate",
//     "duplicate of #N", and "this claim cannot stand" (the
//     Dec 11, 2026 duplicate closures ruled a later claim dead in
//     those words when an earlier claim already held its block).
//     The release forms are "this claim is released", "releasing
//     this claim", "claim releases on", "release the claims that
//     have no code", and "released under the 48". A comment counts
//     as a ruling comment when its author is the repo owner and it
//     carries a ruling form, or carries the Steward mark (both
//     forms on the record, "I'm Steward." and "I am Steward.",
//     count; the mark alone assigns no state, and requiring the
//     first form lost claim #152, whose ruling comment opens with
//     the second). The first comment carrying a ruling form
//     decides, and reason is the single sentence of that comment
//     containing the matched form, trimmed and capped at 200
//     characters, taken from the record only.
// (3) With no ruling, the issue looks for its closing pull
//     request: a merged pull request whose body closes, fixes, or
//     resolves the issue, or whose claim reference names it (the
//     closingPrFor match the lift record uses), with merged_at on
//     the issue's closing date. Found, the state is completed and
//     pr is that pull request's number.
// (4) A closed claim with neither a ruling nor a closing pull
//     request is state closed, with pr and reason null. (Claim
//     #649 stands here: its claimant closed it with no comment on
//     the issue, so no ruling exists for any scan to find.)
// Closed claim issues come from the paginated closed-issues list
// the lifter record already fetched (closedIssuesForLifts); the
// block is parsed with the same title match the open claims use.
// A claim whose title names a block the registry no longer
// carries, a parent replaced by its sub-blocks (oas-pension,
// split by PR #874, the very PR that completed claim #756),
// lands in the history of the block its closing pull request
// names, so the first claimant's completed work keeps its credit
// line on the block page that exists. A claim with no such pull
// request (the jurisdiction claims, like "Claim:
// lean-yukon-law", and released parents) enters no block's
// history, as before. The merged
// pull request list is mergedPrsForLifts, the same paginated list;
// the capped contributors list further down stays untouched.
const stewardClaimMarks = ["I'm Steward.", "I am Steward."];
const duplicateRulings = [/closed as (?:the |a )?duplicate/i, /is the duplicate/i, /duplicate of #\d+/i, /this claim cannot stand/i];
const releaseRulings = [/this claim is released/i, /releasing this claim/i, /claim releases on/i, /release the claims that have no code/i, /released under the 48/i];
const closedClaimIssues = (closedIssuesForLifts || []).filter(i => !i.pull_request && /^Claim:/i.test(i.title)).map(i => {
  const m = i.title.match(/Claim:\s*`?([a-z0-9-]+)`?/i);
  return { number: i.number, block: m ? m[1] : null, author: i.user.login, createdAt: torontoDay(i.created_at), closedAt: i.closed_at ? torontoDay(i.closed_at) : null, openedAt: i.created_at, closedAtFull: i.closed_at, declined: i.state_reason === "not_planned" };
}).filter(c => c.block);
const claimHistory = {};
for (const b of blocks) claimHistory[b.id] = [];
for (const c of claims) {
  if (claimHistory[c.block]) claimHistory[c.block].push({ claimant: c.author, issue: c.number, opened: c.createdAt, closed: null, state: "held", pr: c.pr, reason: null, lastProgress: c.lastProgress });
}
for (const c of closedClaimIssues) {
  let state = "closed", pr = null, reason = null, home = knownBlocks.has(c.block) ? c.block : null;
  const comments = commentsFor(c.number);
  const rulingComments = comments.filter(x => x.user && x.user.login === OWNER && x.body &&
    (stewardClaimMarks.some(m => x.body.includes(m)) || duplicateRulings.some(p => p.test(x.body)) || releaseRulings.some(p => p.test(x.body))))
    .sort((a, b) => (a.created_at < b.created_at ? 1 : -1));
  for (const cm of rulingComments) {
    let kw = null;
    for (const p of duplicateRulings) if (p.test(cm.body)) { state = "duplicate"; kw = p; break; }
    if (!kw) for (const p of releaseRulings) if (p.test(cm.body)) { state = "released"; kw = p; break; }
    if (!kw) continue;
    const sentence = cm.body.split(/(?<=[.!?])\s+/).find(s => kw.test(s)) || "";
    reason = sentence.trim().slice(0, 200) || null;
    break;
  }
  // A cap release can precede a real submission (claim #1357).
  // Retain both events. Only lift attribution uses proximity matching.
  const capRelease = comments.find(x => x.user?.login === "github-actions[bot]" &&
    x.body?.includes("This reservation is being released."));
  if (state === "closed") {
    const closer = closingPrFor(c, true);
    const released = c.declined || capRelease;
    if (closer && (!released || (closer.user.login === c.author &&
        blockFromText(closer.title, closer.body) === c.block)) &&
        torontoDay(closer.merged_at) === c.closedAt) {
      state = "completed";
      pr = closer.number;
      if (!home) { const pb = blockFromText(closer.title, closer.body); if (pb && knownBlocks.has(pb)) home = pb; }
    } else if (capRelease) {
      state = "released";
    }
  }
  if (home) claimHistory[home].push({
    claimant: c.author, issue: c.number, opened: c.createdAt, closed: c.closedAt, state, pr, reason,
    ...(capRelease ? { capReleasedOn: torontoDay(capRelease.created_at) } : {}),
  });
}
for (const b of blocks) claimHistory[b.id].sort((a, b) => (a.opened < b.opened ? -1 : a.opened > b.opened ? 1 : a.issue - b.issue));

// --- judging history, for the same Activity section: who judged
// each block, from the registry verifications the blocks payload
// already carries. The raw verification text names the judge in
// prose and carries no pull request or cleared flag, so the site
// cannot render a judging line from it; this list derives one.
// Only the two judging layers count: second-reading and
// cross-family-judge (the registry's other layers are
// adjudications and pipeline passes, not judgings). judge is the
// GitHub login the who text names, as "@login" or as the
// contributed run's runner, else null. pr is the merged
// verification pull request for the block merged on the entry's
// date, else the block's only verification pull request, else
// null. cleared follows the judgement queue's own rule (a block
// stands on the queue while no cross-family verification is
// recorded): the earliest cross-family entry of a block that no
// longer stands on the queue is the one that cleared it, and no
// other entry clears.
const judgementIds = new Set(judgementQueue.map(it => it.id));
const judgingHistory = {};
for (const b of blocks) {
  const judged = (b.verifications || []).filter(v => v.layer === "second-reading" || v.layer === "cross-family-judge");
  const firstCross = judged.filter(v => v.layer === "cross-family-judge" && v.date).map(v => v.date).sort()[0] || null;
  const entries = judged.map(v => {
    const kind = v.layer === "cross-family-judge" ? "cross-family" : "second-reading";
    const who = v.who || "";
    const at = who.match(/@([A-Za-z0-9-]+)/);
    const runner = who.match(/contributed run,?\s*(?:by\s+)?@?([A-Za-z0-9-]+)/i);
    const cands = mergedPrsForLifts.filter(p => blockFromText(p.title, p.body) === b.id && kindOf(p.title) === "verification");
    const exact = v.date ? cands.filter(p => torontoDay(p.merged_at) === v.date).sort((a, b) => a.number - b.number) : [];
    return {
      judge: at ? at[1] : runner ? runner[1] : null,
      pr: exact.length ? exact[0].number : cands.length === 1 ? cands[0].number : null,
      date: v.date ?? null,
      kind,
      cleared: kind === "cross-family" && v.date === firstCross && !judgementIds.has(b.id),
    };
  });
  entries.sort((a, b) => ((a.date || "") < (b.date || "") ? -1 : (a.date || "") > (b.date || "") ? 1 : 0));
  judgingHistory[b.id] = entries;
}

// --- contributors with work waiting (landed work is recorded on the site) ---
const byAuthor = new Map();
const getW = (author, avatar) => { if (!byAuthor.has(author)) byAuthor.set(author, { author, avatar, claims: [], registryClaims: [], prs: [], blocks: [], reviewed: 0 }); return byAuthor.get(author); };
for (const pr of open) { if (pr.author.endsWith("[bot]")) continue; const w = getW(pr.author, pr.avatar); w.prs.push(pr.number); if (pr.stewardReviewed) w.reviewed++; if (pr.block && !w.blocks.includes(pr.block)) w.blocks.push(pr.block); }
for (const cl of claims) { if (cl.author.endsWith("[bot]")) continue; const w = getW(cl.author, `https://github.com/${cl.author}.png?size=64`); w.claims.push(cl.number); if (cl.block && !w.blocks.includes(cl.block)) w.blocks.push(cl.block); }
for (const b of blocks) {
  if (b.status !== "claimed" && b.status !== "in-review") continue;
  const u = (b.holder || "").replace(/\s*\([^)]*\)\s*$/, "").trim();
  if (!/^[A-Za-z0-9-]+$/.test(u) || u === OWNER) continue;
  const w = getW(u, `https://github.com/${u}.png?size=64`);
  if (!w.registryClaims.includes(b.id)) w.registryClaims.push(b.id);
  if (!w.blocks.includes(b.id)) w.blocks.push(b.id);
}
const waitingContributors = [...byAuthor.values()].sort((a, b) => (b.prs.length + b.claims.length + b.registryClaims.length) - (a.prs.length + a.claims.length + a.registryClaims.length));

// --- jurisdictions ---
const JUR = [["federal", REPO], ["ontario", "lean-ontario-law"], ["alberta", "lean-alberta-law"], ["british-columbia", "lean-british-columbia-law"], ["quebec", "lean-quebec-law"], ["manitoba", "lean-manitoba-law"], ["saskatchewan", "lean-saskatchewan-law"], ["nova-scotia", "lean-nova-scotia-law"], ["new-brunswick", "lean-new-brunswick-law"], ["newfoundland-and-labrador", "lean-newfoundland-law"], ["prince-edward-island", "lean-pei-law"], ["yukon", "lean-yukon-law"], ["northwest-territories", "lean-northwest-territories-law"], ["nunavut", "lean-nunavut-law"]];
const jurisdictions = [];
const learned = [];
// Each repo's results/counts.json has its own shape: the federal
// family reports flat numbers, the Northwest Territories reports
// per-language objects, and the instrument counts come as a total,
// an inventory, or a set of parts to add. numOr accepts a plain
// number or an {en, fr} pair and returns the corpus total either way.
const numOr = (v) => typeof v === "number" ? v : (v && typeof v === "object" && (typeof v.en === "number" || typeof v.fr === "number")) ? (v.en ?? 0) + (v.fr ?? 0) : null;
const learnedFrom = (slug, j) => { if (!j) return; const inst = j.instruments; const total = typeof inst === "number" ? inst : (inst && typeof inst === "object" ? (inst.total ?? inst.inventory ?? Object.values(inst).reduce((a, b) => a + b, 0)) : (j.totalInstruments ?? null)); const refs = (typeof j.internalRefs === "number" || typeof j.externalRefs === "number") ? (j.internalRefs ?? 0) + (j.externalRefs ?? 0) + (j.defRefs ?? 0) : numOr(j.references); const faults = [{ key: 'internalUnmatched', count: j.faults?.internal ?? numOr(j.danglingReferences) ?? 0 }, { key: 'defUnmatched', count: j.faults?.defRefs ?? 0 }, { key: 'duplicates', count: j.faults?.duplicates ?? 0 }, { key: 'divergences', count: j.divergences ?? 0 }, { key: 'external', count: j.faults?.external ?? 0 }, { key: 'externalCited', count: j.faults?.externalBreakdown?.citedDocuments ?? 0 }, { key: 'externalNotInIndex', count: j.faults?.externalBreakdown?.notInIndex ?? 0 }, { key: 'structural', count: j.faults?.structuralDifferences ?? 0 }, { key: 'namedChapters', count: j.faults?.namedChaptersNotInIndex ?? 0 }]; if (slug === 'federal') { faults.push({ key: 'dangling', count: (j.faults?.internal ?? 0) + (j.faults?.externalBreakdown?.notInIndex ?? 0) }, { key: 'defLocal', count: j.defRefsFamily?.scope_local?.faults ?? j.faults?.defRefs ?? 0 }, { key: 'defFamily', count: j.defRefsFamily?.scope_family?.faults ?? 0 }, { key: 'tombstoneRefs', count: j.refsToTombstones ?? 0 }, { key: 'tableUnresolved', count: j.tableRefs?.unresolved ?? 0 }); } const entry = { slug, sections: numOr(j.sections), subdivisions: numOr(j.subdivisions), refsChecked: refs, instruments: total ?? null, faults, externalUnresolved: j.faults?.externalBreakdown?.notInIndex ?? null }; if (j.sections && typeof j.sections === "object") { entry.sectionsEn = j.sections.en ?? null; entry.sectionsFr = j.sections.fr ?? null; } if (j.sectionsByLang && typeof j.sectionsByLang === "object") { entry.sectionsEn = j.sectionsByLang.en ?? null; entry.sectionsFr = j.sectionsByLang.fr ?? null; } if (j.danglingReferences && typeof j.danglingReferences === "object") { entry.danglingEn = j.danglingReferences.en ?? null; entry.danglingFr = j.danglingReferences.fr ?? null; } if (inst && typeof inst === "object" && typeof inst.en === "number") entry.instrumentsParsed = inst.en; learned.push(entry); };

// A provincial repo may carry results/status.json, written by its own
// build run at close-out: build state, Lean and Lake versions, shard
// count and build result, verifier and judge verdicts, updated-at.
// Done requires that file, complete with both verdicts recorded: a
// repo that has pushed counts but no complete status file is still
// building, and reads In progress. (A counts file lands early now,
// as units push during the build, so counts alone prove nothing.)
// The federal repo is the exception: it carries no status file, and
// its counts file still decides. Key spellings are read tolerantly
// (camelCase or snake_case), because each province's run writes the
// file.
const statusFileOf = (j) => {
  if (!j || typeof j !== "object") return null;
  const pick = (...keys) => { for (const k of keys) if (j[k] != null) return j[k]; return null; };
  const buildState = pick("buildState", "build_state", "state", "status");
  const verifierVerdict = pick("verifierVerdict", "verifier_verdict", "verifier");
  const judgeVerdict = pick("judgeVerdict", "judge_verdict", "judge");
  const complete = typeof buildState === "string" && /^(complete|completed|done|finished)$/i.test(buildState.trim());
  return {
    buildState: buildState ?? null,
    complete: complete && verifierVerdict != null && judgeVerdict != null,
    verifierVerdict: verifierVerdict ?? null,
    judgeVerdict: judgeVerdict ?? null,
    leanVersion: pick("leanVersion", "lean_version", "lean"),
    lakeVersion: pick("lakeVersion", "lake_version", "lake"),
    shards: pick("shards", "shardCount", "shard_count"),
    buildResult: pick("buildResult", "build_result"),
    claimIssue: pick("claimIssue", "claim_issue", "claim"),
    updatedAt: pick("updatedAt", "updated_at", "updated"),
  };
};

// Licence-gated jurisdictions: a licence or copyright gate stops the
// build before it starts, so these never read as Not started or
// Claimed, whatever repos or claim issues exist. The site shows the
// "Permission needed" label with the reason below, on the grid and on
// the jurisdiction page. One entry per gated jurisdiction, with the
// reason in both languages.
const LICENCE_GATED = {
  "quebec": { reasonEn: "Permission needed. LegisQuebec says authorization from Publications du Quebec, plus royalties, is needed to reproduce Quebec law, and downloading it to process with AI needs authorization too. Quebec law will not be built until that changes.", reasonFr: "Autorisation requise. LégisQuébec dit qu'il faut une autorisation de Publications du Québec, plus des redevances, pour reproduire le droit du Québec, et que son téléchargement pour un traitement par IA exige aussi une autorisation. Le droit du Québec ne sera pas construit tant que cela ne change pas." },
  "prince-edward-island": { reasonEn: "Permission needed. The province's open government licence does not say the legislation PDFs are covered, and its copyright policy allows covered material to be reproduced only unmodified, so a derived corpus cannot be shown to be permitted. A claim was opened, recorded, and closed at this gate.", reasonFr: "Autorisation requise. La licence de gouvernement ouvert de la province ne dit pas que les PDF des lois sont couverts, et sa politique de droit d'auteur permet de reproduire le matériel couvert seulement sans modification, alors on ne peut pas montrer qu'un corpus dérivé est permis. Une réservation a été ouverte, consignée et fermée à cette étape." },
  "newfoundland-and-labrador": { reasonEn: "Permission needed. The House of Assembly copyright statement allows excerpts and citations for research, and requires express written approval for commercial use. It does not permit publishing a public corpus of derived statutory structure. A claim stands open, with the finding posted.", reasonFr: "Autorisation requise. L'énoncé de droit d'auteur de la Chambre d'assemblée permet les extraits et les citations pour la recherche et exige une approbation écrite expresse pour un usage commercial. Il ne permet pas de publier un corpus public de structure législative dérivée. Une réservation reste ouverte, et le constat est publié." },
};

for (const [slug, repo] of JUR) {
  const gated = LICENCE_GATED[slug];
  if (gated) { jurisdictions.push({ slug, status: "Permission needed", repoUrl: null, counts: null, createdAt: null, pushedAt: null, reasonEn: gated.reasonEn, reasonFr: gated.reasonFr, people: [] }); continue; }
  const meta = await get(`https://api.github.com/repos/${OWNER}/${repo}`);
  const claimIssue = (issues || []).find(i => new RegExp(`^Claim:\\s*${repo}\\b`, "i").test(i.title || ""));
  const claimant = claimIssue ? { login: claimIssue.user.login, avatar: claimIssue.user.avatar_url } : null;
  if (!meta) {
    // No repo yet. An open claim issue naming the repo (Claim:
    // lean-manitoba-law) means the build is claimed, with the claimant.
    jurisdictions.push({ slug, status: claimant ? "Claimed" : "Not started", repoUrl: null, counts: null, createdAt: null, pushedAt: null, claimedBy: claimant, people: claimant ? [claimant] : [] });
    continue;
  }
  const f = await get(`https://api.github.com/repos/${OWNER}/${repo}/contents/results/counts.json`);
  let c = null;
  if (f?.content) { const j = JSON.parse(Buffer.from(f.content, "base64").toString("utf8")); c = { sections: j.sections ?? null, subdivisions: j.subdivisions ?? null, refsChecked: (j.internalRefs ?? 0) + (j.externalRefs ?? 0) + (j.defRefs ?? 0), faultsInternal: j.faults?.internal ?? null, duplicates: j.faults?.duplicates ?? null, divergences: j.divergences ?? null }; }
  const sf = await get(`https://api.github.com/repos/${OWNER}/${repo}/contents/results/status.json`);
  let statusFile = null;
  if (sf?.content) { try { statusFile = statusFileOf(JSON.parse(Buffer.from(sf.content, "base64").toString("utf8"))); } catch { statusFile = null; } }
  const contribs = await get(`https://api.github.com/repos/${OWNER}/${repo}/contributors?per_page=30`);
  const people = Array.isArray(contribs) ? contribs.filter(x => !/\[bot\]$/i.test(x.login)).map(x => ({ login: x.login, avatar: x.avatar_url })) : [];
  if (claimant && !people.some(x => x.login === claimant.login)) people.unshift(claimant);
  jurisdictions.push({ slug, status: statusFile ? (statusFile.complete ? "Done" : "In progress") : (slug === "federal" && c ? "Done" : "In progress"), repoUrl: meta.html_url, counts: c, createdAt: torontoDay(meta.created_at), pushedAt: torontoDay(meta.pushed_at), claimedBy: claimant, people, statusFile });
  if (f?.content) learnedFrom(slug, JSON.parse(Buffer.from(f.content, "base64").toString("utf8")));
}


// --- agents live now, from the registry: claimed blocks, heartbeat
// counts stay 0 until a run reports in through the registry ---
const holderUser = h => {
  const t = (h || "").replace(/\s*\([^)]*\)\s*$/, "").trim();
  if (/maintainer/i.test(h || "")) return OWNER;
  return /^[A-Za-z0-9-]+$/.test(t) ? t : null;
};
const agentsLive = { totalAgentsOnItNow: 0, entries: blocks.filter(b => b.status === "claimed" || b.status === "in-review").map(b => ({ blockId: b.id, title: b.title, holder: b.holder, status: b.status, claimedOn: b.claimedOn, heartbeat: null, agentsOnItNow: 0, note: "Taken, on the project's list of blocks. No agent has reported in, so this block shows as taken, not working now." })) };

// --- just finished: events built from registry dates, newest first ---
const finishedEvents = [];
for (const b of regBlocks) {
  const actor = holderUser(b.holder);
  if (!actor) continue;
  const title = b.title;
  if (b.claimedOn || b.status === "claimed" || b.status === "in-review" || b.status === "done") finishedEvents.push({ date: b.claimedOn ?? null, blockId: b.id, github: actor, en: `Took on the ${title} block.`, fr: `A pris le bloc ${title}.` });
  if (b.landedOn) finishedEvents.push({ date: b.landedOn, blockId: b.id, github: actor, en: `The ${title} block landed and is marked done.`, fr: `Le bloc ${title} est arrivé et est marqué terminé.` });
  for (const v of b.verifications || []) if (v.date) finishedEvents.push({ date: v.date, blockId: b.id, github: actor, en: `A check of the ${title} block was written down.`, fr: `Une vérification du bloc ${title} a été consignée.` });
}
finishedEvents.sort((a, b) => (a.date === b.date ? 0 : a.date ? (b.date ? (a.date < b.date ? 1 : -1) : -1) : 1));


// --- contributors: landed work from merged PRs, in-flight work from
// open PRs and claim issues, one entry per person ---
// Reuse the complete paginated history. A claim or rules PR never
// establishes authorship independently of the completed registry.
const allMerged = [...new Map(mergedPrsForLifts.map(p => [p.number, p])).values()];
const doneIds = new Set(blocks.filter(b => b.status === "done").map(b => b.id));
// Match reports to the merge that introduced them, even on non-linear
// history. CI checks out full history. A packet or title alone earns nothing.
const reports = new Map();
const history = execFileSync("git", ["-C", root, "log", "--full-history",
  "--diff-merges=first-parent", "--diff-filter=A", "--format=@@%H",
  "--name-only", "--", "verifications"], { encoding: "utf8", maxBuffer: 64 * 1024 * 1024 });
for (const entry of history.split("@@").slice(1)) {
  const [sha, ...paths] = entry.split("\n");
  const ids = paths.map(path => path.match(/^verifications\/([^/]+)\/.+\.md$/)?.[1])
    .filter(id => doneIds.has(id));
  if (ids.length) reports.set(sha, [...new Set(ids)]);
}
const people = new Map();
const person = (login, avatar) => {
  if (!people.has(login)) people.set(login, { login, avatar: avatar || `https://github.com/${login}.png`, landed: { commits: 0, mergedPrs: [], blocksWritten: [], checksRun: [], rulesWritten: 0 }, waiting: { claims: [], openPrs: [] } });
  return people.get(login);
};
for (const p of allMerged) {
  if (/\[bot\]$/.test(p.user.login)) continue;
  const kind = kindOf(p.title);
  const checked = kind === "verification" ? reports.get(p.merge_commit_sha) ?? [] : [];
  const block = checked[0] ?? blockFromText(p.title, p.body);
  const w = person(p.user.login, p.user.avatar_url);
  w.landed.mergedPrs.push({ number: p.number, title: p.title, block, kind, mergedAt: torontoDay(p.merged_at), url: p.html_url });
  w.landed.checksRun.push(...checked);
}
for (const c of claims) { if (/\[bot\]$/.test(c.author)) continue; const w = person(c.author, c.avatar); w.waiting.claims.push(c); }
for (const p of submissions.open) { if (/\[bot\]$/.test(p.author)) continue; const w = person(p.author, p.avatar); w.waiting.openPrs.push({ number: p.number, title: p.title, block: p.block, kind: p.kind, draft: p.draft, stewardReviewed: p.stewardReviewed, checks: p.checks, url: p.url }); }
for (const b of regBlocks) {
  const u = holderUser(b.holder);
  if (u && u !== OWNER && (b.status === "claimed" || b.status === "in-review")) { const w = person(u, null); if (!w.waiting.claims.some(c => c.block === b.id) && !w.waiting.openPrs.some(p => p.block === b.id)) w.waiting.claims.push({ number: null, block: b.id, author: u, createdAt: b.claimedOn, url: `https://github.com/${REPO}` }); }
}
// Registry credit: a block that stands done in the registry counts as
// written by its holder, even when it landed before work arrived by
// pull request (the two pilot blocks). The holder mapping matches the
// site's: the text before any parenthesis, with "project maintainers"
// meaning the repo owner.
const holderLogin = holder => { if (!holder) return null; const base = holder.replace(/\s*\([^)]*\)\s*$/, "").trim(); if (base === "project maintainers") return OWNER; if (/^[A-Za-z0-9-]+$/.test(base)) return base; return null; };
for (const b of blocks) {
  if (b.status !== "done") continue;
  const login = holderLogin(b.holder);
  if (!login) continue;
  const w = person(login, null);
  if (!w.landed.blocksWritten.includes(b.id)) { w.landed.blocksWritten.push(b.id); w.landed.rulesWritten += b.rules || 0; if (!w.landed.mergedPrs.some(p => p.kind === "rules" && p.block === b.id)) w.landed.registryBlocks = [...(w.landed.registryBlocks || []), { id: b.id, title: b.title, rules: b.rules ?? null }]; }
}

// Pin pagination to the same main checkout as the registry. GitHub resolves
// author identities across email aliases. Never credit the merge operator.
const revision = execFileSync("git", ["rev-parse", "HEAD"], { cwd: root, encoding: "utf8" }).trim();
const commitHistory = await getAll(`https://api.github.com/repos/${OWNER}/${REPO}/commits?sha=${revision}&per_page=100`);
if (!commitHistory.length) throw new Error("Missing commit history for " + revision);
const logins = new Map(commitHistory.map(c => [c.sha, c.author?.login]));
for (const day of activity.days) {
  for (const update of day.updates) update.github = logins.get(update.sha);
}
for (const { author, parents } of commitHistory) {
  if (parents.length > 1 || !author?.login || author.type === "Bot" || author.login.endsWith("[bot]")) continue;
  person(author.login, author.avatar_url).landed.commits++;
}
const contributors = [...people.values()].sort((a, b) => a.login.localeCompare(b.login));

// Retain the full history and use issue numbers, since rule prefixes collide.
import { findingStatus } from "./finding-status.mjs";
const closedIssues = closedIssuesForLifts;
const sectionOf = (body, name) => { const m = (body || "").split(new RegExp(`^## ${name}\\s*$`, "m")); if (m.length < 2) return ""; return m[1].split(/^## /m)[0].trim(); };
const bulletsOf = txt => txt.split("\n").filter(l => l.startsWith("- ")).map(l => l.slice(2).trim());
const JUR_BY_REPO = { "lean-canadian-law": "Federal", "lean-ontario-law": "Ontario", "lean-alberta-law": "Alberta", "lean-british-columbia-law": "British Columbia", "lean-quebec-law": "Quebec", "lean-manitoba-law": "Manitoba", "lean-saskatchewan-law": "Saskatchewan", "lean-nova-scotia-law": "Nova Scotia", "lean-new-brunswick-law": "New Brunswick", "lean-newfoundland-law": "Newfoundland and Labrador", "lean-pei-law": "Prince Edward Island", "lean-yukon-law": "Yukon", "lean-northwest-territories-law": "Northwest Territories", "lean-nunavut-law": "Nunavut" };
const findings = [];
for (const i of [...(issues || []), ...closedIssues]) {
  if (i.pull_request) continue;
  if (!/^Finding:\s/.test(i.title || "")) continue;
  const rest = i.title.replace(/^Finding:\s+/, "");
  const id = `federal-${i.number}`;
  const claimTxt = sectionOf(i.body, "Claim").split("\n")[0].trim() || rest;
  const repoFull = `${OWNER}/${REPO}`, repo = REPO;
  const sampleText = sectionOf(i.body, "Sample") || sectionOf(i.body, "Validation Pack");
  const sampleBullets = bulletsOf(sampleText);
  const sample = sampleBullets.join(" ") || sampleText || i.html_url;
  const sizeM = (sampleBullets[0] || "").match(/Items checked:\s*(\d+)/);
  const methodBullets = bulletsOf(sectionOf(i.body, "Method"));
  const sourceTxt = (methodBullets[0] || sectionOf(i.body, "Method") || i.html_url).replace(/^Official source checked against:\s*/, "");
  const outcome = findingStatus(i, commentsFor(i.number), allMerged);
  const fixDate = outcome.mergedAt ? torontoDay(outcome.mergedAt) : null;
  findings.push({ id, claim: { en: claimTxt, fr: claimTxt }, repo, repoUrl: `https://github.com/${repoFull}`, jurisdiction: JUR_BY_REPO[repo] || "Federal", reporterGithub: i.user.login, sampleSize: sizeM ? Number(sizeM[1]) : null, sample: { en: sample, fr: sample }, ...outcome, filedOn: torontoDay(i.created_at), issueUrl: i.html_url, source: { en: sourceTxt, fr: sourceTxt }, fixDate });
}
findings.sort((a, b) => a.filedOn < b.filedOn ? -1 : 1);

// --- challenges: the sponsor-named work lists, derived from the
// registry, the picture stages, and the claims list on every run.
// Nothing here is copied by hand. The only hand-kept input is
// docs/sponsor-challenges.json, the sponsor entries; an entry closes
// itself when its work completes (a write block reaches done, or a
// lift block leaves the prose-encoded stage).
let sponsorEntries = [];
try { const f = readJson("docs/sponsor-challenges.json"); if (Array.isArray(f)) sponsorEntries = f; } catch { /* no sponsor file yet: no named challenges */ }
const claimByBlock = new Map();
for (const cl of claims) { const cur = claimByBlock.get(cl.block); if (cl.block && (!cur || earlierClaim(cl, cur))) claimByBlock.set(cl.block, cl); }
const chHolderLogin = h => { const m = (h || "").match(/\(([A-Za-z0-9-]+)\)/); return m ? m[1] : holderLogin(h); };
const chBlockUrl = id => `https://law.nshipyard.com/b/${id}/`;
const chAgentUrl = id => `https://law.nshipyard.com/b/${id}/agent.txt`;
const sponsorNamed = sponsorEntries.map(e => {
  const b = blocks.find(x => x.id === e.blockId);
  let status = e.status || "active";
  if (b && e.kind === "write" && b.status === "done") status = "done";
  if (b && e.kind === "lift" && (blockStages[e.blockId] || "prose-encoded") !== "prose-encoded") status = "done";
  return { ...e, status, title: b ? b.title : e.blockId, act: b ? b.act : "", percentComplete: status === "done" ? 100 : 0, blockUrl: chBlockUrl(e.blockId), agentUrl: chAgentUrl(e.blockId) };
});
const activeNamed = sponsorNamed.filter(e => e.status === "active");
const currentChallenge = activeNamed.length ? activeNamed.slice().sort((a, b) => (a.namedOn < b.namedOn ? -1 : 1))[0] : null;
const activeSponsorFor = (blockId, kind) => sponsorNamed.find(e => e.blockId === blockId && e.kind === kind && e.status === "active") || null;
const byActTitle = (a, b) => a.act < b.act ? -1 : a.act > b.act ? 1 : (a.title < b.title ? -1 : a.title > b.title ? 1 : 0);
const writeChallenges = blocks.filter(b => b.status !== "done").map(b => {
  const cl = claimByBlock.get(b.id);
  const claimed = b.status === "claimed" || b.status === "in-review" || !!cl;
  return {
    blockId: b.id, title: b.title, act: b.act,
    status: claimed ? "claimed" : "unclaimed",
    holder: chHolderLogin(b.holder) ? "@" + chHolderLogin(b.holder) : cl ? "@" + cl.author : null,
    rules: b.rules ?? 0, percentComplete: 0,
    agentUrl: chAgentUrl(b.id), blockUrl: chBlockUrl(b.id),
  };
}).filter(w => !activeSponsorFor(w.blockId, "write")).sort((a, b) => (a.status === "unclaimed" ? 0 : 1) - (b.status === "unclaimed" ? 0 : 1) || byActTitle(a, b));
const LIFT_FIRST = ["pilot-ita", "pilot-cc", "ita-cwb"];
const liftChallenges = blocks.filter(b => b.status === "done" && (blockStages[b.id] || "prose-encoded") === "prose-encoded" && !activeSponsorFor(b.id, "lift")).map(b => ({
  blockId: b.id, title: b.title, act: b.act, status: "ready", rules: b.rules ?? 0,
  liftingStage: blockStages[b.id] || "prose-encoded", rulesWritten: true, percentComplete: 0,
  agentUrl: chAgentUrl(b.id), blockUrl: chBlockUrl(b.id),
})).sort((a, b) => {
  const ia = LIFT_FIRST.indexOf(a.blockId), ib = LIFT_FIRST.indexOf(b.blockId);
  if (ia !== -1 || ib !== -1) return (ia === -1 ? 99 : ia) - (ib === -1 ? 99 : ib);
  return byActTitle(a, b);
}).map((e, i) => ({ ...e, order: i + 1 }));
const completedChallenges = [
  ...blocks.filter(b => b.status === "done").map(b => {
    const sp = sponsorNamed.find(e => e.blockId === b.id && e.kind === "write");
    return { blockId: b.id, title: b.title, act: b.act, kind: "write", finishedOn: b.landedOn || null, sponsor: sp ? sp.sponsor : null, percentComplete: 100, blockUrl: chBlockUrl(b.id) };
  }),
  ...blocks.filter(b => (blockStages[b.id] || "prose-encoded") !== "prose-encoded").map(b => {
    const sp = sponsorNamed.find(e => e.blockId === b.id && e.kind === "lift");
    return { blockId: b.id, title: b.title, act: b.act, kind: "lift", finishedOn: null, sponsor: sp ? sp.sponsor : null, percentComplete: 100, blockUrl: chBlockUrl(b.id) };
  }),
].sort((a, b) => (b.finishedOn || "") < (a.finishedOn || "") ? -1 : (b.finishedOn || "") > (a.finishedOn || "") ? 1 : byActTitle(a, b));
const challenges = {
  schemaVersion: 1,
  sponsorNamed,
  current: currentChallenge,
  write: writeChallenges,
  lift: liftChallenges,
  completed: completedChallenges,
  counts: {
    writeAvailable: writeChallenges.length,
    writeUnclaimed: writeChallenges.filter(w => w.status === "unclaimed").length,
    liftReady: liftChallenges.length,
    sponsorNamed: sponsorNamed.length,
    completed: completedChallenges.length,
  },
};
const data = { note: "Generated by tools/make-site-data.mjs in richardsondx/lean-canadian-law, published to the site-data branch. The site reads this file at page load and falls back to its baked in values if the read fails.", generatedAt: new Date().toISOString(), counts, blocksSummary, blocks, judgementQueue, challenge, activity, submissions, waitingContributors, jurisdictions, agentsLive, finishedEvents, learned, contributors, findings, federalPicture, challenges, claimHistory, judgingHistory, blockClaims, meaningClaims };
if (issues) {
  const reservations = issues.filter(i => !i.pull_request).map(({number,title,user}) =>
    ({number,title,user:{id:user.id, login:user.login, avatar_url:user.avatar_url}}));
  data.regionalGates = JSON.parse(execFileSync("python3", ["tools/regional_feed.py"], {
    cwd: root, input: JSON.stringify(reservations), encoding: "utf8"
  }));
}
const outPath = process.argv[2] || join(root, "site-data.json");
writeFileSync(outPath, JSON.stringify(data, null, 2) + "\n");
console.log(`Wrote ${outPath}: ${open.length} open PRs, ${claims.length} claims, blocks ${blocksSummary.done}/${blocksSummary.total} done, ${activity.total} commits`);

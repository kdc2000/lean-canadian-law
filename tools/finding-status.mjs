// Report recorded outcomes, never infer a verdict from issue closure or PR title.
export function findingStatus(issue, comments, merged) {
  const pack = comments.find(c => /^#+\s*validation pack/im.test(c.body || ""));
  let status = pack ? "in-review" : "awaiting-validation";
  let evidence = pack, reason = pack ? "pack" : "missing-pack";
  for (const c of comments) {
    const s = (c.body || "").trim().replace(/[*#_`]/g, "").trim();
    if (/^(validation pack|linked draft)/i.test(s)) continue;
    const head = s.slice(0,230);
    if (issue.state === "closed" && /^(?:closing as already known|correction to the independent determination\s+already known|closing \d+ per the third-family gate 3 adjudication \(out of scope)/i.test(head)) {
      status = /out of scope/i.test(head) ? "out-of-scope" : "already-known";
      reason = "recorded"; evidence = c; continue;
    }
    const hold = /withdraw(n| the)|no verdict|unable to|block(ed|er)|no determination|— stopped|non-verdict|adjudication (of|blocked)|flagged for third-family/i;
    if (/^(correction|request: fresh|gate 3|independent determination)/i.test(s) && hold.test(head)) {
      status = "in-review"; reason = /withdraw/i.test(head) ? "withdrawn" : /adjudication/i.test(head) ? "adjudication" : "blocked";
      evidence = c; continue;
    }
    if (!/kimi|muse spark|gemini|claude|anthropic|openai|codex|gpt-|grok|model family/i.test(s)) continue;
    const m = s.match(/^[ \t]*(?:- *)?(?:(?:independent gate 3 |gate 3 )?(?:independent )?(?:determination|verdict)(?: *[:—-] *|\s+))?(confirmed|already known|not reproduced)\b/im);
    if (!m || !/^(?:gate 3|independent|determination|confirmed|already known|not reproduced|I'm Steward)/i.test(s)) continue;
    if (issue.state === "open" && /not reproduced/i.test(m[1]) && /third.family|protocol escalation/i.test(s)) {
      status = "in-review"; reason = "adjudication"; evidence = c; continue;
    }
    status = m[1].toLowerCase().replace(" ","-"); evidence = c; reason = "recorded";
  }
  const closeout = new Set();
  for (const c of comments) {
    const text = (c.body || "").replace(/[\[\]*#`]/g, m => m === "#" ? m : "").trim();
    if (!/^(?:#+\s*)?(?:gate 4|closing as (?:fixed|resolved)|resolved by merged|correction to the closeout)/i.test(text)) continue;
    const ref = text.match(/(?:PR |merged in )#(\d+)/i);
    if (ref && /merged|landed|fixed|implemented/i.test(text)) closeout.add(Number(ref[1]));
  }
  const fix = issue.state === "closed" && merged.find(pr => pr.merged_at &&
    (closeout.has(pr.number) || new RegExp('(?:^|\\s)(?:fix(?:es|ed)?|clos(?:e|es|ed)|resolv(?:e|es|ed))\\s+(?:#|https://github.com/richardsondx/lean-canadian-law/issues/)'+issue.number+'(?![0-9])','i').test(pr.body || "")));
  if (fix) {status="fixed";reason="merged";}
  return {status, reason, evidenceUrl:evidence?.html_url ?? null,
    determinationBy:reason==="recorded" ? evidence.user.login : null,
    fixUrl:fix?.html_url ?? null, fixedBy:fix?.user?.login ?? null, mergedAt:fix?.merged_at ?? null};
}

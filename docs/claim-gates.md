# Claim handling

The central queue is richardsondx/lean-canadian-law. A recognized issue reserves one ID and one layer. Provincial and Toronto checkouts route new local claim issues back to the central queue. They never impersonate the author or create a duplicate. Existing province-wide claims, findings and unrelated discussions retain their existing workflow.

| Title | Gate |
|---|---|
| `Text: id` | Regional source review, subject to building prerequisites |
| `Claim: id` | Indexed, verified source and completed dependencies |
| `Review: id` | Independent Rules review of a building draft, including held or inherited drafts |
| `Lift: id` | Rules accepted |
| `Meaning: id` | Logic accepted, with continuation for partially proved federal blocks |

The site-data workflow checks main on new claims, reopenings and title changes. It runs before publishing site data. The current issue is the only possible write target. Older issues are never swept. A matching open draft PR or a registry reservation for that same issue protects the work. A duplicate claim cannot displace a holder. A declined issue is closed with a comment and must be reopened or filed again when eligible. The federal two-slot check runs on the incoming issue instead of closing a backlog. Body edits and routine data refreshes have no claim side effects.

Federal evidence comes from docs/rules-blocks.json, tools/federal-picture.json and semantic/coverage.json. A reviewed regional merge must record the accepted commit SHA or review digest in docs/regional-reviews.json under its registered ID and layer. Reviewers must verify the cited evidence and independence before merging that change. Keep these files under trusted main branch review. The gate validates the sequence and hash format. A hash alone is not independent validation of the law. Closing an issue never certifies completion. No demo scores, local aliases or local database content are published.

The site generator scripts/claim_catalog.py builds the central dependency map and routing lists from the same task definitions as the local preview. Missing provincial or municipal dependencies keep new claims locked. A change in the central review ledger takes effect on the next issue event without editing the dependency map.

Run the policy tests with `python3 -m unittest discover -s tests -p 'test_claim*.py'`. They mock GitHub. Running the event script without --apply performs read-only checks. Do not run --apply against public data during preview.

## Automatic regional acceptance

A merged regional PR triggers the central approval worker when the regional repository has a scoped REGIONAL_SIGNAL_TOKEN with permission to dispatch the central workflow. Without it the central worker still polls every 15 minutes. Keep the token confined to trusted repositories. The notification carries no approval data. The central worker reads the evidence from GitHub, never checks out PR code and needs no write access to regional repositories. Private sources require a central REGIONAL_READ_TOKEN with read access to their PRs. The central Actions token must be allowed to update docs/regional-reviews.json on main. A protected branch refusing that write leaves approvals pending.

A contributor includes a single line in the PR body, replacing the example number with their own matching central claim.

    Regional claim: https://github.com/richardsondx/lean-canadian-law/issues/123

One PR covers one registered block and layer. Standard files are contributions/<id>/text.md and contributions/<id>/<layer>.lean. Independent building review reports use .md for all layers. The two pilots keep their existing OnLaw/ESA20 and TorontoLaw/Ch813F files with Rules.lean, Logic.lean or Meaning.lean appended.

The worker checks the default branch merge, registered repository, changed artifact, claim owner, prerequisites and approval of the final head by an independent owner, member or collaborator before merge. Unresolved change requests block acceptance. An approved merge adds the merge SHA once. The next claim check reads the updated ledger. Existing grants and unrelated claims remain intact. A conflicting ledger update aborts the write and the next run rechecks from main.

The ledger is for central eligibility only. A GitHub approval does not populate the loopback workshop database, create a second score or replace Lean checks. Keep mandatory tests and review policies in the regional repositories. Register new repositories in docs/regional-sources.json after their source and review processes are ready.

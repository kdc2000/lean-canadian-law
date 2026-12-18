# Initial blind second-reading verdict

- Reviewer role: separate blind second reader.
- Model family/version: OpenAI Codex (GPT-6 Luna); the requested GPT-6.2 Sol was unavailable, so this was run in an isolated fresh runner context.
- Review date: 2026-12-17.
- Source version: Criminal Code (C-46), `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, EN/FR point-in-time 2026-07-18, current-to 2026-07-21.
- Inputs: draft rules JSON, full statutory text packet, and `docs/rule-shape.md` only.

## Initial verdict

The reader found 24 rule records covering the operative provisions in ss. 829–838. Initial corrections were sustained for the rule-shape field name (`section` to `sectionLabel`, 24 records), three definition actors (`the Act`), the s. 831 exception edge target and `targetEncoded` value, and removal of the s. 838 exception edge. The reader also called out bilingual wording questions in ss. 829(2), 830(2) and 830(3); the draft was revised to preserve both texts and reserve disputed applications.

The reader could not judge the required closure/gap documentation because it was outside the blind packet. That documentation is in `pre-draft.md` and is summarized in the PR body.

## Correction tally

- Sustained and applied: `sectionLabel` 24 records; definition actor 3 records; s. 831 `overrides[0].target` 1 record; s. 831 `overrides[0].targetEncoded` 1 record; s. 838 `overrides` 1 record.
- Bilingual qualifications applied: s. 829(2) `statement` and `conditions`; s. 830(2) `conditions`; s. 830(3) `conditions`.
- Not sustained: 0 additional substantive findings.
- Unresolved legal interpretation questions: ss. 830(2) and 830(3), recorded as reserved cases in both statement and conditions.

## Re-judgment after first corrections

The reader re-judged the corrected slice (24 rules, 288 rule-field occurrences): 286 applied, 2 sustained, 0 not sustained. The two remaining findings were the appellant-only wording in s. 830(2) `conditions[2]` and the English-only s. 830(3) fallback trigger in `conditions[1]`.

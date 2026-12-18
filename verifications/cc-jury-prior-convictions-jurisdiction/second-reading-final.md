# Blind second reading — final

**Reviewer of record:** independent second-reading agent, OpenAI Codex GPT-6
(same model family as drafter), 2026-12-18. **Source:** Justice Canada
`laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, Criminal
Code C-46 EN/FR, `lims:pit-date` 2026-07-18, `lims:current-date` 2026-07-21.
The source hashes are EN
`acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518` and
FR `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.

The second reader was a fresh isolated subagent and saw only the draft rule
data, complete scoped source text (including s. 2 closure definitions), and
`docs/rule-shape.md`. The reviewer did not see issue/registry records,
pre-draft analysis, or other verdicts. A separate correction reread checked
all final rules; the final four-field pass rechecked the last override and
definition-link changes.

## Final field matrix

Field order: kind / actor / statement / conditions / overrides / quote /
defLinks. `ok` and `contestable` are the final judgments. Amounts and formula
are not applicable to all 25 rules (no amounts or formulas are encoded).

| Rule ID | Kind | Actor | Statement | Conditions | Overrides | Quote | defLinks |
|---|---|---|---|---|---|---|---|
| CC-2-OFFENDER | ok | ok | ok | ok | ok | ok | ok |
| CC-2-JUSTICE | ok | ok | ok | ok | ok | ok | ok |
| CC-664 | ok | ok | ok | ok | ok | ok | ok |
| CC-666 | ok | ok | ok | ok | ok | ok | ok |
| CC-667-1-a | contestable | contestable | ok | contestable | ok | contestable | ok |
| CC-667-1-b | contestable | contestable | contestable | ok | ok | contestable | ok |
| CC-667-1-c | contestable | contestable | ok | ok | ok | ok | ok |
| CC-667-1-d | ok | contestable | ok | ok | ok | ok | ok |
| CC-667-2 | contestable | contestable | contestable | ok | ok | contestable | ok |
| CC-667-2.1 | contestable | contestable | ok | ok | ok | contestable | ok |
| CC-667-3 | ok | ok | ok | ok | ok | ok | ok |
| CC-667-4 | ok | contestable | ok | ok | ok | ok | ok |
| CC-667-5-FINGERPRINT-EXAMINER | ok | ok | ok | ok | ok | ok | ok |
| CC-669.1-1 | ok | ok | ok | ok | ok | ok | ok |
| CC-669.1-2 | ok | contestable | ok | contestable | ok | contestable | ok |
| CC-669.2-1 | ok | ok | contestable | ok | ok | contestable | ok |
| CC-669.2-2 | ok | ok | ok | ok | ok | ok | ok |
| CC-669.2-3 | ok | ok | ok | contestable | ok | ok | ok |
| CC-669.2-4 | ok | ok | ok | ok | ok | ok | ok |
| CC-669.2-5 | contestable | contestable | ok | contestable | ok | contestable | ok |
| CC-669.3 | ok | ok | ok | ok | ok | contestable | ok |
| CC-670-a-JURY-IRREGULARITY | ok | ok | ok | ok | ok | contestable | ok |
| CC-670-b-UNRETURNED-JUROR | ok | ok | ok | ok | ok | contestable | ok |
| CC-671 | ok | contestable | ok | ok | ok | ok | ok |
| CC-672 | ok | contestable | ok | ok | contestable | ok | ok |

Totals, counted from the table: **140 ok, 35 contestable, 0 wrong, 0
missing** across 175 applicable fields. The final matrix contains no
unresolved substantive defects. Contestable judgments are modeling or
phrasing decisions; their statutory content is retained in statements,
conditions, quotes, override edges, and explicit bilingual reserves.

## Correction and disposition record

The first blind pass covered 23 rules and 161 fields: 61 ok, 68 contestable,
20 missing, and 12 wrong. The 32 initial wrong/missing findings were all
applied by the final draft; none was sustained and none was rejected.

Initial corrections by field: kind 0; actor 1; statement 9; conditions 19;
overrides 2; quote 1; defLinks 0. Subsequent independent reread and
deterministic accounting work corrected six additional defLinks fields and
two additional override fields. Total final changes to field records: 40
(kind 0; actor 1; statement 9; conditions 19; overrides 4; quote 1;
defLinks 6). Final disposition: **40 applied, 0 sustained, 0 not sustained**.

The accounting scan's lone remaining D1 substring flag is adjudicated in
`pre-draft-packet.md`: the word “justice” is part of the external title
“Youth Criminal Justice Act,” not use of the Code's defined term “justice.”
No spurious definition link was added.

## Retained contestable groups and scope limits

- Sections 667(1)(a)–(c), (2) and (2.1) establish evidentiary effects and
  inferences, encoded using the available `definition` convention; “the
  court” is an inferred recipient. The statements retain the certificate,
  signer, identity and contrary-evidence limits.
- Section 667(1)(d), s. 669.1(2), and s. 671 use inferred actors or concise
  actor descriptions. Their operative scope is in the statements and
  conditions.
- Sections 669.2(1), (3) and (5) retain subsection shorthand and prose
  conditions; the subject-to relationship in (3) and section-wide
  qualification in (1) are explicit edges.
- Section 669.2(5) English requires consent of “the prosecutor and the
  accused”; French says “unless the parties consent.” The draft states both
  formulations and reserves outcomes that depend on their reach.
- Section 669.3 French expressly says with or without a jury; the English
  text does not include that phrase. The difference and affected outcomes
  are reserved.
- Section 672 preserves pre-April 1, 1955 powers, authorities, practices
  and forms, subject to the express-alteration/inconsistency exception.
  The saving edge names the outside-slice target descriptively.

Not checked: case-law rules, case-specific facts and discretionary
application, individual appointments/designations, later consolidations,
and outcomes turning on reserved EN/FR wording.

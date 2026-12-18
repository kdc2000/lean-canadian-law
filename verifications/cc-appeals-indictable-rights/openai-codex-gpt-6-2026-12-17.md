# cc-appeals-indictable-rights — independent second reading

- **Reviewer of record:** independent second-reading agent, OpenAI Codex GPT-6; 2026-12-17. No human sign-off or credentials.
- **Layer:** second-reading. The registry entry on `main` does not identify the drafter's model family, so the registry rule requires this layer. This run does not claim cross-family credit.
- **Statement hash:** `stmt-e0f39e28` (claim issue #1218).
- **Source:** Justice Canada Criminal Code XML, commit `855cdfc65207a6906c414e09a77d7f93267c5356`; EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`; point-in-time 2026-07-18, current-to 2026-07-21.

## Scope and checks

Reviewed all 32 rules and all eight fields against the EN and FR texts, the error-pattern library, and rule-shape contract. Two isolated blind batches covered 16 rules each. This is a text-version review; no event-specific historical facts were supplied, and commencement, savings, transition, and event-specific applicability boundaries were not independently tested.

The earlier cross-run materials had already been opened by the coordinating agent before the blind batches were assigned. The two batch readers did not see them. Treat the substantive verdicts below as fresh batch readings, with that limitation disclosed.

- `check_golden.py --committed-only`: passed.
- `check_counts.py`: passed.
- `check_design_rules.py`: zero errors; warnings were outside this block.
- `accounting.py`: 32 rules, zero unaccounted items.
- `comparators.py`: zero formula rules, zero unaccounted items.
- Slice checker: 32 rules, 6 definitions, 5 override edges, 51 definition links; quote, edge-word, and section checks passed.
- Targeted `lake env lean CaLaw/Rules/CcAppealsIndictableRights.lean`: passed. The handoff reports the one full `lake build CaLaw` passed.

## Findings

- `CC-673-1C.defLinks` missing: “registrar means the registrar or clerk of the court of appeal” uses the locally defined court-of-appeal term (`CC-673-1A`).
- `CC-675-1A-I.defLinks` missing: the s. 675(1) chapeau uses “trial court” and “proceedings by indictment”; link to `CC-673-1E` and `CC-673-1B`.
- `CC-675-1A-III.defLinks` missing: same s. 675(1) chapeau terms; add links to `CC-673-1E` and `CC-673-1B`.
- `CC-675-1B.defLinks` missing: the sentence appeal is in the s. 675(1) chapeau's “proceedings by indictment”; link to `CC-673-1B`.
- `CC-675-4.overrides` missing: “otherwise than under paragraph (1)(b)” excludes the sentence-appeal route. Add an exception edge to encoded rule `CC-675-1B`.
- `CC-677.defLinks` missing: “a judge of the court of appeal” uses the locally defined term `CC-673-1A`.
- `CC-678-1A.actor` contestable: the source says “service … may be effected substitutionally” but does not name a person as permission-holder.
- `CC-678-1A.statement` and `.conditions` contestable: English requires service “in the manner and within the period directed by a judge”; French says “conformément à une ordonnance d’un juge de la cour d’appel” without expressly naming a period. The shared text clearly requires judicially ordered substituted service after reasonable efforts; the texts alone do not settle whether the order necessarily includes a period.

No amount or formula fields apply. Other reviewed operative limits, conditions, kinds, actors, and edge directions were supported by the paired statutory text. The potential `CC-673-1A.defLinks` concern raised during the first sample read was not adopted: its own s. 673(1)(a) text uses “by indictment”, which is defined by s. 673(1)(b).

Against prior runs: this run agrees that the earlier s. 675 conditions and the focused accounting follow-ups were resolved. It disagrees with the post-fix `CC-678-1A` actor check, which treated the actor correction as resolved; the current actor still identifies a person absent from the passive EN/FR text. This run also identifies a period-language asymmetry not recorded in the prior check. The bilingual text was checked here; case law, later versions, and proceedings outside the closure remain unchecked.

## Gaps and not checked

The definition closure relies on provisions outside ss. 673–678.1, including CDSA s. 16 and Cannabis Act s. 94, and leaves other terms and case-law standards unresolved. Case law, guidance divergence, provisions outside the closure, versions after the pinned date, and independent commencement/savings/transition review were not checked. The French version was checked for all 32 provisions.

There is no CBCA or provincial Securities Act intersection in this Criminal Code appeal-rights slice.

## Artifacts

- Raw verdicts: [openai-codex-gpt-6-2026-12-17.json](openai-codex-gpt-6-2026-12-17.json)
- Registry entry: added to the block's `verifications` array.

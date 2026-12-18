# Verification run: Sentencing hearing and endorsements

- **Block:** `cc-sentencing-procedure-hearing` (claim #1300)
- **Statement hash:** `stmt-ecbed150`
- **Role / model:** Independent lawyer agent, OpenAI Codex GPT-6 (`gpt-6-luna` runner)
- **Layer:** `second-reading`. The entry on `upstream/main` does not record the drafter's model family, so the assignment requires this layer.
- **Date:** 2026-12-18
- **Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; C-46 EN `eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, and FR `fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`; point-in-time 2026-07-18, current-to 2026-07-21.
- **Scope:** All 36 rules, all eight fields (288 judgments), bilingual text, all six pre-draft golden cases. I read the full operative sections in ss. 723–726.3, their rule records, the shape contract, the error-pattern library, and the stated definition/override closure.

## Findings

| Field | OK | Wrong | Missing | Contestable |
|---|---:|---:|---:|---:|
| kind | 36 | 0 | 0 | 0 |
| actor | 36 | 0 | 0 | 0 |
| statement | 36 | 0 | 0 | 0 |
| conditions | 34 | 0 | 0 | 2 |
| amounts | 36 | 0 | 0 | 0 |
| formula | 36 | 0 | 0 | 0 |
| overrides | 36 | 0 | 0 | 0 |
| defLinks | 36 | 0 | 0 | 0 |
| **Total** | **286** | **0** | **0** | **2** |

The two contestable conditions are:

- **CC-723-5-COMPEL:** English “the person is reasonably available to appear” and French “la personne est normalement disponible pour comparaître” may set different availability thresholds. That changes when the court may compel testimony. The encoded condition flags the wording difference, but the shared legal meaning remains unresolved.
- **CC-725-1B.1:** English “each charge has been described in open court” and “the offender has agreed with the facts asserted in the description” differ from French “la procédure s'est déroulée dans le cadre d'une audience publique” and “le délinquant reconnaît la véracité des faits en cause.” The distinction may change whether the charge qualifies under the subsection. The rules preserve both formulations, but their common meaning remains unresolved.

A fresh isolated subagent on the available runner independently confirmed these differences. The requested `gpt-6.2-sol` model was unavailable, so this same-family review does not settle either issue as a Layer 6, different-family adjudication. Both require a different-family look or a published contestable point.

All other fields align with the bilingual text, including the separate duties and powers in ss. 723–725, the appeal exception to the s. 725(2) bar, and the endorsement and rebuttable-proof effects. The temporal conditions for ss. 726.11, 726.21, 726.22 and 726.3 were checked against the commencement evidence summarized in the pre-draft golden packet. The two s. 726.11 / 726.21 adjudication questions raised in the handoff did not reveal an additional definite defect; the rules correctly identify the endorsed fact and distinguish applicable commencement dates from the provision's operative wording.

## Applicability and limits

The checked interval is as of 2026-12-18: s. 726.3 from 2023-10-26; s. 726.11 from 2026-07-17, with its s. 3.01 interpretive addition from 2026-07-18; and ss. 726.21 and 726.22 from 2026-07-18, including the stated ongoing-matter transition for s. 726.21. The source packet includes no direct July 17 C-46 snapshot. It records the commencement and transition boundaries and tests the boundary outcomes in the golden cases.

The mandatory not-checked menu:

- **French version:** checked in the pinned XML.
- **Case law:** not checked.
- **Guidance divergence:** not checked.
- **Provisions outside the closure:** not exhaustively checked; the registry dependencies and commencement evidence were consulted, but external provisions and a direct July 17 snapshot were not fully reviewed.
- **Versions after the pinned date:** not checked.

The EN accounting tool reports seven trigger flags: the s. 725(1)(b.1) `subject to` qualification and the shared “in the absence of evidence to the contrary” proof clauses in ss. 726.11, 726.21 and 726.22. The registry notes account for these as shared conditions and proof effects rather than missing override edges. The French run's English-anchor quote lookup flags are likewise already documented; using French operative anchors produced no unaccounted items. Comparator accounting applies to zero typed formula rules.

## Prior run comparison

The 2026-12-16 final same-family run reported 288 OK fields and no non-OK fields. This run agrees except that the two conditions above are contestable. I also read the French versions independently. The prior run deferred Layer 4; this run remains `second-reading` because `main` does not record a drafter family, and so it does not itself supply a cross-family judge.

## Mechanical checks

- Block checker: 36 rules; 1 edge (1 resolved); 34 definition links; 94 prose conditions; 1 combination; 9 golden-kind assertions; quotes, edge words and sections pass.
- `python3 tools/check_golden.py --committed-only`: PASS.
- `python3 tools/check_counts.py`: PASS.
- `python3 tools/accounting.py` EN: 36 rules, 7 documented flags; FR quote-lookup flags documented, adjusted French-anchor run reported clean in the registry.
- `python3 tools/comparators.py`: 0 formula rules, 0 unaccounted items (not applicable).
- `lake env lean CaLaw/Rules/SentencingHearings.lean`: PASS.
- `lake build CaLaw`: PASS (239 jobs); only existing deprecation/linter warnings were emitted.
- Forbidden placeholder scan in `CaLaw/` and `Rules/`: no `sorry` or `native_decide` matches.

**Raw verdicts:** [openai-codex-gpt-6-2026-12-18.json](openai-codex-gpt-6-2026-12-18.json).

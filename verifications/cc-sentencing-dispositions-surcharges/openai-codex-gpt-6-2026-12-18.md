# cc-sentencing-dispositions-surcharges: cross-family review, 18 Dec 2026

## Run record

- **Agent role:** Independent cross-family lawyer agent (Layer 4)
- **Model family and version:** OpenAI Codex, GPT-6
- **Date:** 2026-12-18
- **Layer:** cross-family-judge
- **Drafter family:** Anthropic Claude, recorded in this block's entry on `upstream/main`; this judge is from a different family.
- **Statement hash:** `stmt-7f28dbe9`, as recorded in this checkout's `docs/rules-blocks.json`.
- **Source version:** Criminal Code (C-46), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; English `eng/acts/C-46.xml` (SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French `fra/lois/C-46.xml` (SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`); both `lims:pit-date=2026-07-18`, `lims:current-date=2026-07-21`.
- **Applicable period:** The provisions are reviewed against the pinned consolidation. Historic conduct remains subject to the statutes' commencement boundaries: s. 737(8) governs ss. 737(2.1)-(2.4), and 2015, c. 13, s. 44 limits s. 737.1 to conduct on or after the commencement of ss. 29 and 30. The s. 737.1 XML records an in-force start date of 2015-07-23. No case-specific conduct dates were supplied, so this review does not decide a particular sentence.
- **Scope:** All 33 rules and all eight fields per rule (264 field verdicts), English and French, ss. 735 to 737.1, plus commencement/transition material applicable to the block.
- **Packet:** `results/cc-sentencing-dispositions-surcharges-rules.json`; official bilingual XML sections; s. 737.1 transitional text in the instrument's `RelatedOrNotInForce` material; definitions, override neighbourhood, golden cases and `docs/error-patterns.md`.

## Findings

- **Conditions: 6 wrong.** `CC-737.1-1`, `CC-737.1-2`, `CC-737.1-3`, `CC-737.1-4-a`, `CC-737.1-4-b`, and `CC-737.1-5` each omit the conduct-on-or-after-commencement limit enacted by 2015, c. 13, s. 44. The English says s. 737.1 applies “only in respect of conduct engaged in on or after the day” ss. 29 and 30 come into force; the French says « seulement à l’égard des actes commis à l’entrée en vigueur ... ou postérieurement ». This excludes pre-commencement conduct. Section 737(8) does not supply the boundary because it applies only to ss. 737(2.1)-(2.4).
- **Statement: 2 contestable.** `CC-737-5` and `CC-737-5-DIRECT` encode English “victims of offences” alongside French « victimes d’actes criminels ». The French phrase can use the Code's technical indictable-offence term, but it can also mean victims of crime generally; the subsection does not resolve the shared scope. The question is escalated, not silently decided.
- **Accounting flag: one adjudicated, not a defect.** `tools/accounting.py` flags “deemed” in shared s. 737(7) text. `CC-737-7-b` carries the exact deeming words and target for paragraph (b); the scanner does not attribute the occurrence to the branch rule. The flag is covered.
- **Gap call:** `CC-737-4` depends on the applicable province's payment-time order, if any, and the case-specific meaning of “reasonable time”; these are outside the packet.

## Mechanical layers

- Slice checker: passed; 33 rules, 34 edges (17 encoded, 17 unencoded), 2 definition links, 1 typed formula; quote, edge-word, section, defLink, amount, formula and golden-value checks pass.
- Golden corpus: passed; committed-only expectations reproduced, 0 faults moved to the table class.
- Counts: passed.
- Accounting: 33 rules, 1 T1 flag adjudicated above as already covered.
- Comparator accounting: 1 formula rule, 0 unaccounted English/French items.
- Boundary: existing recorded suite has 2 theorems; independent generation to `/tmp` also produced 2.
- Properties: registry records full-range proof for the surcharge formula, non-negativity on nonnegative fines and monotonicity.
- `lake env lean CaLaw/Rules/SentencingSurcharges.lean`: passed.
- `lake build CaLaw`: passed, 239 jobs.
- Search for `sorry` and `native_decide` in `CaLaw/` and `Rules/`: no matches.

## Against prior runs

- The 2026-12-16 same-family second reading and adversarial run did not record the s. 737.1 commencement condition. This review finds it missing on all six s. 737.1 rules. The later transition material was independently inspected from the pinned source packet.
- The s. 737(5) bilingual scope question remains escalated as in the prior records; no disposition disagreement.
- Earlier runs also covered French text; this run independently reviewed it as well. Earlier not-checked items carried forward here are case law, guidance divergence, provisions outside the closure and versions after the pinned date.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure, except the s. 737.1 transition examined for applicability
- Versions after the pinned date

French version was checked and is not marked as unreviewed.

## Bottom line

The rule text and formula checks are otherwise supported by the pinned English and French provisions. The transition gap materially overstates s. 737.1's reach to conduct before its commencement and should be corrected in a separate rules-fix review. The s. 737(5) bilingual beneficiary scope remains contestable pending adjudication.

Priority-sector intersection: none identified; this is a Criminal Code sentencing block, not a corporate tax, securities, GST/HST or insolvency block.

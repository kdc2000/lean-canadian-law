# Second reading: cc-appeals-miscarriages

- **Reviewer of record:** Independent lawyer agent, OpenAI Codex GPT-6
- **Date:** 2026-12-18
- **Layer:** second-reading. `main` records the drafter family as OpenAI Codex GPT-6; this run is the same family.
- **Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46 English and French point-in-time 2026-07-18.
- **Scope:** all 17 rules, all 8 judgment fields (kind, actor, statement, conditions, amounts, formula, overrides and defLinks); bilingual reading.
- **Statement hash:** `stmt-e0f39e28`, verified in the block registry (claim #1392). The child brief publishes `stmt-61dbe6ed`; I used the claim hash recorded in the registry, as required.

## Findings

No wrong, missing or contestable fields. All 136 fields are recorded `ok`. I accounted for the operative triggers, qualifications, the two override edges, the decision factors, the reporting deadline, and the non-exhaustive examples in s. 696.6(b). Formula and amount fields are empty because these provisions contain no calculation or monetary quantum.

Three gap calls identify scope outside the six-section closure: the incorporated Criminal Code s. 2 court definition, the Inquiries Act powers referenced in s. 696.2, and case-law questions about exhaustion of review or appeal rights. These do not change the text-only verdicts. The EN/FR versions were both read. The question whether a listed s. 696.6(b) stage may be omitted remains reserved in the encoded statement; both texts present an illustrative list, with “which may include” in English and “notamment” in French. The C-46 file identifies a future Commission commencement day and transition routes for old applications, but the separate commencement instrument is outside this packet, so no route conclusion is made across that boundary.

The only accounting flag is the already documented T1 false positive for “subject to” in s. 696.3(4), whose direct no-appeal clause is not an override. There are no unexplained accounting items.

No CBCA or provincial Securities Act intersection was identified.

## Mechanical checks

- Block checker: 17 rules; 2 edges (0 resolved, 2 marked unencoded); 3 definition links; 21 prose conditions; 2 combinations; 9 golden theorems; quote, override-words and section checks pass.
- `check_golden.py --committed-only`: pass.
- `check_counts.py`: pass.
- Accounting: 1 previously adjudicated false positive; 0 unresolved items.
- Comparators and boundary suite: not applicable; no typed formulas.
- `lake env lean CaLaw/Rules/MiscarriagesOfJustice.lean`: pass. Full `lake build CaLaw`: pass (244 jobs). `rg` found no `sorry` or `native_decide` under CaLaw or Rules.

## Comparison with the prior reading

No disagreement on the overlapping fields. The previous report also withheld the actual future Commission application commencement; this record reaches the same limitation and states the transition gap explicitly. The prior run reported 119 fields because its table treated quote as a judged field and did not include amounts/formula; this run follows the current eight-field procedure and separately records the mechanical quote check. Its three condition/statement corrections were already landed in the current rules and are upheld here.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned date

The French version was checked. No case-law content or outside-closure source interpretation was used as authority.

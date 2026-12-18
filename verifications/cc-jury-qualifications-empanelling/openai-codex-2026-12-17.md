# Verification: Jury qualifications and empanelling

- **Block:** `cc-jury-qualifications-empanelling`
- **Claim:** #1545
- **Statement hash:** `stmt-fac3c78f` (inherited parent hash under Steward's #1510 decision)
- **Layer:** second-reading. The block entry on `upstream/main` does not record the drafter’s model family, so the registry rule requires this layer.
- **Reviewer of record:** independent lawyer-agent second reading, OpenAI Codex GPT-6 Luna
- **Date:** 2026-12-17
- **Source:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46, point-in-time 2026-07-18; XML current-date 2026-07-21. EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Scope:** 32/32 rules; all eight fields for each (256 fields).
- **Applicability:** the XML root says `in-force=yes`, pit-date 2026-07-18, current-date 2026-07-21. Live-section in-force start dates are recorded in the packet (including s. 2: 2018-12-18; ss. 626–630, 632 and 635(2): 2003-01-01; s. 631: 2011-10-24; s. 631.1: 2023-01-14; s. 633 and s. 635(1): 2019-09-19). Repeal markers are s. 628 (R.S., 1985, c. 27 (1st Supp.), s. 129) and s. 634 (2019, c. 25, s. 269). The review is limited to the pinned snapshot; case-specific savings/transition questions were not supplied or determined.

## Findings

Four statement fields are wrong:

- `CC-2-AG`: the encoded s. 2.3(1) branch collapses the statutory alternatives. The text says “the Attorney General of Canada **or** the Attorney General or Solicitor General of the province” and includes “the lawful deputy of any of them.”
- `CC-631-2`: the text says the clerk “shall cause them to be placed” and “to be thoroughly shaken”; the statement imposes personal placement and shaking.
- `CC-631-5`: the text limits 13 or 14 jurors to cases “if the judge makes an order under subsection (2.2)”; that gate is absent from the encoded endpoint.
- `CC-631-6-a`: the text prohibits information being “published in any document or broadcast or transmitted in any way”; French likewise says “publier ou de diffuser de quelque façon que ce soit.” The statement says only “prohibit publication.”

A fresh isolated second reader, given only the rules data, packet, and `docs/rule-shape.md`, disagreed with several calls: it treated CC-2-AG’s statement as contestable rather than wrong, and considered the statements for CC-631-2, CC-631-5, and CC-631-6-a supported. It also found CC-626-1’s compressed provincial qualification/summons wording contestable, while accepting the primary run’s contestable calls for CC-631.1, CC-635-1, and CC-635-2. The quoted bases and full disagreement list are in the raw record. These disagreements are left visible for adjudication; the primary verdicts are not silently changed.

Four fields are contestable: `CC-631.1.actor` (the user of automated means is inferred); `CC-635-1.actor` (the passive “shall be called on” does not identify the caller, while the actor says “the court”); `CC-635-1.statement` (English says prosecutor and accused are called “alternately” without expressly naming the first in that alternation); and `CC-635-2.defLinks` (whether s. 2’s person definition is needed for “all of the accused”). French lists prosecutor then accused in s. 635(1). The competing readings and what turns on them are recorded in the raw verdict.

No formulas are present. The bilingual review covered every record. Named gaps include provincial qualification/summons law, the Canada Elections Act and Director of Public Prosecutions Act references, unmodeled procedural standards, case law, and versions after the pin.

## Mechanical layers

- Golden check: PASS, committed-only, 0 faults.
- Counts check: PASS.
- Accounting: PASS, 32 rules and 0 unaccounted items.
- Comparators and boundary: not applicable; no typed formulas.
- `lake build CaLaw`: PASS, as recorded in `checks.md` (229 jobs). A targeted check queued during this run was stopped before execution to preserve the shared Lake build slot.

The findings are verification-only. No rules were changed. No CBCA or provincial Securities Act intersection was identified in this Criminal Code block.

**Not checked:** case law; guidance divergence; provisions outside the closure; versions after the pinned date. French version was checked.

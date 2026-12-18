# Verification Run — `cc-alternative-measures-b` (Google Gemini, Cross-Family Bilingual, 2026-12-17)

- **Block:** `cc-alternative-measures-b` (Alternative measures B, *Criminal Code*, C-46, Part XXII.2, ss. 715.53–715.6, plus 3 s. 715.44 definitions)
- **Statement hash:** `stmt-bb984339`
- **Layer:** `cross-family-judge` (`docs/rules-blocks.json` on `upstream/main` records both the rule drafter and the prior blind second reader as `OpenAI Codex (gpt-6-luna)`; this independent blind bilingual run uses `Google Gemini`)
- **Model:** Google Gemini (`Gemini 4 Hydrogen (High)` runner across all 28 rules; isolated `Gemini Pro` advisor blind second reading seeing only packet data, official EN/FR XML, `docs/rule-shape.md`, and `docs/error-patterns.md`)
- **Date:** 2026-12-17
- **Source version:** *Criminal Code* (C-46), `eng/acts/C-46.xml` (SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and `fra/lois/C-46.xml` (SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` 2026-07-18 (`lims:current-date` 2026-07-21), `in-force="yes"`, Justice Canada `laws-lois-xml` pin `855cdfc65207a6906c414e09a77d7f93267c5356`
- **Raw verdicts:** [`verifications/cc-alternative-measures-b/google-gemini-4-hydrogen-2026-12-17.json`](google-gemini-4-hydrogen-2026-12-17.json)
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 28 of 28 (`4` ok on all 8 fields: `CC-715.44-ALTMEAS`, `CC-715.44-RJ`, `CC-715.57-1`, `CC-715.58-2`; `23` rules carry at least one `wrong` or `missing` field defect; `1` rule carries `contestable`-only flags: `CC-715.54-1`)
- **Fields judged:** 224 (`28 × 8`: `ok`: 171, `wrong`: 19, `missing`: 11, `contestable`: 23)
- **Anchor verification:** 0 failures (every `wrong`, `missing`, and `contestable` verdict, and all 28 `frenchAnchor` strings, mechanically verified as normalized substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 13 `agree`, 7 `diverge-shared-meaning`, 8 `diverge-escalate` (all 28 of 28 rules checked bilingually)
- **Scope completeness & applicability preflight:** All sections in registry scope (`715.53`–`715.6`) are encoded across 25 rules, plus 3 `s. 715.44` definition rules. All Part XXII.2 sections (`715.44`–`715.6`) were enacted `2026-06-18` and came into force `2026-07-18` (`2026, c. 19, s. 59`), replacing repealed `ss. 717–717.4` (`2026, c. 19, s. 61`) and repealing `alternative measures` in `s. 716` (`2026, c. 19, s. 60`), with no `RelatedProvisions` or `AmendmentsNotInForce` notices touching `715.53–715.6`. No CBCA or provincial Securities Act intersection identified.

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 26 | 0 | 0 | 2 |
| `actor` | 19 | 4 | 0 | 5 |
| `statement` | 16 | 7 | 0 | 5 |
| `conditions` | 13 | 4 | 8 | 3 |
| `amounts` | 28 | 0 | 0 | 0 |
| `formula` | 28 | 0 | 0 | 0 |
| `overrides` | 25 | 0 | 1 | 2 |
| `defLinks` | 16 | 4 | 2 | 6 |

*(Ancillary `quote` observation: `CC-715.6-1-D`'s `quote` truncates mid-sentence at `"if the judge is satisfied that the disclosure is"`, omitting contiguous subparagraphs `(i)` and `(ii)` — Pattern 79.)*

## Mechanical Layers Run

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- `python3 tools/rules_cc-alternative-measures-b.py`: `cc-alternative-measures-b: 28 rules, 4 override edges; all quote, override-words and section checks pass`
- `lake env lean CaLaw/Rules/AlternativeMeasuresB.lean`: exited 0; `0` `sorry`, `0` `native_decide` in `CaLaw/` or `Rules/`
- `python3 tools/accounting.py --rules results/cc-alternative-measures-b-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 28 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-alternative-measures-b-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`comparators`, `boundary`, `properties`: `not-applicable` — 0 typed formula rules)

## `wrong` and `missing` Findings (30 fields across 23 rules)

1. **`CC-715.44-RJP` (`715.44`) — `defLinks` (`missing`):** Uses `"a victim"` (`"à la victime"`), and `CC-2-VICTIM` is encoded in `dependsOn` block `cc-foundations-general` and included in `definitionIds`, yet `defLinks` is `[]` (Pattern 17). Anchor: `"a victim or members of a community"`.
2. **`CC-715.53-1` (`715.53`) — `actor` (`wrong`):** Encodes `"restorative justice processes"`, violating `docs/rule-shape.md` (`"Definition rules carry 'the Act'"`). Anchor: `"The following additional principles apply to the use of restorative justice processes:"`.
3. **`CC-715.54-2` (`715.54(2)`) — `actor` (`wrong`):** Encodes `"a restorative justice process"`, an inanimate process rather than a legal actor (`"the Act"` if `definition`). Anchor: `"A restorative justice process may take various forms"`.
4. **`CC-715.54-3` (`715.54(3)`) — `conditions` (`missing`):** `conditions: []` omits `"when a restorative justice process is used as an alternative measure under this Part"` (`"lorsque le recours à un processus de justice réparatrice se fait à titre de mesures de rechanges prévues par la présente partie"`) (Patterns 30/32/42). Anchor: `"when a restorative justice process is used as an alternative measure under this Part."`.
5. **`CC-715.55-1` (`715.55(1)`) — `conditions` (`wrong`) & `defLinks` (`wrong`):** `conditions[0]` lists exhaustive `"on request or on the convenor's own initiative"`, `conditions[1]` turns descriptive conference composition (`"in which ... participate"`) into a precondition, and `conditions` omits `"authorized under the rules and practices referred to in subsection (3)"`. `defLinks` links `"CC-715.44-ALTMEAS"` and `"CC-2-ORG"`, neither of which appears in `715.55(1)` (Pattern 19). Anchors: `"in which a prosecutor, a person alleged to have committed an offence or an offender, and any other person who could assist with the objectives set out in subsection (2), participate"`, `"A judge, justice or any person authorized under the rules and practices referred to in subsection (3) may, on request or on their own initiative, convene or cause to be convened a conference"`.
6. **`CC-715.55-2` (`715.55(2)`) — `actor` (`wrong`) & `statement` (`wrong`):** `actor` encodes `"a conference"` (`definition` rules require `"the Act"`). `statement` compresses `"in respect of the person alleged to have committed the offence or the offender"` to `"for the person"`, dropping both the alleged-offence qualifier and `"or the offender"` (Patterns 23/38). Anchors: `"The objective of a conference is"`, `"in respect of the person alleged to have committed the offence or the offender"`.
7. **`CC-715.55-3` (`715.55(3)`) — `defLinks` (`missing`):** Uses `"The Attorney General"` (`"Le procureur général"`), and `CC-2-AG` is already encoded in `dependsOn` block `cc-foundations-general` (imported by `AlternativeMeasuresB.lean`), yet `defLinks` is `[]` and `closure` omits `"Attorney General"` (Pattern 17). Anchor: `"The Attorney General or any other minister"`.
8. **`CC-715.55-4` (`715.55(4)`) — `actor` (`wrong`):** Encodes `"a conference"`, which cannot bear a `duty` to convene and conduct itself. Anchor: `"the conferences to which those rules and practices apply must be convened and conducted"`.
9. **`CC-715.56-1` (`715.56`) — `statement` (`wrong`) & `overrides` (`missing`):** `statement` drops `"in respect of"` (`"apply only to a person"` instead of `"apply only in respect of persons"`), drops `"the degree of"`, and ignores FR `"mesures alternatives"` vs `"mesures de rechange"`. `overrides` is `[]` despite `CC-715.56-1` being an `applicationGate` gating `"Sections 715.57 to 715.6"`, all 15 provisions of which are encoded in this slice (Patterns 36, 52, 101). Anchors: `"apply only in respect of persons who have been issued a warning or a referral under section 715.47 or 715.48, regardless of the degree of their compliance"`, `"Sections 715.57 to 715.6 apply only in respect of persons who have been issued a warning or a referral under section 715.47 or 715.48"`.
10. **`CC-715.58-1` (`715.58(1)`) — `statement` (`wrong`):** Replaces `"the investigation of the offence"` (`"l’enquête à ce sujet"`) with `"an offence investigation"`, severing the co-reference tying the police force's investigation to the alleged offence to which the record relates. Anchor: `"A record relating to any offence alleged to have been committed by a person, including the original or a copy of any fingerprints or photographs of the person, may be kept by any police force responsible for, or participating in, the investigation of the offence."`.
11. **`CC-715.58-3` (`715.58(3)`) — `conditions` (`missing`):** Omits `"The information is contained in a record kept under section 715.58"` (present in sibling `CC-715.58-2`, Pattern 32). Anchor: `"any information in a record kept under this section"`.
12. **`CC-715.59-1` (`715.59(1)`) — `conditions` (`wrong`):** Characterizes all three limbs as `"one of the three purposes listed in subsection 715.59(1)"`, mislabeling paragraph `(c)` (`"as a result of the use of alternative measures"`) as a `"purpose"`. Anchor: `"as a result of the use of alternative measures to deal with a person."`.
13. **`CC-715.59-2` (`715.59(2)`) — `statement` (`wrong`) & `conditions` (`wrong`):** Both drop `"by the person or organization"` (EN) and ignore `"qui sont en sa possession"` (FR), widening retention to information obtained by third parties. Anchor: `"information obtained by the person or organization as a result of the use of alternative measures"`.
14. **`CC-715.6-1-A` (`715.6(1)(a)`) — `defLinks` (`wrong`):** Links `"CC-716-COURT"`, whereas `s. 716` applies `"In this Part"` (Part XXIII) and `s. 715.6` sits in Part XXII.2 (Step 6 / Pattern 19). Anchor: `"any judge or court"`.
15. **`CC-715.6-1-B` (`715.6(1)(b)`) — `conditions` (`wrong`):** Condition 2 (`"for either of the investigation purposes in subparagraph 715.6(1)(b)(i)"`) replaces `(i)`'s distinct suspicion and arrest/charge tests with a back-reference and mislabels `"arrested or charged"` as an `"investigation purpose"`. Anchor: `"for the purpose of investigating any offence that the person is suspected on reasonable grounds of having committed, or in respect of which the person has been arrested or charged"`.
16. **`CC-715.6-1-C` (`715.6(1)(c)`) — `conditions` (`missing`):** Omits the shared `715.6(1)` chapeau `"The information is in a record kept under any of sections 715.57 to 715.59"` (Pattern 28) and leaves `"the person"` unanchored. Anchor: `"Any information contained in a record that is kept under any of sections 715.57 to 715.59"`.
17. **`CC-715.6-1-D` (`715.6(1)(d)`) — `statement` (`wrong`), `conditions` (`missing`), `defLinks` (`wrong`):** `statement` drops `"if the judge is satisfied that"` (`"s’il est convaincu que"`), converting subjective judicial satisfaction into an objective test (Pattern 23), and drops `"in the record"` after `"valid interest"`; `conditions` omits the shared `715.6(1)` chapeau (Pattern 28); `defLinks` links Part XXIII `"CC-716-COURT"` (Step 6 / Pattern 19). Anchors: `"to have a valid interest in the record, to the extent directed by the judge, if the judge is satisfied that the disclosure is"`, `"Any information contained in a record that is kept under any of sections 715.57 to 715.59"`, `"by a judge of a court"`.
18. **`CC-715.6-2` (`715.6(2)`) — `statement` (`wrong`) & `conditions` (`missing`):** `statement` replaces `"the record"` / `"le dossier"` (referring to a `ss. 715.57–715.59` record) with indefinite `"a record"`, and `conditions` omits `"The record is kept under any of sections 715.57 to 715.59"` (Pattern 65). Anchors: `"Information contained in the record, other than the identity of the person to whom the record relates"`, `"Information contained in the record"`.
19. **`CC-715.6-3-P` (`715.6(3)`) — `statement` (`wrong`):** States an unqualified permission to `"subsequently disclose information in the record"`, omitting the `"but may not disclose..."` non-identification limit and FR `"a accès"` vs EN `"for inspection"`. Anchor: `"may subsequently disclose information contained in the record but may not disclose the information in any form that would reasonably be expected to identify the person to whom it relates."`.
20. **`CC-715.6-3-X` (`715.6(3)`) — `conditions` (`missing`):** Omits the governing chapeau prerequisite `"A record is made available for inspection [FR: accessed] to the person under subparagraph 715.6(1)(d)(i)"` present in sibling `CC-715.6-3-P` (Pattern 28). Anchor: `"If a record is made available for inspection to any person under subparagraph (1)(d)(i)"`.
21. **`CC-715.6-4` (`715.6(4)`) — `conditions` (`missing`):** `conditions: []` omits `"The person is authorized under section 715.6 to have a record made available to them"` (Patterns 30/32). Anchor: `"Any person to whom a record is authorized to be made available under this section"`.
22. **`CC-715.6-5` (`715.6(5)`) — `defLinks` (`wrong`):** Links Part XXIII `"CC-716-COURT"` in Part XXII.2 (Step 6 / Pattern 19); also notes FR `"l’agent de la paix"` (`CC-2-PO`) vs EN `"police officer"`. Anchor: `"in any proceedings before a court in respect of the individual"`.
23. **`CC-715.6-6` (`715.6(6)`) — `conditions` (`missing`):** Omits `"The record is kept under any of sections 715.57 to 715.59"` (Pattern 32). Anchor: `"A record kept under any of sections 715.57 to 715.59"`.

## `contestable` Findings (23 fields)

- **`kind` x2:** `CC-715.54-2` (`permission` vs `definition` for `"may take various forms"`), `CC-715.54-3` (`definition` vs `applicationGate` for `"For greater certainty, sections 715.49 to 715.52 apply when..."`).
- **`actor` x5:** `CC-715.54-1` (`"not specified in the provision"`), `CC-715.56-1` (`"sections 715.57 to 715.6"`), `CC-715.58-1` (`"an offence investigation"` vs `"the investigation of the offence"`), `CC-715.6-2` (recipient named under passive EN+FR phrasing), `CC-715.6-5` (`"a court"` vs `CC-715.6-6` `"a party..."`).
- **`statement` x5:** `CC-715.53-1` (`"permit withdrawal"`, omitted `"freely"`, FR `"en toute connaissance de cause"`), `CC-715.6-1-B` (silent EN suspicion-of-person vs FR `"que l’on soupçonne"`), `CC-715.6-1-C` (unanchored `"the person"`, EN `"as required under"` vs FR `"en application de"`), `CC-715.6-3-X` (dangling `"That person"`, FR `"normalement"`), `CC-715.6-5` (silent EN `"prior offending behaviour"` / `"proceedings"` / `"police officer"` vs FR `"comportement délictueux"` / `"poursuites"` / `"agent de la paix"`).
- **`conditions` x3:** `CC-715.56-1` (omits `"in respect of"`, irrelevance clause, FR `"observent ou non"`), `CC-715.6-3-P` (adopts EN `"for inspection"` without noting FR `"a accès"`), `CC-715.6-5` (unrecorded `"prior"` / `"poursuites"` divergences).
- **`overrides` x2:** `CC-715.6-3-P` and `CC-715.6-3-X` (`overrides: []` without intra-subsection linkage between the permission and `"but may not"` prohibition on shared provision `"715.6(3)"`).
- **`defLinks` x6:** `CC-715.53-1`, `CC-715.54-1`, `CC-715.54-2`, `CC-715.54-3`, `CC-715.55-2` (Pattern 19 surplus `"CC-715.44-RJ"` links driven by `accounting.py` D1 matching `"restorative justice"` inside `"restorative justice process"`), plus `CC-715.56-1` (`"CC-715.44-ALTMEAS"` vs FR `"mesures alternatives"`).

## Gap Calls (6) and Escalations (9)

### Gap Calls
1. **`CC-2-AG` (`Attorney General`):** Encoded in `cc-foundations-general` (`dependsOn`), omitted from `closure` and `CC-715.55-3`.
2. **Undefined `"court"` in Part XXII.2:** After excluding Part XXIII `s. 716`, no Part XXII.2 or `s. 2` general `"court"` definition exists (`limits CC-715.6-1-A`, `CC-715.6-1-D`, `CC-715.6-5`).
3. **`C-46 s. 2` unlinked general definitions:** `justice`, `person`, `prosecutor`.
4. **Undefined Part XXII.2 terms:** `judge`, `police officer`, `police force`, `offender`, `offence`, `individual`, `community`.
5. **Unencoded external provisions:** `ss. 715.47`, `715.48`, `715.49–715.52` (`cc-alternative-measures-a`) and `s. 721(3)(c)` (`cc-sentencing-procedure-commencement`).
6. **Extrastatutory instruments & case law:** Provincial/territorial conference rules (`s. 715.55(3)–(4)`) and evidentiary standards (`valid interest`, `proper administration of justice`, `would reasonably be expected to identify`).

### Escalations (for Layer 6 Adjudication)
1. `CC-715.54-3`: `applicationGate` vs `definition` classification.
2. `CC-715.56`: EN `"alternative measures"` / `"degree of their compliance"` vs FR `"mesures alternatives"` / `"qu’elles observent ou non"`.
3. `CC-715.59(2)`: EN `"obtained by the person or organization"` vs FR `"qui sont en sa possession"`.
4. `CC-715.6(1)` (`A`–`D`): EN permissive `"may be made available"` (with `715.6(4)` FR `"peut ... être accordé"`) vs FR indicative `"ont accès"`.
5. `CC-715.6(1)(b)(i)`: EN `"the person is suspected on reasonable grounds"` vs FR `"que l’on soupçonne, pour des motifs raisonnables, avoir été commise"` (omits `"par la personne"`).
6. `CC-715.6(1)(c)(ii)`: EN `"as required under this Act"` vs FR `"en application de la présente loi"`.
7. `CC-715.6(3)` (`-P` / `-X`): EN `"for inspection"` vs FR `"a accès à un dossier"`.
8. `CC-715.6(3)` (`-P` / `-X`): Whether split rules sharing provision `"715.6(3)"` should link via `overrides` or stay `[]`.
9. `CC-715.6(5)`: EN `"prior offending behaviour"` / `"any proceedings"` / `"police officer"` vs FR `"comportement délictueux"` / `"poursuites"` / `"agent de la paix"`.

## Against Prior Runs

Prior run 1 (`second-reading`, `OpenAI Codex (gpt-6-luna)`, same family as drafter, 2026-12-16, `verifications/cc-alternative-measures-b/blind-second-reading.{md,json}`, judging 7 fields `kind, actor, statement, conditions, overrides, quote, defLinks`) recorded **196/196 fields sustained (`28/28` rules right on every field)** after 44 applied corrections and targeted re-judgment of `CC-715.6-1-D` `conditions` and `s. 715.53` `quote`. Comparing the 6 shared judged fields (`kind, actor, statement, conditions, overrides, defLinks`; our run also judged `amounts` and `formula` as `ok` across all 28 rules, while noting `CC-715.6-1-D`'s `quote` truncation separately), this blind cross-family run has **53 field-level disagreements** (30 `wrong`/`missing` + 23 `contestable`):

| Rule | Field | Our Verdict | Prior Run (`blind-second-reading.json`) | Summary of Disagreement |
| --- | --- | --- | --- | --- |
| `CC-715.44-RJP` | `defLinks` | `missing` | `sustained` | Uses `"a victim"` while omitting `CC-2-VICTIM` (in `dependsOn` & `definitionIds`). |
| `CC-715.53-1` | `actor` | `wrong` | `sustained` | Uses `"restorative justice processes"` instead of `"the Act"` on a `definition` rule. |
| `CC-715.53-1` | `statement` | `contestable` | `sustained` | Shifts `(b)` `"may freely withdraw"` to `"permit withdrawal"` and omits FR `"en toute connaissance de cause"`. |
| `CC-715.53-1` | `defLinks` | `contestable` | `sustained` | Pattern 19 surplus `"CC-715.44-RJ"` link (`accounting.py` substring match). |
| `CC-715.54-1` | `actor` | `contestable` | `sustained` | Uses meta-descriptive `"not specified in the provision"`. |
| `CC-715.54-1` | `defLinks` | `contestable` | `sustained` | Pattern 19 surplus `"CC-715.44-RJ"` link. |
| `CC-715.54-2` | `kind` | `contestable` | `sustained` | `"permission"` vs `"definition"` for `"may take various forms"`. |
| `CC-715.54-2` | `actor` | `wrong` | `sustained` | Uses inanimate `"a restorative justice process"`. |
| `CC-715.54-2` | `defLinks` | `contestable` | `sustained` | Pattern 19 surplus `"CC-715.44-RJ"` link. |
| `CC-715.54-3` | `kind` | `contestable` | `sustained` | `"definition"` vs `"applicationGate"` (`"sections 715.49 to 715.52 apply when..."`). |
| `CC-715.54-3` | `conditions` | `missing` | `sustained` | `conditions: []` omits `"when a restorative justice process is used as an alternative measure under this Part"`. |
| `CC-715.54-3` | `defLinks` | `contestable` | `sustained` | Pattern 19 surplus `"CC-715.44-RJ"` link. |
| `CC-715.55-1` | `conditions` | `wrong` | `sustained` | Misclassifies descriptive participants as precondition; omits `(3)` authorization condition. |
| `CC-715.55-1` | `defLinks` | `wrong` | `sustained` | Surplus `"CC-715.44-ALTMEAS"` and `"CC-2-ORG"` absent from `715.55(1)` (Pattern 19). |
| `CC-715.55-2` | `actor` | `wrong` | `sustained` | Uses `"a conference"` instead of `"the Act"` on a `definition` rule. |
| `CC-715.55-2` | `statement` | `wrong` | `sustained` | Compresses `"person alleged to have committed the offence or the offender"` to `"the person"`. |
| `CC-715.55-2` | `defLinks` | `contestable` | `sustained` | Pattern 19 surplus `"CC-715.44-RJ"` link. |
| `CC-715.55-3` | `defLinks` | `missing` | `sustained` | Omits `"CC-2-AG"` already encoded in `cc-foundations-general`. |
| `CC-715.55-4` | `actor` | `wrong` | `sustained` | Uses `"a conference"` for a duty to convene and conduct conferences. |
| `CC-715.56-1` | `actor` | `contestable` | `sustained` | Uses `"sections 715.57 to 715.6"`. |
| `CC-715.56-1` | `statement` | `wrong` | `sustained` | Drops `"in respect of"`, drops `"the degree of"`, ignores FR `"mesures alternatives"`. |
| `CC-715.56-1` | `conditions` | `contestable` | `sustained` | Drops `"in respect of"`, includes irrelevance clause, ignores FR `"observent ou non"`. |
| `CC-715.56-1` | `overrides` | `missing` | `sustained` | `overrides: []` on an `applicationGate` gating encoded `ss. 715.57–715.6` (Patterns 36, 52, 101). |
| `CC-715.56-1` | `defLinks` | `contestable` | `sustained` | Links `"CC-715.44-ALTMEAS"` despite FR `"mesures alternatives"`. |
| `CC-715.58-1` | `actor` | `contestable` | `sustained` | `"an offence investigation"` severs co-reference to `"the offence"`. |
| `CC-715.58-1` | `statement` | `wrong` | `sustained` | `"an offence investigation"` severs tie to the alleged offence investigated. |
| `CC-715.58-3` | `conditions` | `missing` | `sustained` | Omits `"in a record kept under section 715.58"`. |
| `CC-715.59-1` | `conditions` | `wrong` | `sustained` | Mislabels `(c)` (`"as a result of..."`) as a `"purpose"`. |
| `CC-715.59-2` | `statement` | `wrong` | `sustained` | Drops `"by the person or organization"` / FR `"qui sont en sa possession"`. |
| `CC-715.59-2` | `conditions` | `wrong` | `sustained` | Drops `"by the person or organization"` / FR `"qui sont en sa possession"`. |
| `CC-715.6-1-A` | `defLinks` | `wrong` | `sustained` | Links Part XXIII `"CC-716-COURT"` in Part XXII.2. |
| `CC-715.6-1-B` | `statement` | `contestable` | `sustained` | Silently drops `(i)` EN suspicion-of-person vs FR `"que l’on soupçonne"`. |
| `CC-715.6-1-B` | `conditions` | `wrong` | `sustained` | Back-references `(i)` and mislabels `"arrested or charged"` as an `"investigation purpose"`. |
| `CC-715.6-1-C` | `statement` | `contestable` | `sustained` | Unanchored `"the person"`, omits `(ii)` EN `"as required under"` vs FR `"en application de"`. |
| `CC-715.6-1-C` | `conditions` | `missing` | `sustained` | Omits shared `715.6(1)` chapeau `"record kept under sections 715.57 to 715.59"`. |
| `CC-715.6-1-D` | `statement` | `wrong` | `sustained` | Drops `"if the judge is satisfied that"` and `"in the record"`. |
| `CC-715.6-1-D` | `conditions` | `missing` | `not-sustained` (re-judged clean in `.md`) | Omits shared `715.6(1)` chapeau `"record kept under sections 715.57 to 715.59"`. |
| `CC-715.6-1-D` | `defLinks` | `wrong` | `sustained` | Links Part XXIII `"CC-716-COURT"` in Part XXII.2. |
| `CC-715.6-2` | `actor` | `contestable` | `sustained` | Recipient named under passive EN+FR phrasing. |
| `CC-715.6-2` | `statement` | `wrong` | `sustained` | Replaces `"the record"` with indefinite `"a record"`. |
| `CC-715.6-2` | `conditions` | `missing` | `sustained` | Omits `"record kept under sections 715.57 to 715.59"`. |
| `CC-715.6-3-P` | `statement` | `wrong` | `sustained` | States unqualified permission omitting `"but may not disclose ... identify"` limit. |
| `CC-715.6-3-P` | `conditions` | `contestable` | `sustained` | Adopts EN `"for inspection"` without noting FR `"a accès"`. |
| `CC-715.6-3-P` | `overrides` | `contestable` | `sustained` | No link/note to `CC-715.6-3-X`. |
| `CC-715.6-3-X` | `statement` | `contestable` | `sustained` | Dangling `"That person"`, omits FR `"normalement"`. |
| `CC-715.6-3-X` | `conditions` | `missing` | `sustained` | Omits `(1)(d)(i)` inspection/access trigger. |
| `CC-715.6-3-X` | `overrides` | `contestable` | `sustained` | No `exception` edge to `CC-715.6-3-P`. |
| `CC-715.6-4` | `conditions` | `missing` | `sustained` | `conditions: []` omits s. 715.6 authorization prerequisite. |
| `CC-715.6-5` | `actor` | `contestable` | `sustained` | `"a court"` vs `CC-715.6-6` `"a party seeking to introduce a record"`. |
| `CC-715.6-5` | `statement` | `contestable` | `sustained` | Ignores FR `"comportement délictueux"`, `"poursuites"`, `"agent de la paix"`. |
| `CC-715.6-5` | `conditions` | `contestable` | `sustained` | Ignores FR `"comportement délictueux"` / `"poursuites"`. |
| `CC-715.6-5` | `defLinks` | `wrong` | `sustained` | Links Part XXIII `"CC-716-COURT"` in Part XXII.2. |
| `CC-715.6-6` | `conditions` | `missing` | `sustained` | Omits `"record kept under sections 715.57 to 715.59"`. |

- **Earlier runs' not-checked items covered here:** Cross-family independent judging (`Google Gemini` over `OpenAI Codex gpt-6-luna` draft) and `amounts` / `formula` field coverage (`28/28` `ok` as prose rules), plus full *R. v. Daoust* bilingual escalation reporting.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

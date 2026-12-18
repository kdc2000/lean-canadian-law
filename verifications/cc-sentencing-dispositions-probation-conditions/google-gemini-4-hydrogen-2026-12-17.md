# Verification Run — `cc-sentencing-dispositions-probation-conditions` (Google Gemini 4 Hydrogen, Cross-Family Bilingual, 2026-12-17)

- **Block:** `cc-sentencing-dispositions-probation-conditions` (Probation conditions, *Criminal Code*, C-46, Part XXIII: s. 732.1)
- **Claim issue:** `#1292`
- **Statement hash:** `stmt-96d45491`
- **Layer:** `cross-family-judge` (in `docs/rules-blocks.json` on `main`, `verifications[0].who` records `"Independent bilingual OpenAI Codex GPT-6 family reader, same family as drafter"`, and `tools/rules_cc-sentencing-dispositions-probation-conditions.py` records `# Drafter: OpenAI GPT-6`; this independent blind run uses Google Gemini across official EN and FR XML)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen, High` runner; `Gemini Pro` isolated advisor on borderline statutory/bilingual calls)
- **Date:** 2026-12-17
- **Source version:**
  - Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`
  - *Criminal Code* (C-46): EN (`src-data/laws-lois-xml/eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and FR (`src-data/laws-lois-xml/fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`, s. 732.1 `inforce-start-date` `2018-12-18`, `lastAmendedDate` `2019-12-18` (2019, c. 25, s. 297 repeals of `(2)(a.1)`, `(2.1)`, `(2.2)` excluded; `(3)(a.1)` effective `2019-12-18`)
  - *Samples of Bodily Substances Regulations* (`SOR/2014-304` / `DORS/2014-304`): EN (SHA-256 `dee05360f4d9ec62b7f6a3743508a61f2572b64110057df6926f9e371e5377ba`) and FR (SHA-256 `f628473b7c263748321e305dad3510a2a38db8573905dce96242de1e18e48b76`), `lims:pit-date` `2018-11-23`, `lims:current-date` `2025-07-24`
- **Raw verdicts:** [google-gemini-4-hydrogen-2026-12-17.json](google-gemini-4-hydrogen-2026-12-17.json)
- **Rules JSON SHA-256:** `e9e6459a68a1e82d5389689bf25b6c65898474a9353e2eaeda93750eee93d3e8` (`results/cc-sentencing-dispositions-probation-conditions-rules.json`)
- **No rules, generated files, or earlier verification files were modified by this run.**

## Mechanical Layers (Layers 0–2)

- **Golden check:** `python3 tools/check_golden.py --committed-only` -> `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- **Counts check:** `python3 tools/check_counts.py` -> `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- **Block checker:** `python3 tools/rules_cc-sentencing-dispositions-probation-conditions.py --check` -> `C-46 cc-sentencing-dispositions-probation-conditions: 60 rules (2 definitions; kinds: {'definition': 2, 'duty': 23, 'permission': 1, 'power': 30, 'prohibition': 3, 'saving': 1}), 20 override edges (2 resolved inside the block, 18 marked unencoded), 65 defLinks, 92 prose conditions, 3 combination theorems, 7 golden theorems` / `all quote, override-words and section checks pass`
- **Lean slice check:** `lake env lean CaLaw/Rules/ProbationConditions.lean` exited `0` (clean); `rg -n "sorry|native_decide" CaLaw Rules` found nothing
- **Accounting (`tools/accounting.py`):** No `accounting-vars` file exists (prose-only block). Running `python3 tools/accounting.py --rules results/cc-sentencing-dispositions-probation-conditions-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` reports `accounting: 60 rules, 8 unaccounted items` — all 8 are documented Layer 1 false positives:
  - `CC-732.1-2` and `CC-732.1-2-C` `[defLinks/D1]` (`change`): ordinary-sense `"change of name or address"` / `"change of employment or occupation"` in `(2)(c)`, not the s. 732.1(1) defined term `"change, in relation to optional conditions"`.
  - `CC-732.1-3` `[overrides/T1]` ×2 (`subject to`) and `[defLinks/D1]` (`optional conditions`): whole-subsection XML scan picks up `"subject to"` from child paragraphs `(3)(g)` and `(3)(h)` (encoded on `CC-732.1-3-G` and `CC-732.1-3-H`) and `"Optional conditions"` from the non-enacted `<MarginalNote>` (Interpretation Act s. 14).
  - `CC-732.1-3.1` `[defLinks/D1]` (`optional conditions`): whole-subsection XML scan picks up `"Optional conditions — organization"` from the non-enacted `<MarginalNote>`.
  - `CC-732.1-5` `[defLinks/D1]` ×2 (`change`, `optional conditions`): whole-subsection XML scan picks up child paragraph `(5)(c)`, which links both `CC-732.1-1-CHANGE` and `CC-732.1-1-OPTIONAL` on `CC-732.1-5-C`.
- **Comparators / Boundary / Properties:** `python3 tools/comparators.py --rules results/cc-sentencing-dispositions-probation-conditions-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml` -> `comparator accounting: 0 formula rules, 0 unaccounted items` (`not-applicable`; no typed formulas in block).

## Aggregate Counts

- **Rules judged:** 60 of 60 (50 all `ok`, 10 with non-`ok` fields)
- **Fields judged:** 480 of 480 (`ok`: 464, `wrong`: 2, `missing`: 1, `contestable`: 13)
- **Anchor verification:** 0 failures (all 16 non-`ok` anchors mechanically verified as verbatim substrings of official EN or FR `C-46.xml` s. 732.1)
- **Bilingual pass (*R. v. Daoust*):** 51 `agree`, 2 `diverge-shared-meaning`, 7 `diverge-escalate` (60 of 60 rules checked)
- **Escalations:** 8 | **Gap-call entries:** 27
- **Definition closure:** 10 encoded definitions (2 local: `CC-732.1-1-CHANGE`, `CC-732.1-1-OPTIONAL`; 8 external: `CC-2-AG`, `CC-2-VICTIM`, `CC-2-ORG`, `CC-2-REP`, `CC-2-SO`, `CC-2-WPN`, `CC-2-PO`, `CC-716-COURT`), with named gaps (`offender` s. 2; `firearm` s. 2 inside `CC-2-WPN`; `superior court of criminal jurisdiction`, `court of criminal jurisdiction`, `justice`, `provincial court judge` s. 2 inside `CC-716-COURT`; `probation officer`; `Governor in Council` I-21 s. 35(1); `SOR/2014-304` ss. 1, 4–7; Criminal Code Forms 46 & 51 and ss. 732.2, 733.1, 738(2)).

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 60 | 0 | 0 | 0 |
| `actor` | 60 | 0 | 0 | 0 |
| `statement` | 52 | 0 | 0 | 8 |
| `conditions` | 52 | 2 | 1 | 5 |
| `amounts` | 60 | 0 | 0 | 0 |
| `formula` | 60 | 0 | 0 | 0 |
| `overrides` | 60 | 0 | 0 | 0 |
| `defLinks` | 60 | 0 | 0 | 0 |

## `wrong` Findings (2 fields)

1. **`CC-732.1-3.2` (`732.1(3.2)`) — `conditions` (`wrong`):** `conditions[1]` (`"Before imposing the condition, the court considers whether another body would more appropriately supervise development and implementation in the modeled shared case. Single-stage cases remain open."`) encodes compliance with the court's mandatory `duty` itself as a precondition for the duty to apply, whereas only proposing to impose a paragraph `(3.1)(b)` condition is a statutory condition. Anchor: `"Before making an order under paragraph (3.1)(b), a court shall consider whether it would be more appropriate for another regulatory body to supervise the development or implementation"`.
2. **`CC-732.1-7-C` (`732.1(7)`) — `conditions` (`wrong`):** `conditions[1]` (`"The schedule uses regular intervals of at least seven days between samples."`) places the mandatory duty (`"must be taken at regular intervals of at least seven days"`) inside `conditions`, turning compliance with the 7-day obligation into a precondition for the obligation. Anchor: `"subsequent samples must be taken at regular intervals of at least seven days"`.

## `missing` Findings (1 field)

1. **`CC-732.1-3-G1` (`732.1(3)(g.1)`) — `conditions` (`missing`):** Omits the statutory facility-designation prerequisite (`"designated by the lieutenant governor in council of the province"` / `"à l'établissement de traitement désigné par celui-ci"`) and omits the alcohol-or-drugs subject matter and EN `"consumption"` vs FR `"abus"` threshold (`conditions[1]` says only `"relevant curative-treatment program"`). Anchor: `"attend at a treatment facility, designated by the lieutenant governor in council of the province, for assessment and curative treatment in relation to the consumption by the offender of alcohol or drugs that is recommended pursuant to the program"`.

## `contestable` Findings (13 fields)

1. **`CC-732.1-2-C` (`732.1(2)(c)`) — `statement` (`contestable`):** Records the EN `"in advance"` vs FR `"prévenir"` timing difference on name/address changes and explicitly leaves `"Cases turning on that timing difference ... unsettled here"` without Layer 6 adjudication. Anchor: `"notify the court or the probation officer in advance of any change of name or address"`.
2. **`CC-732.1-2-C` (`732.1(2)(c)`) — `conditions` (`contestable`):** States `"The English text calls for advance notice for name or address"` without resolving the competing FR `"prévenir"` reading under *R. v. Daoust*. Anchor: `"de prévenir le tribunal ou l'agent de probation de ses changements d'adresse ou de nom"`.
3. **`CC-732.1-3-C1` (`732.1(3)(c.1)`) — `conditions` (`contestable`):** Refers generically to `"The demander"` without recording in `conditions` the statutory restriction to `"a peace officer, a probation officer or someone designated under subsection (9) to make a demand"`, omits `"for the purpose of analysis"` (`"à des fins d'analyse"`), and says `"The demanded bodily substance"` instead of `"a sample of a bodily substance"`. Anchor: `"provide, for the purpose of analysis, a sample of a bodily substance prescribed by regulation on the demand of a peace officer, a probation officer or someone designated under subsection (9) to make a demand"`.
4. **`CC-732.1-3-E` (`732.1(3)(e)`) — `statement` (`contestable`):** Leaves `"cases turning on a single aspect ... open"` for the EN `"support or care"` (`or`) vs FR `"prendre soin ... et de subvenir à leurs besoins"` (`et`) divergence without Layer 6 adjudication. Anchor: `"provide for the support or care of dependants"`.
5. **`CC-732.1-3-E` (`732.1(3)(e)`) — `conditions` (`contestable`):** Restricts the modeled condition to conjunctive `"both support and care"` while leaving `"Single-aspect conditions ... open"` for Layer 6 adjudication. Anchor: `"de prendre soin des personnes à sa charge et de subvenir à leurs besoins"`.
6. **`CC-732.1-3-G1` (`732.1(3)(g.1)`) — `statement` (`contestable`):** Encodes EN `"consumption"` alongside FR plural `"recommended"` while leaving `"Cases turning on the wording or on an assessment without a recommendation ... open"`, without resolving the EN `"consumption"`/singular vs FR `"abus"`/`"cure de désintoxication"`/plural divergences via Layer 6 adjudication. Anchor: `"for assessment and curative treatment in relation to the consumption by the offender of alcohol or drugs that is recommended pursuant to the program"`.
7. **`CC-732.1-3.1-B` (`732.1(3.1)(b)`) — `statement` (`contestable`):** Encodes EN conjunctive `"policies, standards and procedures"` while leaving FR disjunctive `"normes, règles ou lignes directrices"` explicitly `"for shared-meaning review"` and `"open"` without Layer 6 adjudication. Anchor: `"establish policies, standards and procedures to reduce the likelihood of the organization committing a subsequent offence"`.
8. **`CC-732.1-3.1-B` (`732.1(3.1)(b)`) — `conditions` (`contestable`):** `conditions[2]` (`"The prior supervisory assessment in subsection (3.2) applies."`) imports a procedural duty enacted in neighbouring `s. 732.1(3.2)` rather than inside `(3.1)(b)` itself (Pattern 66 nuance). Anchor: `"establish policies, standards and procedures to reduce the likelihood of the organization committing a subsequent offence"`.
9. **`CC-732.1-3.1-E` (`732.1(3.1)(e)`) — `statement` (`contestable`):** Encodes EN `"identify its own senior officer responsible for compliance"` while leaving FR `"désigner ... qui veillera à l'observation"` explicitly `"unresolved"` for Layer 6 adjudication, and omits FR's `"normes, règles et lignes directrices"` lexical difference. Anchor: `"identify the senior officer who is responsible for compliance with those policies, standards and procedures"`.
10. **`CC-732.1-3.1-F` (`732.1(3.1)(f)`) — `statement` (`contestable`):** Silently follows EN (`"the offence of conviction ... including any paragraph (b) policies, standards and procedures"`) without recording two *R. v. Daoust* bilingual divergences (Pattern 24): FR `(i)` requires disclosing `"la nature de l'infraction"` (`nature of the offence`), and FR `(iii)` says `"l'élaboration des normes, règles ou lignes directrices"` (disjunctive `ou`, omitting `"under paragraph (b)"`). Anchor: `"l'élaboration des normes, règles ou lignes directrices"`.
11. **`CC-732.1-3.2` (`732.1(3.2)`) — `statement` (`contestable`):** Narrows `(3.1)(b)`'s `"policies, standards and procedures"` to `"organizational policies"` (Pattern 23/38), leaves EN `"development or implementation"` vs FR `"l'élaboration et l'application"` `"open"` without Layer 6 adjudication, and omits the EN `"another regulatory body"` vs FR `"un organisme administratif"` divergence. Anchor: `"whether it would be more appropriate for another regulatory body to supervise the development or implementation of the policies, standards and procedures referred to in that paragraph"`.
12. **`CC-732.1-7-B` (`732.1(7)`) — `statement` (`contestable`):** Measures the 24-hour wait strictly from service (`"at least 24 hours have elapsed since service"`) without noting the Form 51 Item 1 discrepancy (`"a day not earlier than 24 hours after the day on which the notice is served"` / `"une date qui suit d'au moins vingt-quatre heures celle de la signification de cet avis"`). Anchor: `"The first sample may not be taken earlier than 24 hours after the offender is served with the notice"`.
13. **`CC-732.1-7-B` (`732.1(7)`) — `conditions` (`contestable`):** `conditions[1]` (`"The prohibited collection is before 24 hours have elapsed following service of the notice on the offender."`) places the prohibited time window inside `conditions` while `statement` uses an `"only when"` formulation, and omits the Form 51 day-anchored boundary nuance. Anchor: `"The first sample may not be taken earlier than 24 hours after the offender is served with the notice"`.

## Escalations (8)

1. **`CC-732.1-2-C`:** Whether `s. 732.1(2)(c)` requires advance notice of name/address changes (EN `"in advance"`, FR `"prévenir"`) or permits post-change notification under FR `"prévenir"`.
2. **`CC-732.1-3-E`:** Whether `s. 732.1(3)(e)` permits single-aspect conditions (EN `"support or care"`) or requires both support and care (FR `"prendre soin ... et de subvenir à leurs besoins"`).
3. **`CC-732.1-3-G1`:** Whether `s. 732.1(3)(g.1)` applies to any `"consumption"` (EN) or only `"abus"` (FR), and whether `"assessment"` must also be recommended under the program (FR plural `"qui sont recommandées"` vs EN singular `"is recommended"`).
4. **`CC-732.1-3.1-B`:** Whether `s. 732.1(3.1)(b)` requires establishing all three instrument types conjunctively (EN `"policies, standards and procedures"`) or allows one or more alternatives (FR `"normes, règles ou lignes directrices"`).
5. **`CC-732.1-3.1-E`:** Whether `s. 732.1(3.1)(e)` requires only identifying an already-responsible senior officer (EN) or empowers ordering prospective designation of a senior officer to oversee compliance (FR `"désigner ... qui veillera"`).
6. **`CC-732.1-3.1-F`:** Whether `s. 732.1(3.1)(f)` public disclosure covers `"the offence"` vs `"la nature de l'infraction"` in `(i)`, and only `(3.1)(b)` instruments (EN) vs `"l'élaboration des normes, règles ou lignes directrices"` generally (FR) in `(iii)`.
7. **`CC-732.1-3.2`:** Whether `s. 732.1(3.2)` requires considering supervisory appropriateness for both development and implementation (FR `"l'élaboration et l'application"`) or either stage (EN `"development or implementation"`), and whether the supervisor is `"another regulatory body"` (EN) or any `"organisme administratif"` (FR).
8. **`CC-732.1-7-B`:** Whether the 24-hour wait runs strictly from the clock time of service (`s. 732.1(7)`) or from the day of service (`Form 51 Item 1`).

## Corporate, Regulatory & Statutory Intersections

- **Organizational / Corporate Probation Orders (`ss. 732.1(3.1)`, `732.1(3.2)`):** Directly governs probation orders imposed on organizations (`CC-2-ORG`, including bodies corporate, societies, partnerships, and trade unions), authorizing restitution (`(3.1)(a)`), internal compliance policies/standards/procedures (`(3.1)(b)`), communication to `"representatives"` (`CC-2-REP`, `(3.1)(c)`), court implementation reporting (`(3.1)(d)`), identification/designation of a `"senior officer"` responsible for compliance (`CC-2-SO`, `(3.1)(e)`), mandatory public disclosure of conviction, sentence, and preventive measures (`(3.1)(f)`), and pre-order judicial consideration of whether another regulatory/administrative body (such as securities commissions, tax authorities, or sectoral regulators under corporate/securities statutes) is better suited to supervise development and implementation (`(3.2)`).
- **Regulatory Incorporation (`SOR/2014-304`):** Subsections `(3)(c.1)`, `(3)(c.2)`, `(8)`, `(9)`, `(11)`, and `(12)` depend on the *Samples of Bodily Substances Regulations* (`SOR/2014-304` / `DORS/2014-304`), where s. 3 requires written capability notice, s. 4 prescribes the five bodily substances (breath, urine, blood, hair, saliva), ss. 5–7 restrict blood-sample personnel, breath devices, and blood containers, and s. 8 fixes the 1-year destruction period.

## Comparison Against Prior Runs

Prior run recorded in `docs/rules-blocks.json` on `main`:
- **`second-reading`** (`OpenAI Codex GPT-6` family, same family as drafter): [steward-second-reading-initial-2026-12-16.json](steward-second-reading-initial-2026-12-16.json) reported `443 ok, 2 wrong, 25 missing, 10 contestable`; after fixes, [steward-second-reading-final-2026-12-16.json](steward-second-reading-final-2026-12-16.json) reported **`480 ok, 0 wrong, 0 missing, 0 contestable`** across 60 rules (`rulesSha256: e9e6459a68a1e82d5389689bf25b6c65898474a9353e2eaeda93750eee93d3e8`).
- **Earlier runs' `notChecked` items covered by this run:**
  - `Layer 4 different-model-family judging` (covered in full by this Google Gemini cross-family run).
  - `Shared-meaning adjudication of explicitly marked bilingual ambiguities` (examined across all 60 rules under *R. v. Daoust*; identified 7 unresolved bilingual `diverge-escalate` provisions including unrecorded divergences in `CC-732.1-3.1-F` and `CC-732.1-3.2`).
- **Field-level disagreements with `steward-second-reading-final-2026-12-16.json` (16 fields across 10 rules):**
  *(Note: the prior run judged `quote` instead of `amounts`; both runs agree `ok` on all 60 `kind`, `actor`, `formula`, `overrides`, and `defLinks` fields.)*

| Rule | Field | This Run (Gemini) | Prior Run (Steward Final) | Basis of Disagreement |
| --- | --- | --- | --- | --- |
| `CC-732.1-2-C` | `statement` | `contestable` | `ok` | Explicitly leaves EN `"in advance"` vs FR `"prévenir"` timing difference `"unsettled"` without Layer 6 adjudication. |
| `CC-732.1-2-C` | `conditions` | `contestable` | `ok` | Records EN `"advance notice"` without resolving competing FR `"prévenir"` reading under *R. v. Daoust*. |
| `CC-732.1-3-C1` | `conditions` | `contestable` | `ok` | Refers generically to `"The demander"` without stating the s. 732.1(3)(c.1) demander restriction in `conditions`; omits `"for the purpose of analysis"` and `"sample of"`. |
| `CC-732.1-3-E` | `statement` | `contestable` | `ok` | Explicitly leaves single-aspect orders `"open"` for EN `"or"` vs FR `"et"` without Layer 6 adjudication. |
| `CC-732.1-3-E` | `conditions` | `contestable` | `ok` | Models conjunctive FR `"et"` while leaving single-aspect orders `"open"` without Layer 6 adjudication. |
| `CC-732.1-3-G1` | `statement` | `contestable` | `ok` | Combines EN `"consumption"` with FR plural `"recommended"` while leaving wording/assessment-recommendation cases `"open"`. |
| `CC-732.1-3-G1` | `conditions` | `missing` | `ok` | Omits the designated-facility prerequisite (`"designated by the lieutenant governor in council"`) and alcohol/drugs `"consumption"` vs `"abus"` threshold. |
| `CC-732.1-3.1-B` | `statement` | `contestable` | `ok` | Leaves EN `"policies, standards and procedures"` vs FR `"normes, règles ou lignes directrices"` explicitly `"open"` for shared-meaning review. |
| `CC-732.1-3.1-B` | `conditions` | `contestable` | `ok` | `conditions[2]` imports the `s. 732.1(3.2)` duty from a neighbouring subsection (Pattern 66 nuance). |
| `CC-732.1-3.1-E` | `statement` | `contestable` | `ok` | Leaves EN `"identify ... responsible"` vs FR `"désigner ... qui veillera"` explicitly `"unresolved"` and omits FR `"normes, règles et lignes directrices"`. |
| `CC-732.1-3.1-F` | `statement` | `contestable` | `ok` | Silently encodes EN without flagging FR `"la nature de l'infraction"` in `(i)` or FR `"l'élaboration des normes, règles ou lignes directrices"` (omitting `"paragraph (b)"`) in `(iii)` (Pattern 24). |
| `CC-732.1-3.2` | `statement` | `contestable` | `ok` | Narrows `(3.1)(b)` instruments to `"organizational policies"`, leaves EN `"or"` vs FR `"et"` `"open"`, and omits FR `"un organisme administratif"`. |
| `CC-732.1-3.2` | `conditions` | `wrong` | `ok` | `conditions[1]` encodes performance of the mandatory consideration duty itself as a condition of that duty. |
| `CC-732.1-7-B` | `statement` | `contestable` | `ok` | Omits the Form 51 Item 1 day-anchored vs service-time 24-hour boundary discrepancy. |
| `CC-732.1-7-B` | `conditions` | `contestable` | `ok` | Places the prohibited `< 24 hours` window inside `conditions` against an `"only when"` statement and omits Form 51 nuance. |
| `CC-732.1-7-C` | `conditions` | `wrong` | `ok` | `conditions[1]` places the mandatory 7-day regular-interval duty itself inside `conditions`. |

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

# Verification Run — `cc-sentencing-procedure-proof-orders` (Google Gemini, Cross-Family Bilingual, 2026-12-18)

- **Block:** `cc-sentencing-procedure-proof-orders` (Sentencing proof and contact orders, *Criminal Code*, R.S.C. 1985, c. C-46, Part XXIII: ss. 727–729.2)
- **Claim issue / statement hash:** `#1310` / `stmt-c0c70f5a`
- **Layer:** `cross-family-judge` (`docs/rules-blocks.json` on `upstream/main` records `writerFamily: "OpenAI"` and one same-family OpenAI Codex GPT-6 `second-reading` run; this independent blind bilingual run uses Google Gemini)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen (High)` runner across all 27 rules; isolated `Gemini Pro` statutory adjudicator on 6 borderline calls seeing only `docs/rule-shape.md`, `results/cc-sentencing-procedure-proof-orders-rules.json`, and official XML)
- **Date:** 2026-12-18
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, *Criminal Code* (C-46) English (`eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`
- **Raw verdicts:** `verifications/cc-sentencing-procedure-proof-orders/google-gemini-4-hydrogen-2026-12-18.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 27 of 27 (20 `ok` on all 8 fields; 3 rules carry `wrong` defects; 4 rules carry `contestable` points)
- **Fields judged:** 216 (`ok`: 206, `wrong`: 3, `missing`: 0, `contestable`: 7)
- **Anchor verification:** 0 failures (all 10 `wrong` and `contestable` verdicts mechanically verified as normalized verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 15 `agree`, 10 `diverge-shared-meaning`, 2 `diverge-escalate` (all 27 of 27 rules checked against official FR `fra/lois/C-46.xml`)
- **Scope completeness check:** All five live sections (`727`, `728`, `729`, `729.1`, `729.2`) are encoded; repealed subsections `729(4)` and `(5)` (`[Repealed, 2008, c. 18, s. 36]`) are properly excluded as supplying no operative rule.

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 25 | 0 | 0 | 2 |
| `actor` | 23 | 2 | 0 | 2 |
| `statement` | 27 | 0 | 0 | 0 |
| `conditions` | 26 | 1 | 0 | 0 |
| `amounts` | 27 | 0 | 0 | 0 |
| `formula` | 27 | 0 | 0 | 0 |
| `overrides` | 27 | 0 | 0 | 0 |
| `defLinks` | 24 | 0 | 0 | 3 |

## Applicability Preflight

- **s. 727:** `[2004-03-31, open)` (`lims:inforce-start-date="2004-03-31"`, `2003, c. 21, s. 16`).
- **s. 728:** `[2003-01-01, open)` (`lims:inforce-start-date="2003-01-01"`, `1995, c. 22, s. 6`).
- **s. 729:** `[2018-10-17, open)` (`lims:inforce-start-date="2018-10-17"`, `2018, c. 16, s. 221`); `ss. 729(4)-(5)` repealed (`2008, c. 18, s. 36`); `CDSA s. 2/44` and `Cannabis Act s. 2/130` verified in EN/FR XML.
- **s. 729.1:** `[2018-12-18, open)` (`lims:inforce-start-date="2018-12-18"`, `2018, c. 21, s. 23`); transitional saving `S.C. 2018, c. 21, s. 38` (deeming former `s. 254(1)` analysts designated under `ss. 320.4(b)(ii)` and `(c)`) verified directly in `C-46.xml` `RelatedOrNotInForce`.
- **s. 729.2:** `[2026-07-18, open)` for offences committed on or after `2026-07-18` (`lims:enacted-date="2026-06-18"`, `lims:inforce-start-date="2026-07-18"`, `2026, c. 19, s. 69`), corroborated directly in `C-46.xml` `RelatedOrNotInForce` (`2026, c. 19, ss. 96, 114`) and `N-5.xml` (`NDA s. 203.73` and `2026, c. 19, ss. 171, 177`).

## Mechanical Layers Run

- `python3 tools/rules_cc-sentencing-procedure-proof-orders.py`: `C-46 cc-sentencing-procedure-proof-orders: 27 rules {'applicationGate': 3, 'definition': 5, 'duty': 3, 'penalty': 2, 'permission': 5, 'power': 8, 'prohibition': 1}; 12 edges (12 resolved, 0 marked unencoded); 31 definition links; 60 prose conditions; 5 combinations; 7 golden kind theorems` — `all quote, override-words and section checks pass`.
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`.
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`.
- `lake env lean CaLaw/Rules/SentencingProofOrders.lean`: passed clean; `grep` for `sorry` and `native_decide` in `CaLaw/` and `Rules/` found 0 matches.
- `python3 tools/accounting.py --rules results/cc-sentencing-procedure-proof-orders-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` (no `accounting-vars` file exists for this block): `27 rules, 8 unaccounted items` — adjudicated as false positives: 4 `T1` flags on `"in the absence of evidence to the contrary"` (`CC-729-1-ADMIT`, `CC-729-1-PROOF`, `CC-729.1-1-ADMIT`, `CC-729.1-1-PROOF`, a rebuttable evidentiary standard rather than an override) and 4 `D1` flags on s. 729.1 rules (`CC-729.1-1-ADMIT`, `CC-729.1-1-PROOF`, `CC-729.1-2`, `CC-729.1-4`, where `s. 729(2)` `CC-729-2` is scoped to s. 729 only and s. 729.1 rules properly link `CC-729.1-2`). Running `accounting.py` against `fra/lois/C-46.xml` raises 1 `quote/T0` false positive (`CC-728-VALID`) because stored `quote` strings are English.
- `python3 tools/comparators.py`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`comparators`, `boundary`, `properties`: `not-applicable`).

## `wrong` Findings (3 fields across 3 rules)

1. **`CC-727-2-EVIDENCE` (`727(2)`) — `conditions` (`wrong`):** Omits the mandatory intervening statutory prerequisite that the court first ask whether the offender was previously convicted before non-admission permits adducing evidence of previous convictions. Anchor: `"ask whether the offender was previously convicted and, if the offender does not admit to any previous convictions, evidence of previous convictions may be adduced"`.
2. **`CC-729-3` (`729(3)`) — `actor` (`wrong`):** Encodes `"the party intending to produce the certificate"` as `actor`, whereas `"No certificate shall be admitted in evidence unless"` / `"Le certificat n’est recevable en preuve que si"` binds the court deciding admissibility (or `"the Act"` for an `applicationGate`), not the producing party who only satisfies a condition precedent if tendering a certificate. Anchor: `"No certificate shall be admitted in evidence unless the party intending to produce it has, before the trial or hearing, as the case may be, given reasonable notice and a copy of the certificate to the party against whom it is to be produced"`.
3. **`CC-729.1-3` (`729.1(3)`) — `actor` (`wrong`):** Same `actor` error as `CC-729-3` (`"the party intending to produce the certificate"` instead of the court/Act bearing the admissibility bar). Anchor: `"No certificate shall be admitted in evidence unless the party intending to produce it has, before the trial or hearing, as the case may be, given reasonable notice and a copy of the certificate to the party against whom it is to be produced"`.

## `contestable` Findings (7 fields across 4 rules)

1. **`CC-729-1-ADMIT` (`729(1)`) — `defLinks` (`contestable`):** Links `CC-716-COURT` via the encoded `actor` (`"the court applying the certificate rule"`), although neither EN nor FR `s. 729(1)` prints `"court"` or `"tribunal"` and sibling `CC-729-1-PROOF` omits `CC-716-COURT`. Anchor: `"is admissible in evidence"`.
2. **`CC-729.1-1-ADMIT` (`729.1(1)`) — `defLinks` (`contestable`):** Links `CC-716-COURT` via the encoded `actor` without `"court"`/`"tribunal"` appearing in `s. 729.1(1)`. Anchor: `"is admissible in evidence"`.
3. **`CC-729.2-4A` (`729.2(4)(a)`) — `kind` & `actor` (`contestable`):** Encoded as `duty` / `"the person applying to vary a civilian order"` following EN `"The application shall be made to"`, whereas FR `"Le tribunal compétent est :"` (matching both marginal notes `"Court of competent jurisdiction"` / `"Tribunal compétent"`) frames `s. 729.2(4)` as a jurisdictional `definition` (`actor: "the Act"`). Anchors: `"Le tribunal compétent est : a) si une ordonnance a été rendue en vertu du paragraphe (1), le tribunal qui a rendu l’ordonnance"` and `"Le tribunal compétent est :"`.
4. **`CC-729.2-4B` (`729.2(4)(b)`) — `kind`, `actor`, & `defLinks` (`contestable`):** Same EN (`duty`) vs FR (`definition` / `"Le tribunal compétent est :"`) tension on `kind` and `actor` as `CC-729.2-4A`; additionally, `defLinks` links `CC-716-COURT` (supported via FR chapeau `"Le tribunal compétent est :"`), whereas `(4)(b)` restricts venue to `"a superior court of criminal jurisdiction"` / `"la cour supérieure de juridiction criminelle"` (a narrower Code s. 2 defined term outside this slice rather than all s. 716 Part XXIII courts). Anchors: `"Le tribunal compétent est :"` and `"a superior court of criminal jurisdiction"`.

## Gap Calls (1) and Escalations (2)

- **Gap call:** `CC-729.2-4B` (`defLinks` and `conditions`) relies on the unencoded Code s. 2 definition of `"superior court of criminal jurisdiction"` and external NDA ss. 130, 203.73(1)–(6) / `S.C. 2026, c. 19, ss. 171, 177` (alongside the slice's named external gaps for s. 2 `offender`, `prosecutor`, `indictment`, `count`, `intimate partner`, `person`, I-21 s. 35 `province`/`person`, s. 785 `summary conviction court`, and downstream ss. 724(3)(e), 730, 731, 732.1, 733.1, 742.3, 742.6, 745(b), 787, 803(2), YCJA ss. 50, 74).
- **Escalations (2):**
  1. `CC-729.2-4A` (`729.2(4)(a)`): `kind="duty"` / `actor="the person applying to vary a civilian order"` (EN `"The application shall be made to"`) vs `kind="definition"` / `actor="the Act"` (FR `"Le tribunal compétent est :"`).
  2. `CC-729.2-4B` (`729.2(4)(b)`): same EN `duty` vs FR `definition` split (which also touches `golden_military_venue`), plus whether `CC-716-COURT` belongs on `(4)(b)` when `(4)(b)` specifies Code s. 2 `"a superior court of criminal jurisdiction"`.

## Against Prior Runs

- **Prior run (`second-reading`, OpenAI Codex GPT-6 family Steward reader, 2026-12-16, `verifications/cc-sentencing-procedure-proof-orders/steward-second-reading-final-2026-12-16.json`):** Initially found 201 `ok`, 4 `wrong`, 6 `missing`, 5 `contestable`; after fixes, judged the final export `216 ok, 0 wrong, 0 missing, 0 contestable` across 27 rules (judging `quote` rather than `amounts` among its 8 fields).
- **Disagreements with prior run's final verdicts (10 fields across 7 rules):**
  - `CC-727-2-EVIDENCE` (`conditions`): `wrong` here vs `ok` in prior run (omission of the court's mandatory inquiry step `"ask whether the offender was previously convicted"`).
  - `CC-729-3` (`actor`): `wrong` here vs `ok` in prior run (`"the party intending to produce the certificate"` vs the court/Act bearing `"No certificate shall be admitted in evidence unless"`).
  - `CC-729.1-3` (`actor`): `wrong` here vs `ok` in prior run (same admissibility-gate `actor` defect).
  - `CC-729-1-ADMIT` (`defLinks`): `contestable` here vs `ok` in prior run (`CC-716-COURT` absent from s. 729(1) text).
  - `CC-729.1-1-ADMIT` (`defLinks`): `contestable` here vs `ok` in prior run (`CC-716-COURT` absent from s. 729.1(1) text).
  - `CC-729.2-4A` (`kind`, `actor`): `contestable` here vs `ok` in prior run (EN `duty` vs FR `definition` `"Le tribunal compétent est :"`).
  - `CC-729.2-4B` (`kind`, `actor`, `defLinks`): `contestable` here vs `ok` in prior run (EN `duty` vs FR `definition`, and `CC-716-COURT` vs Code s. 2 `"superior court of criminal jurisdiction"`).
- **Earlier run's not-checked items covered here:** `Layer 4 independent model-family judging` (Google Gemini independently judging an OpenAI-drafted/second-read block).

## Corporate, CBCA, and Securities Intersections

- Criminal Code Part XXIII sentencing proof and contact-order procedure (`ss. 727–729.2`); `s. 727(4)` (`CC-727-4-INQUIRE`, `CC-727-4-INCREASE`) governs enhanced-punishment inquiries for non-appearing `organizations` (`CC-2-ORG`) tried under `s. 623`, which applies to corporate bodies generally, with no direct CBCA or provincial Securities Act rule intersections in `ss. 727–729.2`.

## Not Checked

*(5-item fixed menu from `docs/lawyer-agent.md`: **French version** was checked in full across all 27 rules against `fra/lois/C-46.xml`; the remaining 4 items apply.)*

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

All mechanical checks (`rules_cc-sentencing-procedure-proof-orders.py`, `check_golden.py --committed-only`, `check_counts.py`, `lake env lean CaLaw/Rules/SentencingProofOrders.lean`, `sorry`/`native_decide` scan) pass cleanly, and 20 of 27 rules (206 of 216 fields) are `ok` bilingually. However, independent cross-family Google Gemini judging identifies **3 `wrong` defects** (`CC-727-2-EVIDENCE` `conditions` omitting the court's prior-conviction inquiry step, and `CC-729-3` / `CC-729.1-3` `actor` naming the producing party instead of the court/Act) and **7 `contestable` points** (`CC-729-1-ADMIT` and `CC-729.1-1-ADMIT` `defLinks`, and `CC-729.2-4A`/`4B` EN-vs-FR `duty`/`definition` framing and `CC-716-COURT` link). No rules were modified; any fixes belong in a separate pull request.

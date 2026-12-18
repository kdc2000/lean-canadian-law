# Verification Run — `cc-sentencing-procedure-impact-statements` (Google Gemini, Cross-Family Bilingual, 2026-12-18)

- **Block:** `cc-sentencing-procedure-impact-statements` (Victim and community impact statements, *Criminal Code*, R.S.C. 1985, c. C-46, Part XXIII: ss. 722–722.2)
- **Claim issue / statement hash:** `#1291` / `stmt-bf97569f`
- **Layer:** `cross-family-judge` (`docs/rules-blocks.json` on `upstream/main` records a same-family OpenAI Codex GPT-6 `second-reading` run noting the drafter is also OpenAI Codex GPT-6 family; this independent blind bilingual run uses Google Gemini)
- **Model family and version:** Google Gemini (`Gemini 4 Hydrogen (High)` runner across all 25 rules; isolated `Gemini Pro` statutory advisor seeing only the draft rules, EN/FR XML, `docs/rule-shape.md`, `docs/error-patterns.md`, and `docs/lawyer-agent.md`)
- **Date:** 2026-12-18
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`, *Criminal Code* (C-46) English (`eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and French (`fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` `2026-07-18`, `lims:current-date` `2026-07-21`
- **Raw verdicts:** `verifications/cc-sentencing-procedure-impact-statements/google-gemini-4-hydrogen-2026-12-18.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 25 of 25 (14 `ok` on all 8 fields; 3 rules carry `wrong` defects; 9 rules carry `contestable` points, including 1 rule carrying both `wrong` and `contestable`)
- **Fields judged:** 200 (`ok`: 183, `wrong`: 3, `missing`: 0, `contestable`: 14)
- **Anchor verification:** 0 failures (all 17 `wrong` and `contestable` verdicts mechanically verified as normalized verbatim substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 10 `agree`, 13 `diverge-shared-meaning`, 2 `diverge-escalate` (all 25 of 25 rules checked against official FR `fra/lois/C-46.xml`)
- **Scope completeness check:** All three sections in scope (`722`, `722.1`, `722.2`) and every subsection/paragraph (`722(1)`–`(9)`, `722.1`, `722.2(1)`–`(6)`) are encoded across the 25 rules.

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 23 | 0 | 0 | 2 |
| `actor` | 24 | 1 | 0 | 0 |
| `statement` | 19 | 0 | 0 | 6 |
| `conditions` | 19 | 2 | 0 | 4 |
| `amounts` | 25 | 0 | 0 | 0 |
| `formula` | 25 | 0 | 0 | 0 |
| `overrides` | 23 | 0 | 0 | 2 |
| `defLinks` | 25 | 0 | 0 | 0 |

## Applicability Preflight

- **ss. `722(1)`–`(4)`, `(5)(a)`, `(5)(c)`, `(5)(d)`, `(6)`, `(8)`, `(9)` and ss. `722.2(1)`, `(2)`, `(3)(a)`, `(3)(c)`, `(3)(d)`, `(5)`:** `[2015-07-23, open)` (`lims:inforce-start-date="2015-07-23"`, `2015, c. 13, ss. 25–26`); `C-46.xml` `RelatedOrNotInForce` (`2015, c. 13, s. 43`) preserves pre-2015-07-23 s. 722 for statements filed before that day.
- **ss. `722(5)(b)`, `(7)` and ss. `722.2(1.1)`, `(1.2)`, `(3)(b)`, `(4)`, `(6)`:** `[2026-07-18, open)` (`lims:enacted-date="2026-06-18"`, `lims:inforce-start-date="2026-07-18"`, `2026, c. 19, ss. 66–67`); `C-46.xml` `RelatedOrNotInForce` (`2026, c. 19, ss. 96, 112`) expressly applies ss. 722 and 722.2 as amended to any matter or proceeding ongoing on commencement day (`2026-07-18`).
- **s. `722.1`:** `[2003-01-01, open)` (`lims:inforce-start-date="2003-01-01"`, `1995, c. 22, s. 6; 1999, c. 25, s. 18(Preamble)`).
- **Verified dependencies in XML:** `C-46` ss. `2`, `2.2`, `715.37(4)`, `716`, `730`, `Forms 34.2 & 34.3`; `I-21` ss. `35(1)`, `43`; `Y-1.5` ss. `50`, `74`; `C-23.7` s. `15`.

## Mechanical Layers Run

- `python3 tools/rules_cc-sentencing-procedure-impact-statements.py`: `C-46 cc-sentencing-procedure-impact-statements: 25 rules {'applicationGate': 2, 'duty': 17, 'permission': 2, 'power': 4}; 2 edges (2 resolved, 0 marked unencoded); 34 definition links; 45 prose conditions; 2 combinations; 8 golden kind theorems` — `all quote, override-words and section checks pass`.
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`.
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`.
- `lake env lean CaLaw/Rules/SentencingImpactStatements.lean`: passed clean (exit 0); `grep` for `sorry` and `native_decide` in `CaLaw/` and `Rules/` returned 0 matches.
- `python3 tools/accounting.py --rules results/cc-sentencing-procedure-impact-statements-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 25 rules, 0 unaccounted items` (exit 0). Running against `fra/lois/C-46.xml` produces 1 `quote/T0` false positive on unsubsectioned `CC-722.1-COPY` because the stored `quote` is English; anchoring `CC-722.1-COPY` with the French text of `s. 722.1` yields `accounting: 25 rules, 0 unaccounted items` (exit 0).
- `python3 tools/comparators.py`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`comparators`, `boundary`, `properties`: `not-applicable`).

## `wrong` Findings (3 fields across 3 rules)

1. **`CC-722-6A` (`722(6)(a)`) — `actor` (`wrong`):** Encodes `actor` as `"the victim presenting the statement"`, narrowing the enacted `"the victim"` / `"la victime"`. Unlike paragraph `(6)(b)` (`"if the statement is presented by someone acting on the victim's behalf"`), paragraph `(6)(a)` applies `"During the presentation"` without requiring the victim personally to be the presenter (e.g., if a `s. 2.2` representative presents or `(5)(d)` another manner is used while the victim attends). Anchor: `"During the presentation (a) the victim may have with them a photograph of themselves taken before the commission of the offence"`.
2. **`CC-722-5C` (`722(5)(c)`) — `conditions` (`wrong`):** `conditions[1]` drops `"behind"` / `"derrière"`, replacing `"behind a screen or other device"` with `"uses a screen or another device"` (altering a physical visual-barrier requirement into generic screen use), and replaces `"the victim"` (`"lui"`) with `"the presenter"`. Anchor: `"reading it outside the court room or behind a screen or other device that would allow the victim not to see the offender"`.
3. **`CC-722.2-3C` (`722.2(3)(c)`) — `conditions` (`wrong`):** `conditions[1]` drops `"behind"` / `"derrière"`, replacing `"behind a screen or other device"` with `"uses a screen or another device"` (and substitutes `"the presenter"` for `"the individual"`). Anchor: `"reading it outside the court room or behind a screen or other device that would allow the individual not to see the offender"`.

## `contestable` Findings (14 fields across 9 rules)

1. **`CC-722-4` (`722(4)`) — `statement` (`contestable`):** Silently adopts FR definite `"le programme"` (`"the program"`) over EN indefinite `"a program"` without noting the difference, whereas EN `"a program"` allows a province to designate more than one program. Anchor: `"established by a program designated for that purpose by the lieutenant governor in council of the province in which the court is exercising its jurisdiction"`.
2. **`CC-722-5C` (`722(5)(c)`) — `statement` (`contestable`):** Substitutes `"the presenter"` for `"the victim"` (`"lui"` = `"la victime"`), which diverges if a `s. 2.2` representative presents while the victim attends, and appends `"The separate outside-courtroom safeguards apply."` without citing `s. 722(7)`. Anchor: `"that would allow the victim not to see the offender"`.
3. **`CC-722-7` (`722(7)`) — `kind`, `conditions`, `overrides` (`contestable`):**
   - `kind`: Encoded as `applicationGate` gating `722(5)(c)`, whereas `"The victim shall not present the statement outside the court room unless..."` / `"La victime ne peut présenter la déclaration à l'extérieur de la salle d'audience que si..."` is drafted as a conditional `prohibition` that also reaches outside-room presentation under `722(5)(d)`. Anchor: `"The victim shall not present the statement outside the court room unless arrangements are made"`.
   - `conditions`: Encodes positive `"unless"` prerequisites matching an `applicationGate` reading (inverting polarity under a `prohibition` reading), and `conditions[2]` silently adopts FR `"son avocat"` (`"their counsel"`) over EN generic `"counsel"`. Anchor: `"unless arrangements are made for the offender and the judge or justice to watch the presentation by means of closed-circuit television or videoconference and the offender is permitted to communicate with counsel while watching the presentation"`.
   - `overrides`: Targets only `722(5)(c)` with `exception` (`words: "shall not present"`), omitting possible reach to outside-room presentation under `722(5)(d)` and reflecting the `docs/rule-shape.md` (`exception`) vs Error Pattern 44 (`subjectTo`) tension. Anchor: `"The victim shall not present the statement outside the court room"`.
4. **`CC-722-8` (`722(8)`) — `statement` & `conditions` (`contestable`):**
   - `statement`: Compresses `"the determination referred to in subsection (1)"` / `"la détermination ou la décision prévue au paragraphe (1)"` to `"the decision in subsection (1)"`, dropping `"determination"` / `"la détermination ou"` and clashing with `conditions[0]` (`"a determination"`). Anchor: `"relevant to the determination referred to in subsection (1)"`.
   - `conditions`: `conditions[1]` (`"Its assessment of relevance governs which portions it takes into account; it disregards all other portions."`) restates the operative duty itself inside `conditions` rather than stating a statutory trigger, carve-out, or extent limit. Anchor: `"shall take into account the portions of the statement that it considers relevant to the determination referred to in subsection (1) and disregard any other portion"`.
5. **`CC-722-9` (`722(9)`) — `statement` (`contestable`):** Silently encodes EN `"any other evidence concerning any victim of the offence"` without noting FR `"tout élément de preuve qui concerne la victime"`, which omits `"other"` (`"autre"`) and `"of the offence"` and uses definite singular `"la victime"`. Anchor: `"tout élément de preuve qui concerne la victime"`.
6. **`CC-722.2-1.2` (`722.2(1.2)`) — `conditions` (`contestable`):** `conditions[1]` inserts `"other"` (`"or other evidence to be presented under subsection (6)"`), importing `"other"` from EN `s. 722.2(6)` when neither EN nor FR `s. 722.2(1.2)` (nor FR `s. 722.2(6)`) contains `"other"`. Anchor: `"to present evidence in accordance with subsection (6)"`.
7. **`CC-722.2-2` (`722.2(2)`) — `statement` (`contestable`):** Silently adopts FR definite `"le programme"` (`"the program"`) over EN indefinite `"a program"`. Anchor: `"established by a program designated for that purpose by the lieutenant governor in council of the province in which the court is exercising its jurisdiction"`.
8. **`CC-722.2-4` (`722.2(4)`) — `kind`, `conditions`, `overrides` (`contestable`):** Same `applicationGate` vs conditional `prohibition` split, condition polarity + FR `"son avocat"` (`"their counsel"`), and `722.2(3)(c)`-only vs `(3)(d)` override scope issues as `CC-722-7`. Anchors: `"The individual making the statement shall not present it outside the court room unless arrangements are made"`, `"unless arrangements are made for the offender and the judge or justice to watch the presentation by means of closed-circuit television or videoconference and the offender is permitted to communicate with counsel while watching the presentation"`, and `"The individual making the statement shall not present it outside the court room"`.
9. **`CC-722.2-6` (`722.2(6)`) — `statement` (`contestable`):** Silently encodes EN `"any other evidence concerning the community"` without noting FR `"tout élément de preuve qui concerne la collectivité"` (omitting `"other"` / `"autre"`). Anchor: `"tout élément de preuve qui concerne la collectivité"`.

## Gap Calls and Escalations (4)

- **Gap calls:** Named external Code s. 2 definitions (`offender`, `prosecutor`, `counsel`, `justice`, `videoconference`, `writing`), `clerk of the court`, Code s. `2.2` victim representative rules (`2.2(1)`–`(2)`), `s. 715.37(4)` remediation adaptations, `s. 730` discharges, Part XXVIII `Forms 34.2` and `34.3`, `I-21` s. 35(1) (`lieutenant governor in council`, `province`), provincial LGIC program designations/procedures, and undefined statutory terms (`community`, `support animal`).
- **Escalations (4):**
  1. `CC-722-7` (`722(7)`): `applicationGate` (`exception` to `722(5)(c)`) vs conditional `prohibition` (reaching any outside-room presentation including `722(5)(d)`, inverting safeguard polarity).
  2. `CC-722.2-4` (`722.2(4)`): `applicationGate` (`exception` to `722.2(3)(c)`) vs conditional `prohibition` (reaching `722.2(3)(d)` as well, inverting safeguard polarity).
  3. `CC-722-9` (`722(9)`): EN `"any other evidence concerning any victim of the offence"` vs FR `"tout élément de preuve qui concerne la victime"` (whether non-compliant statements are excluded by `"other"`, and whether FR singular `"la victime"` narrows or matches EN `"any victim of the offence"`).
  4. `CC-722.2-6` (`722.2(6)`): EN `"any other evidence concerning the community"` vs FR `"tout élément de preuve qui concerne la collectivité"` (same `"other"` vs unqualified `"tout élément de preuve"` question).

## Against Prior Runs

- **Prior run (`second-reading`, OpenAI Codex GPT-6 family Steward reader, 2026-12-16, `verifications/cc-sentencing-procedure-impact-statements/steward-second-reading-final-2026-12-16.json`):** Initially found `191 ok, 1 wrong, 4 missing, 4 contestable` (`CC-722-4` `statement` missing, `CC-722-7` `statement`/`conditions` contestable, `CC-722-8` `statement` wrong / `conditions` missing, `CC-722.2-1` `conditions` missing, `CC-722.2-2` `statement` missing, `CC-722.2-4` `statement`/`conditions` contestable). After fixes, judged the final rules `200 ok, 0 wrong, 0 missing, 0 contestable` across all 25 rules (evaluating `quote` in place of `amounts` among its 8 fields).
- **Disagreements with prior run's final verdicts (17 fields across 11 rules):**
  - `CC-722-4` (`statement`): `contestable` here vs `ok` in prior run (`"the program"` adopts FR `"le programme"` without noting EN `"a program"`).
  - `CC-722-5C` (`conditions`, `statement`): `wrong` (`conditions`) and `contestable` (`statement`) here vs `ok` in prior run (`conditions[1]` drops `"behind"` / `"derrière"`, using `"uses a screen or another device"`, and substitutes `"the presenter"` for `"the victim"`).
  - `CC-722-6A` (`actor`): `wrong` here vs `ok` in prior run (`"the victim presenting the statement"` narrows enacted `"the victim"` / `"la victime"`).
  - `CC-722-7` (`kind`, `conditions`, `overrides`): `contestable` on all three here vs `ok` in prior run (`applicationGate` vs conditional `prohibition`, positive vs negative condition polarity + FR `"son avocat"`, and `722(5)(c)`-only vs `(5)(d)` override scope).
  - `CC-722-8` (`statement`, `conditions`): `contestable` on both here vs `ok` in prior run (`"decision"` drops EN `"determination"` / FR `"la détermination ou"`, and `conditions[1]` restates the operative duty inside `conditions`).
  - `CC-722-9` (`statement`): `contestable` here vs `ok` in prior run (unrecorded EN `"any other evidence concerning any victim of the offence"` vs FR `"tout élément de preuve qui concerne la victime"`).
  - `CC-722.2-1.2` (`conditions`): `contestable` here vs `ok` in prior run (`conditions[1]` inserts `"other"` before `"evidence"`, absent from EN & FR `722.2(1.2)` and FR `722.2(6)`).
  - `CC-722.2-2` (`statement`): `contestable` here vs `ok` in prior run (`"the program"` adopts FR `"le programme"` without noting EN `"a program"`).
  - `CC-722.2-3C` (`conditions`): `wrong` here vs `ok` in prior run (`conditions[1]` drops `"behind"` / `"derrière"`, using `"uses a screen or another device"`).
  - `CC-722.2-4` (`kind`, `conditions`, `overrides`): `contestable` on all three here vs `ok` in prior run (same `applicationGate` vs `prohibition`, condition polarity + `"their counsel"`, and `722.2(3)(c)`-only override scope issues).
  - `CC-722.2-6` (`statement`): `contestable` here vs `ok` in prior run (unrecorded EN `"any other evidence"` vs FR `"tout élément de preuve"`).
- **Earlier run's not-checked items covered here:** `Layer 4 independent model-family judging` (Google Gemini independently judging an OpenAI-drafted/second-read block); additionally, `C-46.xml` `RelatedOrNotInForce` was directly verified to contain `2015, c. 13, s. 43` and `2026, c. 19, ss. 96, 112` (the prior run noted annual-statute transition clauses were not in its packet).

## Corporate, CBCA, and Securities Intersections

- Criminal Code Part XXIII sentencing procedure (`ss. 722–722.2`). Applies to sentencing and `s. 730` discharge proceedings for any offence (though `s. 730` discharges exclude `organizations` under `s. 730(1)`, victim and community impact statements under `ss. 722` and `722.2` apply at sentencing of corporate/organizational offenders as well, and `s. 715.37(4)` adapts `ss. 722–722.2` for remediation agreements with organizations). No direct CBCA or provincial Securities Act rule intersections appear in `ss. 722–722.2`.

## Not Checked

*(5-item fixed menu from `docs/lawyer-agent.md`: **French version** was checked in full across all 25 rules against `fra/lois/C-46.xml`; the remaining 4 items apply.)*

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

All mechanical checks (`rules_cc-sentencing-procedure-impact-statements.py`, `check_golden.py --committed-only`, `check_counts.py`, `lake env lean CaLaw/Rules/SentencingImpactStatements.lean`, `sorry`/`native_decide` scan, and EN/FR-anchored `accounting.py`) pass cleanly, and 14 of 25 rules (183 of 200 fields) are `ok` bilingually. Independent cross-family Google Gemini judging identifies **3 `wrong` defects** (`CC-722-6A` `actor` narrowing `"the victim"` to `"the victim presenting the statement"`, and `CC-722-5C` / `CC-722.2-3C` `conditions` dropping `"behind"` / `"derrière"` and changing `"behind a screen or other device"` to `"uses a screen or another device"`) and **14 `contestable` points** across 9 rules (`CC-722-7` and `CC-722.2-4` `applicationGate` vs `prohibition` kind/polarity/override reach, `CC-722-9` and `CC-722.2-6` unnoted EN `"other evidence"` vs FR `"tout élément de preuve"`, `CC-722-8` `statement`/`conditions`, `CC-722-5C` `statement`, `CC-722-4` and `CC-722.2-2` `"the program"` vs EN `"a program"`, and `CC-722.2-1.2` `conditions` inserting `"other"`). No rules were modified; any fixes belong in a separate pull request.

# cc-case-management-judge: cross-family-judge run, 2026-12-18

- **Block:** `cc-case-management-judge` — *Case management judge* (`Criminal Code`, C-46, Part XVIII.1, ss. 551.1–551.7)
- **Statement hash:** `stmt-a847547d` (Claim #1639)
- **Layer:** `cross-family-judge` (Layer 4 blind bilingual verification; drafter recorded on `main` in `docs/rules-blocks.json` `notes` as OpenAI Codex GPT-6 Luna, 2026-12-18)
- **Same family as drafter?** No (Google Gemini vs. OpenAI Codex)
- **Judge of record:** independent blind bilingual lawyer agent, Google Gemini (Google Gemini 4 Hydrogen (High) runner; isolated Pro adjudicator subagent on escalated statutory calls), 2026-12-18
- **Date:** 2026-12-18
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code `C-46` English and French; `lims:pit-date 2026-07-18`, `lims:current-date 2026-07-21`; EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`
- **Scope:** 25 of 25 rules, 200 of 200 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`), English and French bilingual pass (*R. v. Daoust*) on all 25 rules, plus s. 2 definitions (`CcAppealsSupremeCourt` and `CcJuryQualificationsEmpanelling` slices and `C-46.xml` s. 2) and s. 599(1).
- **Raw verdicts:** [`google-gemini-4-hydrogen-high-2026-12-18.json`](google-gemini-4-hydrogen-high-2026-12-18.json)

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV`
- `python3 tools/rules_cc-case-management-judge.py`: `cc-case-management-judge: 25 rules ({'applicationGate': 2, 'definition': 2, 'duty': 12, 'permission': 1, 'power': 8}); 3 override edges (1 resolved inside the block, 2 marked unencoded); 18 definition links; 0 formulas; 3 combinations; 5 golden cases (3 pre-draft fact patterns, 2 applicability-boundary cases) | all quote, override-words and section checks pass`
- `python3 tools/accounting.py --rules results/cc-case-management-judge-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 25 rules, 0 unaccounted items` *(note: `accounting.py` only inspects definitions defined inside the block's own JSON and does not audit `defLinks` to imported `s. 2` definitions)*
- `python3 tools/comparators.py --rules results/cc-case-management-judge-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`
- `lake env lean CaLaw/Rules/CcCaseManagementJudge.lean`: exited with code 0
- `lake build CaLaw`: `Build completed successfully (243 jobs)`
- `rg -n "\bsorry\b|\bnative_decide\b" CaLaw/ Rules/`: no matches

## Result

| Class | Fields |
|---|---|
| `ok` | 174 |
| `wrong` | 8 |
| `missing` | 11 |
| `contestable` | 7 |

Rules right on all 8 fields: **10 of 25** (`CC-551.1-4`, `CC-551.2`, `CC-551.4-1`, `CC-551.4-2`, `CC-551.6-1`, `CC-551.6-2`, `CC-551.7-2`, `CC-551.7-5`, `CC-551.7-6`, `CC-551.7-7`). Verbatim XML anchor failures: **0**.

Defects by field:
- `kind`: 1 `wrong`
- `actor`: 1 `wrong`
- `statement`: 3 `wrong`
- `conditions`: 8 `missing`, 1 `contestable`
- `amounts`: 0
- `formula`: 0
- `overrides`: 1 `wrong`, 1 `missing`, 2 `contestable`
- `defLinks`: 2 `wrong`, 2 `missing`, 4 `contestable`

Bilingual pass (25 rules): **13** `agree`, **12** `diverge-shared-meaning`, **0** `diverge-escalate`. Gap calls: **15** (across 9 rules). Escalations: **3**.

## Findings

| Rule | Field | Verdict | Class / Pattern | Reason |
|---|---|---|---|---|
| `CC-551.1-1` | `defLinks` | `contestable` | Pattern #19 / #17 (`CC-2-PERSON`) | Carries `CC-2-PERSON` alongside `CC-2-PROSECUTOR` and `CC-2-PROVINCIAL-COURT-JUDGE`, though neither `"every one"`, `"person"`, nor `"owner"` appears in `551.1(1)` (escalated on `"and similar expressions"` for `"accused"`). |
| `CC-551.1-2` | `defLinks` | `contestable` | Pattern #19 / #17 (`CC-2-PERSON`) | Carries `CC-2-PERSON` alongside `CC-2-PROSECUTOR` and `CC-2-COUNSEL` without `"every one"`, `"person"`, or `"owner"` in `551.1(2)` (see escalation). |
| `CC-551.3-1` | `statement` | `wrong` | Pattern #23 / #38 | Summarizes para. `(h)` as `"ordering a territorial-division change in cases under subsection 599(1)"`, omitting the express geographic restriction `"in the same province"` (`"dans une circonscription territoriale de la même province"`). |
| `CC-551.3-1` | `conditions` | `missing` | Patterns #32, #50, #23 | Omits chapeau purpose `"in order to assist in promoting a fair and efficient trial"`, para. `(g)` scope `"any issues that can be decided before that stage"` (narrowed to `"listed issues"`), para. `(g)(vi)` trigger `"when there is more than one accused"`, and para. `(h)` prerequisites `"in each case set out in subsection 599(1)"` and `"in the same province"`. |
| `CC-551.3-1` | `overrides` | `wrong` | Pattern #52 (`docs/rule-shape.md`) | Targets `"551.7"` with `targetEncoded: false` for `"subject to section 551.7"`, leaving `CC-551.3-1` disconnected from the encoded `551.7(1)`–`(11)` rules inside this slice. |
| `CC-551.3-1` | `defLinks` | `wrong` | Pattern #19 | Links `CC-2-PROVINCIAL-COURT-JUDGE` even though `"provincial court judge"` / `"juge de la cour provinciale"` never appears in `551.3(1)` (also carries `CC-2-PERSON`). |
| `CC-551.3-2` | `conditions` | `missing` | Patterns #30, #32 | `conditions` is `[]`, omitting `"for the purpose of exercising the power referred to in paragraph (1)(g)"` / `"en vue d'exercer le pouvoir prévu à l'alinéa (1)g)"`. |
| `CC-551.3-3` | `conditions` | `missing` | Patterns #42, #32 | Conditional `definition` has `conditions: []`, omitting `"When the case management judge exercises the power referred to in paragraph (1)(g)"` / `"Il exerce ce pouvoir, le cas échéant"`. |
| `CC-551.3-3` | `overrides` | `contestable` | `docs/rule-shape.md` (`deeming`) | `"he or she is doing so at trial"` lacks `"deemed"`/`"réputé"` words yet operates as a legal-fiction characterization; escalated on whether a `deeming` edge (`targetEncoded: false`) is required. |
| `CC-551.3-4` | `defLinks` | `contestable` | Pattern #19 / #17 (`CC-2-PERSON`) | Carries `CC-2-PERSON` for `"the parties"` while sibling rules using `"the parties"` (`CC-551.4-1`, `CC-551.7-5`, `CC-551.7-7`) omit it (see escalation). |
| `CC-551.5` | `conditions` | `contestable` | Pattern #30 (`docs/rule-shape.md`) | `conditions` is `[]`, omitting `"subject to adjournment by the court"` / `"Sous réserve d'ajournement par le tribunal"` (already recorded in `overrides` as `subjectTo`; escalated). |
| `CC-551.7-1` | `conditions` | `missing` | Pattern #32 | Omits the initiation trigger `"on application by the prosecutor or the accused or on his or her own motion"` (contrast `CC-551.1-1`). |
| `CC-551.7-1` | `defLinks` | `missing` | Pattern #17 | `defLinks` is `[]`, omitting `CC-2-PROSECUTOR` despite `"by the prosecutor"` / `"du poursuivant"` in `551.7(1)`. |
| `CC-551.7-2B` | `defLinks` | `contestable` | Pattern #19 / #17 (`CC-2-PERSON`) | Carries `CC-2-PERSON` alongside `CC-2-PROSECUTOR` and `CC-2-COUNSEL` without `"every one"`, `"person"`, or `"owner"` in `551.7(2)(b)` (see escalation). |
| `CC-551.7-3` | `conditions` | `missing` | Pattern #50 | Omits para. `(d)` branch condition `"if the trials are being held in different territorial divisions"` / `"si les procès visés se tiennent dans des circonscriptions territoriales différentes"`. |
| `CC-551.7-4` | `overrides` | `missing` | Patterns #36, #101 | `applicationGate` has `overrides: []`, omitting its gate edge (`exception` or `subjectTo`) targeting encoded `CC-551.7-3` (`"551.7(3)"`) for `"However, the order may only be made..."`. |
| `CC-551.7-8` | `kind` | `wrong` | Pattern #39 | Bundles two distinct norms into one `power` rule: statutory warrant/authority of the order for sheriffs, prison keepers, and peace officers, and the sheriff's discretionary appointment power. |
| `CC-551.7-8` | `actor` | `wrong` | Pattern #39 | Joins two actors with a semicolon (`"the order, as authority for all sheriffs, prison keepers and peace officers; a sheriff for the appointment power"`) and names `"the order"` as an actor. |
| `CC-551.7-8` | `statement` | `wrong` | Pattern #39 + bilingual omission | Merges both norms and omits the second-clause French divergence `"à toute prison desservant la circonscription territoriale"` ('any prison serving the territorial division') vs. EN `"a prison for the territorial division"`. |
| `CC-551.7-8` | `defLinks` | `wrong` | Pattern #19 | Links `CC-2-PERSON` despite no `"every one"`/`"person"`/`"owner"` and a physical prisoner-conveyance context (`"convey the accused to a prison"`) inapplicable to Her Majesty or an organization. |
| `CC-551.7-9` | `statement` | `wrong` | Pattern #23 + Pattern #24 inconsistency | Omits the judicial capacity `"as a trial judge"` (`"à titre de juge qui préside le procès"`) and silently omits FR `"tous les pouvoirs"` ('all the powers') vs. EN `"the powers"` (contrast `CC-551.6-2`). |
| `CC-551.7-9` | `conditions` | `missing` | Patterns #30, #32 | `conditions` is `[]`, omitting `"as a trial judge and for the purpose of adjudicating the issue at the joint hearing"` (contrast `CC-551.6-2`). |
| `CC-551.7-10` | `conditions` | `missing` | Patterns #42, #32 | Conditional `definition` has `conditions: []`, omitting `"When the judge adjudicates the issue"` / `"La question ainsi tranchée"`. |
| `CC-551.7-10` | `overrides` | `contestable` | `docs/rule-shape.md` (`deeming`) | Same `deeming`-edge escalation as `CC-551.3-3`. |
| `CC-551.7-11` | `conditions` | `missing` | Pattern #50 | Omits the document-return trigger `"in the case of a trial for which an indictment, information or writings were transmitted by an officer under subsection (6)"`. |
| `CC-551.7-11` | `defLinks` | `missing` | Pattern #17 | `defLinks` is `[]`, omitting `CC-2-IND` despite `"an indictment, information or writings"` / `"un acte d'accusation, une dénonciation ou des écrits"` (contrast `CC-551.7-6`). |

## Escalations

1. **`CC-2-PERSON` on `"accused"` / `"parties"` (`CC-551.1-1`, `CC-551.1-2`, `CC-551.3-4`, `CC-551.7-2B`):** Reading A treats `"accused"` and `"parties"` as `"similar expressions"` under s. 2 (`"every one, person and owner, and similar expressions, include Her Majesty and an organization"`), which would also require adding `CC-2-PERSON` to `CC-551.4-1`, `CC-551.5`, `CC-551.7-1`, `CC-551.7-3`, `CC-551.7-5`, and `CC-551.7-7`. Reading B restricts `defLinks` to direct uses of the s. 2 headwords (`every one`, `person`, `owner`), making the standalone `CC-2-PERSON` links surplus under Pattern #19 (while `CC-2-PROSECUTOR` already links `CC-2-PERSON` transitively). Either way, `CC-551.7-8` (`"convey the accused to a prison"`) is surplus.
2. **`deeming` override edge on ss. `551.3(3)` and `551.7(10)` (`CC-551.3-3`, `CC-551.7-10`):** Reading A treats `"is doing so at trial"` / `"en est une tranchée au procès"` as a declarative status `definition` with `overrides: []` because neither text uses `"deemed"` or `"réputé"`. Reading B treats it as a functional legal fiction under `docs/rule-shape.md` requiring a `deeming` edge (`targetEncoded: false`).
3. **Internal carve-out in `conditions` on `CC-551.5`:** Reading A accepts `conditions: []` because `"subject to adjournment by the court"` is already encoded in `overrides` (`subjectTo`) and `"Even if..."` is concessive. Reading B requires repeating `"subject to adjournment by the court"` in `conditions` under `docs/rule-shape.md` and Pattern #30 (matching `CC-551.3-1`).

## Against prior runs

- **Prior run:** blind second reading by OpenAI Codex GPT-6 Luna (`2026-12-18`, summarized in `docs/rules-blocks.json` `notes`; no raw verification file existed in `verifications/`).
- **Disagreements:** The prior final reread reported `"no remaining wrong or missing fields"` across 175 judged fields (leaving 8 `defLinks` `contestable` because the reader was restricted to ss. 551.1–551.7 and could not inspect s. 2). This cross-family run covered all 200 fields including s. 2 `defLinks` and found **8 `wrong`**, **11 `missing`**, and **7 `contestable`** fields across 15 rules (detailed in the Findings table above).

## Not checked

- `case law`: judicial standards (`necessary for the proper administration of justice`, `fair and efficient trial`, `interests of justice`), Charter applications (`551.3(1)(g)(iii)`), and appeal/certiorari effects of `"at trial"` (`551.3(3)`, `551.7(10)`).
- `guidance divergence`: none consulted (no administrative guidance counterpart comparable to CRA folios for the Criminal Code).
- `provisions outside the closure`: `s. 599(1)` (inspected for context only), Charter, court adjournment and trial-judge powers outside Part XVIII.1, `Interpretation Act` s. 43 savings for proceedings spanning the 2019-09-19 repeal of `s. 551.1(3)`, `S.C. 2011, c. 16` / `SI/2011-62` and `S.C. 2019, c. 25, s. 406` (not present in `src-data/laws-lois-xml`), and unencoded s. 2 terms (`territorial division`, `writing`, `peace officer`, `prison`).
- `versions after the pinned date`: pinned to `lims:pit-date 2026-07-18` / `lims:current-date 2026-07-21`.

*(Note: `French version` WAS checked on all 25 rules.)*

## Bottom line

10 of 25 rules pass all 8 fields cleanly; 15 rules have defects or contested calls (8 `wrong`, 11 `missing`, 7 `contestable`), anchored to verbatim English and French XML text. Under the generator/verifier separation rule, no rule or slice file was edited in this verification run; fixes travel in a separate PR.

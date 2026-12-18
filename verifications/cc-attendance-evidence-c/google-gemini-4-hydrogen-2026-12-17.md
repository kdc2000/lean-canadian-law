# Verification Run — `cc-attendance-evidence-c` (Google Gemini, Cross-Family Bilingual, 2026-12-17)

- **Block:** `cc-attendance-evidence-c` (Attendance evidence C, *Criminal Code*, C-46, Part XXII, ss. 715–715.2)
- **Statement hash:** `stmt-8f0e6a1e`
- **Layer:** `cross-family-judge` (block registry on `upstream/main` records the earlier second-reading run as `OpenAI Codex GPT-6 family, same family as drafter`, establishing OpenAI Codex GPT-6 as the drafter's family; this independent blind bilingual run uses Google Gemini)
- **Model:** Google Gemini (`Gemini 4 Hydrogen (High)` runner across all 15 rules; isolated `Gemini Pro` advisor second reading seeing only packet data, official EN/FR XML, `docs/rule-shape.md`, and `docs/error-patterns.md`)
- **Date:** 2026-12-17
- **Source version:** *Criminal Code* (C-46), `eng/acts/C-46.xml` (SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`) and `fra/lois/C-46.xml` (SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`), `lims:pit-date` 2026-07-18 (`lims:current-date` 2026-07-21), `in-force="yes"`, Justice Canada `laws-lois-xml` pin `855cdfc65207a6906c414e09a77d7f93267c5356`; external dependency checks on C-46 ss. 2, 183, 537, 540 and *Interpretation Act* (I-21) s. 43 (`lims:pit-date` 2024-11-27, `lims:current-date` 2025-07-24)
- **Raw verdicts:** [`verifications/cc-attendance-evidence-c/google-gemini-4-hydrogen-2026-12-17.json`](google-gemini-4-hydrogen-2026-12-17.json)
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 15 of 15 (5 right on all 8 fields: `CC-715.01-1`, `CC-715.01-3`, `CC-715.01-4`, `CC-715.1-2`, `CC-715.2-2`; 8 rules carry `wrong` or `missing` defects; 4 rules carry `contestable` points)
- **Fields judged:** 120 (`15 × 8`: `ok`: 106, `wrong`: 4, `missing`: 5, `contestable`: 5)
- **Anchor verification:** 0 failures (all `wrong`, `missing`, and `contestable` verdicts, and all 15 `frenchAnchor` strings, mechanically verified as normalized substrings of the official EN or FR XML packet)
- **Bilingual pass (*R. v. Daoust*):** 9 `agree`, 5 `diverge-shared-meaning`, 1 `diverge-escalate` (all 15 of 15 rules checked bilingually)
- **Scope completeness & applicability preflight:** All 15 subsections across `ss. 715, 715.01, 715.1, 715.2` are encoded (`715(1)–(4)`, `715.01(1)–(6)`, `715.1(1)–(2)`, `715.2(1)–(2)`). All four sections have active `in-force` intervals (`s. 715` from `2008-05-29`; `s. 715.01` from `2019-09-19`; `ss. 715.1–715.2` from `2006-01-02`) with no repeal placeholders or `AmendmentsNotInForce` / `RelatedProvisions` notices touching `715–715.2`.

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 15 | 0 | 0 | 0 |
| `actor` | 12 | 3 | 0 | 0 |
| `statement` | 13 | 1 | 0 | 1 |
| `conditions` | 10 | 0 | 4 | 1 |
| `amounts` | 15 | 0 | 0 | 0 |
| `formula` | 15 | 0 | 0 | 0 |
| `overrides` | 11 | 0 | 1 | 3 |
| `defLinks` | 15 | 0 | 0 | 0 |

## Mechanical Layers Run

- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- `python3 tools/rules_cc-attendance-evidence-c.py`: `C-46 cc-attendance-evidence-c: 15 rules {'applicationGate': 3, 'definition': 2, 'permission': 7, 'power': 3}; 25 edges (21 resolved, 4 marked unencoded); 2 definition links; 29 prose conditions; 8 combinations; 5 golden kind theorems` — `all quote, override-words and section checks pass`
- `lake env lean CaLaw/Rules/AttendanceEvidence.lean` (and `lake build CaLaw` before PR): exited 0; 0 `sorry`, 0 `native_decide` in `CaLaw/` or `Rules/`
- `python3 tools/accounting.py --rules results/cc-attendance-evidence-c-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 15 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-attendance-evidence-c-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items` (`comparators`, `boundary`, `properties`: `not-applicable` — block has 0 typed formula rules)

## `wrong` and `missing` Findings (9 fields across 8 rules)

1. **`CC-715-1` (`715(1)`) — `statement` (`wrong`):** Affirmatively restricts admissibility to `"when the prescribed unavailability and presence conditions are established"`, omitting the statutory carve-out `"unless the accused proves that the accused did not have full opportunity to cross-examine the witness"` (Step 4 operative-phrase accounting) and collapsing in-court refusal (`"refuses to be sworn or to give evidence"`) under `"unavailability"`. Anchor: `"unless the accused proves that the accused did not have full opportunity to cross-examine the witness"`.
2. **`CC-715-2` (`715(2)`) — `conditions` (`missing`):** Structured `conditions` omits the essential applicability trigger that the evidence is offered `"in the prosecution of the accused for any other offence"` (`"lors de la poursuite de l’accusé pour toute autre infraction"`), leaving it only in `statement` (Error Pattern 32). Anchor: `"in the prosecution of the accused for any other offence"`.
3. **`CC-715-2.1` (`715(2.1)`) — `conditions` (`missing`):** Structured `conditions` omits `"for the purposes referred to in those subsections"` (`"aux fins visées à ces paragraphes"`), so `conditions` alone fails to tie preliminary-inquiry absence admission to the remaining requirements of ss. `715(1)` and `(2)` (Error Pattern 32). Anchor: `"may be admitted as evidence for the purposes referred to in those subsections"`.
4. **`CC-715-3` (`715(3)`) — `conditions` (`missing`):** Structured `conditions` omits the express statutory scope limit `"For the purposes of this section"` (`"Pour l’application du présent article"`), restricting this deeming rule to s. 715 rather than s. 715.01 or the Act at large (Error Pattern 42). Anchor: `"For the purposes of this section"`.
5. **`CC-715-4` (`715(4)`) — `actor` (`wrong`):** Records `"the trial court"`, whereas s. `715(4)` is a statutory scope exclusion (`"Subsections (1) to (3) do not apply..."`) disapplying `715(3)` (`actor: "the Act"`) as well as `(1)`, `(2)`, and `(2.1)`; the norm-bearer is `"the Act"`. Anchor: `"Subsections (1) to (3) do not apply in respect of evidence received under subsection 540(7)."`.
6. **`CC-715.01-2` (`715.01(2)`) — `actor` (`wrong`) & `overrides` (`missing`):** `actor` records `"the party intending to produce the transcript"`, conflating the party satisfying the notice precondition with `"the trial court"` (barred from receiving the transcript absent notice) or `"the Act"` (conditioning admissibility under FR `"La recevabilité en preuve ... est subordonnée à"`). `overrides` carries an `exception` edge only to `715.01(1)` and omits an `exception` edge to encoded `715.01(4)`, which overrides only `"subsection (1)"` (`"Despite subsection (1)"`) and remains subject to `715.01(2)`'s transcript-notice gate (Error Patterns 18, 36, 52). Anchors: `"No transcript is to be received in evidence unless the party intending to produce it has given to the party against whom it is intended to be produced reasonable notice of that intention together with a copy of the transcript."` and `"No transcript is to be received in evidence unless"`.
7. **`CC-715.01-5` (`715.01(5)`) — `conditions` (`missing`):** Structured `conditions` omits the express statutory scope limit `"For the purposes of this section"` (`"Pour l’application du présent article"`), matching the Pattern 42 omission on `CC-715-3`. Anchor: `"For the purposes of this section"`.
8. **`CC-715.01-6` (`715.01(6)`) — `actor` (`wrong`):** Records `"the trial court"`, whereas s. `715.01(6)` (`"This section does not apply..."`) is a statutory scope exclusion disapplying all of `715.01(1)–(5)`, including `715.01(5)` (`actor: "the Act"`) and `715.01(2)`; the norm-bearer is `"the Act"`. Anchor: `"This section does not apply to any evidence received under subsection 540(7)."`.

## `contestable` Findings (5 fields across 4 rules)

1. **`CC-715-1`, `CC-715.1-1`, `CC-715.2-1` — `overrides` (`contestable` x3):** Each carries a self-targeting `exception` edge (`715(1) -> 715(1)`, `715.1(1) -> 715.1(1)`, `715.2(1) -> 715.2(1)`) for an internal `"unless..."` proviso already captured in `conditions`. Under `docs/rule-shape.md`, internal carve-outs belong in `conditions` while `overrides` targets other rules, though `"unless"` is an exception phrase and resolves inside the slice.
2. **`CC-715.2-1` (`715.2(1)`) — `statement` & `conditions` (`contestable` x2):** `statement` writes `"A recording"` instead of `"A video recording"` (present in EN, FR, and `conditions[2]`), and both `statement` and `conditions[1]` restrict the rule to actual difficulty (FR `"éprouve de la difficulté"`) while reserving `"only possible difficulty"` under EN `"may have difficulty"` pending Layer 6 *R. v. Daoust* adjudication.

## Gap Calls (5) and Escalations (3)

### Gap Calls
1. **C-46 s. 183 (`police officer` / `policier`):** Expressly incorporated external definition (`CC-715.01-1`, `CC-715.01-3`, `CC-715.01-4`), outside the slice and `dependsOn` closure.
2. **C-46 s. 537(1)(j.1) and s. 537(1.02):** Justice-authorized preliminary-inquiry absence and mandatory warning duty (`CC-715-2.1`, `CC-715.01-4`).
3. **C-46 s. 540(7)–(9):** Credible/trustworthy preliminary-inquiry hearsay/recorded evidence route excluded by `CC-715-4` and `CC-715.01-6`.
4. **C-46 s. 2 unencoded procedural terms (`justice` / `juge de paix`, `person`):** Only `CC-2-VICTIM` is in `EXTERNAL_DEFINITIONS`.
5. **Case-law standards outside the statute book:** `"full opportunity"` / `"l’occasion voulue"`, `"absconded"` / `"s’est esquivé"`, `"reasonable notice"`, `"reasonable time"`, `"adopts the contents"`, `"interfere with the proper administration of justice"`, and `"according to law"`.

### Escalations (for Layer 6 Adjudication)
1. **`CC-715.2-1` (`715.2(1)`) — `"may have difficulty"` (EN) vs `"éprouve de la difficulté"` (FR):** Whether *R. v. Daoust* Step 1 narrows the shared meaning to actual difficulty (supporting the rule's reservation of possible-difficulty-only cases) or *Daoust* Step 2 remedial purpose extends to anticipated courtroom difficulty.
2. **`CC-715-1`, `CC-715-3`, `CC-715.01-5` — `"full opportunity"` (EN) vs `"l’occasion voulue"` (FR):** Whether established bilingual equivalence holds or `"l’occasion voulue"` imports a proceeding-relative requisite-opportunity standard distinct from `"full"`.
3. **`CC-715-1`, `CC-715.1-1`, `CC-715.2-1` — Self-targeting `exception` edges:** Whether internal `"unless..."` provisos belong exclusively in `conditions` (`overrides: []`) per `docs/rule-shape.md` or also as reflexive `exception` edges.

## Bilingual Pass Highlights (*R. v. Daoust*)

- **`715.2(1)` (`diverge-escalate`):** EN `"may have difficulty doing so"` vs FR `"éprouve de la difficulté à le faire"`, plus FR `"montrant ... en train de décrire"` (visual depiction) and `"dans son témoignage"`.
- **`715(1)` (`diverge-shared-meaning`):** EN `"evidence"` / `"investigation"` vs FR `"témoignage"` / `"examen"`; `"full opportunity"` vs `"l’occasion voulue"`.
- **`715(2)` (`diverge-shared-meaning`):** EN `"Evidence"` / `"other investigation"` vs FR `"Les dépositions prises"` / `"autre examen"`.
- **`715(2.1)` & `715.01(4)` (`diverge-shared-meaning`):** EN `"evidence"` vs FR `"le témoignage fourni par un témoin"` (shared meaning is witness testimony, reflected in the encoding).
- **`715.1(1)` (`diverge-shared-meaning`):** EN `"in which ... describes"` vs narrower FR `"montrant ... en train de décrire"` (shared meaning `"shows"` is captured in `conditions[1]`).

## Against Prior Runs

Prior run 1 (`second-reading`, OpenAI Codex GPT-6 family, 2026-12-16, `verifications/cc-attendance-evidence-c/second-reading-recheck.json`, covering 15 rules × 7 fields) re-judged all 26 initial findings as `resolved` and passed all 5 golden cases and 2 supplemental statement checks, leaving `"Reserved bilingual or interpretive cases"` and `"Out-of-window law and cross-family judgement"` in `notChecked`. Our blind cross-family run has **14 field-level disagreements** with the published clean recheck:

| Rule | Field | Our Verdict | Prior Run (`second-reading-recheck.json`) | Summary of Disagreement |
| --- | --- | --- | --- | --- |
| `CC-715-1` | `statement` | `wrong` | `ok` (`supplemental` pass) | Omits `"unless the accused proves ... full opportunity to cross-examine"` carve-out and collapses refusal under `"unavailability"`. |
| `CC-715-1` | `overrides` | `contestable` | `ok` (golden 1 pass) | Self-targeting `exception` edge (`715(1) -> 715(1)`) for an internal `"unless"` condition. |
| `CC-715-2` | `conditions` | `missing` | `ok` (`resolved`) | Omits `"in the prosecution of the accused for any other offence"` trigger from `conditions`. |
| `CC-715-2.1` | `conditions` | `missing` | `ok` (`resolved`) | Omits `"for the purposes referred to in those subsections"` scope/prerequisite tie to `715(1)` and `(2)`. |
| `CC-715-3` | `conditions` | `missing` | `ok` (`resolved`) | Omits `"For the purposes of this section"` scope limit (Error Pattern 42). |
| `CC-715-4` | `actor` | `wrong` | `ok` | Encodes `"the trial court"` instead of `"the Act"` for `"Subsections (1) to (3) do not apply"`. |
| `CC-715.01-2` | `actor` | `wrong` | `ok` | Encodes `"the party intending to produce the transcript"` instead of `"the trial court"` / `"the Act"`. |
| `CC-715.01-2` | `overrides` | `missing` | `ok` (golden 3 pass) | Targets only `715.01(1)` and omits `exception` edge to encoded `715.01(4)`. |
| `CC-715.01-5` | `conditions` | `missing` | `ok` (`resolved`) | Omits `"For the purposes of this section"` scope limit (Error Pattern 42). |
| `CC-715.01-6` | `actor` | `wrong` | `ok` | Encodes `"the trial court"` instead of `"the Act"` for `"This section does not apply"`. |
| `CC-715.1-1` | `overrides` | `contestable` | `ok` (golden 4 pass) | Self-targeting `exception` edge (`715.1(1) -> 715.1(1)`). |
| `CC-715.2-1` | `statement` | `contestable` | `ok` (`resolved`) | Drops `"video"` before `"recording"` and provisionally restricts to actual difficulty pending Layer 6 adjudication. |
| `CC-715.2-1` | `conditions` | `contestable` | `ok` | Enforces FR actual difficulty over EN `"may have difficulty"` pending Layer 6 *R. v. Daoust* adjudication. |
| `CC-715.2-1` | `overrides` | `contestable` | `ok` (golden 5 pass) | Self-targeting `exception` edge (`715.2(1) -> 715.2(1)`). |

- **Earlier runs' not-checked items covered here:** Cross-family judgement (`Google Gemini` over `OpenAI Codex GPT-6` draft) and full bilingual *R. v. Daoust* flagging/escalation of the reserved `715.2(1)` divergence and `"full opportunity"` / `"l’occasion voulue"`.

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Bottom Line

All mechanical checks (Layer 0–2, `accounting.py` with 0 unaccounted items, and Lean kernel checks) pass cleanly, and the block's overall structural mapping across ss. `715–715.2` is solid (`kind`, `amounts`, `formula`, and `defLinks` are `ok` on all 15 rules). However, cross-family blind bilingual judging identifies **9 `wrong`/`missing` defects across 8 rules** (notably wrong actors on `CC-715-4`, `CC-715.01-2`, and `CC-715.01-6`; a missing `exception` edge from `CC-715.01-2` to `715.01(4)`; missing structured scope/trigger conditions on `CC-715-2`, `CC-715-2.1`, `CC-715-3`, and `CC-715.01-5`; and the omitted cross-examination carve-out in `CC-715-1.statement`), plus **5 `contestable` points across 4 rules** (the 3 self-targeting `"unless"` edges and `CC-715.2-1`'s reserved `"may have difficulty"` vs `"éprouve de la difficulté"` bilingual divergence).

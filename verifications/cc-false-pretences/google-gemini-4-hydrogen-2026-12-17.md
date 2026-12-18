# Verification Run — `cc-false-pretences` (Google Gemini, Cross-Family Bilingual, 2026-12-17)

- **Block:** `cc-false-pretences` (False pretences, *Criminal Code*, C-46, Part IX, ss. 361–365)
- **Statement hash:** `stmt-7c0cda15` (claim issue #1322)
- **Layer:** `cross-family-judge` (on `main`, `docs/rules-blocks.json` records the drafter and second reader as `OpenAI Codex GPT-6 family, same family as drafter`; this independent blind run uses Google Gemini across both official English and French XML)
- **Model:** Google Gemini (`Gemini 4 Hydrogen (High)` runner across all 23 rules; isolated `Gemini Pro` bilingual review pass seeing only draft data, statutory text, definitions closure, `docs/rule-shape.md`, and `docs/error-patterns.md`)
- **Date:** 2026-12-17
- **Source version:** Justice Canada XML commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `eng/acts/C-46.xml` (`sha256` `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`, `lims:pit-date` 2026-07-18, `lims:current-date` 2026-07-21); `fra/lois/C-46.xml` (`sha256` `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`, `lims:pit-date` 2026-07-18, `lims:current-date` 2026-07-21); `eng/acts/B-4.xml` (`sha256` `85fcc24d10d264e7d566e8fdbdf624e8daca357f3990c76ba10aa06c291c11a9`) and `fra/lois/B-4.xml` (`sha256` `374f2033c7b60d78cc4d158c95660049c44441975cebd6ca8dd0e4f3303e73b3`, `lims:pit-date` 2021-08-03, `lims:current-date` 2026-10-19); applicable release window `[2026-07-18, 2026-07-22)`
- **Raw verdicts:** `verifications/cc-false-pretences/google-gemini-4-hydrogen-2026-12-17.json`
- **No rules were modified by this run.**

## Aggregate Counts

- **Rules judged:** 23 of 23 (10 all-`ok` on all 8 fields; 5 rules carry `wrong` or `missing` defects; 8 additional rules carry `contestable` points only)
- **Fields judged:** 184 (`ok`: 164, `wrong`: 4, `missing`: 3, `contestable`: 13)
- **Anchor verification:** 0 failures (all 20 `wrong`, `missing`, and `contestable` verdicts mechanically verified as normalized substrings of official `C-46.xml` EN or FR text)
- **Bilingual pass (*R. v. Daoust*):** 15 `agree`, 3 `diverge-shared-meaning`, 5 `diverge-escalate` (all 23 of 23 rules checked bilingually)
- **Scope completeness check:** All 4 operative sections in `ss. 361–365` (`361`, `362`, `363`, `364`) are encoded; `s. 365` is verified as a bilingual repeal placeholder (`[Repealed, 2018, c. 29, s. 41]` / `[Abrogé, 2018, ch. 29, art. 41]`, in force `2018-12-13`).

| Field | `ok` | `wrong` | `missing` | `contestable` |
| --- | ---: | ---: | ---: | ---: |
| `kind` | 23 | 0 | 0 | 0 |
| `actor` | 22 | 1 | 0 | 0 |
| `statement` | 19 | 2 | 0 | 2 |
| `conditions` | 11 | 1 | 3 | 8 |
| `amounts` | 23 | 0 | 0 | 0 |
| `formula` | 23 | 0 | 0 | 0 |
| `overrides` | 21 | 0 | 0 | 2 |
| `defLinks` | 22 | 0 | 0 | 1 |

## Mechanical Layers Run

- `python3 tools/rules_cc-false-pretences.py`: `C-46 cc-false-pretences: 23 rules {'applicationGate': 1, 'definition': 6, 'penalty': 9, 'prohibition': 7}; 5 edges (3 resolved, 2 marked unencoded); 20 definition links; 49 prose conditions; 5 combinations; 6 golden kind theorems; all quote, override-words and section checks pass`
- `python3 tools/check_golden.py --committed-only`: `GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)`
- `python3 tools/check_counts.py`: `COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)`
- `python3 tools/accounting.py --rules results/cc-false-pretences-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: `accounting: 23 rules, 0 unaccounted items`
- `python3 tools/comparators.py --rules results/cc-false-pretences-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml`: `comparator accounting: 0 formula rules, 0 unaccounted items`
- `"$LEANLAWBAR_LAKE_SHIM" env lean CaLaw/Rules/FalsePretences.lean`: passed clean (exit 0; 0 `sorry`, 0 `native_decide` in `CaLaw/` or `Rules/`)
- `boundary` / `properties`: `not-applicable` (0 typed formula rules)

## `wrong` and `missing` Findings (7 fields across 5 rules)

1. **`CC-361-2` (`361(2)`) — `actor` (`wrong`) & `statement` (`wrong`):**
   - `actor` records `"the court deciding whether there was a false pretence"`, which is absent from s. 361(2)'s EN/FR text and conflicts with s. 361(3) (where whether commendation/depreciation amounts to fraudulent misrepresentation of fact is a `"question of fact"`, decided by the jury in jury trials).
   - `statement` states the positive converse (`"qualifies as a false pretence only if it amounts to fraudulent misrepresentation of fact"`), inverting the statutory negative exclusion (`"is not a false pretence unless"`) and directly contradicting `conditions[1]` (`"The exaggeration does not amount to fraudulent misrepresentation of fact"`) and `overrides[0]`.
   - Anchor: `"Exaggerated commendation or depreciation of the quality of anything is not a false pretence unless it is carried to such an extent that it amounts to a fraudulent misrepresentation of fact."`
2. **`CC-362-1A` (`362(1)(a)`) — `conditions` (`missing`):**
   - Omits the core actus reus and causal link — that the actor `"obtains"` the thing or `"causes it to be delivered to another person"` by the false pretence (directly or through a contract obtained by a false pretence).
   - Anchor: `"by a false pretence, whether directly or through the medium of a contract obtained by a false pretence, obtains anything in respect of which the offence of theft may be committed or causes it to be delivered to another person"`
3. **`CC-363-A` (`363(a)`) — `conditions` (`missing`):**
   - Omits all five statutory operative verbs (`"to execute, make, accept, endorse or destroy"` / `"à signer, faire, accepter, endosser ou détruire"`), reducing paragraph `(a)` to `"The act concerns the whole or part of a valuable security"` without stating what the induced person was caused or induced to do.
   - Anchor: `"to execute, make, accept, endorse or destroy the whole or any part of a valuable security"`
4. **`CC-363-B` (`363(b)`) — `conditions` (`wrong`):**
   - Drops the three statutory verbs (`"write, impress or affix"` / `"écrire, imprimer ou apposer"`), replacing them with passive `"is put on"`, which severs causation from `conditions[0]`, leaves `"for the purpose of"` floating passively instead of linking to the actor's inducement, and omits EN `"made ... into"`.
   - Anchor: `"to write, impress or affix a name or seal on any paper or parchment in order that it may afterwards be made or converted into or used or dealt with as a valuable security."`
5. **`CC-364-1-OFF` (`364(1)`) — `conditions` (`missing`):**
   - Completely omits the essential mental/conduct element **`"fraudulently"`** (`"frauduleusement"`) and the actor (`"obtains"`), leaving only `"The food, beverage or accommodation was obtained at a place in the business of providing the relevant item."` (which describes lawful dining or lodging).
   - Anchor: `"Every one who fraudulently obtains food, a beverage or accommodation at any place that is in the business of providing those things"`
6. **`CC-364-2` (`364(2)`) — `statement` (`wrong`):**
   - The operative first sentence (`"Proof of nonpayment and at least one listed circumstance is proof of fraud in the absence of any contrary evidence."`) omits both the `"In proceedings under this section"` scope limit and the statutory predicate that the accused `"obtained food, a beverage or accommodation at a place that is in the business of providing those things"`.
   - Anchor: `"In proceedings under this section, evidence that the accused obtained food, a beverage or accommodation at a place that is in the business of providing those things and did not pay for it"`

## `contestable` Findings (13 fields across 9 rules)

- **`CC-361-2` (`361(2)`) — `conditions`:** Polarity clash with `statement`'s positive framing; `conditions[0]` inserts `"The representation"`, uses `"praise"` for `"commendation"`, and omits `"of anything"`.
- **`CC-361-3` (`361(3)`) — `conditions`:** Encodes `"Subsection (2) is engaged."` as a precondition, whereas `"For the purposes of subsection (2)"` is a scope anchor governing how s. 361(2) is applied.
- **`CC-362-1C` (`362(1)(c)`) & `CC-362-1D` (`362(1)(d)`) — `conditions`:** Narrow `"whether for his or her benefit or [for] the benefit of that person or organization"` to `"for themself or the person or organization..."`, and compress `"false statement in writing"` to `"The writing is false"` / `"false writing"` (`CC-362-1D` `conditions[0]` also replaces `"another person"` with `"a person"`).
- **`CC-362-4` (`362(4)`) — `statement`, `conditions`, `overrides`:** `statement` uses imperative `"Presume..."`, omits s. 362(1)(a) scope and the `"obtained by the accused"` limit, and omits noting the `definition` convention strain; `conditions[3]` compresses `"believed on reasonable grounds"` to `"reasonably believed"` and omits `"for payment"`; `overrides[1]` carries a self-targeting `exception` edge (`target: "362(4)"`) duplicating `conditions[3]` (requested by `golden.md`, in tension with `docs/rule-shape.md` and `CC-16-2`/`CC-348-2`).
- **`CC-362-5` (`362(5)`) & `CC-364-3` (`364(3)`) — `conditions`:** `conditions[1]` states the narrower shared reading (`"honouring bills of exchange drawn on it by its depositors"`) without reflecting `statement`'s reservation of EN `"or any particular kind thereof"` / FR `"de tout genre"`, omits `"of exchange"` in `"the bill"`, and places section scope in `conditions[0]`.
- **`CC-363-A` (`363(a)`) — `statement`:** Error Pattern 24 — silently encodes EN `"execute"` without recording FR `"signer"` (`"soit à signer..."`, marginal note `"signature d’une valeur"`), and paraphrases `"any person"` as `"someone"`.
- **`CC-363-I` (`363`) — `defLinks`:** Links `CC-361-1` from the chapeau while omitting `CC-2-VS` (`valuable security`), even though `conditions[0]` incorporates `"to do an act in paragraph (a) or (b)"`.
- **`CC-364-2` (`364(2)`) — `conditions`, `overrides`:** `conditions[0]` leaves `"this section"` unresolved and compresses `"at a place that is in the business of providing those things"` to `"at a business providing it"`; `conditions[1]` drops `"the accused"` as grammatical actor of `(a)–(f)` and compresses `(a)` to `"feigned possession of baggage"`; `conditions[2]` writes `"No contrary evidence exists"` for `"in the absence of any evidence to the contrary"`; `overrides` carries a `deeming` edge and self-targeting `exception` edge (`target: "364(2)"`), requested by `golden.md` but departing from `docs/rule-shape.md` and sibling `CC-348-2`, `CC-349-2`, and `CC-354-2` (`overrides: []`).

## Escalations (6)

1. **`CC-363-A` (`363(a)`) — *R. v. Daoust* (`"execute"` vs `"signer"`):** Whether non-signature execution (e.g. sealing/delivering without signing) is covered under EN `"execute"` or excluded by the narrower shared meaning FR `"signer"`.
2. **`CC-362-5` (`362(5)`) & `CC-364-3` (`364(3)`) — *R. v. Daoust* (`"or any particular kind thereof"` vs `"de tout genre"`):** Whether `"cheque"` extends to a bill drawn on an institution whose business practice is to honour only a particular kind of bill (EN) or requires honouring bills of every/all kinds (`"de tout genre"`, FR). (2 escalations, one per section.)
3. **`CC-364-1-OFF` (`364(1)`) — *R. v. Daoust* (`"accommodation"` vs `"d’autres commodités"`):** Whether s. 364(1) (and s. 364(2)) is limited to the shared narrower meaning `"accommodation"` (lodging) or reaches broader amenities (`"d’autres commodités"`).
4. **`CC-362-4` (`362(4)`) — Presumption `overrides`:** Whether to keep the `deeming` and self-targeting `exception` (`362(4)`) edges per `golden.md` / `combo_2`–`combo_3`, or move the rebuttal solely into `conditions` (`overrides: []`) per `docs/rule-shape.md` and `CC-16-2`/`CC-348-2`.
5. **`CC-364-2` (`364(2)`) — Presumption `overrides`:** Whether to keep the `deeming` and self-targeting `exception` (`364(2)`) edges per `golden.md` / `combo_4`–`combo_5`, or align with identical C-46 proof-presumption rules `CC-348-2`, `CC-349-2`, `CC-354-2` (`overrides: []`).

## Commercial, Securities & Corporate Intersections

- **Negotiable instruments & corporate credit (`ss. 362(1)(b)–(d), 362(4)–(5), 363, 364(2)(f), 364(3)`):** Incorporates `CC-2-ORG` (`organization` — bodies corporate, firms, partnerships, associations) and `CC-2-VS` (`valuable security` — corporate stock/fund shares, debentures, bonds, bills, notes, documents of title), intersects with the *Bills of Exchange Act* (`B-4`, ss. 16(1), 165(1), 176(1)) on bills of exchange, cheques, drafts, and promissory notes, and touches false corporate financial statements used to obtain credit, loans, receivables discounting, or personal property (`s. 362(1)(c)–(d)`), alongside fraud/securities offences under *Criminal Code* s. 380 and corporate-finance/disclosure regimes under the CBCA and provincial Securities Acts.
- **Note on Design Plan v2 (`2026-12-10`):** Claimed `2026-12-16`; `docs/rules-blocks.json` marks the 49 prose conditions as debt, though individual rule `statement` fields do not carry `"Prose conditions marked debt (Design Plan v2)"`, and s. 2 `"writing"` (`écrit`) is an unencoded external gap not listed in `verifications/cc-false-pretences/sources.md`.

## Against Prior Runs

- **Prior run (`second-reading`, OpenAI Codex GPT-6 family, same family as drafter, `verifications/cc-false-pretences/second-reading-recheck.json`, 2026-12-16):** After 37 initial findings were applied and re-checked, the same-family recheck reported all 23 rules clean (`resolved`) and all 5 golden cases passing, with `"Reserved bilingual or interpretive cases"` and `"Out-of-window law and cross-family judgement"` in `notChecked`.
- **Disagreements with prior run (20 field-level disagreements across 13 rules; 164 field verdicts agree):**
  - **`wrong` / `missing` here vs `ok` / `resolved` in prior recheck (7 fields across 5 rules):** `CC-361-2` (`actor` `wrong`, `statement` `wrong`), `CC-362-1A` (`conditions` `missing`), `CC-363-A` (`conditions` `missing`), `CC-363-B` (`conditions` `wrong`), `CC-364-1-OFF` (`conditions` `missing`), `CC-364-2` (`statement` `wrong`).
  - **`contestable` here vs `ok` / `resolved` in prior recheck (13 fields across 9 rules):** `CC-361-2` (`conditions`), `CC-361-3` (`conditions`), `CC-362-1C` (`conditions`), `CC-362-1D` (`conditions`), `CC-362-4` (`statement`, `conditions`, `overrides`), `CC-362-5` (`conditions`), `CC-363-A` (`statement` — unflagged EN `"execute"` vs FR `"signer"` divergence), `CC-363-I` (`defLinks`), `CC-364-2` (`conditions`, `overrides`), `CC-364-3` (`conditions`).
- **Earlier runs' `notChecked` items covered here:** Cross-family judgement (`Google Gemini`) across all 23 rules × 8 fields, plus explicit *R. v. Daoust* bilingual analysis and formal Layer 6 escalations for the reserved bilingual issues (`s. 362(5)`, `s. 364(1)–(3)`) and the newly identified `s. 363(a)` divergence.

## Not Checked

*(From the 5-item menu in `docs/lawyer-agent.md`, `"French version"` was checked in full across all 23 rules against `fra/lois/C-46.xml`; the remaining four items were not checked:)*

- `case law` (judicial thresholds for `"fraudulent intent"`, `"fraudulent misrepresentation of fact"`, `"fraud"`, `"fraudulently"`, `"credit"`, `"reasonable time"`, `"reasonable grounds"`, and *Charter* s. 11(d) limits on the presumptions)
- `guidance divergence` (prosecutorial charging or practice guidance)
- `provisions outside the closure` (`Criminal Code` s. 2 unencoded `"every one, person and owner"`, `"writing"`, `"testamentary instrument"`, `"court"`; ss. 322, 334, 380, 785, 787(1); *Bills of Exchange Act* ss. 16(1), 165(1), 176(1); *Interpretation Act* s. 43; historical pre-2019 penalty wording and pre-2018 s. 365)
- `versions after the pinned date` (`lims:pit-date` 2026-07-18 / `lims:current-date` 2026-07-21)

## Bottom Line

`cc-false-pretences` passes all Layer 0–2 mechanical checks (`tools/rules_cc-false-pretences.py`, `check_golden.py`, `check_counts.py`, `accounting.py`, `comparators.py`, and `lake env lean CaLaw/Rules/FalsePretences.lean`) and covers all 4 live sections in `ss. 361–365` with `s. 365` verified repealed in both languages. However, blind cross-family bilingual review identifies **7 concrete `wrong`/`missing` defects across 5 rules** (`CC-361-2` wrong `actor` `"the court"` and polarity-inverted `statement`; `CC-362-1A` `conditions` omitting `"obtains ... or causes it to be delivered"`; `CC-363-A` `conditions` omitting all five verbs `"execute, make, accept, endorse or destroy"`; `CC-363-B` `conditions` dropping `"write, impress or affix"` and breaking causation; `CC-364-1-OFF` `conditions` omitting `"fraudulently"`; and `CC-364-2` `statement` omitting s. 364 scope and obtaining at a qualifying business) plus **13 `contestable` points** and **6 Layer 6 escalations** (including an unflagged *R. v. Daoust* divergence on `s. 363(a)` `"execute"` vs `"signer"`). No rules were modified by this run; fixes belong in a separate pull request.

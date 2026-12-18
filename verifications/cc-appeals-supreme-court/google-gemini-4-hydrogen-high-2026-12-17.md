# Cross-Family Judge Verification: `cc-appeals-supreme-court`

- **Block:** `cc-appeals-supreme-court` — *Appeals to the Supreme Court*, Criminal Code (`C-46`), Part XXI, ss. 691 to 696 (with s. 2 and s. 673 definitions; reusing `CC-2-AG` from `cc-foundations-general`)
- **Layer:** `cross-family-judge` (Layer 4; `docs/rules-blocks.json` on `upstream/main` records the drafter as `OpenAI Codex (GPT-6 Luna)` in `holder` and `notes`, which differs from `Google Gemini`)
- **Same family as drafter?** No
- **Reviewer of record:** independent cross-family lawyer agent, `Google Gemini (Gemini 4 Hydrogen High)`, with isolated escalation review on `Gemini Pro` subagent
- **Date:** 2026-12-17
- **Statement hash:** `stmt-e0f39e28` (verified in `docs/rules-blocks.json`)
- **Source version:** Criminal Code (`C-46`), Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `lims:pit-date="2026-07-18"`, `lims:current-date="2026-07-21"` (consolidation `2026-07-22`); EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Method:** Blind field-by-field bilingual (EN/FR) review against the pinned `C-46.xml` files (`src-data/laws-lois-xml/eng/acts/C-46.xml` and `src-data/laws-lois-xml/fra/lois/C-46.xml`), `docs/rule-shape.md`, `docs/design-plan.md`, and `docs/error-patterns.md`, prior to reading any earlier run's raw verdicts. Every verdict anchor was mechanically verified as a verbatim substring of the normalized EN/FR `<Body>` XML (**0 anchor failures**). No rules or earlier verification files were edited.

## Scope & Mechanical Layers

- **Rules judged:** 25 of 25 encoded rules (`results/cc-appeals-supreme-court-rules.json`)
- **Fields judged:** 200 of 200 (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)
- **Lean slice check:** `lake env lean CaLaw/Rules/CcAppealsSupremeCourt.lean` — PASS (exit 0)
- **Golden check:** `python3 tools/check_golden.py --committed-only` — PASS (`GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced`)
- **Counts check:** `python3 tools/check_counts.py` — PASS (`COUNTS CHECK PASSED`)
- **Accounting:** `python3 tools/accounting.py --rules results/cc-appeals-supreme-court-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml` — PASS (`accounting: 25 rules, 0 unaccounted items`)
- **Comparators:** `python3 tools/comparators.py --rules results/cc-appeals-supreme-court-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml` — PASS (`comparator accounting: 0 formula rules, 0 unaccounted items`)
- **Boundary & properties:** `not-applicable` (no typed formulas; 16 rules retain prose conditions as marked debt under Design Plan v2, block claimed 2026-12-16)
- **CBCA / Securities Act intersection:** None identified in this Criminal Code appellate procedure block.

## Summary & Tally

- **Rules all `ok`:** 12 / 25
- **Rules with findings:** 13 / 25
- **Field verdicts (200):** **183** `ok`, **8** `wrong`, **6** `missing`, **3** `contestable`
- **Bilingual pass (*R. v. Daoust*):** 22 `agree`, 3 `diverge-shared-meaning` (`CC-2-PERSON`, `CC-2-UNFIT-TO-STAND-TRIAL`, `CC-691-2-B`), 0 `diverge-escalate`
- **Block-scope omission:** **2 enacted in-force sections** (`ss. 694.1` and `694.2`) within `Part XXI, ss. 691 to 696` are completely absent from the slice.

| Field | `ok` | `wrong` | `missing` | `contestable` |
|---|---:|---:|---:|---:|
| `kind` | 25 | 0 | 0 | 0 |
| `actor` | 25 | 0 | 0 | 0 |
| `statement` | 21 | 3 | 0 | 1 |
| `conditions` | 18 | 0 | 6 | 1 |
| `amounts` | 25 | 0 | 0 | 0 |
| `formula` | 25 | 0 | 0 | 0 |
| `overrides` | 24 | 0 | 0 | 1 |
| `defLinks` | 20 | 5 | 0 | 0 |

## Findings

### Block-Scope Omission (`ss. 694.1` and `694.2`)

- **Omitted enacted sections inside `Part XXI, ss. 691 to 696`:** Under the `Appeals to the Supreme Court of Canada` heading in `C-46.xml`, sections **`694.1`** (*Legal assistance for accused* / *Assistance d’un avocat*, subsections `(1)`–`(3)`) and **`694.2`** (*Right of appellant to attend* / *Droit de l’appelant d’être présent*, subsections `(1)`–`(2)`) sit between `s. 694` and `s. 695` (`inforce-start-date="2003-01-01"`), yet have **0 rules** in `results/cc-appeals-supreme-court-rules.json` or anywhere else in `results/`.
  - *Anchor (EN, s. 694.1(1)):* `"The Supreme Court of Canada or a judge thereof may, at any time, assign counsel to act on behalf of an accused who is a party to an appeal to the Court"`

### `wrong` (8)

1. **`CC-2-ORGANIZATION` (`2`) — `statement`:** Compressing paragraph `(a)` into `"a listed public body or legal organization"` misstates the statute: there is no external list of public bodies, `"legal organization"` is circular and mischaracterizes unincorporated entities in paragraph `(a)` (firm, partnership, trade union, unincorporated society), and seven of the eight enumerated categories are silently dropped (Error Patterns 49, 89).
   - *Anchor (EN):* `"(a) a public body, body corporate, society, company, firm, partnership, trade union or municipality"`
2. **`CC-693-1-A` (`693(1)(a)`) — `statement`:** Misstates the second statutory limb as `"or dismisses a qualifying appeal by the accused"`. Section `693(1)` contains no `"by the accused"` modifier, and in `C-46.xml` appeals under `paragraph 676(1)(a), (b) or (c) or subsection 676(3)` are **Attorney General (Crown)** appeals, not appeals by the accused.
   - *Anchor (EN):* `"or dismisses an appeal taken pursuant to paragraph 676(1)(a), (b) or (c) or subsection 676(3)"`
3. **`CC-693-1-B` (`693(1)(b)`) — `statement`:** Same party inversion as `CC-693-1-A`: `"or dismisses a qualifying appeal by the accused"` misstates Attorney General appeals under `s. 676(1)(a)-(c)` / `s. 676(3)` as appeals by the accused.
   - *Anchor (EN):* `"or dismisses an appeal taken pursuant to paragraph 676(1)(a), (b) or (c) or subsection 676(3)"`
4. **`CC-693-1-A` (`693(1)(a)`) — `defLinks`:** Surplus `CC-2-PERSON` (`Pattern 19`): none of `every one`, `person`, `owner` (or FR `quiconque`, `individu`, `personne`, `propriétaire`) appears in `s. 693(1)`.
   - *Anchor (EN):* `"Where a judgment of a court of appeal sets aside a conviction pursuant to an appeal taken under section 675 or dismisses an appeal taken pursuant to paragraph 676(1)(a), (b) or (c) or subsection 676(3), the Attorney General may appeal to the Supreme Court of Canada"`
5. **`CC-693-1-B` (`693(1)(b)`) — `defLinks`:** Surplus `CC-2-PERSON` (`Pattern 19`): same as `CC-693-1-A`.
   - *Anchor (EN):* `"Where a judgment of a court of appeal sets aside a conviction pursuant to an appeal taken under section 675 or dismisses an appeal taken pursuant to paragraph 676(1)(a), (b) or (c) or subsection 676(3), the Attorney General may appeal to the Supreme Court of Canada"`
6. **`CC-695-1` (`695(1)`) — `defLinks`:** Surplus `CC-2-PERSON` (`Pattern 19`): none of `every one`, `person`, `owner` or FR equivalents appears in `s. 695(1)`.
   - *Anchor (EN):* `"The Supreme Court of Canada may, on an appeal under this Part, make any order that the court of appeal might have made and may make any rule or order that is necessary to give effect to its judgment."`
7. **`CC-695-2` (`695(2)`) — `defLinks`:** Surplus `CC-673-1-A` (`court of appeal`) (`Pattern 19`): `"court of appeal"` (`"cour d’appel"`) does not appear anywhere in `s. 695(2)` EN or FR (subsection bleed from `s. 695(1)`).
   - *Anchor (EN):* `"if a new trial ordered by the Supreme Court of Canada is to be held before a court composed of a judge and jury, the accused may, with the consent of the prosecutor, elect to have the trial heard before a judge without a jury or a provincial court judge"`
8. **`CC-696` (`696`) — `defLinks`:** Surplus `CC-673-1-A` (`court of appeal`) (`Pattern 19`): `"court of appeal"` (`"cour d’appel"`) does not appear anywhere in `s. 696` EN or FR.
   - *Anchor (EN):* `"The Attorney General of Canada has the same rights of appeal in proceedings instituted at the instance of the Government of Canada and conducted by or on behalf of that Government as the Attorney General of a province has under this Part."`

### `missing` (6)

1. **`CC-691-1-A` (`691(1)(a)`) — `conditions`:** Omits `"question of law"` and `"a judge of the court of appeal dissents"` from `conditions`, unlike sibling `CC-691-1-B` (Error Pattern 32).
   - *Anchor (EN):* `"on any question of law on which a judge of the court of appeal dissents"`
2. **`CC-691-2-A` (`691(2)(a)`) — `conditions`:** Omits `"question of law"`, `"a judge of the court of appeal dissents"`, and `"acquitted of an indictable offence"` from `conditions` (Error Pattern 32).
   - *Anchor (EN):* `"on any question of law on which a judge of the court of appeal dissents"`
3. **`CC-691-2-B` (`691(2)(b)`) — `conditions`:** Omits `"question of law"` and `"acquitted of an indictable offence"` from `conditions` (unlike `CC-691-2-C`), and fuses conjunctive set-aside + guilty-verdict entry into `"set it aside by entering"` (Error Pattern 32).
   - *Anchor (EN):* `"on any question of law, if the Court of Appeal enters a verdict of guilty against the person"`
4. **`CC-692-3-A` (`692(3)(a)`) — `conditions`:** Omits `"question of law"` and `"a judge of the court of appeal dissents"` from `conditions`, unlike sibling `CC-692-3-B` (Error Pattern 32).
   - *Anchor (EN):* `"on any question of law on which a judge of the court of appeal dissents"`
5. **`CC-693-1-A` (`693(1)(a)`) — `conditions`:** Omits `"question of law"` and `"a judge of the court of appeal dissents"` from `conditions`, unlike sibling `CC-693-1-B` (Error Pattern 32).
   - *Anchor (EN):* `"on any question of law on which a judge of the court of appeal dissents"`
6. **`CC-695-1` (`695(1)`) — `conditions`:** Leaves `conditions = []`, omitting the statutory trigger `"on an appeal under this Part"` (`"sur un appel aux termes de la présente partie"`) and the extent/necessity limits (`"that the court of appeal might have made"`, `"necessary to give effect to its judgment"`) (Error Patterns 30, 32).
   - *Anchor (EN):* `"on an appeal under this Part"`

### `contestable` (3) & Escalations (2)

1. **`CC-2-UNFIT-TO-STAND-TRIAL` (`2`) — `statement` (`contestable`, Escalation 1):** Compresses `"at any stage of the proceedings before a verdict is rendered"` (`"à toute étape des procédures, avant que le verdict ne soit rendu"`) to `"before verdict"`, dropping a shared bilingual scope phrase, and omits FR's explicit `"de l’accusé"` and EN's repeated `"on account of mental disorder"` before `(a)–(c)` (Error Patterns 76, 89).
   - *Anchor (EN):* `"to conduct a defence at any stage of the proceedings before a verdict is rendered or to instruct counsel to do so"`
2. **`CC-691-2-C` (`691(2)(c)`) — `conditions` (`contestable`):** Includes question of law and leave, but omits `"the person was acquitted of an indictable offence"` from `conditions` (carried in `actor`, unlike `CC-691-1-B`).
   - *Anchor (EN):* `"A person who is acquitted of an indictable offence other than by reason of a verdict of not criminally responsible on account of mental disorder and whose acquittal is set aside by the court of appeal"`
3. **`CC-694` (`694`) — `overrides` (`contestable`, Escalation 2):** Encoded as `kind = "applicationGate"` with `overrides = []`, leaving the gate disconnected from ss. `691`–`693`; however, `s. 694` names no section numbers (`"No appeal lies to the Supreme Court of Canada unless..."`), making `overrides = []` (or `kind = "prohibition"`) defensible against Error Patterns 36 and 101.
   - *Anchor (EN):* `"No appeal lies to the Supreme Court of Canada unless"`

## Gap Calls

1. **Omitted sections inside block scope (`ss. 694.1`, `694.2`):** Legal assistance for accused and right of appellant in custody to attend.
2. **External procedural statute (`Supreme Court Act`, R.S.C., 1985, c. S-26):** Written notice of appeal service rules (`s. 694`) and leave procedure (`ss. 691`–`693`).
3. **Cross-referenced Criminal Code provisions outside the slice:** `ss. 561(5)–(7)`, `561.1(6)–(9)` (note `s. 561.1(7)` is repealed `[2002, c. 13, s. 38]`), `675`, `676(1)(a)–(c)`, `676(3)`, and `686(4)(b)(ii)`.
4. **Unencoded s. 2 / s. 673 / Interpretation Act terms:** `counsel`, `indictment`, `justice`/`justices of the peace`, `municipality`, `Act`, and `Interpretation Act` `s. 35(1)` (`province` including territories).
5. **Case-law standards:** `"disease of the mind"`, `"question of law"`, `"dissents"`, and leave/unfitness/NCRMD application standards.

## Disagreements with Prior Runs

Prior same-family runs by `OpenAI Codex (GPT-6 Luna)` (`verifications/cc-appeals-supreme-court/openai-codex-gpt-6-luna-2026-12-16.json`, `.md`, and `second-reading.md`) judged all 25 rules `ok` across all 200 fields (`0` findings, `versions agree` on all 25 rules). This cross-family run disagrees on **17 field verdicts across 13 rules**, plus the **block-scope omission (`ss. 694.1`, `694.2`)** and **3 bilingual `diverge-shared-meaning` notes** (`CC-2-PERSON`, `CC-2-UNFIT-TO-STAND-TRIAL`, `CC-691-2-B`):
- **8 `wrong` vs `ok`:** `CC-2-ORGANIZATION` (`statement`), `CC-693-1-A` (`statement`, `defLinks`), `CC-693-1-B` (`statement`, `defLinks`), `CC-695-1` (`defLinks`), `CC-695-2` (`defLinks`), `CC-696` (`defLinks`). Notably, the prior run's `bilingualResultsByRule` for `CC-693-1-A` accepted `"accused-appeal dismissal routes"`, overlooking that `s. 676(1)(a)–(c)` and `s. 676(3)` are Attorney General appeals.
- **6 `missing` vs `ok`:** `CC-691-1-A` (`conditions`), `CC-691-2-A` (`conditions`), `CC-691-2-B` (`conditions`), `CC-692-3-A` (`conditions`), `CC-693-1-A` (`conditions`), `CC-695-1` (`conditions`).
- **3 `contestable` vs `ok`:** `CC-2-UNFIT-TO-STAND-TRIAL` (`statement`), `CC-691-2-C` (`conditions`), `CC-694` (`overrides`).

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

*(French version was checked on all 25 rules.)*

## Bottom Line

All mechanical Layer 0–2 checks pass on the existing 25-rule slice, but cross-family judging finds **17 non-`ok` field verdicts (8 `wrong`, 6 `missing`, 3 `contestable`) across 13 rules**, **2 escalations**, and **2 omitted enacted sections (`ss. 694.1` and `694.2`)** inside the block's `Part XXI, ss. 691 to 696` scope. Raw verdicts: [google-gemini-4-hydrogen-high-2026-12-17.json](google-gemini-4-hydrogen-high-2026-12-17.json).

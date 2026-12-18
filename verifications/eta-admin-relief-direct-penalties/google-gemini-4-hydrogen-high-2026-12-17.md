# Independent Second Reading: ETA Administration Relief and Direct Penalties

- **Block:** `eta-admin-relief-direct-penalties`
- **Reviewer of record:** independent lawyer agent, Google Gemini (Google Gemini 4 Hydrogen (High) runner + Google Gemini Pro advisor)
- **Date:** `2026-12-17`
- **Layer:** `second-reading`. The `docs/rules-blocks.json` entry on `upstream/main` records `"holder": "richardsondx"` without naming a drafter model family; under `docs/judge-prompt.md`, this run is filed as `second-reading` (although the data-file comment in `tools/rules_eta-admin-relief-direct-penalties.py` names `OpenAI Codex (GPT-6)` as drafter, a different family from Google Gemini).
- **Statement hash:** `stmt-cb1b0747` (from `docs/rules-blocks.json`, claim issue `#1136`).
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Excise Tax Act (`E-15`) English and French consolidations `2026-10-30` (`lims:pit-date="2026-10-29"`, `lims:current-date="2026-10-29"`). EN SHA-256 `a7177f17c66f30b37dc47c9bc38f672540840dd3fb86714b90cecaf49c9fbbac`; FR SHA-256 `442c23e426c2eba8989870e11078136c0960f623043de1c950cb065cbe192c61`.
- **Raw verdicts:** [google-gemini-4-hydrogen-high-2026-12-17.json](google-gemini-4-hydrogen-high-2026-12-17.json)

## Applicability Preflight

All eight encoded sections (`ss. 281, 281.1, 282, 283, 284, 284.01, 284.1, 285`) and `s. 125` carry `in-force="yes"` on the statute root with section `lims:inforce-start-date` values ranging from `2003-01-01` to `2012-06-29` (`s. 281.1(2)(a)` preserves its historical pre-`2007-04-01` cutoff). No repeal placeholders or `<RelatedOrNotInForce>` amendments target `ss. 281–285` (the sole NIF hit for `281` is `2026, c. 19, s. 88` amending `s. 295(5.04)(a)(i)(D)`'s reference to *Criminal Code* s. 281). Because Justice Canada consolidations note that application provisions are excluded, this review judges the consolidated statutory text over `[2012-06-29, 2026-10-29]` without making post-pin or uncodified transitional-law claims.

## Scope

- **Rules judged:** All 21 rules (`ETA-RP-281-1` through `ETA-RP-285`) in `results/eta-admin-relief-direct-penalties-rules.json`.
- **Fields judged:** All 8 fields per rule (`168` fields: `kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`).
- **Bilingual pass:** Completed EN and FR shared-meaning pass (*R. v. Daoust*) over all 21 rules.

## Defect Counts by Field and Class

13 field findings across 11 rules (10 rules clean across all 8 fields; 155 `ok`, 8 `wrong`, 2 `missing`, 3 `contestable`):

| Field | Class | Count | Rules |
| --- | --- | ---: | --- |
| `conditions` | `wrong` | 6 | `ETA-RP-281-2-B`, `ETA-RP-281-2-C`, `ETA-RP-281-2-D`, `ETA-RP-282`, `ETA-RP-284`, `ETA-RP-284.01` |
| `conditions` | `missing` | 1 | `ETA-RP-285` |
| `conditions` | `contestable` | 1 | `ETA-RP-281.1-2-B` |
| `statement` | `wrong` | 2 | `ETA-RP-284.01`, `ETA-RP-285-RETURN` |
| `statement` | `missing` | 1 | `ETA-RP-284-EFFORT` |
| `statement` | `contestable` | 1 | `ETA-RP-285` |
| `kind` | `contestable` | 1 | `ETA-RP-284-WAIVER` |

### Summary of Field Findings

1. **`ETA-RP-281-2-B`, `ETA-RP-281-2-C`, `ETA-RP-281-2-D` — `conditions` `wrong` (Pattern 67):** `conditions[0]` copies `"or providing information"` from the shared `s. 281(2)` chapeau (`"If the Minister extends the time within which a return of a person is to be filed or information is to be provided by a person"`), even though paragraphs `(b)`, `(c)`, and `(d)` apply exclusively to `"the return"` / `"la déclaration"` whose filing time was extended (`"required to report in the return"` / `"in respect of the return"`). `ETA-RP-281-2-C` `conditions[1]` also omits `"in the return"` and `"payable"` on the tax/net tax.
2. **`ETA-RP-281.1-2-B` — `conditions` `contestable`:** `conditions[1]` uses an unresolved anaphor (`"one of those sections"` instead of `"section 280.1, 280.11 or 284.01"`), omits `"by the person"` (`"payable by the person"` / `"payable par la personne"`), and narrows `"a return for the reporting period"` / `"une déclaration pour la période de déclaration"` to singular `"the period's return"`.
3. **`ETA-RP-282` — `conditions` `wrong`:** `conditions[0]` (`"The Minister sends a demand that designates the period or transaction and stipulates a reasonable time."`) makes exercising the power a circular precondition for having the power (`"The Minister may, on demand sent by the Minister, require any person to file..."`).
4. **`ETA-RP-284` — `conditions` `wrong`:** `conditions[2]` presupposes `"Either the information was not required in respect of another person..."` when `conditions[0]` covers failing to provide `"information or a document"`, whereas `s. 284` (`"fails to provide any information or document ... unless, in the case of information required in respect of another person..."`) defines `"document"` separately in `s. 123(1)` and restricts the reasonable-effort defence to information required in respect of another person.
5. **`ETA-RP-284-WAIVER` — `kind` `contestable` (Patterns 39, 93):** Encoded as `kind: "power"` (`actor: "the Minister"`) while carrying an `exception` edge to `"284"` quoting `"except where the Minister waives the penalty"` / `"sauf renonciation du ministre"`, which syntactically states an `exemption` from the person's liability while implicitly authorizing Ministerial waiver.
6. **`ETA-RP-284-EFFORT` — `statement` `missing`:** Omits `"by the person"` (`"a reasonable effort was made by the person to obtain the information"` / `"la personne se soit raisonnablement appliquée à les obtenir"`), leaving open third-party effort in `statement`.
7. **`ETA-RP-284.01` — `statement` `wrong` & `conditions` `wrong` (Patterns 23, 80):**
   - Both `statement` and `conditions[0]` drop `"by regulation"` (`"visé par règlement"`) on the amount, information, and return. Under `s. 123(1)` `"prescribed"`, bare `"prescribed"` means *authorized by the Minister* for forms (para. `(a)`) and *specified by the Minister* for information on a form (para. `(b)`), changing the legal source from Governor-in-Council regulations to Ministerial specification.
   - `statement` (`"or each misstatement in that return"`) omits `"such an amount or such information"` (`"or that misstates such an amount or such information in such a return"`), widening misstatement liability beyond prescribed items.
   - `conditions[0]` injects the non-statutory gloss `"including when nonfiling causes such a failure"`, which appears in neither EN nor FR `s. 284.01`.
8. **`ETA-RP-285-RETURN` — `statement` `wrong`:** `"a return includes the listed return, application, form, certificate, statement, invoice or answer..."` turns an exhaustive seven-item statutory referent definition (`"(each of which is in this section referred to as a 'return')"` / `"appelés « déclaration » au présent article"`) into an open-ended `"includes"` definition.
9. **`ETA-RP-285` — `conditions` `missing` & `statement` `contestable` (Patterns 71, 95):**
   - `conditions` omits the three paragraph-level branch triggers from `ss. 285(a)–(c)` (`"if the false statement or omission is relevant to the determination of..."` net tax, tax payable, or a Part IX rebate).
   - `statement` omits `"payable to the person"` in `(c)` and `"by the person"` in `(b)`, and appends an imperative caller instruction (`"Use zero for both inputs of any irrelevant branch."`) rather than declaring a formal marked gap for `CaLaw.Rules.Expr`'s lack of conditional branching under `docs/rule-shape.md`.

## Gap Calls and Escalations

- **Gap calls (2):**
  1. `ETA-RP-284.01`: Regulations prescribing amounts, information, returns, and the manner of calculating the `s. 284.01` penalty (`"prescribed by regulation"`, `"in prescribed manner"`).
  2. External closure dependencies (`ss. 123(1), 125, 225(1), 273.2, 280, 280.1, 280.11`, and Part IX rebates).
- **Escalations (3):**
  1. `ETA-RP-284.01` (`conditions`): Whether return non-filing independently triggers `s. 284.01` (`"as and when required in a return prescribed by regulation"`) or whether `s. 284.01` penalizes reporting failures/misstatements in a return while non-filing is governed by `ss. 280.1/283` (the gloss `"including when nonfiling causes such a failure"` is absent from EN/FR text).
  2. `ETA-RP-284-WAIVER` (`kind`): Whether `"except where the Minister waives the penalty"` should be classified as `kind: "exemption"` (`actor: "the person"`, `exception -> 284`) or `kind: "power"` (`actor: "the Minister"`), or split into both.
  3. `ETA-RP-285` (`statement` / `formula`): Whether `ETA-RP-285` should keep its typed `formula` with explicit branch-relevance conditions and a formal marked-gap note, or drop `formula` to `null` (prose) under `docs/rule-shape.md` because `Expr` lacks conditional branch guards.

## Mechanical Layers and Bilingual Adjudication

- `python3 tools/check_golden.py --committed-only`: **PASS**.
- `python3 tools/check_counts.py`: **PASS**.
- `python3 tools/rules_eta-admin-relief-direct-penalties.py`: **PASS** (21 rules, 5 override edges, 1 defLink, 3 typed formulas, 33 prose conditions, 3 combo theorems).
- `python3 tools/accounting.py --rules results/eta-admin-relief-direct-penalties-rules.json --xml src-data/laws-lois-xml/eng/acts/E-15.xml --vars tools/accounting-vars-eta-admin-relief-direct-penalties.json`: **PASS** (`21 rules, 0 unaccounted items`).
- `python3 tools/comparators.py --rules results/eta-admin-relief-direct-penalties-rules.json --xml-en src-data/laws-lois-xml/eng/acts/E-15.xml --xml-fr src-data/laws-lois-xml/fra/lois/E-15.xml`: **3 French C1 notices** on `ETA-RP-284.1-1` (`1000`), `ETA-RP-284.1-2` (`1000`), and `ETA-RP-285` (`250`). All 3 are verified clean: French places the comparator after the dollar amount (`"1 000 $ ou, s’il est moins élevé"` for `lesser`; `"250 $ ou, s’il est plus élevé"` for `greater`), matching English.
- `lake env lean CaLaw/Rules/EtaAdminReliefDirectPenalties.lean`: **PASS**.
- `lake env lean tests/boundary/BoundaryEtaAdminReliefDirectPenalties.lean`: **PASS** (6 boundary theorems).
- **Bilingual notes:** In `s. 282`, EN frames a Ministerial `power` (`"may, on demand sent by the Minister, require"`) while FR frames a taxpayer `duty` (`"Toute personne doit, sur mise en demeure du ministre, produire"`); encoding both `ETA-RP-282` and `ETA-RP-282-DUTY` preserves both norms. In `s. 284.1(1)–(2)`, EN `"does not exercise due diligence in attempting to report"` corresponds to FR `"ne prend pas les mesures nécessaires pour parvenir à indiquer"`.

## Disagreements with Prior Run (`openai-codex-gpt-6-luna-2026-12-15`)

Compared after finalizing the blind JSON verdicts above (`13` field disagreements across `11` rules; `155` fields agree):

| Rule | Field | Google Gemini (`2026-12-17`) | OpenAI Codex (`2026-12-15`) |
| --- | --- | --- | --- |
| `ETA-RP-281-2-B` | `conditions` | `wrong` | `ok` |
| `ETA-RP-281-2-C` | `conditions` | `wrong` | `ok` |
| `ETA-RP-281-2-D` | `conditions` | `wrong` | `ok` |
| `ETA-RP-281.1-2-B` | `conditions` | `contestable` | `ok` |
| `ETA-RP-282` | `conditions` | `wrong` | `ok` |
| `ETA-RP-284` | `conditions` | `wrong` | `ok` |
| `ETA-RP-284-WAIVER` | `kind` | `contestable` | `ok` |
| `ETA-RP-284-EFFORT` | `statement` | `missing` | `ok` |
| `ETA-RP-284.01` | `statement` | `wrong` | `ok` |
| `ETA-RP-284.01` | `conditions` | `wrong` | `contestable` |
| `ETA-RP-285-RETURN` | `statement` | `wrong` | `ok` |
| `ETA-RP-285` | `statement` | `contestable` | `ok` |
| `ETA-RP-285` | `conditions` | `missing` | `ok` |

- **Earlier run's not-checked items covered:** None (the prior run checked `French version` and left the same 4 items unchecked).

## Not Checked

- `case law`
- `guidance divergence`
- `provisions outside the closure`
- `versions after the pinned date`

## Statute Intersections & Bottom Line

- **CBCA / Securities Acts / BIA intersections:** No direct CBCA, provincial Securities Act, or BIA cross-references appear in ETA `ss. 281–285`. Reporting institutions under `s. 284.1` (financial institutions per `s. 273.2(2)`) and persons liable for penalties (`s. 123(1)` `"person"`, including corporations) operate in the corporate/financial compliance domain, and `s. 284` / `s. 284.01` / `s. 284.1` / `s. 285` penalties interact externally with assessment/insolvency collection regimes outside this block.
- **Bottom line:** Mechanical layers, Lean slice theorems, and the 6-theorem boundary suite pass, and the 3 typed formulas implement the statutory arithmetic accurately (with French C1 comparator notices adjudicated clean). However, **13 field defects across 11 rules** require a separate fix PR before the block's rules can be considered defect-free — most critically `ETA-RP-284.01` (dropping `"by regulation"` against `s. 123(1)` and embedding an unanchored non-filing gloss), `ETA-RP-281-2-B/C/D` (overbroad `"or providing information"` chapeau trigger), `ETA-RP-285` (missing `(a)–(c)` relevance conditions), `ETA-RP-285-RETURN` (`"includes"` vs exhaustive definition), `ETA-RP-284` (`conditions[2]` presupposing `"information"` over `"document"`), `ETA-RP-284-EFFORT` (missing `"by the person"`), and `ETA-RP-282` (circular power precondition).

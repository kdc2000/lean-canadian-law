# Verification run: cc-sentencing-dispositions-restitution, cross-family judge, Google Gemini 4 Hydrogen (High)

- **Block:** `cc-sentencing-dispositions-restitution` (Criminal Code, C-46, Part XXIII: ss. 738 to 741.2, Restitution)
- **Claim issue / statement hash:** `#1311` / `stmt-64398ec1`
- **Layer:** `cross-family-judge` (Layer 4). `docs/rules-blocks.json` on `main` records `writerFamily: "OpenAI"`, and the prior verification (`steward-second-reading-final-2026-12-16.json`) was conducted by an OpenAI Codex GPT-6 reader. This run is by Google Gemini, blind to earlier reasoning.
- **Model family and version:** Google Gemini 4 Hydrogen (High), with escalated borderline statutory review by an isolated Pro advisor subagent
- **Date:** 2026-12-18
- **Source version:** Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; `C-46`, `Y-1.5`, and `C-23.7` EN/FR point-in-time `2026-07-18` (current-to `2026-07-21`); `I-21` EN/FR point-in-time `2024-11-27` (current-to `2025-07-24`)
- **Raw verdict file:** [google-gemini-4-hydrogen-2026-12-18.json](google-gemini-4-hydrogen-2026-12-18.json)
- **Scope:** 32 of 32 rules, 256 of 256 fields (`kind`, `actor`, `statement`, `conditions`, `amounts`, `formula`, `overrides`, `defLinks`)

## Mechanical pre-pass (Layers 0–2)

- `python3 tools/rules_cc-sentencing-dispositions-restitution.py`: 32 rules (`4` definitions, `10` duties, `16` powers, `2` savings), `4` override edges (`2` resolved inside the block, `2` marked unencoded), `35` `defLinks`, `98` prose conditions, `4` combination theorems, `8` golden theorems; all quote, override-words, and section checks pass.
- `python3 tools/check_golden.py --committed-only`: PASSED.
- `python3 tools/check_counts.py`: PASSED.
- `python3 tools/accounting.py --rules results/cc-sentencing-dispositions-restitution-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml`: 32 rules, `1` raw `T1` flag (`CC-740.1-DURATION [overrides/T1] trigger 'deemed'`), explained as a shared-`<Section>` false positive from sentence 1 (`CC-740.1-DEEM` already encodes the deeming edge; sentence 2 on `CC-740.1-DURATION` contains no deeming).
- `python3 tools/comparators.py` (EN and FR): `1` formula rule (`CC-738-1-A`), `0` unaccounted items.
- `tools/boundary.py`: `2` theorems over `1` formula rule; `tests/boundary/BoundaryRestitution.lean`, `CaLaw/Rules/Restitution.lean`, and `CaLaw/Rules/RestitutionProperties.lean` exit clean under `lake env lean`.
- `grep` for `sorry` / `native_decide` in `CaLaw/` and `Rules/`: clean.

## Defect counts by field and class

- **Overall tally:** 247 `ok`, 1 `wrong`, 4 `missing`, 4 `contestable` across 256 fields (25 of 32 rules all-`ok`; 0 anchor failures).
- **By field (`ok / wrong / missing / contestable`):**
  - `kind`: 32 / 0 / 0 / 0
  - `actor`: 32 / 0 / 0 / 0
  - `statement`: 30 / 0 / 0 / 2
  - `conditions`: 29 / 1 / 0 / 2
  - `amounts`: 32 / 0 / 0 / 0
  - `formula`: 32 / 0 / 0 / 0
  - `overrides`: 31 / 0 / 1 / 0
  - `defLinks`: 29 / 0 / 3 / 0

### Non-`ok` findings (9 across 7 rules)

1. **`CC-738-1-C` (`738(1)(c)`) — `conditions` (`wrong`):** `conditions[5]` reuses generic `CAUSATION` (`"The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest."`), omitting `"or threat"` and introducing `"or loss"` (absent from s. 738(1)(c)). Anchor (EN): `"in the case of bodily or psychological harm or threat of such harm to the offender’s intimate partner or child, or any other person, as a result of the commission of the offence or the arrest or attempted arrest of the offender"`.
2. **`CC-738-1-C` (`738(1)(c)`) — `statement` (`contestable`):** Sentence 1 refers to `"the affected household member"` without specifying `"bodily or psychological harm or threat of such harm"`, while sentence 2 refers back to `"the harm or threat"`. Anchor (EN): `"in the case of bodily or psychological harm or threat of such harm to the offender’s intimate partner or child, or any other person"`.
3. **`CC-739-A` (`739(a)`) — `statement` (`contestable`):** Notes French's offender-transferor divergence but omits two parallel bilingual differences in the same sentence: French caps restitution at consideration *paid by the third party* (`"la contrepartie versée par le tiers pour le bien"`) rather than `"consideration for that property"`, and uses `"moyennant contrepartie"` without English's `"valuable"`. Anchor (FR): `"des dommages-intérêts non supérieurs à la contrepartie versée par le tiers pour le bien"`.
4. **`CC-739.4-1-ORDER` (`739.4(1)`) — `conditions` (`contestable`):** `conditions[1]` writes `"The authority is designated for this purpose."`, omitting s. 739.4(1)'s express `"by the regulations"` / `"par règlement"` requirement despite the statutory tension with s. 739.4(2) (`"by order"`). Anchor (EN): `"the court may make the order in favour of a public authority, designated by the regulations"`.
5. **`CC-739.4-1-ENFORCE` (`739.4(1)`) — `defLinks` (`missing`, Pattern 17):** `conditions[0]` references `"The court"` (`CC-716-COURT`), yet `defLinks` is `[]` while sibling `CC-739.4-1-ORDER` links `CC-716-COURT`. Anchor (EN): `"the court may make the order in favour of a public authority, designated by the regulations, who is to be responsible for enforcing the order"`.
6. **`CC-739.4-1-REMIT` (`739.4(1)`) — `defLinks` (`missing`, Pattern 17):** `conditions[0]` references `"The court"` (`CC-716-COURT`), yet `defLinks` is `[]` while sibling `CC-739.4-1-ORDER` links `CC-716-COURT`. Anchor (EN): `"the court may make the order in favour of a public authority, designated by the regulations, who is to be responsible for enforcing the order and remitting to the person making the request all amounts received under it"`.
7. **`CC-740-THEN` (`740`) — `conditions` (`contestable`):** `conditions[1]` joins the inverted English inability trigger and French ability condition with a bare `"or"` without explicitly flagging or reserving the EN/FR contradiction. Anchor (FR): `"soit d’infliger une amende au délinquant s’il estime que celui-ci a les moyens, à la fois, de se conformer à l’ordonnance de dédommagement et de payer l’amende."`.
8. **`CC-740-THEN` (`740`) — `defLinks` (`missing`, Pattern 17):** Section 740 governs both `(a)` forfeiture of `"property"` (`"forfeiture available for the same property"` in `conditions[1]`) and `(b)` `"fine"`, yet `defLinks` omits `CC-2-PROP`. Anchor (EN): `"in respect of property that is the same as property in respect of which the order of restitution may be made"`.
9. **`CC-741-1-EFFECT` (`741(1)`) — `overrides` (`missing`):** Omits a `deeming` edge (`targetEncoded: false`) for `"as if it were a judgment rendered against the offender in that court in civil proceedings"` (FR: `"comme s’il s’agissait d’un jugement rendu contre lui..."`). Anchor (EN): `"that judgment is enforceable against the offender in the same manner as if it were a judgment rendered against the offender in that court in civil proceedings."`.

## Escalations (3)

1. **`s. 740(b)` (`CC-740-B-FIRST`, `CC-740-THEN`)**: Direct EN/FR polarity inversion (`"would not have the means or ability to comply with both"` vs `"s’il estime que celui-ci a les moyens, à la fois, de se conformer à l’ordonnance de dédommagement et de payer l’amende"`).
2. **`s. 739.4(1)` / `s. 739.4(2)` / `s. 741.1` (`CC-739.4-1-ORDER`, `CC-739.4-2`, `CC-741.1-PUBLIC`)**: Statutory/bilingual tension between `"designated by the regulations"` / `"par règlement"` (`739.4(1)`), `"by order"` / `"par décret"` (`739.4(2)`), and EN `"designated by regulations made under subsection 739.4(2)"` vs FR `"désignée en vertu du paragraphe 739.4(2)"` (`741.1`).
3. **`s. 739` / `s. 739(a)` (`CC-739`, `CC-739-A`)**: Combined EN/FR shared-meaning questions across `"had lawful possession"` vs `"avait droit à leur possession légitime"`, `"has been conveyed"` vs `"qu’il a transféré"`, `"consideration for that property"` vs `"la contrepartie versée par le tiers pour le bien"`, and `"valuable consideration"` vs `"moyennant contrepartie"`.

## Disagreements against prior runs

Compared against [steward-second-reading-final-2026-12-16.json](steward-second-reading-final-2026-12-16.json) (same-family OpenAI Codex GPT-6 final pass, which recorded `256/256 ok`):

- **Disagreements (9):** `CC-738-1-C` (`conditions`: Gemini `wrong` vs prior `ok`; `statement`: Gemini `contestable` vs prior `ok`), `CC-739-A` (`statement`: Gemini `contestable` vs prior `ok`), `CC-739.4-1-ORDER` (`conditions`: Gemini `contestable` vs prior `ok`), `CC-739.4-1-ENFORCE` (`defLinks`: Gemini `missing` vs prior `ok`), `CC-739.4-1-REMIT` (`defLinks`: Gemini `missing` vs prior `ok`), `CC-740-THEN` (`conditions`: Gemini `contestable` vs prior `ok`; `defLinks`: Gemini `missing` vs prior `ok`), `CC-741-1-EFFECT` (`overrides`: Gemini `missing` vs prior `ok`).
- **Earlier not-checked items covered by this run:** Layer 4 cross-family judging (blind Google Gemini review against OpenAI drafter and second reader), plus bilingual inspection of `s. 739(a)` consideration wording and `s. 740(b)`/`s. 739.4(1)` escalations.

## Not checked

- `case law` (judicial standards for `"readily ascertainable"`, `"psychological harm"`, `"good faith and without notice"`, `"appropriate in the circumstances"`, and civil set-off)
- `guidance divergence` (prosecutorial/victim-services and provincial program practice)
- `provisions outside the closure` (provincial regulations under s. 738(2), provincial public-authority designations under s. 739.4(1)/(2), unencoded external offences/orders ss. 162.1(1), 402.2, 403, 730, 732.1, 734, 737.1, 742.3, `S.C. 2015, c. 13, s. 60(1)` text, and provincial civil court rules)
- `versions after the pinned date` (`C-46`, `Y-1.5`, `C-23.7` pit-date `2026-07-18` / current-to `2026-07-21`; `I-21` pit-date `2024-11-27` / current-to `2025-07-24`)

## Bottom line

This independent cross-family run finds `cc-sentencing-dispositions-restitution` mechanically sound on Layers 0–2 (with the single `accounting.py` `T1` flag on `CC-740.1-DURATION` explained as a shared-section false positive), but records **1 `wrong`**, **4 `missing`**, and **4 `contestable`** field verdicts plus **3 Layer 6 escalations** requiring a separate follow-up fix/adjudication PR.

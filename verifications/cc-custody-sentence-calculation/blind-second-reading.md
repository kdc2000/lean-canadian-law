# Blind second reading — cc-custody-sentence-calculation

- Role: blind independent second reader
- Model family/version: OpenAI Codex gpt-6-luna
- Date: 2026-12-17
- Source version: Justice Canada laws-lois-xml 855cdfc65207a6906c414e09a77d7f93267c5356
- Human sign-off: none
- Scope: final packet-only re-judgment after fixes; all 26 rules, all 10 fields per rule.

## Reconciled verdicts

- Rules: 26 — 24 sustained, 2 applied, 0 not-sustained.
- Fields: 260 — 256 sustained, 4 applied, 0 not-sustained.

Tallies above are calculated from the `rules` array in the adjacent JSON artifact.

## Applied fields

- **CC-743.3**
  - `actor`: The grammatical subject is the sentence of imprisonment; the prisoner is the practical service-bearer, but the provision does not expressly assign that duty. The actor is therefore recorded as an applied interpretation.
  - `defLinks`: CC-2-PERSON is a general person definition and does not define prisoner specifically; the specific prisoner meaning remains a named definition gap.
- **CC-743.6-1.2**
  - `conditions`: The statutory exception is represented in substance; its detailed CCRA parole period and external criterion remain outside this slice.
  - `defLinks`: The terms criminal organization offence and terrorism offence are named gaps. No specific encoded definition is available in this block’s linked providers.

## Fix cycle before final re-judgment

- Removed marginal-note and history nodes from operative quotes; the generator now extracts only operative text.
- Corrected actor fields for the reduced-transfer branch and the s. 743.3 service direction; retained the latter as an applied interpretation because the statutory grammatical subject is the sentence.
- Expanded s. 743.5(3)(a) and (b) conditions to identify each exact paired deeming branch.
- Split s. 743.1(3) edges to encoded subsections (1) and (2) so each target resolves; retained the external special-prison target as unencoded.
- Removed connective-only `forGreaterCertainty` edges from s. 743.5(3) and s. 743.6(2); retained operative deeming and priority content in the rules.
- Added warrant-directed-person conditions to the s. 744 conveyance and delivery rules.
- Added `CC-2-PERSON` links on the s. 744 conveyance and delivery rules after the earlier reread identified those missing links; the final blind reread sustained both.

The source packet and all final fields were independently reviewed in a separate run. The reader saw only draft data, full scoped English/French text and `docs/rule-shape.md`.

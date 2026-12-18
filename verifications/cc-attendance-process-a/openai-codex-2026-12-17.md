# Verification: cc-attendance-process-a

- **Agent role:** Independent lawyer agent, second reading
- **Model family and version:** OpenAI Codex, gpt-6-luna
- **Date:** 2026-12-17
- **Layer:** second-reading. The registry notes on main record the drafter as OpenAI Codex, gpt-6-luna; this run is the same family.
- **Drafter:** OpenAI Codex, gpt-6-luna, recorded in the block's `notes` field on main.
- **Claim statement hash:** `stmt-bb984339` (claim issue #1221).
- **Source version:** Justice Canada Criminal Code (C-46), EN/FR XML snapshot `855cdfc65207a6906c414e09a77d7f93267c5356`, point-in-time 2026-07-18. EN SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`; FR SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- **Scope:** 22/22 rules; all eight fields per rule (176 field verdicts), English and French.

## Findings

175 fields are ok; one is contestable; none are wrong or missing. The contestable point is CC-699-1's statement: English s. 699(1) separately lists “an appeal court,” while French s. 699(1) does not separately name that category. The encoding acknowledges the difference and leaves the scope unresolved. I preserve that point for adjudication rather than silently harmonizing the versions.

The eight definition-closure gaps are named: person, court, provincial court judge, justice, superior court of criminal jurisdiction, court of appeal, court of criminal jurisdiction (s. 2), and appeal court (s. 812). Two reusable definitions are linked to earlier rules (organization and peace officer).

No CBCA or provincial Securities Act intersection was identified. The block contains no typed formulas; comparator and boundary checks are not applicable.

## Mechanical checks

- `check_golden.py --committed-only`: pass; every committed-file golden expectation reproduced.
- `check_counts.py`: pass.
- `accounting.py`: 22 rules, 0 unaccounted items.
- `comparators.py`: 0 formula rules, 0 unaccounted items (not applicable to this block).
- Quote/edge/section check: 22 rules, 9 override edges, pass.
- `lake build CaLaw`: pass, 220 jobs.

## Against prior runs

One prior same-family second reading is recorded. Its registry summary reports an unresolved CC-699-1 English/French difference; this run independently reaches the same contestable point. The prior summary used a 154-field count; this run records all eight specified fields for each rule (176 verdicts).

## Not checked

- French version: checked for the encoded provisions.
- Case law.
- Guidance divergence.
- Provisions outside the closure, including the targets of marked unencoded override edges.
- Versions after the pinned date.

## Evidence

Raw verdicts: [openai-codex-2026-12-17.json](openai-codex-2026-12-17.json). Registry entry added under `cc-attendance-process-a` in `docs/rules-blocks.json`.

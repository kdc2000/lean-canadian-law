# Verification run: `cc-attendance-process-b`

- **Reviewer:** independent cross-family lawyer agent, OpenAI Codex / GPT-6 Luna
- **Date:** 2026-12-18
- **Jurisdiction:** Federal (Canada)
- **Layer:** second-reading. The block's drafter family is not recorded in the registry entry on `main`.
- **Statement hash on main:** `stmt-bb984339`
- **Source expected:** Criminal Code (C-46), English and French, pit date 2026-10-29 as recorded by the prior verification.
- **Source inspected:** `justicecanada/laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; both files report pit date 2026-07-18 and current date 2026-07-21.

## Result

The statutory review was refused at source-version preflight. The current EN and FR files do not match the 2026-10-29 source version recorded for the existing review, so none of the 25 rules or 200 rule fields received substantive verdicts. The block entry itself has no `sourceVersion`; the existing verification supplies the 2026-10-29 date.

The live block brief says `stmt-b003ed18`; `main`'s registry notes say `stmt-bb984339`. This run follows the task's instruction to verify the statement hash in `docs/rules-blocks.json` on `main`.

## Mechanical checks

- Rule generator: 25 rules; quote, override-word, section and defLink checks pass.
- Golden cases: pass (`python3 tools/check_golden.py --committed-only`).
- Counts: pass (`python3 tools/check_counts.py`).
- Accounting: 25 rules, 0 unaccounted items. No vars file applies to this prose-only block.
- Comparators: 0 typed formula rules; not applicable, 0 flags.
- Boundary suite: 0 typed formula rules; not applicable.
- `sorry` / `native_decide` scan in `CaLaw` and `Rules`: clean.
- No wrong, missing or contestable rule-field findings: no fields were judged.

## Not checked

- French version (no bilingual rule-level reading)
- case law
- guidance divergence
- provisions outside the closure
- versions after the pinned date

The raw run record is [openai-codex-gpt-6-luna-2026-12-18.json](openai-codex-gpt-6-luna-2026-12-18.json).

# Layer 5 verification attempt: source mismatch

- **Block:** `cc-attendance-process-b` — Attendance process B
- **Layer:** adversarial bilingual EN/FR
- **Reviewer role:** Layer 5 adversarial bilingual EN/FR reviewer
- **Model family and version:** OpenAI Codex (`gpt-6-luna`)
- **Date:** 2026-12-16
- **Target jurisdiction:** Federal (Canada)
- **Expected source version in registry:** Criminal Code (C-46), EN & FR, `lims:pit-date 2026-10-29`
- **Inspected source:** `justicecanada/laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; EN and FR C-46 XML each say `lims:pit-date 2026-07-18` and `lims:current-date 2026-07-21`.

## Outcome

The adversarial legal review was refused before substantive judgment under procedure 1 of `docs/lawyer-agent.md`: the packet version does not match the block's recorded source version. The local repository commit is the one recorded by `docs/source-commit.txt`; however, the registry's point-in-time date is inconsistent with that commit's two source files. No per-rule verdicts, defects, or Daoust conclusions are issued in this artifact. The verification registry is not updated because no verification run completed.

The source files inspected have SHA-256 digests:

- EN `src-data/laws-lois-xml/eng/acts/C-46.xml`: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
- FR `src-data/laws-lois-xml/fra/lois/C-46.xml`: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`

This is a source-metadata discrepancy for follow-up. It is not a judgment that the encoded rules are wrong.

## Mechanical pre-pass against the checked-out source

- Rule generator / Layer 0: pass; 25 rules and all quote, override-word, section, and defLink checks pass.
- Golden corpus: pass; every golden expectation reproduced.
- Counts: pass; counts agree with every recountable CSV.
- Accounting: pass; 25 rules, 0 unaccounted items.
- Comparator accounting: not applicable; 0 formula rules.
- Boundary suite: not applicable; no typed formulas.

These checks used the inspected July 18 XML and therefore do not override the source mismatch or authorize rule-field judgments.

## Scope withheld

All 25 rules and eight fields per rule are unjudged. The English/French shared-meaning analysis, contrary-intention analysis, operative-phrase accounting, override-direction review, applicability boundaries, case law, guidance divergence, and every adversarial error-pattern application are withheld. The prior registry run's stated not-checked items (case law, the listed Part XXVIII forms, and provisions outside ss. 704–708.1) remain unchecked.

## Reviewer record

Agent role: Layer 5 adversarial bilingual reviewer. Model family/version: OpenAI Codex (`gpt-6-luna`). Date: 2026-12-16. Source version inspected: the exact repository pin `855cdfc65207a6906c414e09a77d7f93267c5356`, with the XML dates and file digests recorded above. No credential or human sign-off is recorded.

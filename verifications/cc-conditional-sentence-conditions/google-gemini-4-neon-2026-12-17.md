# Blind Bilingual Second Reading — `cc-conditional-sentence-conditions`

- **Block:** `cc-conditional-sentence-conditions` (*Criminal Code*, R.S.C., 1985, c. C-46, Part XXIII, ss. 742.3 and 742.31)
- **Claim issue:** `#1488` (split from `cc-sentencing-custody`, Ref `#1451`, Ref `#975`)
- **Statement hash:** `stmt-eaea42af`
- **Drafting model:** `google/gemini-4-neon` (Antigravity)
- **Second-reading model:** `google/gemini-4-neon` (independent blind bilingual subagent)
- **Date:** 2026-12-17
- **Verdict:** **PASS** (22 rules / 176 fields audited; 0 material defects; 2 minor polish items applied)

## Scope & Methodology
An independent blind second-reading subagent audited all 22 generated rules (`CC-742.3-1` through `CC-742.3-10` and `CC-742.31-1` through `CC-742.31-4`) across all 8 core fields (`provision`, `sectionLabel`, `kind`, `actor`, `statement`, `conditions`, `amounts`, `overrides`) plus `quote` and `defLinks`, directly against the pinned Justice Laws XML (`src-data/laws-lois-xml/eng/acts/C-46.xml` and `src-data/laws-lois-xml/fra/lois/C-46.xml`).

## Summary of Findings
1. **Completeness & Repeals:** Every live subsection, paragraph, and subparagraph of `s. 742.3` (`(1)(a)–(e)`, `(2)(a)–(f)`, `(3)(a)–(d)`, `(4)–(9)`, `(10)(a)–(d)`) and `s. 742.31` (`(1)–(4)`) is encoded. Repealed subsections `742.3(1.1)`, `(1.2)`, and `(1.3)` (`2019, c. 25, s. 303`) are properly excluded as standalone rules and noted in `CC-742.3-1`.
2. **Bilingual (*R. v. Daoust*) Alignment:** PASS. Both substantive EN/FR wording differences are explicitly preserved in the rule statements:
   - `CC-742.3-2-a.3`: EN `"that the justice considers necessary"` vs. FR `"que le tribunal estime nécessaires"`.
   - `CC-742.3-2-c`: EN `"support or care of dependants"` (disjunctive) vs. FR `"prendre soin des personnes à sa charge et de subvenir à leurs besoins"` (conjunctive).
   - All 22 `quote` strings match verbatim substrings of the English XML.
3. **Override Edges (7/7 verified):** `CC-742.3-2-f -> 738(2)` (`.subjectTo`, external), `CC-742.3-4 -> 742.3(3)` (`.exception`), `CC-742.3-6 -> 742.3(10)` (`.subjectTo`), `CC-742.3-7 -> 742.3(10)` (`.subjectTo`), `CC-742.3-8 -> 742.3(6)` (`.subjectTo`), `CC-742.31-2 -> 742.31(3)` (`.subjectTo`), and `CC-742.31-3 -> 742.31(2)` (`.exception`).
4. **Numeric Thresholds (5/5 verified):** `2 working days` (`CC-742.3-1`), `240 hours` and `18 months` (`CC-742.3-2-d`), and `24 hours` and `7 days` (`CC-742.3-5`).
5. **Minor Polish Applied:**
   - Added `"CC-2-PERSON"` to `defLinks` on `CC-742.3-2-a.1`.
   - Broadened `actor` on `CC-742.3-5` to `"the supervisor and any person taking samples under paragraph 742.3(6)(a)"` to capture both the Form 51 notice issuer and the sample-taking interval constraint.

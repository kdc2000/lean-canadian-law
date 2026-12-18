# Section 662(4) corrective source and regression case

This is the corrective record for claim #1571 and PR #1581 at original head `160e00706f61e43a4d4fcf999e79b3b20b6daef6`. The original source-only seal and second reading remain historical artifacts. The correction follows the exact-head independent Steward review. [Original review](https://github.com/richardsondx/lean-canadian-law/pull/1581#pullrequestreview-6403908934)

In the paired July 18, 2026 Criminal Code consolidation at Justice Canada `855cdfc65207a6906c414e09a77d7f93267c5356`, subsection 662(4) requires proof of an offence under §243 and absence of proof of both murder and infanticide. The words about the case determine which acquittal is returned. The exclusion turns on both offences. The Supreme Court identifies this condition in *R. v. Levkovic*, 2013 SCC 25, paragraph 65. [Criminal Code §662](https://laws-lois.justice.gc.ca/eng/acts/C-46/section-662.html?txthl=15+1) · [Levkovic, paragraph 65](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/13031/1/document.do#page=19)

- Mixed negative case. The indictment charges murder of a child. The evidence does not prove murder, but proves infanticide and an offence under §243. Section 662(4) is unavailable because infanticide is proved. The section does not authorize the §243 fallback in that case.
- Positive control. The same count charges murder of a child, neither homicide offence is proved, and a §243 offence is proved. The jury may record the paired murder acquittal and §243 conviction.
- Test linkage. The generated Lean assertion checks that `CC-662-4` requires absence of proof of both homicide offences. This assertion protects the prose criterion. No finding on actual trial evidence is automated.

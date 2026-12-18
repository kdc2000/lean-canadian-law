# Source packet — cc-parole-ineligibility-orders

- Instrument: Criminal Code, R.S.C. 1985, c. C-46, Part XXIII, registry scope ss. 745 to 745.52 (10 Body section labels).
- Justice Canada laws-lois-xml pin: `855cdfc65207a6906c414e09a77d7f93267c5356`.
- English source: `eng/acts/C-46.xml`, SHA-256 `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`.
- French source: `fra/lois/C-46.xml`, SHA-256 `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- Both source files identify point-in-time 2026-07-18 and XML current-date 2026-07-21. Examined 2026-12-18. Justice Laws now reports the Code current to 2026-11-29, last amended 2026-07-18; the review checked the consolidated sections and amendment history for the scoped provisions through that date.
- Applicable interval: no single interval is asserted for every route. The encoding records express offence/conviction/sentencing boundaries in each provision. Historical application beyond those express boundaries remains a named gap.

## Scope, amendments, and temporal evidence

Both language XML Body sections 745–745.52 were inspected, including direct repeal markers and the related/not-in-force material. Sections 745.6 onward belong to sibling blocks and are treated as dependencies only. The statutory amendment changes in 2026 were checked against S.C. 2026, c. 11, c. 12 and c. 19 and Justice Laws' current consolidation. Chapter 12 section 13 added section 745.52, effective July 18, 2026. Chapter 19 section 74 coordinated/replaced that section in the same commencement sequence; chapter 12 section 18 records the controlling coordination. The source's July 18 point-in-time wording matches the operative consolidation. Section 745.52 applies through its stated sentencing and offence categories; no broader retroactive application is asserted.

Section 745.51 is printed in the consolidation but is not operative law: *R. v. Bissonnette*, 2022 SCC 23, declared it of no force or effect immediately and retroactively to enactment in 2011. The encoding preserves that distinction and does not state a current power to impose consecutive ineligibility periods under that section. The prior-law outcome described by the Court is not expanded into a general rule in this block. [Supreme Court of Canada reasons](https://scc-csc.lexum.com/scc-csc/scc-csc/en/19405/1/document.do), disposition at paras. 143–144.

Sections 745.21(2) and 745.51(3) apply according to murders committed after the respective provisions came into force and specified sentencing statutes. Section 745.01(2) excludes offences committed on or after its coming-into-force day. The material is preserved as express temporal conditions; this packet does not infer a person's governing version from sentencing date alone. Interpretation Act savings and event-specific historic versions require facts and are not encoded as general rules.

## Definition closure and named gaps (pre-draft)

Estimated closure: 29 named term and dependency entries. No local definitions are enacted in these ten sections. The pilot's `CC-2-IND` provider is not used because the operative scope does not use the defined term “indictable offence.”

1. Person and offender — Criminal Code interpretation and context; gap.
2. Accused — Criminal Code definition/context; gap.
3. Conviction, guilty finding, and prior conviction — procedure and offence-specific context; gap.
4. High treason — Criminal Code offence provisions; gap.
5. First-degree murder — Criminal Code offence provisions; gap.
6. Second-degree murder — Criminal Code offence provisions; gap.
7. Culpable homicide — Criminal Code s. 222; gap.
8. Manslaughter — Criminal Code offence provisions; gap.
9. Qualifying manslaughter circumstances — Criminal Code s. 236(2)(a)–(d); gap.
10. Murder, including the status of a previous culpable-homicide conviction — Criminal Code provisions/case law; gap.
11. Offence and commission date — offence-specific and temporal context; gap.
12. Sentence and sentencing — Criminal Code sentencing procedure; gap.
13. Imprisonment for life — Criminal Code sentence provisions; gap.
14. Parole and release on parole — Corrections and Conditional Release Act (CCRA); gap.
15. Parole eligibility — Criminal Code and CCRA; gap.
16. Parole-ineligibility period — Criminal Code and CCRA; gap.
17. Normal eligibility for parole — CCRA; gap.
18. Parole period served and time actually served — CCRA and sentence administration; gap.
19. Trial judge and judge presiding at trial — court procedure; gap.
20. Any judge of the same court — court organization and substitution rules; gap.
21. Court — Criminal Code and court statutes; gap.
22. Jury and discharge of jury — Criminal Code procedure; gap.
23. Jury recommendation and its consideration — local statutory context plus judicial discretion; prose debt.
24. Order — Criminal Code sentencing procedure; gap.
25. Age at offence, under 18, under 16, and 16 or 17 — age facts and Youth Criminal Justice Act context; gap.
26. Crimes Against Humanity and War Crimes Act ss. 4 and 6 offences — external statute; gap.
27. Intentional killing — external offence elements; gap.
28. National Defence Act sentencing route — external statute; gap.
29. CCRA application after a reduced period, named in s. 745.01(1) — external parole regime; gap.

`CC-2-IND` is the only related pilot definition provider inspected; its term does not occur in the operative scope, so no `defLinks` are claimed. Section 745.6(2) is an external exception target. Sections 745.4, 745.5, and 745.52 are encoded as in-scope rules rather than treated as definitions. The factors “character,” “nature of the offence,” “circumstances surrounding its commission,” and fitness are evaluative prose conditions; each remains marked debt under Design Plan v2.

No identified CBCA or provincial Securities Act intersection. This block is federal criminal sentencing law; no corporate tax, securities, or insolvency rules are implicated.

## Golden cases fixed before drafting

1. A person convicted of first-degree murder is sentenced to life imprisonment: paragraph 745(a) sets 25 years before parole eligibility; the judge's discretion under section 745.4 is limited to second-degree murder and does not alter this route.
2. A second-degree murder conviction with no qualifying prior conviction starts at 10 years under paragraph 745(c); section 745.4 permits a substituted period only above 10 and at most 25, after the stated factors and any jury recommendation are considered.
3. A prior culpable-homicide conviction that was murder engages paragraph 745(b)'s 25-year route; a non-murder culpable-homicide conviction does not meet that stated prior-conviction condition.
4. A jury's recommendation under section 745.2 is optional; the judge must ask the question in a qualifying second-degree murder case and must consider any recommendation, but is not bound by it.
5. For a qualifying manslaughter sentence under paragraph 745(c.1), section 745.52(1)(a) permits substitution above 10 through 25 years. For a young offender sentenced under paragraph 745.1(a), subsection 745.52(1)(b) permits a period from five to seven years; the judge must consider age as well as the other listed factors.
6. Section 745.51's printed consecutive-period power is not treated as operative after *Bissonnette*; the declared invalidity is retroactive to enactment.

The block does not calculate an amount or formula; numeric periods and legal limits are statutory text, not computed outputs. No worked formula fact patterns are applicable.

Reviewer-of-record metadata: agent role: rule drafter and reviewer of record; model family and version: OpenAI Codex (GPT-6 Luna); date: 2026-12-18; source version: Justice Canada Criminal Code XML commit `855cdfc65207a6906c414e09a77d7f93267c5356`, point-in-time 2026-07-18, EN/FR.

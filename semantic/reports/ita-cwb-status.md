# Canada Workers Benefit semantic status

Thirty-five of 42 encoded records have a scoped proof. The latest eight cover working income, adjusted net income, the subsection 122.7(1.1) option, provincial agreements under section 122.71, the two institution definitions, the qualifying student definition and the ineligible individual definition. Each proof declares its inputs and scope. The table describes the scope of each successful binding and the work left on the other records.

## Open interpretation questions

Both language versions of subsection 122.7(3) permit the D(b) predicate to hold through an eligible dependant and D(c) to hold through a disability-eligible spouse. Lean proves the two literal predicates and the precise overlap. The choice of amount for that combination remains open.

The ineligible-individual definition also needs bilingual adjudication on counting separate enrolment periods. Lean proves the predicate under the English total-of-weeks reading and under the French single-period reading, and proves that the French reading never makes more people ineligible. The choice between the readings remains open. The eligible-individual theorem takes a supplied ineligibility finding.

In the eligibility and benefit arithmetic batch, Astra 6.3 Light was requested for these difficult readings. The Codex account did not expose the model and the API credential had expired. The escalation returned no review.

## Rule inventory

| Rule | Scope or remaining work | Status |
|---|---|---|
| `CWB-D-ANI` | The supplied income computation applied after removing the four listed kinds of inclusion and the three listed deductions. No linearity of income is assumed. | Verified at stated scope |
| `CWB-D-COHAB` | Needs relationship and separation timing, with explicit spouse eligibility. | Unverified |
| `CWB-D-DEI` | Adopts the subsection 118.6(1) meaning: designated exactly when some part of that definition describes the institution, on supplied findings. | Verified at stated scope |
| `CWB-D-EDEP` | Needs executable child, parent and dependant definitions and claimant assignment. | Unverified |
| `CWB-D-EIND` | Eligible individual predicate over supplied residency, ineligibility, year-end age, partner and parent findings. | Verified at stated scope |
| `CWB-D-ESPOUSE` | Needs relationship and separation timing, with explicit spouse eligibility. | Unverified |
| `CWB-D-IIND` | Ineligibility predicate over supplied findings and period lengths, proved for both the English total-of-weeks reading and the French single-period reading of paragraph (b). The choice between them is not made. | Verified at stated scope, interpretation open |
| `CWB-D-ROI` | The return must be required or would be required if Part I tax were payable, and must fall outside all four listed excluded return categories. | Verified at stated scope |
| `CWB-D-WI` | Total of supplied amounts over paragraphs (a) to (c), leaving out business income earned as a specified member of a partnership and all other kinds. | Verified at stated scope |
| `CWB-D-COHAB-1226` | Needs relationship and separation timing, with explicit spouse eligibility. | Unverified |
| `CWB-D-DEI-1186` | Which of subparagraphs (a)(i) and (a)(ii) and paragraphs (b) and (c) describe an institution, on supplied findings, with the three-week course minimum. | Verified at stated scope |
| `CWB-D-QSTUD-1186` | Whether an individual is a qualifying student for a month and under which subparagraph of paragraph (a), with the conditions of paragraphs (b) to (d), on supplied findings. | Verified at stated scope |
| `CWB-D-CHILD-252` | Needs executable child, parent and dependant definitions and claimant assignment. | Unverified |
| `CWB-D-PARENT-252` | Needs executable child, parent and dependant definitions and claimant assignment. | Unverified |
| `CWB-122.7-1.1` | One choice applies to working income and adjusted net income of the individual and of any eligible spouse. The totals under each way of reading the Act are supplied. | Verified at stated scope |
| `CWB-122.7-1.2` | Needs executable election and saving provisions. | Unverified |
| `CWB-122.7-1.3a` | Adjusted net income arithmetic once the claimant has been selected as the strictly lower earner. | Verified at stated scope |
| `CWB-122.7-1.3b` | Adjusted net income arithmetic once the spouse has been selected as the lower earner or the working incomes tie. | Verified at stated scope |
| `CWB-122.7-2-single` | Arithmetic correspondence of benefit2Single to the independent s. 122.7(2) single-branch reference formula, for all Amount inputs. Nothing else: not eligibility, not s. 122.7(5), not the family branch, not the disability supplement. | Verified at stated scope |
| `CWB-122.7-2-family` | Family arithmetic under A(b) and B(b), with both household totals and a zero floor. | Verified at stated scope |
| `CWB-122.7-3a` | Disability supplement arithmetic with neither an eligible spouse nor an eligible dependant. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-3b` | Disability supplement arithmetic under D(b), using claimant working income and applicable household adjusted net income. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-3c` | Disability supplement arithmetic under D(c), using the 7.5 percent household phase-out. Also verifies the literal branch predicate on supplied qualification facts. | Verified at stated scope |
| `CWB-122.7-5a` | For the base benefit, an agreement between the two otherwise eligible spouses restricts eligibility to the agreed claimant. | Verified at stated scope |
| `CWB-122.7-5b` | For the base benefit, when two otherwise eligible spouses have no agreement, only the designated claimant qualifies under this restriction. | Verified at stated scope |
| `CWB-122.7-10a` | When at least two distinct eligible individuals could count the same child, their agreement assigns that child only to the agreed claimant. | Verified at stated scope |
| `CWB-122.7-10b` | When at least two distinct eligible individuals could count the same child and there is no agreement, the Minister’s designation restricts the child to one claimant. | Verified at stated scope |
| `CWB-122.7-11a` | Within this subdivision the bankruptcy calendar year replaces the ordinary taxation-year reference, except in subsection (11) itself. | Verified at stated scope |
| `CWB-122.7-11b` | For the December 31 period, include the January 1 period’s working income and adjusted net income in their respective totals where subsection (11) applies. | Verified at stated scope |
| `CWB-122.7-12a` | For a death after June 30, Canadian residence is deemed for the period from death to year-end, at the supplied pre-death Canadian place when known. | Verified at stated scope |
| `CWB-122.7-12b` | For a death after June 30, the year-end age is the age the person would have attained if alive on December 31. | Verified at stated scope |
| `CWB-122.7-12c` | For a death after June 30, the deceased is deemed to be the surviving person’s year-end cohabiting spouse or common-law partner if the relationship existed immediately before death and the survivor has no other such partner at year-end. | Verified at stated scope |
| `CWB-122.7-12d` | For a death after June 30, attribute an actual return filed by the deceased’s legal representative to the deceased. | Verified at stated scope |
| `CWB-122.71` | Supplied agreement amounts replace both statutory amounts for an eligible individual resident at year-end in a province with an agreement. The agreement amounts are supplied. | Verified at stated scope |
| `CWB-122.72-1` | One sixth of the supplied total of the preceding-year base benefit and disability supplement. | Verified at stated scope |
| `CWB-122.72-2` | The unconsolidated current payment must be strictly below $33 and the statutory reasonable-expectation finding for all later specified months must hold. | Verified at stated scope |
| `CWB-122.72-3a` | When consolidation applies, the current specified month receives its original amount plus all later specified amounts. | Verified at stated scope |
| `CWB-122.72-3b` | A full consolidation preserves the original amounts for subsection (3) and eliminates the duplicate later amounts in the deemed-paid ledger. The ledger stays as supplied if the gate is false. | Verified at stated scope |
| `CWB-122.72-4` | The ordered schedule is July and October of the given taxation year, then January of the following year. | Verified at stated scope |
| `CWB-122.72-5` | Any of the three statutory findings disqualifies the individual for the specified month, including confinement of at least 90 days in the taxation year if it started by the first day of the specified month. | Verified at stated scope |
| `CWB-122.72-6` | The counterfactual payment finding and the qualifying event determine the notifier and the month before whose end notice is due. December rolls into January of the following year. | Verified at stated scope |
| `CWB-122.72-7` | Recompute the prior-year benefit without the eligible spouse when that spouse is disqualified under subsection (5) for the same specified month, then take one sixth. | Verified at stated scope |

## Model cost

### Eligibility and benefit arithmetic batch

GPT-6.2 Sol ran at medium reasoning. The amounts below use the session token counter through completion of the local proofs and status report and [OpenAI Standard short-context API prices](https://developers.openai.com/api/docs/pricing/). They estimate API-equivalent spend in USD. Codex subscription credits and GitHub Actions costs are outside the estimate.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 133,197 | 2,575,935 | 8,780 | $0.6118 | **$0.0874** |

Both Astra requests failed before inference and returned no billable token usage. The denominator excludes the two CWB rules already verified on main.

### Advance-payment batch

GPT-6.2 Sol ran at medium reasoning. The session counters cover the prior PR merge, implementation, and local verification of this batch through generation of the coverage report. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 7 | 34,979 | 4,624,185 | 12,329 | $0.6557 | **$0.0937** |

### Claimant coordination and bankruptcy batch

GPT-6.2 Sol ran at medium reasoning. The cumulative session counters cover the prior PR check and merge, implementation and local verification through this coverage snapshot. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 6 | 34,574 | 12,477,671 | 14,734 | $1.4643 | **$0.2440** |

### Post-death and filing batch

GPT-6.2 Sol ran at medium reasoning. The cumulative session counters cover the prior PR check and merge, implementation and local verification through this coverage snapshot. The same Standard API rates apply, with reasoning included in output tokens. The estimate excludes GitHub Actions and subsequent review.

| New verified rules | Uncached input tokens | Cached input tokens | Output tokens | Estimated USD | USD per new verified rule |
|---:|---:|---:|---:|---:|---:|
| 5 | 11,891 | 5,207,610 | 7,616 | $0.6207 | **$0.1241** |

### Income, student and agreement batch

Fable 5.2 ran in a Claude Code cloud session. Token counts were not recorded for this batch, so no cost estimate is given.

| New verified rules | Estimated USD |
|---:|---:|
| 8 | not measured |

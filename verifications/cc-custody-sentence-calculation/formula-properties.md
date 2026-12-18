# Formula properties and limits — cc-custody-sentence-calculation

Reviewer of record: drafting agent, OpenAI Codex GPT-6, 2026-12-17. Source: Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`; bilingual Criminal Code C-46 at point in time 2026-07-18, XML current-date 2026-07-21.

## Encoded expression

For each of ss. 743.6(1), (1.1) and (1.2), the finite-term calculation is `lesser(rate(1/2, sentenceYears), 10)`, with output in years. The subsection's two-year sentence gate and the ten-year cap are also recorded in `amounts`. Two pre-draft worked cases evaluate to 9 years for an 18-year sentence and 10 years for a 30-year sentence.

The slice proves the two example results in Lean and proves, for every `Amount` input, that the encoded expression does not exceed 10 years (`parole_ceiling_never_exceeds_ten_years`). The boundary report tests the cap at 9, 10 and 11 years, and reports that both comparator flip and cap shift are discriminated for all three formula rules.

## Recorded limits

- Life sentences are included in the statutory triggers for subsections 743.6(1), (1.1) and (1.2), but `sentenceYears` is a finite rational quantity and does not encode a life sentence. The statements mark that branch as prose debt; the theorem proves the formula only and makes no substitute for the statutory application to life sentences.
- The amount model does not encode calendar conventions, fractional-year conversion, release-date computation or rounding. No rule states an actual release date.
- The universal Lean property proves only the upper cap. The `Amount` domain has no type-level sentencing constraints, so it does not prove a nonnegative input, the two-year statutory precondition, or a nonnegative output for arbitrary negative inputs.
- `comparators.py` is designed around dollar-valued comparators. It flags the literal 10 as an unaccounted cap in each language because it does not recognize the statute's duration wording (“ten years” / “dix ans”) as the same comparator. Those six flags are retained and adjudicated as a checker limitation; no checker or formula was changed to hide them.

# Golden cases

Written before the first draft. Source: Criminal Code C-46, EN/FR XML in
Justice Canada snapshot `855cdfc65207a6906c414e09a77d7f93267c5356`,
consolidated to 2026-07-18. Drafting reviewer of record: OpenAI Codex GPT-6
Luna, 2026-12-18.

These are statutory fact patterns. Conditions are prose in this block, so
the repository has no executable evaluator for the legal facts; the slice's
kernel checks the rule records and the blind reviewer compared each expected
outcome to both texts.

| Case | Facts | Expected result | Rule records | Result |
|---|---|---|---|---|
| G1: indictment reference | The indictment charges an offence for which prior convictions may permit greater punishment. | The indictment may contain no reference to those prior convictions. | `CC-664` | Pass: prohibition and trigger recorded. |
| G2: good-character rebuttal | At trial the accused adduces good-character evidence; before verdict the prosecutor offers evidence of a prior conviction. | The prosecutor may answer with evidence of any prior conviction, including one that may permit greater punishment. | `CC-666` | Pass: trial, response and pre-verdict conditions recorded. |
| G3: similar name | In summary-conviction proceedings a defendant's name resembles an offender's name on a qualifying certificate or copy, with no contrary evidence. | Similarity is evidence of identity, not conclusive identity; contrary evidence removes this statutory route. | `CC-667-2.1` | Pass: source, proceeding type and rebuttable status recorded. |
| G4: successor in jury trial | A judge-and-jury trial has started; the judge cannot continue; there is no verdict or adjudication. | The successor may continue or restart without another election. If continued, evidence before the prior judge is deemed adduced before the successor; English and French consent wording is separately stated and outcome-dependent cases are reserved. | `CC-669.2-3`, `CC-669.2-4`, `CC-669.2-5` | Pass: restart/continue alternatives, deeming, and language divergence recorded. |

No formulas or amounts are computed in this block; worked amount fact
patterns are not applicable.

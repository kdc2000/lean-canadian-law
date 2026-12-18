# Blind second reading — cc-parole-ineligibility-orders

- Drafter: OpenAI Codex (GPT-6 Luna), 2026-12-18.
- Reader: independent fresh subagent, OpenAI Codex (gpt-6-luna), 2026-12-18; same model family as drafter.
- Source: Justice Canada Criminal Code XML pin `855cdfc65207a6906c414e09a77d7f93267c5356`, point-in-time 2026-07-18, EN/FR; hashes are in `source-packet.md`.
- Blind packet: draft rule JSON, full English/French text for ss. 745–745.52, and `docs/rule-shape.md`. The reader did not see the generator, registry, prior verdicts, closure receipt, or external case law.

## Initial reading

The reader checked 27 rules and recorded 41 correction points across 24 rules. Field verdicts from the initial JSON were: kind 1 wrong; actor 2 wrong and 3 unresolved; statement 10 missing, 2 wrong, and 3 unresolved; conditions 8 missing, 2 wrong, and 3 unresolved; overrides 4 missing; quotes 1 missing and 1 wrong; definition links 0 non-ok; bilingual scope 8 wrong and 2 missing. The three unresolved s. 745.51 legal-status items were corrected to state that current status is not derived from the provision text; legal force is separately supported in the source packet by the Supreme Court's *R. v. Bissonnette* reasons.

## Fix-cycle reconciliation

- Sustained and applied: **40** initial correction points.
- Not sustained: **1** — a proposed separate override edge on s. 745.21(2). The subsection is encoded as an `applicationGate` and sets out the temporal application class without override words; the final reread found no override defect.
- Reconciliation: **40 applied + 1 not sustained = 41 initial correction points**.

Comparing the first draft JSON with the final JSON, 26 rules changed: actor on 4 rules, kind on 1, statement on 17, conditions on 17, override edges on 2, and quotes on 3. No definition-link field changed.

Two later re-judges found additional s. 745.51 scope conditions and then the qualifying manslaughter circumstance in each s. 745.52(1) route; those corrections were applied. The final independent reread checked all 27 records and found **0 remaining rule-field findings**. See `blind-second-reading-final.json` for the final tally and `blind-second-reading-correction-pass.json` for the prior re-judge.

The permitted blind packet did not include the separate definition-closure receipt, so the final reader marked whole-block closure unverified. The block's 29-entry closure and named gaps are recorded in `definition-closure.md` and `source-packet.md`.

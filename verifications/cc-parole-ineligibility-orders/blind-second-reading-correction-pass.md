# Independent re-judge: corrected parole ineligibility rules

## Verdict

The correction pass handles the principal bilingual wording differences and correctly treats the legal status and commencement of section 745.51 as unresolved by this packet. I find **24 of 27 rules sound on the fields reviewable from this packet**. Three section 745.51 records remain incomplete: subsections (1) and (3) omit operative scope conditions, and subsection (2) omits the event that triggers its reasons duty. The block also has an outstanding definition-closure gap under the rule-shape contract.

This is a packet-only review. It does not decide current validity, commencement dates, or case-law definitions.

## Remaining corrections and gaps

1. **CC-745-51-1 — conditions and statement.** The record says only that the historical text purported to permit consecutive periods for multiple murders. The provision additionally requires sentencing under section 745 of an offender convicted of murder who has already been convicted of one or more other murders; it identifies the trial judge or, if unable, a judge of the same court; and specifies the character, offence, circumstances, and any section 745.21 recommendation as considerations. Encode the material statutory scope and the designated actor in the statement/conditions. Keep the caveat that the packet does not settle present legal status.
2. **CC-745-51-2 — conditions.** The statement captures the reasons duty but the only condition says “Historical statutory text only.” Add that the duty applies when the judge decides whether to make a subsection (1) order, and identify the subsection (1) order as its subject. Retain the legal-status limitation.
3. **CC-745-51-3 — conditions and statement.** The record says “qualifying post-commencement murders and sentences under the named federal statutes,” but its conditions contain only the historical-text caveat. State the actual condition: conviction of murders committed on a day after the section’s commencement day and sentencing under one of the three named Acts. Preserve the English commencement wording as quoted; the packet cannot establish the actual commencement date or present legal validity.
4. **Definition closure — block-level gap.** All 27 `defLinks` arrays are empty and no definition rules are included. The contract requires each relied-on defined term to be encoded, or named as a gap. This packet does not establish the case-law meaning of culpable homicide/murder or the definitions and legal meaning of referenced terms such as murder, manslaughter, and high treason. Mark the definition closure as incomplete and identify those terms/references for follow-up; do not supply case-law definitions from this packet.

## Field review

- **Kinds:** Appropriate across the 27 records. The jury recommendation records are permissions, judge recommendation questions/reasons are duties, judge sentencing choices are powers, and commencement/application provisions are gates.
- **Actors:** Appropriate for the ordinary rules. For 745.51(1), the actor is underspecified: the text names the trial judge or, if unable, any judge of the same court. The same judge alternative is relevant to the decision whose reasons are required under (2). “Historical text only” appropriately limits the claimed legal effect but does not replace the statutory actor.
- **Statements and conditions:** The ordinary provisions substantially track the supplied text. The material omissions are the section 745.51 records listed above. Section 745.52(1) appropriately gives the two different sentencing routes and leaves the factors to subsection (2).
- **Overrides:** The express “subject to” relations in 745 and 745.2 and 745.4 are recorded. The exception in 745.01(1) and the non-application gate in 745.01(2) are represented. No additional express override edge is required by the supplied text.
- **Quotes:** Quotes reviewed are verbatim excerpts from the supplied provisions. Several are narrow trigger phrases rather than the operative clause as a whole; the contract requires a non-empty verbatim quote, not a complete quotation, so this is not counted as a defect. Ensure the separate mechanical quote check is run before landing.
- **Definitions:** No definition links are supplied. This is an explicit block-level closure gap, not a basis to invent meanings.
- **Bilingual scope and limitations:** The records generally state the English/French differences instead of silently harmonizing them. In particular, 745(b), 745(b.1), 745(d), 745.1(a), 745.2, and 745.21(2) preserve relevant differences. The wording in 745.21(2) accurately flags the distinct English/French commencement formulations in the packet; actual dates and legal effect remain unsettled. The three 745.51 records expressly reserve current legal status as outside the packet. No validity or commencement conclusion should be drawn from those records.

## Tally

| Measure | Count |
|---|---:|
| Rules reviewed | 27 |
| Sound rule records on reviewed fields | 24 |
| Rule records requiring correction | 3 |
| Outstanding rule-level fields | 5 (745.51(1): statement/scope, conditions; 745.51(2): conditions; 745.51(3): statement/scope, conditions) |
| Outstanding block-level matters | 1 definition-closure gap |
| Case-law validity/commencement questions resolved by this packet | 0 |

The five field count groups statement/scope and conditions as field classes, not individual missing subclauses. Quotes and the recorded 745.51 legal-status caveat are not outstanding fields.

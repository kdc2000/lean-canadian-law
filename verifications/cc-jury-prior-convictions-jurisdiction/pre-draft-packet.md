# Pre-draft source, closure and golden-case packet

Reviewer of record: drafting agent, OpenAI Codex GPT-6 Luna, 2026-12-18.

## Source and period

Instrument: Criminal Code (C-46), Justice Canada `laws-lois-xml` snapshot
`855cdfc65207a6906c414e09a77d7f93267c5356`. Both official XML files are
consolidated to 2026-07-18 (`lims:pit-date`); `lims:current-date` is
2026-07-21. English `eng/acts/C-46.xml` SHA-256:
`acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`.
French `fra/lois/C-46.xml` SHA-256:
`b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
The encoding describes the point-in-time text at 2026-07-18, not a claim
about later consolidations. Case law, appointments/designations, and
individual proceeding facts are outside this statutory slice.

The XML has eleven English structural labels in scope. The grouped marker
`668 and 669` covers two numbered sections; the French label is `668 et
669`. Repealed sections 665 and 668–669 are checked as repeal markers and
produce no operative rule. Operative text is at ss. 664, 666–667, 669.1–
669.3, and 670–672. The enacting references show ss. 664, 666, 667, 669.1,
669.2, 669.3, 670, 671 and 672. Section 667's latest in-force date in the
XML is 2012-10-23. Section 669.2's 2011 amendment is marked in force
2011-08-15; its 2022 amendment is marked in force 2023-01-14 in both XML
files. The 2022 amendment is s. 40 of [S.C. 2022, c. 17](https://laws-lois.justice.gc.ca/eng/AnnualStatutes/2022_17/FullText.html);
the Act states ss. 1–61 come into force 30 days after assent (assent
2022-12-15), consistent with 2023-01-14. The pinned consolidation
therefore contains that operative amendment. Direct repeal markers for
ss. 665 and 668–669 appear in both language texts. No other commencement,
repeal, savings, or transition provision was found for this scope in the
pinned Code text.

## Definition closure and gaps

Pre-draft scan estimate: 11 terms with statutory definitions in or
incorporated by the scoped text, below the 40-term trigger. They are:
`indictment` (pilot-cc, CC-2-IND); `person`, `prosecutor`, and `provincial
court judge` (CcAppealsSupremeCourt); `clerk of the court`
(CcJuryQualificationsEmpanelling); `accused` and `court` (s. 716 in
SentencingProcedureCommencement); `summary conviction court` (s. 785 in
CcSummaryConvictionAdjudication); and `offender`, `justice`, and
`fingerprint examiner` (s. 2 and s. 667(5), encoded in this slice).

Named gaps: `defendant`, `previous conviction`, `good character`,
`verdict`, `evidence`, `certificate`, `adjudication`, `trial`, and `jury`
are not given definitions used by these provisions; their ordinary or
contextual legal meaning is not expanded. Section 730, the Young Offenders
Act, the Youth Criminal Justice Act, Forms 44–45, provincial court
administration, and case law are external dependencies, not encoded
provisions. Statutory terms that appear in the provision text but do not
control a rule's defined-term meaning are recorded as prose conditions.

No formulas are present. Prose-condition debt is retained where a rule
depends on procedural circumstances. English and French wording is read
side by side; differences that could affect an outcome are reserved in
the rule statements or verification record rather than resolved by this
statutory encoding.

## Deterministic accounting adjudication

The English `tools/accounting.py` scan reports one D1 flag on `CC-667-1-a`
for the word `justice`. The only occurrence is in the external instrument
title “Youth Criminal Justice Act.” This is not the Criminal Code s. 2
defined term `justice`, and the rule does not rely on that definition. The
flag is an automated substring false positive; no `CC-2-JUSTICE` link is
added to this rule. The other definition references are linked, and no
override or amount flags remain.

## Golden cases written before drafting

1. **Prior-conviction count restriction (s. 664).** An indictment charges
   an offence for which a previous conviction can increase punishment.
   Expected: the indictment must contain no reference to prior
   convictions. This is a prohibition on the indictment's content.
2. **Good-character rebuttal (s. 666).** At trial, the accused adduces
   evidence of good character. Before verdict, the prosecutor offers
   evidence of an earlier conviction that can increase punishment.
   Expected: s. 666 permits that rebuttal; after verdict or without the
   accused's character evidence, this permission's stated trigger is
   absent.
3. **Name-similarity evidence (s. 667(2.1)).** In summary-conviction
   proceedings, a defendant's name resembles the name in a qualifying
   certificate, with no contrary evidence. Expected: similarity is
   evidence of identity, not conclusive identity. If contrary evidence is
   present, the statutory absent-contrary-evidence route is unavailable.
4. **Successor judge in jury trial (s. 669.2(4)–(5)).** A judge-and-jury
   trial has begun, the judge cannot continue, and no verdict or
   adjudication exists. Expected: the succeeding judge may continue or
   restart without another election; on continuation, prior evidence is
   deemed adduced before the successor, subject to the parties' consent to
   repeat any part.

These are text-derived expected outcomes for the independent second reader;
they do not assert a ruling on contested case-law questions.

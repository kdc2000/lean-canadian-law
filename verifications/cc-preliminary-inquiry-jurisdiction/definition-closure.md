# Definition closure and scope gaps

Child scope: Part XVIII, Criminal Code ss. 535, 536, 536.1 and 536.2,
as approved by Steward on claim issue #1342 on 2026-12-17. The approved
source snapshot is `laws-lois-xml` commit
`855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 EN/FR, pit-date
2026-07-18. See `pre-draft-golden.md` for source hashes and period caveats.

The scanned provisions contain no local definition provision. Closure
review identified 27 dependency terms or instruments: eight Code-wide
actors and classifications (accused, justice, justice of the peace, judge,
provincial court judge, indictable offence, information, and provincial
court); six external statutory or procedural dependencies (ss. 469, 553,
565(1)(a), 577, 482 and 482.1); and thirteen procedural or contextual
concepts (charged, punishable by, maximum actually applicable, request,
preliminary inquiry, same transaction, evidence, election, re-election,
deemed election, territorial division, before a justice, and personal
appearance). The prosecutor, provincial court judge and person terms link
to the existing §2 definition providers in `CcAppealsSupremeCourt`. The
closure remains 27 dependencies, with three linked to existing providers
and 24 named gaps; no definition rule is added to this child.

The manifest `docs/law-dependencies.json` lists §§ 469, 482, 482.1, 553,
565 and 577, matching their use in the encoded provisions. Section 577 is
also the substantive source for the express `subjectTo` priority edge in
§§ 536(4) and 536.1(3); that target remains outside this slice.

Named gaps retained: statutory and case-law content of the cited external
provisions; meanings and legal tests for “same transaction,” “charged,”
and “punishable by”; the legal determination of the maximum actually
applicable to a particular accused; court rules setting request periods;
the requirements for a valid request, election, re-election or written
submission; the territorial facts; and transition/savings questions tied
to offence date, commencement, charge, request or a pre-existing
entitlement. The statutory prose is recorded without resolving those
questions. The s. 536 provincial route and s. 536.1 Nunavut route remain
separate.

## Reviewer of record

- Agent role: rules-block drafter.
- Model family and version: OpenAI Codex, GPT-6 Luna.
- Date: 2026-12-17.
- Source version: Justice Canada `laws-lois-xml` commit
  `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 EN/FR,
  pit-date 2026-07-18.

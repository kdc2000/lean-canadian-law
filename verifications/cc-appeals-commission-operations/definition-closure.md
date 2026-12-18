# Definition closure and named gaps

## Sizing result

The registry scope contains 8 live section labels. The English source scan
contains 11 subsection nodes and 28 paragraph nodes. The final closure estimate
is 38 terms: 10 encoded locally or reused from an earlier encoded block, and
28 named gaps. This remains below the block-sizing trigger of more than 40
terms.

## Encoded terms

Four local `definition` rules in `CaLaw/Rules/CcAppealsCommissionOperations.lean`
record the support forms listed in s. 696.84(2)(a) to (d): community-service
direction or access, translation and interpretation, support for necessities,
and legal assistance.

Six linked definitions are already encoded in prior slices:

- `CC-696.7-APPLICANT`, `CC-696.7-COMMISSION`, and `CC-696.7-MINISTER` in
  `cc-appeals-commission-establishment`;
- `CC-2-AG` and `CC-2-VICTIM` in `cc-foundations-general`;
- `CC-2-COURT-OF-APPEAL` in `cc-appeals-supreme-court`.

The applicant definition applies to a person in an application already made.
It does not define “potential applicant”; each rule that uses both terms says
so explicitly. “Chief Commissioner” is used as an office title. The earlier
slice records that office's composition, full-time status and management role,
but does not supply a lexical definition; the operations rule therefore does
not link its s. 696.87(1) reporting rule to the full-time-status record as if
that record defined the title.

## Named gaps

The following 28 terms or meaning clusters are not defined by the local slice
and are not all supplied by its linked definitions:

1. “potential applicant”;
2. the eligibility meaning of “applicant in need”;
3. the “without means” criterion;
4. “fiscal year” (Interpretation Act, s. 35);
5. Parliament and “each House”;
6. a House's sitting day;
7. “report” and “annual report” as a defined instrument;
8. “confidential information”;
9. the likelihood standard for interference with the proper administration of justice;
10. “court” apart from the linked Criminal Code definition of “court of appeal”;
11. “new trial”;
12. “hearing”;
13. applicants' “representatives”;
14. “interested persons”;
15. an application made “on behalf of” a person;
16. the review-process stages and their procedures;
17. “policy” and “practice” beyond the provisions' own usage;
18. the authority responsible for appointing Commission employees (s. 696.86 is passive);
19. the Public Service Employment Act's appointment rules;
20. secure handling, storage, transportation and transmission procedures;
21. Treasury Board policies and directives;
22. the Statutory Instruments Act and its application outside the stated exception;
23. the Correctional Service of Canada;
24. the Parole Board of Canada;
25. programs, services and conditional-release processes;
26. service providers;
27. technical or specialized knowledge;
28. detailed support eligibility beyond the examples in s. 696.84(2).

The Commission's mandate remains a dependency on the encoded s. 696.72(a)–(b)
rules in the establishment slice. This block does not re-encode that mandate
or assert that its review-application branch has commenced.

## Reviewer of record and source

- Reviewer role: drafting agent, definition-closure run.
- Model family/version: OpenAI Codex, GPT-6 Luna.
- Date: 2026-12-17.
- Source version: Justice Canada `laws-lois-xml`, commit
  `855cdfc65207a6906c414e09a77d7f93267c5356`; C-46 English SHA-256
  `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`;
  French SHA-256
  `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`;
  point-in-time 2026-07-18, source current-date 2026-07-21.
- No human sign-off or credentials recorded.

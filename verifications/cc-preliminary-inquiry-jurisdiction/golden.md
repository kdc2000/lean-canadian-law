# Golden cases: ss. 535, 536, 536.1 and 536.2

Source: Justice Canada C-46 XML, pinned commit
`855cdfc65207a6906c414e09a77d7f93267c5356`, English and French,
pit-date 2026-07-18. Expected results follow the operative provisions;
they are prose cases because this child has no typed formula.

1. **Qualifying charge alone and added offence.** An accused charged with
   an indictable offence punishable by 14 years or more appears before a
   justice and a qualifying request is made. The inquiry into that charge
   proceeds even if no other offence arose from the transaction. A separate
   indictable offence is included only if it arises from the same transaction
   and is founded on facts disclosed by evidence taken at the inquiry.
2. **Fourteen years must apply to this accused.** An accused charged with
   an indictable offence appears before a justice. The offence's ordinary
   maximum is 14 years, but a legally applicable circumstance caps this
   accused's maximum at 10 years. A preliminary-inquiry request is made.
   The 14-year condition in s. 535 is not met on those facts. A later
   nominal maximum does not replace the maximum actually applicable.
   Case-law transition issues remain outside this statutory encoding.
3. **Request routes and joint accused.** Two people are jointly charged
   in one information in a province with a qualifying s. 536(2) election.
   One elects judge-and-jury and the prosecutor requests an inquiry within
   the prescribed period. Section 536(4) requires the justice to hold the
   inquiry, subject to s. 577; s. 536(4.2) extends it to both accused.
   Without a request under s. 536(4), an election under s. 536(2.1) alone
   does not create an inquiry duty under that subsection.
4. **Nunavut is a distinct path.** In Nunavut, two people are jointly
   charged in one information with a qualifying s. 536.1(2) offence. One
   requests an inquiry. Subsections 536.1(3) and (4.1) require an inquiry
   for both; s. 536.1(6) selects this route instead of s. 536. If no
   inquiry is requested, s. 536.1(4.2) supplies the distinct remand or
   trial procedure.

The generator emits kernel-checked kind anchors for the request duty,
joint-accused duty and Nunavut application gate. It does not claim that
Lean decides the factual predicates in these prose cases.

## Reviewer of record

- Agent role: rules-block drafter.
- Model family and version: OpenAI Codex, GPT-6 Luna.
- Date: 2026-12-17.
- Source version: Justice Canada `laws-lois-xml` commit
  `855cdfc65207a6906c414e09a77d7f93267c5356`, C-46 EN/FR,
  pit-date 2026-07-18.

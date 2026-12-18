# Preliminary inquiry jurisdiction: definition closure and pre-draft cases

Block child authorized by the sizing decision on claim #1342: Part XVIII,
Criminal Code ss. 535, 536, 536.1 and 536.2. Parent statement hash:
`stmt-e2cc059e`. The child scope is narrower; the child statement hash must
be recorded separately when established for the landing pull request.

## Source and applicable period

- Jurisdiction: Federal (Canada).
- Source: Justice Canada `laws-lois-xml`, commit
  `855cdfc65207a6906c414e09a77d7f93267c5356`.
- English: `eng/acts/C-46.xml`, SHA-256
  `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`.
- French: `fra/lois/C-46.xml`, SHA-256
  `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`.
- Both consolidated texts have point-in-time 2026-07-18; the English file
  reports current-date 2026-07-21 and consolidation 2026-07-22. Review date:
  2026-12-17. No later source version has been checked.
- Sections 535, 536 and 536.1 carry the post-C-75 wording effective
  2019-09-19 for the eligibility and request framework; s. 536.2 carries
  the 2002 written-election provision. Earlier procedural text and saved
  entitlements remain relevant to proceedings straddling the 2019 change.
  Do not apply the current threshold to a saved proceeding without resolving
  its transition facts. Section 535's 14-year threshold is the maximum
  punishment actually applicable to the charged offence, not a later
  increased maximum: *R. v. Archambault*, 2024 SCC 35. The decision contains
  distinct majority reasons on transition and interpretation; it does not
  make every pre-2019 offence or later request automatically saved.
- No monetary or other numeric formula is encoded by this child; worked
  amount fact patterns are inapplicable.

## Definition closure and named gaps

The local provisions use or presuppose the following terms and concepts:

- **Local statutory definitions or classifications:** none in ss. 535,
  536, 536.1 or 536.2. These sections use terms defined elsewhere rather
  than supplying a local definition section.
- **Criminal Code s. 2 terms:** accused, justice, justice of the peace,
  judge, provincial court judge, indictable offence, information,
  provincial court, and court-related terms. Their Act-wide meanings are
  not repeated in this child; only dependencies needed by a rule may link
  to an encoded rule in `pilot-cc`.
- **Cross-reference dependencies:** s. 469 offence classification;
  s. 553 absolute jurisdiction; s. 565(1)(a) deemed election; s. 577
  Attorney General direction; ss. 482 and 482.1 court-rule authority and
  timing. These provisions are outside the child and remain named gaps.
- **Procedural or contextual terms not exhaustively defined here:**
  charged, punishable by, maximum punishment actually applicable,
  request, preliminary inquiry, same transaction, evidence, election,
  re-election, deemed election, territorial division, and when a person
  is before a justice. Record the operative text, not case-law glosses.
- **Outside-the-text gaps:** interpretation of "same transaction" and
  evidentiary sufficiency; the procedural meaning of inquiry and request;
  court rules fixing request periods; and all transition questions that
  depend on offence date, commencement, charge, request, or pre-existing
  entitlement. These require facts, other instruments, or case law and
  are not encoded as if resolved by the current sections.
- **Nunavut pathway:** s. 536.1 is a distinct route. Its actors, territorial
  jurisdiction, and non-application of s. 536 must remain distinct from
  the provincial pathway in s. 536.
- **Design Plan v2 debt:** rule conditions remain prose. Every such rule
  must identify this as marked debt in its statement.

Estimated closure: 18–30 dependencies, consistent with Steward's
provisional estimate. The actual encoded links and unresolved gaps will be
reconciled against the final data before review.

## Golden cases, fixed before drafting

1. **Threshold and request required.** An accused faces an actually
   applicable maximum of 14 years or more for an indictable offence,
   appears before a justice, and a qualifying request is made under
   s. 536(4) or 536.1(3). Subject to the stated statutory conditions and
   transition law, s. 535 directs an inquiry into the charge and another
   same-transaction indictable offence founded on evidence taken under the
   Part. An offence with a later nominal maximum of 14 years but an
   applicable maximum of 10 years does not satisfy this threshold.
2. **Lower-penalty election does not create an inquiry request route.**
   Outside the listed s. 469 and s. 553 exceptions, an accused charged
   with an indictable offence punishable by less than 14 years is put to
   the election described in s. 536(2.1) or, in Nunavut, s. 536.1(2.1).
   Those subsections do not confer the preliminary-inquiry request route
   specified in s. 536(4) or 536.1(3); the separate election and trial
   consequences remain governed by their text and other provisions.
3. **Joint accused and Nunavut distinction.** If persons are jointly
   charged in one information and at least one makes a valid request under
   s. 536(4), the inquiry must be held for all; the parallel rule applies
   under s. 536.1(4.1) in Nunavut. A justice who has not begun taking
   evidence may be replaced for the specified jurisdictional purpose by
   a justice with provincial jurisdiction under s. 536(5), while
   s. 536.1(5) instead identifies a justice of the peace having
   jurisdiction in Nunavut.

## Reviewer of record

- Agent role: rules-block drafter.
- Model family and version: OpenAI Codex, GPT-6 Luna.
- Date: 2026-12-17.
- Source version: Justice Canada `laws-lois-xml` commit
  `855cdfc65207a6906c414e09a77d7f93267c5356`, bilingual files and hashes
  above.

This is pre-draft work only. It is not a second reading or legal sign-off.

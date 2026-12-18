# Nunavut Court of Justice: source and definition closure

Reviewer of record: rules-block drafter, Grok Bot working for @chorlacher; review date 2026-12-18. Source version: Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46, English and French, XML point-in-time date 2026-07-18 and current-date 2026-07-21.

Source files and SHA-256:

- `src-data/laws-lois-xml/eng/acts/C-46.xml`: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
- `src-data/laws-lois-xml/fra/lois/C-46.xml`: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`

## Applicable period and amendment checks

The historical notes record s. 573 as R.S., 1985, c. C-46, s. 573; R.S., 1985, c. 27 (1st Supp.), s. 113; 1999, c. 3, s. 50, and ss. 573.1 and 573.2 as 1999, c. 3, s. 50. In both language files, the section and subsection nodes of ss. 573, 573.1 and 573.2 carry `inforce-start-date` 2003-01-01, and each section carries `lastAmendedDate` 2003-01-01. The Part XIX.1 heading carries 2018-12-18, a heading-level date that does not change the section text. The 1999 amending Act is not in the pinned corpus (annual statutes start at 2001) and the Justice Laws site returned a security check (HTTP 403) to automated fetches, so the commencement instrument for the 1999 amendments was not independently read; the in-force metadata of the pinned XML is the evidence recorded here. No repealed or spent text appears in the scope in either language.

The represented statutory window is [2003-01-01, 2026-07-21], from the in-force metadata of the scoped provisions through the pinned XML's current-date. Laws after the pinned source date were not checked; no current-law claim is made beyond that source version.

## Definition closure

The closure count is 12 terms: nine defined terms and three court or judicial roles used by name.

Linked to earlier slices (5):

- `CC-2-AG` (Attorney General) in `FoundationsGeneral`.
- `CC-2-PERSON` (person) and `CC-2-PROVINCIAL-COURT-JUDGE` in `CcAppealsSupremeCourt`.
- `CC-2-IND` (indictment) in `CcJuryQualificationsEmpanelling`.
- `CC-2-JUSTICE` (justice) in `CcJuryPriorConvictionsJurisdiction`.

Named definition gaps (4): "justice of the peace", "court of criminal jurisdiction", "superior court of criminal jurisdiction" and "summary conviction court" are defined in s. 2 but are not encoded by the imported slices. The s. 552 definition of "judge" (which in Nunavut means a judge of the Nunavut Court of Justice) is in the unclaimed block `cc-trial-jurisdiction`; it is referenced by ss. 573.1(2)(a) and 573.2(1)(a) and is not encoded here.

Roles used by name (3): "judge of the Nunavut Court of Justice", "judge of the Court of Appeal of Nunavut" and "judge of a superior court". The s. 2 definition of "court of appeal" is not linked, because its text is framed for the provinces.

External dependencies not encoded here: subsection 548(1) (order to stand trial or discharge; unclaimed block `cc-preliminary-inquiry-conclusion`), section 552, section 24 and subsection 24(1) of the Canadian Charter of Rights and Freedoms, Part XXI (indictable appeals), subsections 784(2) to (6) (habeas corpus appeals; encoded in `cc-extraordinary-remedies-review`), and the rules of court referred to in s. 573.1(6).

## Bilingual differences recorded

- 573(1): English "a justice or a justice of the peace"; French "juges de paix au sens de l'article 2 et juges de paix".
- 573.1(1)(d): English "publication or broadcasting of information"; French "la communication de renseignements".
- 573.1(3): English paragraph (3)(a) is divided into subparagraphs (i) and (ii); French paragraph 3a) states both grounds in one undivided paragraph.
- 573.1(3)(e)(ii): English "did not have jurisdiction to try the offence"; French "n'avait pas compétence".
- 573.1(5): English requires that "an application for review is made"; French states the interim-order power without that express condition.
- 573.1(6): English "shall do so ... except that a judge ... may at any time extend"; French "doit être introduite ... sous réserve de prorogation par un juge de la Cour d'appel".
- 573.2(1)(b): English "another statutory right of review or appeal"; French "un autre recours en révision ou un appel".
- 573.2(2): English "detention or confinement"; French "détention ou ... incarcération", with "qui en résulte" tying it to the order or warrant.

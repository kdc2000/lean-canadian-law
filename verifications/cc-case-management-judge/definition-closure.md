# Case management judge: source and definition closure

Reviewer of record: rules-block drafter, OpenAI Codex GPT-6 Luna; review date 2026-12-18. Source version: Justice Canada `laws-lois-xml` commit `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code C-46, English and French, XML point-in-time date 2026-07-18 and current-date 2026-07-21.

Source files and SHA-256:

- `src-data/laws-lois-xml/eng/acts/C-46.xml`: `acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518`
- `src-data/laws-lois-xml/fra/lois/C-46.xml`: `b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679`

## Applicable period and amendment checks

The scoped provisions were added by the Fair and Efficient Criminal Trials Act, S.C. 2011, c. 16, s. 4. The order SI/2011-62 fixed 2011-08-15 for sections 1 to 6, which includes section 4. The XML records the scoped sections as in force from 2011-08-15.

Subsection 551.1(3), which formerly limited applications/appointments in certain indictable trials until after preferral of the indictment, was repealed by S.C. 2019, c. 25, s. 250. Section 406 of that Act brought section 250 into force on the 90th day after assent (2019-09-19). Section 251, which amended the framing of subsection 551.3(1), came into force on the same date. No operative 551.1(3) text appears in either pinned language file. The s. 551.7(4) indictment-preferral restriction remains a separate rule and is encoded.

The represented statutory window is [2019-09-19, 2026-07-21], the period after the relevant 2019 amendments through the pinned XML's current-date. No later amendment is asserted. Laws and commencement orders after the pinned source date were not checked; therefore this work makes no current-law claim beyond that source version. Boundary fact patterns test 2011-08-14 against 2011-08-15 and 2019-09-18 against 2019-09-19. No provision-specific transition rule for these sections was identified in the checked amending Act. General repeal savings, including Interpretation Act s. 43, and their effect on proceedings or appointments spanning the repeal are not encoded and remain a named gap.

## Definition closure

The closure count is 12 terms: 11 Criminal Code s. 2 defined terms used directly or through linked definitions, plus the local statutory role “case management judge.” Seven are linked to earlier slices:

- `CC-2-PERSON`, `CC-2-PROSECUTOR`, and `CC-2-PROVINCIAL-COURT-JUDGE` in `CcAppealsSupremeCourt`.
- `CC-2-COUNSEL`, `CC-2-CLERK`, `CC-2-COUNT`, and `CC-2-IND` in `CcJuryQualificationsEmpanelling`.

Named definition gaps: “peace officer,” “prison,” “territorial division,” and “writing” are defined in s. 2 but not encoded by the imported slices. “Case management judge” is established by the appointment rule rather than a separate definition rule. The ordinary procedural terms and standards (“court,” “judge,” “jury,” “related trials,” “fair and efficient,” “proper administration of justice,” and “interests of justice”) are not supplied with a separate definition rule in this closure; the judgment standards remain prose and may depend on case law. The referenced s. 599(1) venue cases, Charter applications, and general powers of a trial judge are outside this block and remain external dependencies, not encoded law.

The six bilingual points recorded in the rules/PR are: 551.2 (“shall assist” / “favorise”), 551.4(1) (“any orders and decisions” / decisions and orders made by the judge), 551.6(2) (“the powers” / “tous les pouvoirs”), 551.7(6) (“without delay” / “immédiatement”), and the differing formulations in 551.7(8); 551.5 places its adjournment qualification first in French but expresses the same qualification.

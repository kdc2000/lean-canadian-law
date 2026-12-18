import CaLaw.Rules.RecordsAdmissibility

/-! cc-records-admissibility. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.RecordsAdmissibilityMeaning
open CaLaw.Rules

namespace r_CC_278_29_1

structure Findings where
  p1 : Bool -- The proceedings are in respect of a listed sexual offence or any other offence under the Criminal Code or another Act of Parliament of a sexual nature or committed for a sexual purpose (paragraph 278.29(1)(a)), a historical equivalent (paragraph 278.29(1)(b)), or two or more offences at least one of which is such an offence
  p2 : Bool -- The record or therapeutic record relates to a complainant, is in the possession or control of the accused, and the accused intends to adduce it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are in respect of a listed sexual offence or any other offence under the Criminal Code or another Act of Parliament of a sexual nature or committed for a sexual purpose (paragraph 278.29(1)(a)), a historical equivalent (paragraph 278.29(1)(b)), or two or more offences at least one of which is such an offence" then x.p1 else
  if label = "The record or therapeutic record relates to a complainant, is in the possession or control of the accused, and the accused intends to adduce it" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_1.statement =
      "Except in accordance with s. 278.29, no record or therapeutic record relating to a complainant in the accused's possession or control that the accused intends to adduce shall be admitted in evidence in proceedings for a listed sexual offence, any other offence under the Criminal Code or another Act of Parliament of a sexual nature or committed for a sexual purpose, a historical equivalent, or two or more offences at least one of which is such an offence." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_1.kind with
    | .prohibition => CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_1, lookup] <;> grind

end r_CC_278_29_1

namespace r_CC_278_29_2

structure Findings where
  p1 : Bool -- The judge, provincial court judge or justice determines admissibility in accordance with the procedures in section 278.3, 278.31 or 278.35
  p2 : Bool -- If subject to section 276, the evidence meets subsection 276(2) taking into account the factors in subsection 278.29(3)
  p3 : Bool -- For a record (or part), it is relevant to an issue at trial and has significant probative value not substantially outweighed by the danger of prejudice to the proper administration of justice
  p4 : Bool -- For a therapeutic record (or part), it is evidence likely to raise a reasonable doubt as to the accused's guilt and no other evidence is capable of raising a reasonable doubt

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge, provincial court judge or justice determines admissibility in accordance with the procedures in section 278.3, 278.31 or 278.35" then x.p1 else
  if label = "If subject to section 276, the evidence meets subsection 276(2) taking into account the factors in subsection 278.29(3)" then x.p2 else
  if label = "For a record (or part), it is relevant to an issue at trial and has significant probative value not substantially outweighed by the danger of prejudice to the proper administration of justice" then x.p3 else
  if label = "For a therapeutic record (or part), it is evidence likely to raise a reasonable doubt as to the accused's guilt and no other evidence is capable of raising a reasonable doubt" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_2.statement =
      "The record or therapeutic record is inadmissible in whole or in part unless the judge, provincial court judge, or justice determines under ss. 278.3, 278.31, or 278.35 that: (a) if subject to s. 276, it meets s. 276(2) considering s. 278.29(3) factors; (b) a record is relevant to a trial issue with significant probative value not substantially outweighed by danger of prejudice to the proper administration of justice; and (c) a therapeutic record is likely to raise a reasonable doubt as to guilt with no other evidence capable of raising a reasonable doubt." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_2.kind with
    | .applicationGate => CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_2, lookup] <;> grind

end r_CC_278_29_2

namespace r_CC_278_29_3

structure Findings where
  hasAdmissibilityInquiry : Bool
  hasRelevantListedCircumstance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_3.statement =
      "In determining admissibility under s. 278.29(2), the judge, provincial court judge, or justice shall take into account the 9 listed factors in paragraphs (a) to (i) (interests of justice and full answer and defence, reporting of sexual assault, obtaining treatment, reasonable prospect of assisting just determination, removing discriminatory belief/bias, risk of prejudice/sympathy/hostility in jury, complainant dignity/privacy, personal security and full protection of law, and any other relevant factor)." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_3.kind with
    | .duty => (if x.hasAdmissibilityInquiry then x.hasRelevantListedCircumstance else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_3.Findings) : Prop :=
  (x.hasAdmissibilityInquiry = true) ∧ (x.hasRelevantListedCircumstance = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_29_3] <;> grind

end r_CC_278_29_3

namespace r_CC_278_3_1

structure Findings where
  hasAccused : Bool
  hasOnBehalf : Bool
  hasAdmissibilityApplication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_1.statement =
      "Application may be made by or on behalf of the accused to the judge, provincial court judge, or justice for a hearing under s. 278.31 to determine whether a record or therapeutic record (or part) is admissible under s. 278.29(2)." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_1.kind with
    | .permission => (if (if x.hasAccused then true else x.hasOnBehalf) then x.hasAdmissibilityApplication else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_1.Findings) : Prop :=
  ((x.hasAccused = true) ∨ (x.hasOnBehalf = true)) ∧ (x.hasAdmissibilityApplication = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_1] <;> grind

end r_CC_278_3_1

namespace r_CC_278_3_2

structure Findings where
  hasApplication : Bool
  hasWritten : Bool
  hasSupportingAffidavit : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_2.statement =
      "The application must be in writing and accompanied by an affidavit setting out: (a) detailed particulars of the record or therapeutic record (or part); (b) for a record, its relevance to a trial issue; and (c) for a therapeutic record, how it is likely to raise a reasonable doubt as to guilt." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_2.kind with
    | .duty => (if (if x.hasApplication then x.hasWritten else false) then x.hasSupportingAffidavit else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_2.Findings) : Prop :=
  (x.hasApplication = true) ∧ (x.hasWritten = true) ∧ (x.hasSupportingAffidavit = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_2] <;> grind

end r_CC_278_3_2

namespace r_CC_278_3_3

structure Findings where
  hasApplicationAndAffidavit : Bool
  hasRequiredRecipient : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_3.statement =
      "A copy of the application and affidavit must be given to the prosecutor and filed with the clerk of the court." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_3.kind with
    | .duty => (if x.hasApplicationAndAffidavit then x.hasRequiredRecipient else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_3.Findings) : Prop :=
  (x.hasApplicationAndAffidavit = true) ∧ (x.hasRequiredRecipient = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_3] <;> grind

end r_CC_278_3_3

namespace r_CC_278_3_4

structure Findings where
  hasApplicationConsideration : Bool
  hasJuryExcluded : Bool
  hasPublicExcluded : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_4.statement =
      "The judge, provincial court judge, or justice shall consider the application with the jury and the public excluded." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_4.kind with
    | .duty => (if (if x.hasApplicationConsideration then x.hasJuryExcluded else false) then x.hasPublicExcluded else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_4.Findings) : Prop :=
  (x.hasApplicationConsideration = true) ∧ (x.hasJuryExcluded = true) ∧ (x.hasPublicExcluded = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_4] <;> grind

end r_CC_278_3_4

namespace r_CC_278_3_5

structure Findings where
  p1 : Bool -- The application was made in accordance with subsection 278.3(2)
  p2 : Bool -- A copy of the application was given to the prosecutor and filed with the clerk of the court at least 60 days previously or within any shorter interval allowed in the interests of justice
  p3 : Bool -- The record or therapeutic record, or part of it, sought to be adduced is capable of being admissible

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application was made in accordance with subsection 278.3(2)" then x.p1 else
  if label = "A copy of the application was given to the prosecutor and filed with the clerk of the court at least 60 days previously or within any shorter interval allowed in the interests of justice" then x.p2 else
  if label = "The record or therapeutic record, or part of it, sought to be adduced is capable of being admissible" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_5.statement =
      "If satisfied that the application complied with s. 278.3(2), a copy was given to the prosecutor and filed with the clerk at least 60 days previously (or shorter interval allowed in the interests of justice), and the record or therapeutic record is capable of being admissible, the judge shall grant the application and hold a s. 278.31 hearing." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_5.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_5, lookup] <;> grind

end r_CC_278_3_5

namespace r_CC_278_3_6

structure Findings where
  p1 : Bool -- The judge, provincial court judge or justice grants the application and agrees to hold the hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge, provincial court judge or justice grants the application and agrees to hold the hearing" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_6.statement =
      "If the judge grants the application and agrees to hold the hearing, the accused shall cause a copy of the application to be given to the complainant by a person other than the accused." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_6.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_6.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_3_6, lookup] <;> grind

end r_CC_278_3_6

namespace r_CC_278_31_1

structure Findings where
  hasHearing : Bool
  hasJuryOrPublic : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_1.statement =
      "The jury and the public shall be excluded from a hearing to determine whether the record or therapeutic record (or part) is admissible under s. 278.29(2)." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_1.kind with
    | .duty => (if x.hasHearing then x.hasJuryOrPublic else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_1.Findings) : Prop :=
  (x.hasHearing = true) ∧ (x.hasJuryOrPublic = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_1] <;> grind

end r_CC_278_31_1

namespace r_CC_278_31_2

structure Findings where
  hasComplainant : Bool
  hasAdmissibilityHearing : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_2.statement =
      "The complainant is not a compellable witness at the hearing, but may appear and make submissions." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_2.kind with
    | .permission => (if x.hasComplainant then x.hasAdmissibilityHearing else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_2.Findings) : Prop :=
  (x.hasComplainant = true) ∧ (x.hasAdmissibilityHearing = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_2] <;> grind

end r_CC_278_31_2

namespace r_CC_278_31_3

structure Findings where
  p1 : Bool -- The complainant participates in the hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The complainant participates in the hearing" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_3.statement =
      "The judge, provincial court judge, or justice shall, as soon as feasible, inform a complainant who participates in the hearing of their right to be represented by counsel." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_3.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_3, lookup] <;> grind

end r_CC_278_31_3

namespace r_CC_278_31_4

structure Findings where
  hasHearingConcluded : Bool
  hasAdmissibilityDecision : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_4.statement =
      "At the conclusion of the hearing, the judge shall determine admissibility under s. 278.29(2) and provide reasons stating: (a) which part is admitted if not all; (b) which s. 278.29(3) factors affected the determination; (c) for an admitted record, how it is expected to be relevant to a trial issue; and (d) for an admitted therapeutic record, how it is likely to raise a reasonable doubt and why no other evidence is capable of doing so." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_4.kind with
    | .duty => (if x.hasHearingConcluded then x.hasAdmissibilityDecision else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_4.Findings) : Prop :=
  (x.hasHearingConcluded = true) ∧ (x.hasAdmissibilityDecision = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_4] <;> grind

end r_CC_278_31_4

namespace r_CC_278_31_5

structure Findings where
  hasReasonsGiven : Bool
  hasRecordOrWrittenReasons : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_5.statement =
      "The reasons provided under s. 278.31(4) must be entered in the record of the proceedings or, if the proceedings are not recorded, provided in writing." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_5.kind with
    | .duty => (if x.hasReasonsGiven then x.hasRecordOrWrittenReasons else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_5.Findings) : Prop :=
  (x.hasReasonsGiven = true) ∧ (x.hasRecordOrWrittenReasons = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_31_5] <;> grind

end r_CC_278_31_5

namespace r_CC_278_32_1

structure Findings where
  hasCoveredApplicationOrHearingContent : Bool
  hasPublicationOrTransmission : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_1.statement =
      "No person shall publish, broadcast, or transmit: (a) contents of a s. 278.3(1) application; (b) evidence, information, or representations at its consideration or at a s. 278.31 hearing; (c) the s. 278.3(5) decision unless the judge orders publication considering privacy and interests of justice; or (d) the s. 278.31(4) determination and reasons unless the evidence is held admissible or the judge orders publication considering privacy and interests of justice." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_1.kind with
    | .prohibition => (if x.hasCoveredApplicationOrHearingContent then x.hasPublicationOrTransmission else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1.Findings) : Prop :=
  (x.hasCoveredApplicationOrHearingContent = true) ∧ (x.hasPublicationOrTransmission = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_1] <;> grind

end r_CC_278_32_1

namespace r_CC_278_32_1_1

structure Findings where
  hasJusticeAdministrationWithoutCommunityAim : Bool
  hasPermittedPersonalDisclosure : Bool
  hasOtherStatutoryException : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_1_1.statement =
      "The publication ban in s. 278.32(1) does not apply to disclosures: (a) in the course of the administration of justice not aimed at making the information known in the community; (b) by a complainant or witness about themselves without intentionally or recklessly identifying another protected person; or (c) by a complainant or witness not aimed at making the information known to the public (including to legal/health professionals or persons in a relationship of trust)." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_1_1.kind with
    | .exemption => (if (if x.hasJusticeAdministrationWithoutCommunityAim then true else x.hasPermittedPersonalDisclosure) then true else x.hasOtherStatutoryException)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1_1.Findings) : Prop :=
  ((x.hasJusticeAdministrationWithoutCommunityAim = true) ∨ (x.hasPermittedPersonalDisclosure = true) ∨ (x.hasOtherStatutoryException = true))

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_1_1] <;> grind

end r_CC_278_32_1_1

namespace r_CC_278_32_2

structure Findings where
  p1 : Bool -- The person contravenes subsection 278.32(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes subsection 278.32(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_2.statement =
      "Every person who contravenes the publication ban in s. 278.32(1) is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_2.kind with
    | .penalty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_32_2, lookup] <;> grind

end r_CC_278_32_2

namespace r_CC_278_33

structure Findings where
  p1 : Bool -- Evidence is admitted at trial on the basis of a determination made under subsection 278.31(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence is admitted at trial on the basis of a determination made under subsection 278.31(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_33.statement =
      "If evidence is admitted at trial based on a determination under s. 278.31(4), the judge shall instruct the jury as to the uses it may and may not make of that evidence." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_33.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_33.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_33.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_33.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_33.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_33, lookup] <;> grind

end r_CC_278_33

namespace r_CC_278_34

structure Findings where
  hasAppeal675Or676 : Bool
  hasAdmissibilityDetermination : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_34.statement =
      "For the purposes of appeals under ss. 675 and 676, a determination made under s. 278.31(4) is deemed to be a question of law." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_34.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasAdmissibilityDetermination else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_34.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasAdmissibilityDetermination = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_34.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_34.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_34] <;> grind

end r_CC_278_34

namespace r_CC_278_35_1

structure Findings where
  hasProsecutorAndAccused : Bool
  hasComplainantOrWitness : Bool
  hasJointApplication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_1.statement =
      "The prosecutor and accused, together with the complainant or witness to whom a record (or part) relates, may jointly apply to the trial judge for an admissibility determination under s. 278.29(2) without holding a s. 278.31 hearing." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_1.kind with
    | .permission => (if (if x.hasProsecutorAndAccused then x.hasComplainantOrWitness else false) then x.hasJointApplication else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_1.Findings) : Prop :=
  (x.hasProsecutorAndAccused = true) ∧ (x.hasComplainantOrWitness = true) ∧ (x.hasJointApplication = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_1] <;> grind

end r_CC_278_35_1

namespace r_CC_278_35_2

structure Findings where
  hasJointApplication : Bool
  hasWritten : Bool
  hasSignedByRequiredParties : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_2.statement =
      "The joint application must be in writing, signed by the applicants, and set out detailed particulars of the record (or part) plus: (a) relevance to a trial issue; (b) if subject to s. 276, compliance with s. 276(2) considering s. 278.29(3) factors; (c) significant probative value not substantially outweighed by danger of prejudice to the proper administration of justice; and (d) any information to assist the judge on s. 278.29(3) factors." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_2.kind with
    | .duty => (if (if x.hasJointApplication then x.hasWritten else false) then x.hasSignedByRequiredParties else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_2.Findings) : Prop :=
  (x.hasJointApplication = true) ∧ (x.hasWritten = true) ∧ (x.hasSignedByRequiredParties = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_2] <;> grind

end r_CC_278_35_2

namespace r_CC_278_35_3

structure Findings where
  hasJointApplication : Bool
  hasFilingWithCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_3.statement =
      "A copy of the joint application must be filed with the clerk of the court at least 60 days before the trial." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_3.kind with
    | .duty => (if x.hasJointApplication then x.hasFilingWithCourt else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_3.Findings) : Prop :=
  (x.hasJointApplication = true) ∧ (x.hasFilingWithCourt = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_3] <;> grind

end r_CC_278_35_3

namespace r_CC_278_35_4

structure Findings where
  hasJointApplication : Bool
  hasClosedConsideration : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_4.statement =
      "The judge shall consider the joint application in the absence of the applicants and without a hearing, make a determination under s. 278.29(2) no later than 30 days after the application is made, and provide reasons stating (a) the admitted part if partial, (b) the s. 276(3) or s. 278.29(3) factors affecting the decision, and (c) how admitted evidence is expected to be relevant to a trial issue." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_4.kind with
    | .duty => (if x.hasJointApplication then x.hasClosedConsideration else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_4.Findings) : Prop :=
  (x.hasJointApplication = true) ∧ (x.hasClosedConsideration = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_4] <;> grind

end r_CC_278_35_4

namespace r_CC_278_35_5

structure Findings where
  hasAdmissibleRecord : Bool
  hasJudicialSatisfaction : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_5.statement =
      "If satisfied that the record (or part) is admissible under s. 278.29(2), the judge shall grant the joint application; if not satisfied, the judge shall hold a hearing under s. 278.31 to determine admissibility." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_5.kind with
    | .duty => (if x.hasAdmissibleRecord then x.hasJudicialSatisfaction else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_5.Findings) : Prop :=
  (x.hasAdmissibleRecord = true) ∧ (x.hasJudicialSatisfaction = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_5] <;> grind

end r_CC_278_35_5

namespace r_CC_278_35_6

structure Findings where
  p1 : Bool -- The record, or part of it, is determined to be admissible

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The record, or part of it, is determined to be admissible" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_6.statement =
      "If the record (or part) is determined to be admissible, the judge shall direct the applicants as to the uses they may and may not make of it." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_6.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_6.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_6, lookup] <;> grind

end r_CC_278_35_6

namespace r_CC_278_35_7

structure Findings where
  hasJointProcedure : Bool
  hasTherapeuticRecord : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_7.statement =
      "For greater certainty, the joint-application procedure in s. 278.35 does not apply to a therapeutic record." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_7.kind with
    | .applicationGate => (if x.hasJointProcedure then x.hasTherapeuticRecord else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_7.Findings) : Prop :=
  (x.hasJointProcedure = true) ∧ (x.hasTherapeuticRecord = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_7.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_7] <;> grind

end r_CC_278_35_7

namespace r_CC_278_35_8

structure Findings where
  hasJointProcedure : Bool
  hasComplainant : Bool
  hasWitness : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_8.statement =
      "For greater certainty, the complainant or any witness has the right to be represented by counsel in connection with a s. 278.35 joint application." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_8.kind with
    | .permission => (if x.hasJointProcedure then (if x.hasComplainant then true else x.hasWitness) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_8.Findings) : Prop :=
  (x.hasJointProcedure = true) ∧ ((x.hasComplainant = true) ∨ (x.hasWitness = true))

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_8.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_35_8] <;> grind

end r_CC_278_35_8

namespace r_CC_278_36_1

structure Findings where
  hasJointApplicationContent : Bool
  hasPublishBroadcastTransmit : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_1.statement =
      "No person shall publish, broadcast, or transmit: (a) contents of a s. 278.35(1) joint application; (b) evidence, information, or representations at its consideration; or (c) the determination and reasons under s. 278.35 unless the record is held admissible or the judge orders publication considering privacy and interests of justice." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_1.kind with
    | .prohibition => (if x.hasJointApplicationContent then x.hasPublishBroadcastTransmit else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1.Findings) : Prop :=
  (x.hasJointApplicationContent = true) ∧ (x.hasPublishBroadcastTransmit = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_1] <;> grind

end r_CC_278_36_1

namespace r_CC_278_36_1_1

structure Findings where
  hasJusticeAdministrationWithoutCommunityAim : Bool
  hasPermittedPersonalDisclosure : Bool
  hasOtherStatutoryException : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_1_1.statement =
      "The publication ban in s. 278.36(1) does not apply to disclosures: (a) in the course of the administration of justice not aimed at making the information known in the community; (b) by a complainant or witness about themselves without intentionally or recklessly identifying another protected person; or (c) by a complainant or witness not aimed at making the information known to the public (including to legal/health professionals or persons in a relationship of trust)." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_1_1.kind with
    | .exemption => (if (if x.hasJusticeAdministrationWithoutCommunityAim then true else x.hasPermittedPersonalDisclosure) then true else x.hasOtherStatutoryException)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1_1.Findings) : Prop :=
  ((x.hasJusticeAdministrationWithoutCommunityAim = true) ∨ (x.hasPermittedPersonalDisclosure = true) ∨ (x.hasOtherStatutoryException = true))

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_1_1] <;> grind

end r_CC_278_36_1_1

namespace r_CC_278_36_2

structure Findings where
  p1 : Bool -- The person contravenes subsection 278.36(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes subsection 278.36(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_2.statement =
      "Every person who contravenes the publication ban in s. 278.36(1) is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_2.kind with
    | .penalty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_36_2, lookup] <;> grind

end r_CC_278_36_2

namespace r_CC_278_37

structure Findings where
  p1 : Bool -- Evidence is admitted at trial on the basis of a determination made under subsection 278.35(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence is admitted at trial on the basis of a determination made under subsection 278.35(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_37.statement =
      "If evidence is admitted at trial based on a determination under s. 278.35(4), the judge shall instruct the jury as to the uses it may and may not make of that evidence." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_37.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_37.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_37.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_37.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_37.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_37, lookup] <;> grind

end r_CC_278_37

namespace r_CC_278_38

structure Findings where
  hasAppeal675Or676 : Bool
  hasJointDetermination : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_38.statement =
      "For the purposes of appeals under ss. 675 and 676, a determination made under s. 278.35(4) or (5) is deemed to be a question of law." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_38.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasJointDetermination else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_38.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasJointDetermination = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_38.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_38.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_38] <;> grind

end r_CC_278_38

namespace r_CC_278_98_1

structure Findings where
  p1 : Bool -- The proceedings are in respect of a listed sexual offence in subsection 278.98(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are in respect of a listed sexual offence in subsection 278.98(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_1.statement =
      "In proceedings for listed sexual offences (ss. 151-153.1, 155, 160(2)-(3), 170-173, 271-273), the judge shall provide reasons for a decision that a person is (a) acquitted, (b) found guilty, (c) discharged after being found guilty, (d) found not criminally responsible on account of mental disorder, or (e) found unfit to stand trial." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_1.kind with
    | .duty => CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_1, lookup] <;> grind

end r_CC_278_98_1

namespace r_CC_278_98_2

structure Findings where
  p1 : Bool -- The conduct alleged would be an offence referred to in subsection 278.98(1) if it occurred on or after the day section 278.98 came into force

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conduct alleged would be an offence referred to in subsection 278.98(1) if it occurred on or after the day section 278.98 came into force" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_2.statement =
      "Subsection 278.98(1) also applies to historical Criminal Code offences if the alleged conduct would constitute a listed s. 278.98(1) offence had it occurred on or after s. 278.98 came into force." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_2.kind with
    | .applicationGate => CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_2, lookup] <;> grind

end r_CC_278_98_2

namespace r_CC_278_98_3

structure Findings where
  hasReasonsUnder278_98 : Bool
  hasEnteredOrWritten : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_3.statement =
      "The reasons provided under s. 278.98 shall be entered in the record of the proceedings or, if the proceedings are not recorded, provided in writing." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_3.kind with
    | .duty => (if x.hasReasonsUnder278_98 then x.hasEnteredOrWritten else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_3.Findings) : Prop :=
  (x.hasReasonsUnder278_98 = true) ∧ (x.hasEnteredOrWritten = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_3] <;> grind

end r_CC_278_98_3

namespace r_CC_278_98_4

structure Findings where
  hasJudge : Bool
  hasJury : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_4.statement =
      "Section 278.98 applies only in proceedings before a judge without a jury." then
    match CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_4.kind with
    | .applicationGate => (if x.hasJudge then (!x.hasJury) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_4.Findings) : Prop :=
  (x.hasJudge = true) ∧ ¬ (x.hasJury = true)

theorem correct (x : CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsAdmissibility.r_CC_278_98_4] <;> grind

end r_CC_278_98_4

end CaLaw.Semantics.RecordsAdmissibilityMeaning

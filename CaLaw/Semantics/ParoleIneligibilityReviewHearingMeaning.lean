import CaLaw.Rules.ParoleIneligibilityReviewHearing

/-! cc-parole-ineligibility-review-hearing. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning
open CaLaw.Rules

namespace CC_745_62_1

structure Findings where
  hasApplicant : Bool
  hasAttorneyGeneral : Bool
  hasDeterminationOrDecisionUnder745_61 : Bool
  hasQuestionOfLaw : Bool
  hasQuestionOfFact : Bool
  hasMixedQuestion : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_1.statement =
      "The applicant or the Attorney General may appeal to the Court of Appeal from a determination or decision under section 745.61 on a question of law, fact, or mixed law and fact." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_1.kind with
    | .permission => (if (if (if x.hasApplicant then true else x.hasAttorneyGeneral) then x.hasDeterminationOrDecisionUnder745_61 else false) then (if (if x.hasQuestionOfLaw then true else x.hasQuestionOfFact) then true else x.hasMixedQuestion) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_1.Findings) : Prop :=
  ((x.hasApplicant = true) ∨ (x.hasAttorneyGeneral = true)) ∧ (x.hasDeterminationOrDecisionUnder745_61 = true) ∧ ((x.hasQuestionOfLaw = true) ∨ (x.hasQuestionOfFact = true) ∨ (x.hasMixedQuestion = true))

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_1.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_1] <;> grind

end CC_745_62_1

namespace CC_745_62_2

structure Findings where
  p1 : Bool -- An appeal under subsection 745.62(1) is before the Court of Appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An appeal under subsection 745.62(1) is before the Court of Appeal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_2.statement =
      "The Court of Appeal must determine the appeal on the documents presented to the Chief Justice or judge who made the determination or decision, any reasons for the determination or decision, and any other documents the Court requires. The English names documents presented to the Chief Justice or judge; the French names documents presented to the judge." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_2.kind with
    | .duty => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_2.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_2, lookup] <;> grind

end CC_745_62_2

namespace CC_745_62_3

structure Findings where
  hasAppealFrom745_61 : Bool
  hasProvisions673Through696 : Bool
  hasWithRequiredModifications : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_3.statement =
      "Sections 673 to 696 apply to the appeal with the modifications required by the circumstances." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_3.kind with
    | .applicationGate => (if (if x.hasAppealFrom745_61 then x.hasProvisions673Through696 else false) then x.hasWithRequiredModifications else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_3.Findings) : Prop :=
  (x.hasAppealFrom745_61 = true) ∧ (x.hasProvisions673Through696 = true) ∧ (x.hasWithRequiredModifications = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_3.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_62_3] <;> grind

end CC_745_62_3

namespace CC_745_63_1

structure Findings where
  p1 : Bool -- The application is heard by a jury empanelled under subsection 745.61(5).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application is heard by a jury empanelled under subsection 745.61(5)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1.statement =
      "The jury must consider the applicant's character, conduct while serving the sentence, the offence, victim information provided at sentencing or the hearing, and any other matter the judge considers relevant; it must determine whether the parole-ineligibility period ought to be reduced. In criterion (d), French says 'any other information' from a victim, while English says 'any information'; in (e), English says 'other matters' the judge considers relevant, while French says 'other information' the judge considers useful." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1.kind with
    | .duty => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1, lookup] <;> grind

end CC_745_63_1

namespace CC_745_63_1_1

structure Findings where
  p1 : Bool -- The information is provided by a victim referred to in paragraph 745.63(1)(d).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is provided by a victim referred to in paragraph 745.63(1)(d)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1_1.statement =
      "The victim may provide the information described in paragraph 745.63(1)(d) orally or in writing at the victim's discretion, or in another manner the judge considers appropriate." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1_1.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_1_1, lookup] <;> grind

end CC_745_63_1_1

namespace CC_745_63_3

structure Findings where
  p1 : Bool -- A determination to reduce the period must be unanimous.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A determination to reduce the period must be unanimous." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_3.statement =
      "The jury may determine that the applicant's parole-ineligibility period ought to be reduced; that determination must be unanimous." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_3.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_3.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_3, lookup] <;> grind

end CC_745_63_3

namespace CC_745_63_4_a

structure Findings where
  p1 : Bool -- The jury determines that the parole-ineligibility period ought not to be reduced.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jury determines that the parole-ineligibility period ought not to be reduced." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_a.statement =
      "The applicant's parole-ineligibility period is not reduced when the jury determines it ought not to be reduced." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_a.kind with
    | .prohibition => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_a.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_a, lookup] <;> grind

end CC_745_63_4_a

namespace CC_745_63_4_b

structure Findings where
  p1 : Bool -- The jury concludes that it cannot unanimously determine that the period ought to be reduced.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jury concludes that it cannot unanimously determine that the period ought to be reduced." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_b.statement =
      "The applicant's parole-ineligibility period is not reduced when the jury concludes it cannot unanimously determine that it ought to be reduced." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_b.kind with
    | .prohibition => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_b.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_b, lookup] <;> grind

end CC_745_63_4_b

namespace CC_745_63_4_c

structure Findings where
  p1 : Bool -- The jury has deliberated for a reasonable period.
  p2 : Bool -- The presiding judge concludes that the jury is unable to unanimously determine that the period ought to be reduced.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jury has deliberated for a reasonable period." then x.p1 else
  if label = "The presiding judge concludes that the jury is unable to unanimously determine that the period ought to be reduced." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_c.statement =
      "The applicant's parole-ineligibility period is not reduced when, after a reasonable period of jury deliberation, the presiding judge concludes that the jury cannot unanimously determine it ought to be reduced." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_c.kind with
    | .prohibition => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_c.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_4_c, lookup] <;> grind

end CC_745_63_4_c

namespace CC_745_63_5_a

structure Findings where
  p1 : Bool -- The jury has determined under subsection 745.63(3) that the period ought to be reduced.
  p2 : Bool -- At least two thirds of the jury members vote for the substitution.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jury has determined under subsection 745.63(3) that the period ought to be reduced." then x.p1 else
  if label = "At least two thirds of the jury members vote for the substitution." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_a.statement =
      "After determining that the period ought to be reduced, the jury may substitute a lesser number of years of parole ineligibility, by a vote of at least two thirds of its members." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_a.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_a, lookup] <;> grind

end CC_745_63_5_a

namespace CC_745_63_5_b

structure Findings where
  p1 : Bool -- The jury has determined under subsection 745.63(3) that the period ought to be reduced.
  p2 : Bool -- At least two thirds of the jury members vote for termination.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jury has determined under subsection 745.63(3) that the period ought to be reduced." then x.p1 else
  if label = "At least two thirds of the jury members vote for termination." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_b.statement =
      "After determining that the period ought to be reduced, the jury may terminate parole ineligibility, by a vote of at least two thirds of its members." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_b.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_5_b, lookup] <;> grind

end CC_745_63_5_b

namespace CC_745_63_6_a

structure Findings where
  p1 : Bool -- The parole-ineligibility period was not reduced.
  p2 : Bool -- The time set is no earlier than five years after the subsection (4) determination or conclusion.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The parole-ineligibility period was not reduced." then x.p1 else
  if label = "The time set is no earlier than five years after the subsection (4) determination or conclusion." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_a.statement =
      "If the period is not reduced, the jury may set a time at or after which a new subsection 745.6(1) application may be made, no earlier than five years after the subsection (4) determination or conclusion." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_a.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_a.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_a, lookup] <;> grind

end CC_745_63_6_a

namespace CC_745_63_6_b

structure Findings where
  p1 : Bool -- The parole-ineligibility period was not reduced.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The parole-ineligibility period was not reduced." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_b.statement =
      "If the period is not reduced, the jury may decide that the applicant may not make another subsection 745.6(1) application." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_b.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_b.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_6_b, lookup] <;> grind

end CC_745_63_6_b

namespace CC_745_63_7

structure Findings where
  p1 : Bool -- The jury makes a decision under subsection (6)(a) or (b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jury makes a decision under subsection (6)(a) or (b)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_7.statement =
      "If the jury makes a decision under subsection (6)(a) or (b), it must do so by a vote of at least two thirds of its members." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_7.kind with
    | .duty => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_7.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_7, lookup] <;> grind

end CC_745_63_7

namespace CC_745_63_8

structure Findings where
  p1 : Bool -- The parole-ineligibility period was not reduced.
  p2 : Bool -- The jury did not set a date for a further application and did not decide that a further application may not be made.
  p3 : Bool -- The further application is made no earlier than five years after the subsection (4) determination or conclusion.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The parole-ineligibility period was not reduced." then x.p1 else
  if label = "The jury did not set a date for a further application and did not decide that a further application may not be made." then x.p2 else
  if label = "The further application is made no earlier than five years after the subsection (4) determination or conclusion." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_8.statement =
      "If the parole-ineligibility period was not reduced and the jury neither sets a time for nor bars a further application, the applicant may make another subsection 745.6(1) application no earlier than five years after the subsection (4) determination or conclusion." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_8.kind with
    | .permission => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_8.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_63_8, lookup] <;> grind

end CC_745_63_8

namespace CC_745_64_1

structure Findings where
  hasAppropriateChiefJustice : Bool
  hasRulesRequiredUnder745_6To745_63 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_1.statement =
      "The appropriate Chief Justice may make rules required for sections 745.6 to 745.63." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_1.kind with
    | .power => (if x.hasAppropriateChiefJustice then x.hasRulesRequiredUnder745_6To745_63 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1.Findings) : Prop :=
  (x.hasAppropriateChiefJustice = true) ∧ (x.hasRulesRequiredUnder745_6To745_63 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_1] <;> grind

end CC_745_64_1

namespace CC_745_64_1_1

structure Findings where
  hasRulesUnderSubsectionOne : Bool
  hasStatutoryInstrumentsActInquiry : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_1_1.statement =
      "The Statutory Instruments Act does not apply to rules made under subsection (1)." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_1_1.kind with
    | .exemption => (if x.hasRulesUnderSubsectionOne then x.hasStatutoryInstrumentsActInquiry else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1_1.Findings) : Prop :=
  (x.hasRulesUnderSubsectionOne = true) ∧ (x.hasStatutoryInstrumentsActInquiry = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_1_1] <;> grind

end CC_745_64_1_1

namespace CC_745_64_2

structure Findings where
  p1 : Bool -- The appropriate Chief Justice is designating a judge of the superior court of criminal jurisdiction.
  p2 : Bool -- The conviction took place in Yukon, the Northwest Territories, or Nunavut.
  p3 : Bool -- The designation is for a judicial screening under subsection 745.61(1) or to empanel a jury under subsection 745.61(5).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appropriate Chief Justice is designating a judge of the superior court of criminal jurisdiction." then x.p1 else
  if label = "The conviction took place in Yukon, the Northwest Territories, or Nunavut." then x.p2 else
  if label = "The designation is for a judicial screening under subsection 745.61(1) or to empanel a jury under subsection 745.61(5)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_2.statement =
      "When designating a judge of the superior court of criminal jurisdiction for a conviction in Yukon, the Northwest Territories, or Nunavut, the appropriate Chief Justice may designate a judge from the Court of Appeal of Yukon, the Northwest Territories or Nunavut, or from the Supreme Court of Yukon or the Northwest Territories or the Nunavut Court of Justice, as the case may be, to make the judicial-screening decision or empanel the hearing jury." then
    match CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_2.kind with
    | .power => CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_2.Findings) :
    reference x ↔ CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ParoleIneligibilityReviewHearing.rule_CC_745_64_2, lookup] <;> grind

end CC_745_64_2

end CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning

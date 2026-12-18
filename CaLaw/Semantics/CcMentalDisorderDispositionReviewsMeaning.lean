import CaLaw.Rules.CcMentalDisorderDispositionReviews

/-! cc-mental-disorder-disposition-reviews. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning
open CaLaw.Rules

namespace CC_672_dot_81_1

structure Findings where
  p1 : Bool -- The Board made a disposition concerning the accused that remains in force.
  p2 : Bool -- The disposition is other than an absolute discharge under paragraph 672.54(a).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board made a disposition concerning the accused that remains in force." then x.p1 else
  if label = "The disposition is other than an absolute discharge under paragraph 672.54(a)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1.statement =
      "Hold a hearing to review the Board’s own disposition no later than 12 months after it was made and during each subsequent 12-month period while it remains in force. An absolute discharge under paragraph 672.54(a) is outside this duty." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1, lookup] <;> grind

end CC_672_dot_81_1

namespace CC_672_dot_81_1_dot_1

structure Findings where
  p1 : Bool -- The accused is represented by counsel.
  p2 : Bool -- The accused and the Attorney General both consent to the extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is represented by counsel." then x.p1 else
  if label = "The accused and the Attorney General both consent to the extension." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_1.statement =
      "Extend the time for a hearing to a maximum of 24 months after the disposition is made or reviewed." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_1, lookup] <;> grind

end CC_672_dot_81_1_dot_1

namespace CC_672_dot_81_1_dot_2

structure Findings where
  p1 : Bool -- A hearing under section 672.81 has concluded and the Board has made a disposition at that hearing.
  p2 : Bool -- The accused was found not criminally responsible on account of mental disorder for a serious personal injury offence as defined in subsection 672.81(1.3).
  p3 : Bool -- The accused is subject to a disposition under paragraph 672.54(c).
  p4 : Bool -- The Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(a), that the accused’s condition is unlikely to improve and that detention remains necessary throughout the proposed extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A hearing under section 672.81 has concluded and the Board has made a disposition at that hearing." then x.p1 else
  if label = "The accused was found not criminally responsible on account of mental disorder for a serious personal injury offence as defined in subsection 672.81(1.3)." then x.p2 else
  if label = "The accused is subject to a disposition under paragraph 672.54(c)." then x.p3 else
  if label = "The Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(a), that the accused’s condition is unlikely to improve and that detention remains necessary throughout the proposed extension." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_2.statement =
      "At the conclusion of a hearing under section 672.81, after making the disposition, extend the time for a subsequent hearing under that section to a maximum of 24 months if the statutory findings are made." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_2, lookup] <;> grind

end CC_672_dot_81_1_dot_2

namespace CC_672_dot_81_1_dot_3

structure Findings where
  hasExtendedReview : Bool
  hasIndictable : Bool
  hasViolenceOrAttempt : Bool
  hasEndangermentOrRisk : Bool
  hasSeverePsychologicalDamageOrRisk : Bool
  hasListedSexualOffenceOrAttempt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_3.statement =
      "For subsection 672.81(1.2), serious personal injury offence has two branches. The conduct branch covers an indictable offence involving use or attempted use of violence against another person, or conduct that endangers or is likely to endanger that person’s life or safety or that inflicts or is likely to inflict severe psychological damage on them. Another person includes the accused’s intimate partner and members of the intimate partner’s or accused’s family. The listed branch covers an indictable offence referred to in section 151, 152, 153, 153.1, 155, 160, 170, 171, 172, 271, 272 or 273, or an attempt to commit such an offence." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_3.kind with
    | .definition => (if (if x.hasExtendedReview then x.hasIndictable else false) then (if (if (if x.hasViolenceOrAttempt then true else x.hasEndangermentOrRisk) then true else x.hasSeverePsychologicalDamageOrRisk) then true else x.hasListedSexualOffenceOrAttempt) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_3.Findings) : Prop :=
  (x.hasExtendedReview = true) ∧ (x.hasIndictable = true) ∧ ((x.hasViolenceOrAttempt = true) ∨ (x.hasEndangermentOrRisk = true) ∨ (x.hasSeverePsychologicalDamageOrRisk = true) ∨ (x.hasListedSexualOffenceOrAttempt = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_3] <;> grind

end CC_672_dot_81_1_dot_3

namespace CC_672_dot_81_1_dot_31

structure Findings where
  p1 : Bool -- The accused is a high-risk accused.
  p2 : Bool -- The accused is represented by counsel.
  p3 : Bool -- The accused and the Attorney General both consent to the extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is a high-risk accused." then x.p1 else
  if label = "The accused is represented by counsel." then x.p2 else
  if label = "The accused and the Attorney General both consent to the extension." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_31.statement =
      "Extend the time for a hearing concerning a high-risk accused to a maximum of 36 months after the disposition is made or reviewed." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_31.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_31.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_31.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_31.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_31.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_31, lookup] <;> grind

end CC_672_dot_81_1_dot_31

namespace CC_672_dot_81_1_dot_32

structure Findings where
  p1 : Bool -- The accused is a high-risk accused.
  p2 : Bool -- A hearing under subsection 672.47(4) or section 672.81 has concluded and the Board has made a disposition at that hearing.
  p3 : Bool -- The Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that the accused’s condition is unlikely to improve and that detention remains necessary throughout the proposed extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is a high-risk accused." then x.p1 else
  if label = "A hearing under subsection 672.47(4) or section 672.81 has concluded and the Board has made a disposition at that hearing." then x.p2 else
  if label = "The Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that the accused’s condition is unlikely to improve and that detention remains necessary throughout the proposed extension." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_32.statement =
      "At the conclusion of the qualifying hearing, after making a disposition, extend the time for a subsequent hearing under section 672.81 to a maximum of 36 months if the statutory findings are made." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_32.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_32.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_32.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_32.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_32.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_32, lookup] <;> grind

end CC_672_dot_81_1_dot_32

namespace CC_672_dot_81_1_dot_4

structure Findings where
  p1 : Bool -- The Board extended the time for a hearing under subsection 672.81(1.2) or (1.32).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board extended the time for a hearing under subsection 672.81(1.2) or (1.32)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_4.statement =
      "Give notice of the extension to the accused, the prosecutor and the person in charge of the hospital where the accused is detained." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_4, lookup] <;> grind

end CC_672_dot_81_1_dot_4

namespace CC_672_dot_81_1_dot_5

structure Findings where
  p1 : Bool -- The Board extended the time for a hearing under subsection 672.81(1.2) or (1.32).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board extended the time for a hearing under subsection 672.81(1.2) or (1.32)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_5.statement =
      "Treat the Board’s decision to extend the time as a disposition for sections 672.72 to 672.78. The French text applies those appeal provisions directly." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_5.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_1_dot_5, lookup] <;> grind

end CC_672_dot_81_1_dot_5

namespace CC_672_dot_81_2

structure Findings where
  p1 : Bool -- A disposition was made under paragraph 672.54(b) or (c).
  p2 : Bool -- The Board receives notice that the person in charge of the place where the accused is held or directed to attend requests review.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A disposition was made under paragraph 672.54(b) or (c)." then x.p1 else
  if label = "The Board receives notice that the person in charge of the place where the accused is held or directed to attend requests review." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2.statement =
      "Hold a hearing to review the disposition as soon as practicable after the Board receives notice of the designated person’s request." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2, lookup] <;> grind

end CC_672_dot_81_2

namespace CC_672_dot_81_2_dot_1

structure Findings where
  p1 : Bool -- There is a decision to significantly increase restrictions on the accused’s liberty and the Board receives the notice referred to in subsection 672.56(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a decision to significantly increase restrictions on the accused’s liberty and the Board receives the notice referred to in subsection 672.56(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2_dot_1.statement =
      "Hold a hearing to review the decision to significantly increase restrictions on the accused’s liberty as soon as practicable after receipt of the subsection 672.56(2) notice." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2_dot_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2_dot_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_2_dot_1, lookup] <;> grind

end CC_672_dot_81_2_dot_1

namespace CC_672_dot_81_3

structure Findings where
  p1 : Bool -- The accused is detained under a disposition made under paragraph 672.54(c).
  p2 : Bool -- A sentence of imprisonment is subsequently imposed for another offence and the Board receives notice of it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is detained under a disposition made under paragraph 672.54(c)." then x.p1 else
  if label = "A sentence of imprisonment is subsequently imposed for another offence and the Board receives notice of it." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_3.statement =
      "Hold a hearing to review the disposition as soon as practicable after receipt of notice of the later sentence." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_81_3, lookup] <;> grind

end CC_672_dot_81_3

namespace CC_672_dot_82_1

structure Findings where
  hasBoard : Bool
  hasDispositionWithinPower : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1.statement =
      "Hold a hearing at any time to review a disposition the Board itself made, on its own motion or at the request of the accused or any other party." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1.kind with
    | .power => (if x.hasBoard then x.hasDispositionWithinPower else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1.Findings) : Prop :=
  (x.hasBoard = true) ∧ (x.hasDispositionWithinPower = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1] <;> grind

end CC_672_dot_82_1

namespace CC_672_dot_82_1_dot_1

structure Findings where
  p1 : Bool -- The Board holds a subsection 672.82(1) hearing on its own motion.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board holds a subsection 672.82(1) hearing on its own motion." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1_dot_1.statement =
      "Give notice of the hearing to the prosecutor, the accused and any other party." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1_dot_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1_dot_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_1_dot_1, lookup] <;> grind

end CC_672_dot_82_1_dot_1

namespace CC_672_dot_82_2

structure Findings where
  p1 : Bool -- A party that took a section 672.72 appeal of the disposition requests its review under section 672.82.
  p2 : Bool -- The review of that disposition at the appellant’s request has begun, the point covered by both texts.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A party that took a section 672.72 appeal of the disposition requests its review under section 672.82." then x.p1 else
  if label = "The review of that disposition at the appellant’s request has begun, the point covered by both texts." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_2.statement =
      "Treat the requesting party’s appeal of the same disposition under section 672.72 as abandoned. English connects the effect to the request, while French connects it to the start of the review at that party’s request. Reserve cases turning on the interval between those events." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_2.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_82_2, lookup] <;> grind

end CC_672_dot_82_2

namespace CC_672_dot_83_1

structure Findings where
  p1 : Bool -- The Review Board holds a hearing under section 672.81 or 672.82.
  p2 : Bool -- No subsection 672.48(1) determination has found the accused fit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board holds a hearing under section 672.81 or 672.82." then x.p1 else
  if label = "No subsection 672.48(1) determination has found the accused fit to stand trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_83_1.statement =
      "Review the existing disposition and make any other disposition the Board considers appropriate in the circumstances, except where a determination under subsection 672.48(1) finds the accused fit to stand trial." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_83_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_83_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_83_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_83_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_83_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_83_1, lookup] <;> grind

end CC_672_dot_83_1

namespace CC_672_dot_84_1

structure Findings where
  p1 : Bool -- The Review Board holds a hearing under section 672.81 or 672.82.
  p2 : Bool -- The accused is a high-risk accused.
  p3 : Bool -- The Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board holds a hearing under section 672.81 or 672.82." then x.p1 else
  if label = "The accused is a high-risk accused." then x.p2 else
  if label = "The Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_1.statement =
      "Refer the high-risk finding for review to the superior court of criminal jurisdiction if the Board is satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety. The referral rule covers findings under either paragraph 672.64(1)(a) or (b)." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_1, lookup] <;> grind

end CC_672_dot_84_1

namespace CC_672_dot_84_2

structure Findings where
  p1 : Bool -- The Review Board holds a hearing under section 672.81 or 672.82.
  p2 : Bool -- The accused is a high-risk accused.
  p3 : Bool -- The Board is not satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board holds a hearing under section 672.81 or 672.82." then x.p1 else
  if label = "The accused is a high-risk accused." then x.p2 else
  if label = "The Board is not satisfied, on the basis of relevant information including disposition information under subsection 672.51(1) and a report from an assessment ordered under paragraph 672.121(c), that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_2.statement =
      "Review the conditions of detention imposed under paragraph 672.54(c), subject to the restrictions in subsection 672.64(3)." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_2, lookup] <;> grind

end CC_672_dot_84_2

namespace CC_672_dot_84_3_REVOKE

structure Findings where
  p1 : Bool -- The Board referred the high-risk finding to the superior court of criminal jurisdiction under subsection 672.84(1).
  p2 : Bool -- The court is satisfied that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board referred the high-risk finding to the superior court of criminal jurisdiction under subsection 672.84(1)." then x.p1 else
  if label = "The court is satisfied that there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_REVOKE.statement =
      "At the conclusion of its hearing, revoke the high-risk finding if satisfied there is no substantial likelihood the accused will use violence that could endanger another person’s life or safety." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_REVOKE.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_REVOKE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_REVOKE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_REVOKE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_REVOKE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_REVOKE, lookup] <;> grind

end CC_672_dot_84_3_REVOKE

namespace CC_672_dot_84_3_DISPOSITION

structure Findings where
  p1 : Bool -- The superior court revoked the high-risk finding under subsection 672.84(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The superior court revoked the high-risk finding under subsection 672.84(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_DISPOSITION.statement =
      "Make a disposition under one of paragraphs 672.54(a) to (c) after revocation of the high-risk finding." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_DISPOSITION.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_DISPOSITION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_DISPOSITION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_DISPOSITION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_DISPOSITION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_3_DISPOSITION, lookup] <;> grind

end CC_672_dot_84_3_DISPOSITION

namespace CC_672_dot_84_4

structure Findings where
  p1 : Bool -- A disposition is referred to in subsection 672.84(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A disposition is referred to in subsection 672.84(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_4.statement =
      "Apply sections 672.45 to 672.47 to the disposition referred to in subsection 672.84(3) as if the revocation were a verdict." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_4.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_4, lookup] <;> grind

end CC_672_dot_84_4

namespace CC_672_dot_84_5_SEND

structure Findings where
  p1 : Bool -- The superior court decided under the referral procedure to leave the high-risk finding in place.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The superior court decided under the referral procedure to leave the high-risk finding in place." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_SEND.statement =
      "Immediately send the Board, in original or copy, each of the following items in the court’s possession: the hearing record, any other related document or information, and all exhibits filed with the court. English specifies the hearing transcript and French the ‘procès-verbal’. Cases turning on that record-format wording are reserved." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_SEND.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_SEND.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_SEND.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_SEND.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_SEND.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_SEND, lookup] <;> grind

end CC_672_dot_84_5_SEND

namespace CC_672_dot_84_5_REVIEW

structure Findings where
  p1 : Bool -- The superior court decided under the referral procedure to leave the high-risk finding in place.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The superior court decided under the referral procedure to leave the high-risk finding in place." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_REVIEW.statement =
      "Hold a hearing as soon as practicable and no later than 45 days after the court decides not to revoke the finding. Review the conditions of detention imposed under paragraph 672.54(c), subject to the restrictions in subsection 672.64(3)." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_REVIEW.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_REVIEW.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_REVIEW.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_REVIEW.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_REVIEW.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_5_REVIEW, lookup] <;> grind

end CC_672_dot_84_5_REVIEW

namespace CC_672_dot_84_6

structure Findings where
  p1 : Bool -- The decision concerns referral under subsection 672.84(1) or revocation under subsection 672.84(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The decision concerns referral under subsection 672.84(1) or revocation under subsection 672.84(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_6.statement =
      "Treat the subsection 672.84(1) decision about referral and the subsection (3) decision about revocation as dispositions for sections 672.72 to 672.78. The French text applies those appeal provisions directly." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_6.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_84_6, lookup] <;> grind

end CC_672_dot_84_6

namespace CC_672_dot_85_a

structure Findings where
  p1 : Bool -- A hearing concerning the accused is to be held before the Review Board.
  p2 : Bool -- The accused is in custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A hearing concerning the accused is to be held before the Review Board." then x.p1 else
  if label = "The accused is in custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_a.statement =
      "Direct the person who has custody of the accused to bring them to the Board hearing at the fixed time and place, with the date also expressly stated in the French text. This includes cases in which the accused missed a previous hearing in breach of a summons or warrant." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_a, lookup] <;> grind

end CC_672_dot_85_a

namespace CC_672_dot_85_b

structure Findings where
  p1 : Bool -- A hearing concerning the accused is to be held before the Review Board.
  p2 : Bool -- The accused is not in custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A hearing concerning the accused is to be held before the Review Board." then x.p1 else
  if label = "The accused is not in custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_b.statement =
      "Issue a summons or warrant to compel the accused to attend the Board hearing at the fixed time and place, with the date also expressly stated in the French text. This includes cases in which the accused missed a previous hearing in breach of a summons or warrant." then
    match CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionReviews.rule_CC_672_dot_85_b, lookup] <;> grind

end CC_672_dot_85_b

end CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning

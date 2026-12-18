import CaLaw.Rules.CcMentalDisorderInitialHearings

/-! cc-mental-disorder-initial-hearings. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning
open CaLaw.Rules

namespace CC_672_45_1_OWN_MOTION

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder or unfit to stand trial is rendered.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder or unfit to stand trial is rendered." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_OWN_MOTION.statement =
      "After an accused is found not criminally responsible on account of mental disorder or unfit to stand trial, the court may hold a disposition hearing on its own motion." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_OWN_MOTION.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_OWN_MOTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_OWN_MOTION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_OWN_MOTION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_OWN_MOTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_OWN_MOTION, lookup] <;> grind

end CC_672_45_1_OWN_MOTION

namespace CC_672_45_1_APPLICATION

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder or unfit to stand trial is rendered.
  p2 : Bool -- The accused or prosecutor applies for the disposition hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder or unfit to stand trial is rendered." then x.p1 else
  if label = "The accused or prosecutor applies for the disposition hearing." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_APPLICATION.statement =
      "After an accused is found not criminally responsible on account of mental disorder or unfit to stand trial, the court must hold a disposition hearing on application by the accused or the prosecutor." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_APPLICATION.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_APPLICATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_APPLICATION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_APPLICATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_APPLICATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_APPLICATION, lookup] <;> grind

end CC_672_45_1_APPLICATION

namespace CC_672_45_1_1

structure Findings where
  p1 : Bool -- The court does not hold a hearing under subsection (1).
  p2 : Bool -- The court possesses an item within the statutory categories.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court does not hold a hearing under subsection (1)." then x.p1 else
  if label = "The court possesses an item within the statutory categories." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_1.statement =
      "If the court holds no subsection (1) hearing, it must send the competent Review Board without delay after the verdict each item in its possession from these categories: a transcript of the proceedings in respect of the accused, other related documents or information, and all exhibits filed with the court. It may send originals or copies. The French refers to the procès-verbal and other related information or exhibits in possession. Reserve cases that turn on the precise scope of the named material." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_1_1, lookup] <;> grind

end CC_672_45_1_1

namespace CC_672_45_2

structure Findings where
  p1 : Bool -- The court holds a disposition hearing.
  p2 : Bool -- The court is satisfied it can readily make a disposition and one should be made without delay.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court holds a disposition hearing." then x.p1 else
  if label = "The court is satisfied it can readily make a disposition and one should be made without delay." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_2.statement =
      "At a disposition hearing, the court must make a disposition respecting the accused if it is satisfied it can readily make one and a disposition should be made without delay." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_45_2, lookup] <;> grind

end CC_672_45_2

namespace CC_672_46_1

structure Findings where
  p1 : Bool -- At a disposition hearing the court makes no disposition respecting the accused.
  p2 : Bool -- The covered instrument respecting the accused was in force when the qualifying verdict was rendered.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "At a disposition hearing the court makes no disposition respecting the accused." then x.p1 else
  if label = "The covered instrument respecting the accused was in force when the qualifying verdict was rendered." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_1.statement =
      "When the court makes no disposition for the accused at a disposition hearing, any detention order, release order, appearance notice, summons or undertaking respecting the accused that was in force at the time of the not-criminally-responsible or unfit verdict continues according to its terms until the Board makes a disposition. The applicable deeming provisions for specified legacy instruments are in sections 354 to 358 of S.C. 2019, c. 25." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_1.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_1, lookup] <;> grind

end CC_672_46_1

namespace CC_672_46_2

structure Findings where
  p1 : Bool -- The Review Board has not made its disposition in respect of the accused.
  p2 : Bool -- The court acts in respect of the detention order, release order, appearance notice, summons or undertaking referred to in subsection (1).
  p3 : Bool -- Cause is shown to the court, subject to the precise bilingual wording.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has not made its disposition in respect of the accused." then x.p1 else
  if label = "The court acts in respect of the detention order, release order, appearance notice, summons or undertaking referred to in subsection (1)." then x.p2 else
  if label = "Cause is shown to the court, subject to the precise bilingual wording." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_2.statement =
      "Despite subsection (1), before the Board makes a disposition, the court may on cause shown vacate the covered detention order, release order, appearance notice, summons or undertaking and make an appropriate detention or release order, including detention in a hospital. The French describes a necessity shown to the court and a covered instrument still in force. Reserve cases that turn on that wording." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_46_2, lookup] <;> grind

end CC_672_46_2

namespace CC_672_47_1

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder or unfit to stand trial is rendered.
  p2 : Bool -- The court makes no disposition in respect of the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder or unfit to stand trial is rendered." then x.p1 else
  if label = "The court makes no disposition in respect of the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_1.statement =
      "After an accused is found not criminally responsible on account of mental disorder or unfit to stand trial and the court makes no disposition, the Review Board must hold a hearing and make a disposition as soon as practicable and no later than 45 days after the verdict. Subsection (2) provides the distinct exceptional hearing extension." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_1, lookup] <;> grind

end CC_672_47_1

namespace CC_672_47_2

structure Findings where
  p1 : Bool -- The extension concerns the hearing under subsection (1).
  p2 : Bool -- The court is satisfied exceptional circumstances warrant an extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The extension concerns the hearing under subsection (1)." then x.p1 else
  if label = "The court is satisfied exceptional circumstances warrant an extension." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_2.statement =
      "If satisfied that exceptional circumstances warrant it, the court may extend the time to hold the subsection (1) hearing up to a maximum of 90 days after the verdict." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_2, lookup] <;> grind

end CC_672_47_2

namespace CC_672_47_3

structure Findings where
  p1 : Bool -- The court makes a disposition under section 672.54 other than an absolute discharge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a disposition under section 672.54 other than an absolute discharge." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_3.statement =
      "Where the court makes a disposition respecting the accused under section 672.54 other than an absolute discharge, the Review Board must hold a hearing and make a disposition respecting the accused no later than 90 days after the court disposition." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_3, lookup] <;> grind

end CC_672_47_3

namespace CC_672_47_4

structure Findings where
  p1 : Bool -- The court makes a disposition under subsection 672.64(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a disposition under subsection 672.64(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_4.statement =
      "Despite subsections (1) to (3), if the court makes a disposition under subsection 672.64(3), the Review Board must hold a hearing and make a disposition under paragraph 672.54(c) within 45 days after the day of the court disposition, subject to the restrictions of subsection 672.64(3). Subsection (5) addresses an exceptional extension of hearing time." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_4, lookup] <;> grind

end CC_672_47_4

namespace CC_672_47_5

structure Findings where
  p1 : Bool -- The extension concerns the hearing under subsection (4).
  p2 : Bool -- The court is satisfied exceptional circumstances warrant an extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The extension concerns the hearing under subsection (4)." then x.p1 else
  if label = "The court is satisfied exceptional circumstances warrant an extension." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_5.statement =
      "If satisfied that exceptional circumstances warrant it, the court may extend the time to hold the subsection (4) hearing up to a maximum of 90 days after the day the court made the disposition." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_5.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_47_5, lookup] <;> grind

end CC_672_47_5

namespace CC_672_48_1

structure Findings where
  p1 : Bool -- The accused has been found unfit to stand trial.
  p2 : Bool -- The Review Board holds a hearing to make or review a disposition for the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused has been found unfit to stand trial." then x.p1 else
  if label = "The Review Board holds a hearing to make or review a disposition for the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_1.statement =
      "At a hearing to make or review a disposition for an accused previously found unfit, the Review Board must determine whether, in its opinion, the accused is fit at the time of that hearing." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_1, lookup] <;> grind

end CC_672_48_1

namespace CC_672_48_2_BOARD_REFERRAL

structure Findings where
  p1 : Bool -- Under subsection (1), the Review Board determines that the accused is fit to stand trial at the time of the hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Under subsection (1), the Review Board determines that the accused is fit to stand trial at the time of the hearing." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_BOARD_REFERRAL.statement =
      "If the Review Board determines under subsection (1) that the accused is fit to stand trial at that hearing, it must order the accused returned to court so the court can determine fitness. Subsection (3) provides a separate chairperson referral power." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_BOARD_REFERRAL.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_BOARD_REFERRAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_BOARD_REFERRAL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_BOARD_REFERRAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_BOARD_REFERRAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_BOARD_REFERRAL, lookup] <;> grind

end CC_672_48_2_BOARD_REFERRAL

namespace CC_672_48_2_COURT_VERDICT

structure Findings where
  p1 : Bool -- The accused is returned to court on the Review Board's order after it determines the accused is fit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is returned to court on the Review Board's order after it determines the accused is fit to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_COURT_VERDICT.statement =
      "After the Review Board sends the accused back following its subsection (1) fitness determination, the court must try the issue of fitness to stand trial and render a verdict. The French describes the court deciding fitness. Reserve cases that turn on a formal procedure difference between those expressions." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_COURT_VERDICT.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_COURT_VERDICT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_COURT_VERDICT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_COURT_VERDICT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_COURT_VERDICT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_2_COURT_VERDICT, lookup] <;> grind

end CC_672_48_2_COURT_VERDICT

namespace CC_672_48_3

structure Findings where
  p1 : Bool -- The accused is detained in a hospital.
  p2 : Bool -- The accused and the person in charge of that hospital consent.
  p3 : Bool -- The chairperson is of the opinion that the accused is fit.
  p4 : Bool -- The chairperson is of the opinion that the Board will not hold a hearing to make or review a disposition for the accused within a reasonable period.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is detained in a hospital." then x.p1 else
  if label = "The accused and the person in charge of that hospital consent." then x.p2 else
  if label = "The chairperson is of the opinion that the accused is fit." then x.p3 else
  if label = "The chairperson is of the opinion that the Board will not hold a hearing to make or review a disposition for the accused within a reasonable period." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_3.statement =
      "The chairperson may order the accused returned to court to determine fitness if the accused and the person in charge of the hospital in which the accused is detained both consent, the chairperson considers the accused fit, and the chairperson considers that the Board will not hold a make-or-review disposition hearing for the accused within a reasonable period." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_3.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_48_3, lookup] <;> grind

end CC_672_48_3

namespace CC_672_49_1

structure Findings where
  p1 : Bool -- There is a disposition under section 672.47.
  p2 : Bool -- The accused is already detained in a hospital.
  p3 : Bool -- The Review Board or chairperson has reasonable grounds to believe the accused would become unfit if released.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a disposition under section 672.47." then x.p1 else
  if label = "The accused is already detained in a hospital." then x.p2 else
  if label = "The Review Board or chairperson has reasonable grounds to believe the accused would become unfit if released." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_1.statement =
      "In a disposition made under section 672.47, the Review Board or its chairperson may require the accused to remain detained in a hospital until the court determines fitness to stand trial if there are reasonable grounds to believe the accused would become unfit if released." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_1, lookup] <;> grind

end CC_672_49_1

namespace CC_672_49_2

structure Findings where
  p1 : Bool -- The Review Board or chairperson makes a disposition under section 672.47, with the bilingual scope reserved as stated.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board or chairperson makes a disposition under section 672.47, with the bilingual scope reserved as stated." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_2.statement =
      "The Review Board or chairperson must promptly send a copy to the court with jurisdiction over the accused and the Attorney General of the province of trial. The English identifies a disposition under section 672.47, while the French identifies a referral order under that same section. Reserve disputes whose outcome turns on the scope of that difference." then
    match CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInitialHearings.rule_CC_672_49_2, lookup] <;> grind

end CC_672_49_2

end CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning

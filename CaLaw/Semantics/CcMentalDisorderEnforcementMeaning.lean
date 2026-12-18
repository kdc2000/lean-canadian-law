import CaLaw.Rules.CcMentalDisorderEnforcement

/-! cc-mental-disorder-enforcement. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderEnforcementMeaning
open CaLaw.Rules

namespace CC_672_9

structure Findings where
  hasAssessmentOrDispositionProcess : Bool
  hasCanadianExecution : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_9.statement =
      "A warrant or process issued in relation to an assessment order or disposition made in respect of an accused may be executed or served in any place in Canada outside the province where the order or disposition was made, as if issued in that province. The French text describes a warrant issued in respect of an accused subject to a disposition or assessment order and uses décision for disposition; cases turning on those wording differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_9.kind with
    | .permission => (if x.hasAssessmentOrDispositionProcess then x.hasCanadianExecution else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_9.Findings) : Prop :=
  (x.hasAssessmentOrDispositionProcess = true) ∧ (x.hasCanadianExecution = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_9.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_9] <;> grind

end CC_672_9

namespace CC_672_91

structure Findings where
  p1 : Bool -- The peace officer has reasonable grounds to believe that the accused has contravened or wilfully failed to comply with the order, disposition or a condition of it, or is about to do so.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The peace officer has reasonable grounds to believe that the accused has contravened or wilfully failed to comply with the order, disposition or a condition of it, or is about to do so." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_91.statement =
      "A peace officer may arrest an accused without a warrant anywhere in Canada on reasonable grounds to believe that the accused has contravened or wilfully failed to comply with an assessment order or disposition or a condition of it, or is about to do so. The French text separately describes contravening the decision or assessment order and wilfully failing to comply with the conditions provided in it, and uses décision for disposition; cases turning on those wording differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_91.kind with
    | .power => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_91.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_91.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_91.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_91.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_91, lookup] <;> grind

end CC_672_91

namespace CC_672_92_1

structure Findings where
  p1 : Bool -- The accused was arrested under section 672.91.
  p2 : Bool -- The accused is subject to a disposition made under paragraph 672.54(b) or an assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was arrested under section 672.91." then x.p1 else
  if label = "The accused is subject to a disposition made under paragraph 672.54(b) or an assessment order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_1.statement =
      "A peace officer may, as soon as practicable, release from custody an accused arrested under section 672.91 who is subject to a disposition under paragraph 672.54(b) or an assessment order, and issue a summons or appearance notice requiring the accused to appear before a justice, and deliver the accused to the place specified in the disposition or assessment order. The French text says a decision or assessment order has been rendered in respect of the accused, and describes appearance required by summons or citation before a justice of the peace; cases turning on those wording differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_1.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_1, lookup] <;> grind

end CC_672_92_1

namespace CC_672_92_2

structure Findings where
  p1 : Bool -- The accused is arrested under section 672.91 and is within subsection 672.92(1).
  p2 : Bool -- The officer believes on reasonable grounds that (a) detention is necessary in the public interest having regard to all circumstances, including the need to establish identity, establish the terms and conditions of a disposition made under section 672.54 or of an assessment order, prevent an offence, or prevent contravention or non-compliance; or (b) the accused is subject to a disposition or assessment order of a court or Review Board of another province; or (c) if released, the accused will fail to attend before a justice as required.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is arrested under section 672.91 and is within subsection 672.92(1)." then x.p1 else
  if label = "The officer believes on reasonable grounds that (a) detention is necessary in the public interest having regard to all circumstances, including the need to establish identity, establish the terms and conditions of a disposition made under section 672.54 or of an assessment order, prevent an offence, or prevent contravention or non-compliance; or (b) the accused is subject to a disposition or assessment order of a court or Review Board of another province; or (c) if released, the accused will fail to attend before a justice as required." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_2.statement =
      "A peace officer shall not release the accused under subsection (1) if the officer believes on reasonable grounds any of these grounds: detention is necessary in the public interest having regard to all the circumstances, including the need to establish identity, establish the terms and conditions of a disposition made under section 672.54 or of an assessment order, prevent an offence, or prevent non-compliance; the accused is subject to a disposition or assessment order of a court or Review Board of another province; or, if released, the accused will fail to attend before a justice as required. The French text uses décision for disposition and specifies a justice of the peace; cases turning on those differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_2.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_2, lookup] <;> grind

end CC_672_92_2

namespace CC_672_92_3

structure Findings where
  p1 : Bool -- The peace officer does not release the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The peace officer does not release the accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_3.statement =
      "If the peace officer does not release the accused, the accused must be taken before a justice with jurisdiction in the territorial division of arrest without unreasonable delay and within 24 hours after arrest. The French text specifies a justice of the peace and uses décision for disposition; cases turning on those differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_3, lookup] <;> grind

end CC_672_92_3

namespace CC_672_92_4

structure Findings where
  p1 : Bool -- The accused was arrested under section 672.91 and is subject to a disposition under paragraph 672.54(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was arrested under section 672.91 and is subject to a disposition under paragraph 672.54(c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_4.statement =
      "If a peace officer arrests an accused under section 672.91 who is subject to a paragraph 672.54(c) disposition, the accused must be taken before a justice with jurisdiction in the territorial division of arrest without unreasonable delay and within 24 hours. The French text names the peace officer as responsible and specifies a justice of the peace; it also uses décision for disposition. Cases turning on those differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_4, lookup] <;> grind

end CC_672_92_4

namespace CC_672_92_5

structure Findings where
  p1 : Bool -- The accused is required to be taken before a justice under subsection 672.92(3) because the peace officer did not release the accused, or under subsection 672.92(4) because a peace officer arrested the accused under section 672.91 and the accused is subject to a disposition under paragraph 672.54(c).
  p2 : Bool -- The justice described in the applicable subsection (3) or (4) is unavailable within 24 hours after arrest.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is required to be taken before a justice under subsection 672.92(3) because the peace officer did not release the accused, or under subsection 672.92(4) because a peace officer arrested the accused under section 672.91 and the accused is subject to a disposition under paragraph 672.54(c)." then x.p1 else
  if label = "The justice described in the applicable subsection (3) or (4) is unavailable within 24 hours after arrest." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_5.statement =
      "If a justice described in subsection (3) or (4) is unavailable within 24 hours after arrest, the applicable duty to take the accused before that justice within 24 hours is subject to the fallback duty to take the accused before a justice as soon as practicable. The English text says “a justice”; the French text says “un tel juge de paix” (such a justice). The jurisdictional implication of this wording difference is reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_5.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_92_5, lookup] <;> grind

end CC_672_92_5

namespace CC_672_93_1

structure Findings where
  p1 : Bool -- The accused was brought before the justice under section 672.92.
  p2 : Bool -- The justice is not satisfied that reasonable grounds exist to believe the accused contravened or failed to comply with a disposition or assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was brought before the justice under section 672.92." then x.p1 else
  if label = "The justice is not satisfied that reasonable grounds exist to believe the accused contravened or failed to comply with a disposition or assessment order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1.statement =
      "A justice must release an accused brought before the justice under section 672.92 unless the justice is satisfied that reasonable grounds exist to believe the accused contravened or failed to comply with a disposition or assessment order. The French text uses décision for disposition; cases turning on that terminology are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1, lookup] <;> grind

end CC_672_93_1

namespace CC_672_93_1_1

structure Findings where
  p1 : Bool -- The justice releases the accused under subsection 672.93(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The justice releases the accused under subsection 672.93(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1_1.statement =
      "If the justice releases the accused, notice shall be given to the court or Review Board that made the disposition or assessment order. The French text expressly assigns notice to the justice of the peace and uses décision for disposition; cases turning on those differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_1_1, lookup] <;> grind

end CC_672_93_1_1

namespace CC_672_93_2

structure Findings where
  p1 : Bool -- The justice is satisfied there are reasonable grounds to believe the accused contravened or failed to comply with a disposition or assessment order.
  p2 : Bool -- The order is pending a hearing of the Review Board on the disposition or a hearing of a court or Review Board on the assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The justice is satisfied there are reasonable grounds to believe the accused contravened or failed to comply with a disposition or assessment order." then x.p1 else
  if label = "The order is pending a hearing of the Review Board on the disposition or a hearing of a court or Review Board on the assessment order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2.statement =
      "If satisfied that reasonable grounds exist to believe the accused contravened or failed to comply with a disposition or assessment order, the justice may make an order appropriate in the circumstances in relation to the accused pending the specified Review Board or court hearing, including an order delivering the accused to the place specified in the disposition or assessment order. The French text uses décision for disposition; cases turning on that terminology are reserved. The subsection's separate notice duty is encoded as CC-672.93-2-NOTICE." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2, lookup] <;> grind

end CC_672_93_2

namespace CC_672_93_2_NOTICE

structure Findings where
  p1 : Bool -- The justice makes an order under subsection 672.93(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The justice makes an order under subsection 672.93(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2_NOTICE.statement =
      "If the justice makes an order under subsection (2), notice of the order must be given to the court or Review Board that made the disposition or assessment order. The French text expressly assigns notice to the justice of the peace and uses décision for disposition; cases turning on those differences are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2_NOTICE.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2_NOTICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2_NOTICE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2_NOTICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2_NOTICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_93_2_NOTICE, lookup] <;> grind

end CC_672_93_2_NOTICE

namespace CC_672_94

structure Findings where
  p1 : Bool -- The Review Board receives notice given under subsection 672.93(1.1) or (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board receives notice given under subsection 672.93(1.1) or (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94.statement =
      "On receiving notice under subsection 672.93(1.1) or (2), a Review Board may exercise the powers mentioned in sections 672.5 and 672.81 to 672.83 as if exercising them in a review of a disposition. The French text expressly says the Board exercises these attributions in respect of the accused; cases turning on this added scope phrase are reserved because the English text does not state it expressly. The same sentence's duty to perform the listed duties is encoded as CC-672.94-DUTY." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94.kind with
    | .power => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94, lookup] <;> grind

end CC_672_94

namespace CC_672_94_DUTY

structure Findings where
  p1 : Bool -- The Review Board receives notice given under subsection 672.93(1.1) or (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board receives notice given under subsection 672.93(1.1) or (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94_DUTY.statement =
      "On receiving notice under subsection 672.93(1.1) or (2), a Review Board must perform the duties mentioned in sections 672.5 and 672.81 to 672.83 as if performing them in a review of a disposition. The French text expressly says the Board exercises these attributions in respect of the accused, while the English does not state this scope phrase; cases turning on this bilingual difference are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94_DUTY.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94_DUTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94_DUTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94_DUTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94_DUTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_94_DUTY, lookup] <;> grind

end CC_672_94_DUTY

namespace CC_672_95_a

structure Findings where
  hasCabinet : Bool
  hasPrescribedMatter : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_95_a.statement =
      "The Governor in Council may make regulations prescribing anything that may be prescribed under Part XX.1. The French text authorizes taking any regulatory measure provided for by the Part; cases turning on that formulation's scope are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_95_a.kind with
    | .power => (if x.hasCabinet then x.hasPrescribedMatter else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_a.Findings) : Prop :=
  (x.hasCabinet = true) ∧ (x.hasPrescribedMatter = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_95_a] <;> grind

end CC_672_95_a

namespace CC_672_95_b

structure Findings where
  hasCabinet : Bool
  hasCarryingOutPart : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_95_b.statement =
      "The Governor in Council may make regulations generally to carry out the purposes and provisions of Part XX.1. The French text authorizes generally taking any measure to implement the Part; cases turning on that formulation's scope are reserved." then
    match CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_95_b.kind with
    | .power => (if x.hasCabinet then x.hasCarryingOutPart else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_b.Findings) : Prop :=
  (x.hasCabinet = true) ∧ (x.hasCarryingOutPart = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderEnforcement.rule_CC_672_95_b] <;> grind

end CC_672_95_b

end CaLaw.Semantics.CcMentalDisorderEnforcementMeaning

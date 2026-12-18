import CaLaw.Rules.ProbationConditions

/-! cc-sentencing-dispositions-probation-conditions. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.ProbationConditionsMeaning
open CaLaw.Rules

namespace r_CC_732_1_1_CHANGE

structure Findings where
  hasOptionalCondition : Bool
  hasVariation : Bool
  hasDeletion : Bool
  hasAddition : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_1_CHANGE.statement =
      "For ss. 732.1 and 732.2, a change to optional probation conditions includes deletions and additions." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_1_CHANGE.kind with
    | .definition => (if x.hasOptionalCondition then (if (if x.hasVariation then true else x.hasDeletion) then true else x.hasAddition) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_CHANGE.Findings) : Prop :=
  (x.hasOptionalCondition = true) ∧ ((x.hasVariation = true) ∨ (x.hasDeletion = true) ∨ (x.hasAddition = true))

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_CHANGE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_CHANGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_1_CHANGE] <;> grind

end r_CC_732_1_1_CHANGE

namespace r_CC_732_1_1_OPTIONAL

structure Findings where
  hasConditionUnderOptionalSubsection : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_1_OPTIONAL.statement =
      "For ss. 732.1 and 732.2, optional conditions are the conditions referred to in subsection (3) or (3.1)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_1_OPTIONAL.kind with
    | .definition => x.hasConditionUnderOptionalSubsection
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_OPTIONAL.Findings) : Prop :=
  (x.hasConditionUnderOptionalSubsection = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_OPTIONAL.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_OPTIONAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_1_OPTIONAL] <;> grind

end r_CC_732_1_1_OPTIONAL

namespace r_CC_732_1_2

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_2.statement =
      "The court must prescribe every live compulsory condition in subsection (2) when making a probation order." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_2.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_2, lookup] <;> grind

end r_CC_732_1_2

namespace r_CC_732_1_2_A

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_2_A.statement =
      "The court must prescribe that the offender keep the peace and be of good behaviour." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_2_A.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_2_A, lookup] <;> grind

end r_CC_732_1_2_A

namespace r_CC_732_1_2_B

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_2_B.statement =
      "The court must prescribe that the offender appear before it whenever it requires an appearance." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_2_B.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_2_B, lookup] <;> grind

end r_CC_732_1_2_B

namespace r_CC_732_1_2_C

structure Findings where
  p1 : Bool -- The court makes a probation order.
  p2 : Bool -- The English text calls for advance notice for name or address; both texts call for prompt notice of employment or occupation changes.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  if label = "The English text calls for advance notice for name or address; both texts call for prompt notice of employment or occupation changes." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_2_C.statement =
      "The court must prescribe that the offender notify the court or probation officer in advance of name or address changes and promptly notify either of employment or occupation changes. The French text does not expressly say in advance for name or address changes. Cases turning on that timing difference remain unsettled here." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_2_C.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_2_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_2_C, lookup] <;> grind

end r_CC_732_1_2_C

namespace r_CC_732_1_3

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3.statement =
      "The court may prescribe one or more conditions within subsection (3) as additional conditions of a probation order." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3, lookup] <;> grind

end r_CC_732_1_3

namespace r_CC_732_1_3_A

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A.statement =
      "The court may require the offender to report to a probation officer in accordance with both reporting rules in subparagraphs (i) and (ii)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A, lookup] <;> grind

end r_CC_732_1_3_A

namespace r_CC_732_1_3_A_I

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The ordinary period starts when the order is made and is two working days, unless the court directs a longer period.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The ordinary period starts when the order is made and is two working days, unless the court directs a longer period." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_I.statement =
      "The court may require the offender to report to a probation officer within two working days after the probation order is made or within the longer period the court directs." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_I.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_I.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_I.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_I.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_I, lookup] <;> grind

end r_CC_732_1_3_A_I

namespace r_CC_732_1_3_A_II

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The subsequent report occurs when the probation officer requires and in the manner the officer directs.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The subsequent report occurs when the probation officer requires and in the manner the officer directs." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_II.statement =
      "The court may require the offender to report thereafter to a probation officer when required and in the manner the officer directs." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_II.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_II.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_II.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_II.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_II.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A_II, lookup] <;> grind

end r_CC_732_1_3_A_II

namespace r_CC_732_1_3_A1

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The person is identified or the place or geographic area is specified in the order.
  p3 : Bool -- Specified conditions the court considers necessary can authorize contact or attendance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The person is identified or the place or geographic area is specified in the order." then x.p2 else
  if label = "Specified conditions the court considers necessary can authorize contact or attendance." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A1.statement =
      "The court may require the offender to abstain from direct or indirect communication with any victim, witness or other person identified in the order, or from going to a place or geographic area specified in the order, except as allowed by specified conditions the court considers necessary." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A1.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_A1, lookup] <;> grind

end r_CC_732_1_3_A1

namespace r_CC_732_1_3_B

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The restriction is confined to the jurisdiction of the court and does not apply when written permission is obtained from the court or probation officer.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The restriction is confined to the jurisdiction of the court and does not apply when written permission is obtained from the court or probation officer." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_B.statement =
      "The court may require the offender to remain within its jurisdiction unless either the court or the probation officer gives written permission to leave it." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_B.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_B, lookup] <;> grind

end r_CC_732_1_3_B

namespace r_CC_732_1_3_C

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The exception requires a medical prescription for the drugs and does not extend to alcohol or other intoxicating substances.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The exception requires a medical prescription for the drugs and does not extend to alcohol or other intoxicating substances." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C.statement =
      "The court may require the offender to abstain from consuming drugs, alcohol or any other intoxicating substance. The medical-prescription exception applies to drugs." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C, lookup] <;> grind

end r_CC_732_1_3_C

namespace r_CC_732_1_3_C1

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The order has a condition requiring abstention from drugs, alcohol or any other intoxicating substance.
  p3 : Bool -- The demander has reasonable grounds to believe the offender breached that condition.
  p4 : Bool -- The demanded bodily substance is prescribed by regulation and is provided at the place, time and day the demander specifies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The order has a condition requiring abstention from drugs, alcohol or any other intoxicating substance." then x.p2 else
  if label = "The demander has reasonable grounds to believe the offender breached that condition." then x.p3 else
  if label = "The demanded bodily substance is prescribed by regulation and is provided at the place, time and day the demander specifies." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C1.statement =
      "The court may require the offender to provide a prescribed bodily substance for analysis on demand from a peace officer, probation officer or person designated under subsection (9), at the place and on the day and time the demander specifies." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C1.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C1, lookup] <;> grind

end r_CC_732_1_3_C1

namespace r_CC_732_1_3_C2

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The order requires abstention from drugs, alcohol or any other intoxicating substance.
  p3 : Bool -- A probation officer specifies the regular intervals in a Form 51 notice served on the offender.
  p4 : Bool -- The bodily substance is prescribed by regulation.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The order requires abstention from drugs, alcohol or any other intoxicating substance." then x.p2 else
  if label = "A probation officer specifies the regular intervals in a Form 51 notice served on the offender." then x.p3 else
  if label = "The bodily substance is prescribed by regulation." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C2.statement =
      "The court may require the offender to provide a prescribed bodily substance for analysis at the regular intervals set by a probation officer in a Form 51 notice served on the offender. The form identifies the applicable order and sampling details, including the designated place, time windows, dates or intervals, and prescribed sample type. The statutory timing limits are in subsection (7)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C2.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_C2, lookup] <;> grind

end r_CC_732_1_3_C2

namespace r_CC_732_1_3_D

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_D.statement =
      "The court may require the offender to abstain from owning, possessing or carrying a weapon." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_D.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_D.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_D, lookup] <;> grind

end r_CC_732_1_3_D

namespace r_CC_732_1_3_E

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The modeled condition directs both support and care for the offender’s dependants. Single-aspect conditions remain open.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The modeled condition directs both support and care for the offender’s dependants. Single-aspect conditions remain open." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_E.statement =
      "The court may require the offender to provide for the support or care of dependants. The French connects caring for dependants and meeting their needs with et. The shared modeled case satisfies both aspects; cases turning on a single aspect are left open." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_E.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_E.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_E.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_E, lookup] <;> grind

end r_CC_732_1_3_E

namespace r_CC_732_1_3_F

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The hours do not exceed 240 and the period does not exceed eighteen months.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The hours do not exceed 240 and the period does not exceed eighteen months." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_F.statement =
      "The court may require the offender to perform community service of at most 240 hours over a period no longer than eighteen months." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_F.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_F.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_F.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_F.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_F.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_F, lookup] <;> grind

end r_CC_732_1_3_F

namespace r_CC_732_1_3_G

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The offender agrees and the program director accepts the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The offender agrees and the program director accepts the offender." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G.statement =
      "The court may require the offender to participate actively in a treatment program approved by the province." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G, lookup] <;> grind

end r_CC_732_1_3_G

namespace r_CC_732_1_3_G1

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The lieutenant governor in council of the province where the order is made has established the relevant curative-treatment program.
  p3 : Bool -- In the modeled shared case, the assessment and curative treatment are both recommended under the program.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The lieutenant governor in council of the province where the order is made has established the relevant curative-treatment program." then x.p2 else
  if label = "In the modeled shared case, the assessment and curative treatment are both recommended under the program." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G1.statement =
      "The court may require the offender to attend a facility designated by the provincial lieutenant governor in council for assessment and for the program-recommended curative treatment relating to the offender's consumption of alcohol or drugs. The French uses abus and cure de désintoxication and attaches the program recommendation to both assessment and treatment. The modeled shared case includes a recommendation of both. Cases turning on the wording or on an assessment without a recommendation remain open." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G1.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G1, lookup] <;> grind

end r_CC_732_1_3_G1

namespace r_CC_732_1_3_G2

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The lieutenant governor in council of the province making the order has established the program.
  p3 : Bool -- The offender agrees to participate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The lieutenant governor in council of the province making the order has established the program." then x.p2 else
  if label = "The offender agrees to participate." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G2.statement =
      "The court may require the offender to comply with the provincial alcohol ignition-interlock program." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G2.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_G2, lookup] <;> grind

end r_CC_732_1_3_G2

namespace r_CC_732_1_3_H

structure Findings where
  p1 : Bool -- The court is prescribing additional conditions of a probation order.
  p2 : Bool -- The court considers the conditions desirable for protecting society and facilitating successful reintegration.
  p3 : Bool -- The conditions are reasonable and subject to regulations made under s. 738(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is prescribing additional conditions of a probation order." then x.p1 else
  if label = "The court considers the conditions desirable for protecting society and facilitating successful reintegration." then x.p2 else
  if label = "The conditions are reasonable and subject to regulations made under s. 738(2)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_H.statement =
      "The court may require the offender to comply with other reasonable conditions the court considers desirable for protecting society and facilitating successful reintegration, subject to regulations made under s. 738(2)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_H.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_H.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_H.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_H.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_H.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_H, lookup] <;> grind

end r_CC_732_1_3_H

namespace r_CC_732_1_3_1

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1.statement =
      "For a probation order respecting an organization, the court may prescribe one or more of the additional organizational conditions listed in subsection (3.1)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1, lookup] <;> grind

end r_CC_732_1_3_1

namespace r_CC_732_1_3_1_A

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The person suffered loss or damage as a result of the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The person suffered loss or damage as a result of the offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_A.statement =
      "The court may require the organization to make restitution to a person for loss or damage the offence caused them." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_A.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_A, lookup] <;> grind

end r_CC_732_1_3_1_A

namespace r_CC_732_1_3_1_B

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The condition targets a reduction in the likelihood of a subsequent offence; successful prevention is not a prerequisite.
  p3 : Bool -- The prior supervisory assessment in subsection (3.2) applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The condition targets a reduction in the likelihood of a subsequent offence; successful prevention is not a prerequisite." then x.p2 else
  if label = "The prior supervisory assessment in subsection (3.2) applies." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_B.statement =
      "The court may require the organization to establish policies, standards and procedures with the aim of reducing the likelihood of a subsequent offence. The English lists policies, standards and procedures conjunctively. The French describes norms, rules or guidelines in the alternative. Cases turning on the difference remain for shared-meaning review. Cases turning on a choice among those instruments remain open. Subsection (3.2) imposes a prior regulatory-supervision consideration." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_B.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_B, lookup] <;> grind

end r_CC_732_1_3_1_B

namespace r_CC_732_1_3_1_C

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The material to be communicated is the policies, standards and procedures described in paragraph (b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The material to be communicated is the policies, standards and procedures described in paragraph (b)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_C.statement =
      "The court may require the organization to communicate those policies, standards and procedures to its representatives. French refers to its agents and to the corresponding norms, rules and guidelines." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_C.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_C, lookup] <;> grind

end r_CC_732_1_3_1_C

namespace r_CC_732_1_3_1_D

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The implementation concerns the policies, standards and procedures described in paragraph (b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The implementation concerns the policies, standards and procedures described in paragraph (b)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_D.statement =
      "The court may require the organization to report to the court on implementation of those policies, standards and procedures." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_D.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_D.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_D, lookup] <;> grind

end r_CC_732_1_3_1_D

namespace r_CC_732_1_3_1_E

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The responsibility concerns compliance with the policies, standards and procedures described in paragraph (b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The responsibility concerns compliance with the policies, standards and procedures described in paragraph (b)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_E.statement =
      "The court may require the organization to identify its own senior officer responsible for compliance with those policies, standards and procedures. English identifies the officer who is responsible; French uses désigner and describes the senior officer who will see to compliance. Any separate prospective designation duty remains unresolved." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_E.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_E.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_E.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_E, lookup] <;> grind

end r_CC_732_1_3_1_E

namespace r_CC_732_1_3_1_F

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The ordered disclosure must follow the manner the court specifies.
  p3 : Bool -- The measures disclosed are ones the organization is taking to reduce the likelihood of a subsequent offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The ordered disclosure must follow the manner the court specifies." then x.p2 else
  if label = "The measures disclosed are ones the organization is taking to reduce the likelihood of a subsequent offence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_F.statement =
      "The court may require the organization to publicize, in the manner the court specifies, the offence of conviction, the sentence and the measures it is taking to reduce the likelihood of a subsequent offence, including any paragraph (b) policies, standards and procedures." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_F.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_F.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_F.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_F.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_F.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_F, lookup] <;> grind

end r_CC_732_1_3_1_F

namespace r_CC_732_1_3_1_G

structure Findings where
  p1 : Bool -- The probation order is made in respect of an organization.
  p2 : Bool -- The condition is reasonable and the court considers it desirable for at least one of the two specified purposes.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order is made in respect of an organization." then x.p1 else
  if label = "The condition is reasonable and the court considers it desirable for at least one of the two specified purposes." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_G.statement =
      "The court may require the organization to comply with other reasonable conditions the court considers desirable to prevent subsequent offences or remedy harm caused by the offence." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_G.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_G.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_G.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_G.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_G.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_1_G, lookup] <;> grind

end r_CC_732_1_3_1_G

namespace r_CC_732_1_3_2

structure Findings where
  p1 : Bool -- The court proposes to impose the condition in paragraph (3.1)(b).
  p2 : Bool -- Before imposing the condition, the court considers whether another body would more appropriately supervise development and implementation in the modeled shared case. Single-stage cases remain open.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court proposes to impose the condition in paragraph (3.1)(b)." then x.p1 else
  if label = "Before imposing the condition, the court considers whether another body would more appropriately supervise development and implementation in the modeled shared case. Single-stage cases remain open." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_3_2.statement =
      "Before ordering organizational policies under paragraph (3.1)(b), the court must consider whether another regulatory body would be more appropriate to supervise their development or implementation. English refers to development or implementation; French connects development and implementation. The shared modeled case considers both. Single-stage cases turning on the difference remain open. The statute does not compel delegation." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_3_2.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_3_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_3_2, lookup] <;> grind

end r_CC_732_1_3_2

namespace r_CC_732_1_4_A

structure Findings where
  hasProbationOrder : Bool
  hasProposedForm46 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_4_A.statement =
      "The probation order may use Form 46." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_4_A.kind with
    | .permission => (if x.hasProbationOrder then x.hasProposedForm46 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_A.Findings) : Prop :=
  (x.hasProbationOrder = true) ∧ (x.hasProposedForm46 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_4_A] <;> grind

end r_CC_732_1_4_A

namespace r_CC_732_1_4_B

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_4_B.statement =
      "The court must state in the probation order the period for which it stays in force." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_4_B.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_4_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_4_B, lookup] <;> grind

end r_CC_732_1_4_B

namespace r_CC_732_1_5

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_5.statement =
      "The court making the order must perform the delivery, explanation and comprehension duties in paragraphs (a) to (d)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_5.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_5, lookup] <;> grind

end r_CC_732_1_5

namespace r_CC_732_1_5_A

structure Findings where
  p1 : Bool -- The court makes a probation order.
  p2 : Bool -- A request is required for the victim copy.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  if label = "A request is required for the victim copy." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_5_A.statement =
      "The court must cause a copy of the order to be given to the offender and, if requested, to the victim. The request condition applies only to the victim copy." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_5_A.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_5_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_5_A, lookup] <;> grind

end r_CC_732_1_5_A

namespace r_CC_732_1_5_B

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_5_B.statement =
      "The court must explain to the offender the imposed conditions under subsections (2) to (3.1) and the substance of s. 733.1." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_5_B.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_5_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_5_B, lookup] <;> grind

end r_CC_732_1_5_B

namespace r_CC_732_1_5_C

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_5_C.statement =
      "The court must arrange for the offender to receive an explanation of the application procedure under s. 732.2(3) for changes to optional conditions and of the substance of ss. 732.2(3) and (5)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_5_C.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_5_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_5_C, lookup] <;> grind

end r_CC_732_1_5_C

namespace r_CC_732_1_5_D

structure Findings where
  p1 : Bool -- The court makes a probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_5_D.statement =
      "The court must take reasonable measures to ensure the offender understands the order and the explanations. The French uses the language of appropriate measures." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_5_D.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_5_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_D.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_5_D, lookup] <;> grind

end r_CC_732_1_5_D

namespace r_CC_732_1_6

structure Findings where
  p1 : Bool -- A duty under subsection (5) was not performed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A duty under subsection (5) was not performed." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_6.statement =
      "Failure to comply with subsection (5) does not affect probation order validity. The subsection (5) obligations still apply." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_6.kind with
    | .saving => CaLaw.Rules.ProbationConditions.r_CC_732_1_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_6.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_6, lookup] <;> grind

end r_CC_732_1_6

namespace r_CC_732_1_7_A

structure Findings where
  p1 : Bool -- The notice is the Form 51 notice under paragraph (3)(c.2) for regular sample collection.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The notice is the Form 51 notice under paragraph (3)(c.2) for regular sample collection." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_7_A.statement =
      "The notice must specify the places, times and days for provision of bodily samples under paragraph (3)(c.2)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_7_A.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_7_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_7_A, lookup] <;> grind

end r_CC_732_1_7_A

namespace r_CC_732_1_7_B

structure Findings where
  p1 : Bool -- This is the first sample taken under the regular-interval condition in paragraph (3)(c.2).
  p2 : Bool -- The prohibited collection is before 24 hours have elapsed following service of the notice on the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "This is the first sample taken under the regular-interval condition in paragraph (3)(c.2)." then x.p1 else
  if label = "The prohibited collection is before 24 hours have elapsed following service of the notice on the offender." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_7_B.statement =
      "The first sample may be taken only when at least 24 hours have elapsed since service of the Form 51 notice on the offender." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_7_B.kind with
    | .prohibition => CaLaw.Rules.ProbationConditions.r_CC_732_1_7_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_7_B, lookup] <;> grind

end r_CC_732_1_7_B

namespace r_CC_732_1_7_C

structure Findings where
  p1 : Bool -- The sample is subsequent and is taken under paragraph (3)(c.2).
  p2 : Bool -- The schedule uses regular intervals of at least seven days between samples.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sample is subsequent and is taken under paragraph (3)(c.2)." then x.p1 else
  if label = "The schedule uses regular intervals of at least seven days between samples." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_7_C.statement =
      "Each subsequent sample must be taken at regular intervals of at least seven days. The Form 51 recurring schedule uses the first reporting event." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_7_C.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_7_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_7_C, lookup] <;> grind

end r_CC_732_1_7_C

namespace r_CC_732_1_8

structure Findings where
  p1 : Bool -- The designations and specifications are for paragraphs (3)(c.1) and (c.2) in the official's province or territory.
  p2 : Bool -- The regulations govern the designations and specifications. Within SOR/2014-304 Part 1, a proposing official must give the written capability notice under its s. 3.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The designations and specifications are for paragraphs (3)(c.1) and (c.2) in the official's province or territory." then x.p1 else
  if label = "The regulations govern the designations and specifications. Within SOR/2014-304 Part 1, a proposing official must give the written capability notice under its s. 3." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8.statement =
      "For paragraphs (3)(c.1) and (c.2), and subject to the regulations, the provincial Attorney General or territorial minister of justice must make the designations and specifications in paragraphs (a) to (h) for that jurisdiction. SOR/2014-304 s. 3 requires a proposing official to notify the Attorney General of Canada in writing of technical and operational capability to take, analyze, store, handle and destroy the samples." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8, lookup] <;> grind

end r_CC_732_1_8

namespace r_CC_732_1_8_A

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_A.statement =
      "The provincial Attorney General or territorial minister of justice must designate the persons or classes of persons that may take samples of bodily substances." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_A.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_A, lookup] <;> grind

end r_CC_732_1_8_A

namespace r_CC_732_1_8_B

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_B.statement =
      "The provincial Attorney General or territorial minister of justice must designate the places or classes of places at which the samples are to be taken." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_B.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_B, lookup] <;> grind

end r_CC_732_1_8_B

namespace r_CC_732_1_8_C

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_C.statement =
      "The provincial Attorney General or territorial minister of justice must specify the manner in which the samples are to be taken." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_C.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_C, lookup] <;> grind

end r_CC_732_1_8_C

namespace r_CC_732_1_8_D

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_D.statement =
      "The provincial Attorney General or territorial minister of justice must specify the manner in which the samples are to be analyzed." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_D.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_D.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_D, lookup] <;> grind

end r_CC_732_1_8_D

namespace r_CC_732_1_8_E

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_E.statement =
      "The provincial Attorney General or territorial minister of justice must specify the manner in which the samples are to be stored, handled and destroyed." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_E.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_E.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_E.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_E, lookup] <;> grind

end r_CC_732_1_8_E

namespace r_CC_732_1_8_F

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_F.statement =
      "The provincial Attorney General or territorial minister of justice must specify the manner in which the records of the results of the analysis of the samples are to be protected and destroyed." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_F.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_F.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_F.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_F.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_F.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_F, lookup] <;> grind

end r_CC_732_1_8_F

namespace r_CC_732_1_8_G

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_G.statement =
      "The provincial Attorney General or territorial minister of justice must designate the persons or classes of persons that may destroy the samples." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_G.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_G.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_G.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_G.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_G.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_G, lookup] <;> grind

end r_CC_732_1_8_G

namespace r_CC_732_1_8_H

structure Findings where
  p1 : Bool -- The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The duty is for paragraphs (3)(c.1) and (c.2) in the official's jurisdiction, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_8_H.statement =
      "The provincial Attorney General or territorial minister of justice must designate the persons or classes of persons that may destroy the records of the results of the analysis of the samples." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_8_H.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_8_H.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_H.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_H.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_H.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_8_H, lookup] <;> grind

end r_CC_732_1_8_H

namespace r_CC_732_1_9

structure Findings where
  p1 : Bool -- The designation is for paragraph (3)(c.1) in the official's province or territory, subject to the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The designation is for paragraph (3)(c.1) in the official's province or territory, subject to the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_9.statement =
      "For paragraph (3)(c.1), the provincial Attorney General or territorial minister of justice may designate people or classes of people to make a sample demand within the relevant province or territory, subject to the regulations." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_9.kind with
    | .power => CaLaw.Rules.ProbationConditions.r_CC_732_1_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_9.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_9.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_9, lookup] <;> grind

end r_CC_732_1_9

namespace r_CC_732_1_10_A

structure Findings where
  p1 : Bool -- The sample falls under paragraph (3)(c.1) or (c.2).
  p2 : Bool -- The activity would not accord with the designations and specifications made under subsection (8).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sample falls under paragraph (3)(c.1) or (c.2)." then x.p1 else
  if label = "The activity would not accord with the designations and specifications made under subsection (8)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_10_A.statement =
      "A bodily sample covered by either paragraph may not be taken, analyzed, stored, handled or destroyed except in accordance with the designations and specifications under subsection (8)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_10_A.kind with
    | .prohibition => CaLaw.Rules.ProbationConditions.r_CC_732_1_10_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_10_A, lookup] <;> grind

end r_CC_732_1_10_A

namespace r_CC_732_1_10_B

structure Findings where
  p1 : Bool -- These are records of results for samples falling under paragraph (3)(c.1) or (c.2).
  p2 : Bool -- The protection or destruction would not accord with the designations and specifications under subsection (8).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "These are records of results for samples falling under paragraph (3)(c.1) or (c.2)." then x.p1 else
  if label = "The protection or destruction would not accord with the designations and specifications under subsection (8)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_10_B.statement =
      "Records of the results of analysis of paragraph (3)(c.1) or (c.2) samples may not be protected or destroyed except in accordance with the subsection (8) designations and specifications." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_10_B.kind with
    | .prohibition => CaLaw.Rules.ProbationConditions.r_CC_732_1_10_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_10_B, lookup] <;> grind

end r_CC_732_1_10_B

namespace r_CC_732_1_11

structure Findings where
  p1 : Bool -- The samples were provided under a probation order.
  p2 : Bool -- The samples are not reasonably expected to be used as evidence in a proceeding for a s. 733.1 offence.
  p3 : Bool -- For paragraph (3)(c.1) or (c.2) samples covered by the regulation, the deadline is one year after the day the sample was provided.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The samples were provided under a probation order." then x.p1 else
  if label = "The samples are not reasonably expected to be used as evidence in a proceeding for a s. 733.1 offence." then x.p2 else
  if label = "For paragraph (3)(c.1) or (c.2) samples covered by the regulation, the deadline is one year after the day the sample was provided." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_11.statement =
      "The authorized official or person must cause all bodily samples provided under a probation order to be destroyed by the regulatory deadline, unless they are reasonably expected to be used as evidence in a proceeding for a s. 733.1 offence. For samples provided in compliance with conditions prescribed under paragraph (3)(c.1) or (c.2), SOR/2014-304 ss. 2 and 8 require destruction within one year after the day the sample was provided, subject to the statutory evidence exception." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_11.kind with
    | .duty => CaLaw.Rules.ProbationConditions.r_CC_732_1_11.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_11.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_11.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_11, lookup] <;> grind

end r_CC_732_1_11

namespace r_CC_732_1_12

structure Findings where
  hasGovernorInCouncil : Bool
  hasPrescribedSubjectWithinSubsectionTwelve : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_12.statement =
      "The Governor in Council may regulate the subjects listed in paragraphs (a) to (d)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_12.kind with
    | .power => (if x.hasGovernorInCouncil then x.hasPrescribedSubjectWithinSubsectionTwelve else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12.Findings) : Prop :=
  (x.hasGovernorInCouncil = true) ∧ (x.hasPrescribedSubjectWithinSubsectionTwelve = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_12] <;> grind

end r_CC_732_1_12

namespace r_CC_732_1_12_A

structure Findings where
  hasGovernorInCouncil : Bool
  hasBodilySubstanceSubject : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_12_A.statement =
      "The Governor in Council may prescribe bodily substances for the purposes of paragraphs (3)(c.1) and (c.2)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_12_A.kind with
    | .power => (if x.hasGovernorInCouncil then x.hasBodilySubstanceSubject else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_A.Findings) : Prop :=
  (x.hasGovernorInCouncil = true) ∧ (x.hasBodilySubstanceSubject = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_12_A] <;> grind

end r_CC_732_1_12_A

namespace r_CC_732_1_12_B

structure Findings where
  hasGovernorInCouncil : Bool
  hasDesignationsOrSpecifications : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_12_B.statement =
      "The Governor in Council may regulate the designations and specifications under subsections (8) and (9)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_12_B.kind with
    | .power => (if x.hasGovernorInCouncil then x.hasDesignationsOrSpecifications else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_B.Findings) : Prop :=
  (x.hasGovernorInCouncil = true) ∧ (x.hasDesignationsOrSpecifications = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_12_B] <;> grind

end r_CC_732_1_12_B

namespace r_CC_732_1_12_C

structure Findings where
  hasGovernorInCouncil : Bool
  hasDestructionPeriods : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_12_C.statement =
      "The Governor in Council may prescribe periods for destruction of samples under subsection (11)." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_12_C.kind with
    | .power => (if x.hasGovernorInCouncil then x.hasDestructionPeriods else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_C.Findings) : Prop :=
  (x.hasGovernorInCouncil = true) ∧ (x.hasDestructionPeriods = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_12_C] <;> grind

end r_CC_732_1_12_C

namespace r_CC_732_1_12_D

structure Findings where
  hasGovernorInCouncil : Bool
  hasOtherSampleMatter : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationConditions.r_CC_732_1_12_D.statement =
      "The Governor in Council may regulate other matters concerning the samples of bodily substances." then
    match CaLaw.Rules.ProbationConditions.r_CC_732_1_12_D.kind with
    | .power => (if x.hasGovernorInCouncil then x.hasOtherSampleMatter else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_D.Findings) : Prop :=
  (x.hasGovernorInCouncil = true) ∧ (x.hasOtherSampleMatter = true)

theorem correct (x : CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_D.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationConditions.r_CC_732_1_12_D] <;> grind

end r_CC_732_1_12_D

end CaLaw.Semantics.ProbationConditionsMeaning

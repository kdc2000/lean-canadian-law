import CaLaw.Rules.ProbationAdministration

/-! cc-sentencing-dispositions-probation-administration. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.ProbationAdministrationMeaning
open CaLaw.Rules

namespace r_CC_732_11_1

structure Findings where
  p1 : Bool -- A bodily substance was provided under a probation order.
  p2 : Bool -- The only permitted purpose is checking compliance with the order's drug, alcohol or other intoxicating substance abstinence condition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A bodily substance was provided under a probation order." then x.p1 else
  if label = "The only permitted purpose is checking compliance with the order's drug, alcohol or other intoxicating substance abstinence condition." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_11_1.statement =
      "A person may use the bodily substance only to determine whether the offender complies with the probation condition to abstain from consuming drugs, alcohol or another intoxicating substance." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_11_1.kind with
    | .prohibition => CaLaw.Rules.ProbationAdministration.r_CC_732_11_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_11_1, lookup] <;> grind

end r_CC_732_11_1

namespace r_CC_732_11_2

structure Findings where
  p1 : Bool -- The results are from analysis of a bodily substance provided under a probation order.
  p2 : Bool -- Subsection (3) sets out permitted result use or disclosure.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The results are from analysis of a bodily substance provided under a probation order." then x.p1 else
  if label = "Subsection (3) sets out permitted result use or disclosure." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_11_2.statement =
      "A person must not use, disclose or allow disclosure of the analysis results, subject to subsection (3)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_11_2.kind with
    | .prohibition => CaLaw.Rules.ProbationAdministration.r_CC_732_11_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_11_2, lookup] <;> grind

end r_CC_732_11_2

namespace r_CC_732_11_3_OFFENDER

structure Findings where
  p1 : Bool -- The results are from analysis of a bodily substance provided under a probation order.
  p2 : Bool -- The recipient is the offender to whom the results relate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The results are from analysis of a bodily substance provided under a probation order." then x.p1 else
  if label = "The recipient is the offender to whom the results relate." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_OFFENDER.statement =
      "The analysis results may be disclosed to the offender they concern." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_OFFENDER.kind with
    | .permission => CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_OFFENDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_OFFENDER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_OFFENDER.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_OFFENDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_OFFENDER, lookup] <;> grind

end r_CC_732_11_3_OFFENDER

namespace r_CC_732_11_3_PROCEEDING

structure Findings where
  p1 : Bool -- The results are from analysis of a bodily substance provided under a probation order.
  p2 : Bool -- The use or disclosure occurs in the course of investigating or proceeding for a s. 733.1 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The results are from analysis of a bodily substance provided under a probation order." then x.p1 else
  if label = "The use or disclosure occurs in the course of investigating or proceeding for a s. 733.1 offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_PROCEEDING.statement =
      "The analysis results may be used or disclosed in a s. 733.1 investigation or proceeding concerning a s. 733.1 offence." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_PROCEEDING.kind with
    | .permission => CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_PROCEEDING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_PROCEEDING.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_PROCEEDING.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_PROCEEDING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_PROCEEDING, lookup] <;> grind

end r_CC_732_11_3_PROCEEDING

namespace r_CC_732_11_3_RESEARCH

structure Findings where
  p1 : Bool -- The results are from analysis of a bodily substance provided under a probation order.
  p2 : Bool -- The results are made anonymous and the purpose is statistical or other research.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The results are from analysis of a bodily substance provided under a probation order." then x.p1 else
  if label = "The results are made anonymous and the purpose is statistical or other research." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_RESEARCH.statement =
      "Anonymous analysis results may be used or disclosed for statistical or other research purposes." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_RESEARCH.kind with
    | .permission => CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_RESEARCH.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_RESEARCH.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_RESEARCH.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_RESEARCH.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_11_3_RESEARCH, lookup] <;> grind

end r_CC_732_11_3_RESEARCH

namespace r_CC_732_11_4

structure Findings where
  p1 : Bool -- The person contravenes s. 732.11(1) or (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes s. 732.11(1) or (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_11_4.statement =
      "Contravention of either subsection (1) or subsection (2) is an offence punishable on summary conviction, with the general summary penalty rule in s. 787(1) as an external dependency." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_11_4.kind with
    | .penalty => CaLaw.Rules.ProbationAdministration.r_CC_732_11_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_4.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_11_4, lookup] <;> grind

end r_CC_732_11_4

namespace r_CC_732_2_1

structure Findings where
  p1 : Bool -- A probation order has been made.
  p2 : Bool -- Use the applicable commencement branch. The interaction of overlapping delayed branches is outside this slice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A probation order has been made." then x.p1 else
  if label = "Use the applicable commencement branch. The interaction of overlapping delayed branches is outside this slice." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_1.statement =
      "A probation order comes into force at the applicable event under paragraph (a), (b) or (c)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_1.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_1, lookup] <;> grind

end r_CC_732_2_1

namespace r_CC_732_2_1_A

structure Findings where
  p1 : Bool -- A probation order is made and neither delayed commencement case applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A probation order is made and neither delayed commencement case applies." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_A.statement =
      "The ordinary commencement date is the date the probation order is made, with the separate delayed commencement rules in paragraphs (b) and (c)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_A.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_A, lookup] <;> grind

end r_CC_732_2_1_A

namespace r_CC_732_2_1_B_RELEASE

structure Findings where
  p1 : Bool -- The offender is sentenced to imprisonment under s. 731(1)(b) or was previously sentenced to imprisonment for another offence.
  p2 : Bool -- The release from prison is unconditional.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is sentenced to imprisonment under s. 731(1)(b) or was previously sentenced to imprisonment for another offence." then x.p1 else
  if label = "The release from prison is unconditional." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_RELEASE.statement =
      "The probation order comes into force as soon as the offender is released from prison, with a separate expiry rule for conditional release." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_RELEASE.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_RELEASE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_RELEASE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_RELEASE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_RELEASE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_RELEASE, lookup] <;> grind

end r_CC_732_2_1_B_RELEASE

namespace r_CC_732_2_1_B_EXPIRY

structure Findings where
  p1 : Bool -- The offender is sentenced to imprisonment under s. 731(1)(b) or was previously sentenced to imprisonment for another offence.
  p2 : Bool -- The offender is released from prison on conditional release.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is sentenced to imprisonment under s. 731(1)(b) or was previously sentenced to imprisonment for another offence." then x.p1 else
  if label = "The offender is released from prison on conditional release." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_EXPIRY.statement =
      "If released from prison on conditional release, the probation order comes into force at expiry of the imprisonment sentence." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_EXPIRY.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_EXPIRY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_EXPIRY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_EXPIRY.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_EXPIRY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_B_EXPIRY, lookup] <;> grind

end r_CC_732_2_1_B_EXPIRY

namespace r_CC_732_2_1_C

structure Findings where
  p1 : Bool -- The offender is under a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is under a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_C.statement =
      "The probation order comes into force when the conditional sentence order expires." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_C.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_1_C, lookup] <;> grind

end r_CC_732_2_1_C

namespace r_CC_732_2_2

structure Findings where
  p1 : Bool -- The issue is continued force or the order's duration under subsection (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue is continued force or the order's duration under subsection (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_2.statement =
      "Paragraphs (a) and (b) govern continuing force and the ordinary duration limit subject to the court's post-conviction powers in subsection (5)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_2.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_2, lookup] <;> grind

end r_CC_732_2_2

namespace r_CC_732_2_2_A

structure Findings where
  p1 : Bool -- An offender bound by the order is convicted of an offence, including one under s. 733.1, or is imprisoned under s. 731(1)(b) in default of paying a fine.
  p2 : Bool -- The exception is limited to the scope and duration of the sentence-caused impossibility.
  p3 : Bool -- Subsection (5) qualifies continued force.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by the order is convicted of an offence, including one under s. 733.1, or is imprisoned under s. 731(1)(b) in default of paying a fine." then x.p1 else
  if label = "The exception is limited to the scope and duration of the sentence-caused impossibility." then x.p2 else
  if label = "Subsection (5) qualifies continued force." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_A.statement =
      "Subject to subsection (5), the existing order continues in force except to the extent the sentence temporarily makes compliance impossible." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_A.kind with
    | .saving => CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_A, lookup] <;> grind

end r_CC_732_2_2_A

namespace r_CC_732_2_2_B

structure Findings where
  p1 : Bool -- The period runs from the date the order comes into force.
  p2 : Bool -- Subsection (5) qualifies the ordinary limit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The period runs from the date the order comes into force." then x.p1 else
  if label = "Subsection (5) qualifies the ordinary limit." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_B.statement =
      "Subject to subsection (5), a probation order cannot remain in force for more than three years from commencement." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_B.kind with
    | .prohibition => CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_2_B, lookup] <;> grind

end r_CC_732_2_2_B

namespace r_CC_732_2_3_APPEAR

structure Findings where
  p1 : Bool -- The offender, probation officer or prosecutor applies to the court that made the probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender, probation officer or prosecutor applies to the court that made the probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_APPEAR.statement =
      "The issuing court may at any time require the offender to appear before it on application by the offender, probation officer or prosecutor." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_APPEAR.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_APPEAR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_APPEAR.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_APPEAR.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_APPEAR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_APPEAR, lookup] <;> grind

end r_CC_732_2_3_APPEAR

namespace r_CC_732_2_3_A

structure Findings where
  p1 : Bool -- The offender, probation officer or prosecutor applies to the court that made the probation order.
  p2 : Bool -- The court hears the offender and one or both of the probation officer and the prosecutor.
  p3 : Bool -- A change in circumstances renders alteration of optional conditions desirable in the court's opinion.
  p4 : Bool -- The common-text gate requires the relevant change to occur after both prescription of those conditions and making of the order. A change on only one side of either reference point, including a simultaneous change, is reserved if the temporal predicates diverge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender, probation officer or prosecutor applies to the court that made the probation order." then x.p1 else
  if label = "The court hears the offender and one or both of the probation officer and the prosecutor." then x.p2 else
  if label = "A change in circumstances renders alteration of optional conditions desirable in the court's opinion." then x.p3 else
  if label = "The common-text gate requires the relevant change to occur after both prescription of those conditions and making of the order. A change on only one side of either reference point, including a simultaneous change, is reserved if the temporal predicates diverge." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_A.statement =
      "The court may change optional conditions it considers desirable to change because circumstances changed. The English text measures the change since the conditions were prescribed and the French text since the order was made. Cases that turn on different dates require further review." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_A.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_A, lookup] <;> grind

end r_CC_732_2_3_A

namespace r_CC_732_2_3_B

structure Findings where
  p1 : Bool -- The offender, probation officer or prosecutor applies to the court that made the probation order.
  p2 : Bool -- The court hears the offender and one or both of the probation officer and the prosecutor.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender, probation officer or prosecutor applies to the court that made the probation order." then x.p1 else
  if label = "The court hears the offender and one or both of the probation officer and the prosecutor." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_B.statement =
      "The court may relieve the offender from complying with any optional condition either absolutely or on terms or for a period it considers desirable." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_B.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_B, lookup] <;> grind

end r_CC_732_2_3_B

namespace r_CC_732_2_3_C

structure Findings where
  p1 : Bool -- The offender, probation officer or prosecutor applies to the court that made the probation order.
  p2 : Bool -- The court hears the offender and one or both of the probation officer and the prosecutor.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender, probation officer or prosecutor applies to the court that made the probation order." then x.p1 else
  if label = "The court hears the offender and one or both of the probation officer and the prosecutor." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_C.statement =
      "The court may decrease the period for which the probation order remains in force." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_C.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_C, lookup] <;> grind

end r_CC_732_2_3_C

namespace r_CC_732_2_3_ENDORSE

structure Findings where
  p1 : Bool -- The court acts under s. 732.2(3)(a), (b) or (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court acts under s. 732.2(3)(a), (b) or (c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_ENDORSE.statement =
      "After acting under paragraph (a), (b) or (c), the court must endorse the probation order accordingly." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_ENDORSE.kind with
    | .duty => CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_ENDORSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_ENDORSE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_ENDORSE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_ENDORSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_ENDORSE, lookup] <;> grind

end r_CC_732_2_3_ENDORSE

namespace r_CC_732_2_3_INFORM

structure Findings where
  p1 : Bool -- The court changes the optional conditions under s. 732.2(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court changes the optional conditions under s. 732.2(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_INFORM.statement =
      "If it changes optional conditions under subsection (3), the court must inform the offender of its action and give them a copy of the endorsed order." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_INFORM.kind with
    | .duty => CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_INFORM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_INFORM.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_INFORM.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_INFORM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_3_INFORM, lookup] <;> grind

end r_CC_732_2_3_INFORM

namespace r_CC_732_2_4

structure Findings where
  p1 : Bool -- The function is conferred on the court by s. 732.2(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The function is conferred on the court by s. 732.2(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_4.statement =
      "All of the court's subsection (3) functions may be exercised in chambers." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_4.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_4, lookup] <;> grind

end r_CC_732_2_4

namespace r_CC_732_2_5_APPEAR

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c).
  p3 : Bool -- The prosecutor applies to the court that made the probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c)." then x.p2 else
  if label = "The prosecutor applies to the court that made the probation order." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_APPEAR.statement =
      "On the prosecutor's application, the court that made the probation order may require the offender to appear after a qualifying conviction. The post-hearing powers may be exercised in addition to any punishment for the new offence." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_APPEAR.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_APPEAR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_APPEAR.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_APPEAR.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_APPEAR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_APPEAR, lookup] <;> grind

end r_CC_732_2_5_APPEAR

namespace r_CC_732_2_5_A

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- To satisfy paragraph (a) under both texts, the appeal period must have expired and the offender must have taken no appeal.
  p3 : Bool -- English route: the appeal period has expired and the offender has taken no appeal.
  p4 : Bool -- French route: the appeal period has expired or the offender has taken no appeal. If the two text-based outcomes differ, reserve the result pending shared-meaning adjudication.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "To satisfy paragraph (a) under both texts, the appeal period must have expired and the offender must have taken no appeal." then x.p2 else
  if label = "English route: the appeal period has expired and the offender has taken no appeal." then x.p3 else
  if label = "French route: the appeal period has expired or the offender has taken no appeal. If the two text-based outcomes differ, reserve the result pending shared-meaning adjudication." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_A.statement =
      "English requires both expiry of the conviction appeal period and no offender appeal to satisfy this route to subsection (5). French requires expiry or no appeal. The route is satisfied under both texts when both predicates hold. Cases with exactly one predicate are reserved, including a pending appeal after expiry of the ordinary period." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_A.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_A, lookup] <;> grind

end r_CC_732_2_5_A

namespace r_CC_732_2_5_B

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- The offender appealed that conviction and the appeal was dismissed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "The offender appealed that conviction and the appeal was dismissed." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_B.statement =
      "One route to subsection (5) is where the offender appealed the conviction and that appeal was dismissed." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_B.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_B, lookup] <;> grind

end r_CC_732_2_5_B

namespace r_CC_732_2_5_C

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- The offender gives the convicting court written notice of the election not to appeal, or of abandonment as applicable.
  p3 : Bool -- The English abandonment limb calls for notice that the appeal was abandoned and the French limb calls for notice of the choice to abandon it. The legal effect if those acts do not coincide is reserved.
  p4 : Bool -- Writing is subject to the Interpretation Act s. 35(1) definition, which extends to expressions of like import.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "The offender gives the convicting court written notice of the election not to appeal, or of abandonment as applicable." then x.p2 else
  if label = "The English abandonment limb calls for notice that the appeal was abandoned and the French limb calls for notice of the choice to abandon it. The legal effect if those acts do not coincide is reserved." then x.p3 else
  if label = "Writing is subject to the Interpretation Act s. 35(1) definition, which extends to expressions of like import." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_C.statement =
      "The offender gives the convicting court written notice electing not to appeal or addressing abandonment of the appeal. The English abandonment limb says the offender has abandoned the appeal and the French says the offender chose to abandon it. A case turning on notice of choice before an effective abandonment is reserved." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_C.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_C.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_C, lookup] <;> grind

end r_CC_732_2_5_C

namespace r_CC_732_2_5_D

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c).
  p3 : Bool -- The prosecutor applies to the court that made the probation order.
  p4 : Bool -- The court hears the prosecutor and the offender.
  p5 : Bool -- The original probation order was made under s. 731(1)(a).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c)." then x.p2 else
  if label = "The prosecutor applies to the court that made the probation order." then x.p3 else
  if label = "The court hears the prosecutor and the offender." then x.p4 else
  if label = "The original probation order was made under s. 731(1)(a)." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_D.statement =
      "For an order made under s. 731(1)(a), the court may revoke the probation order and impose any sentence that could have been imposed if passing of sentence had not been suspended, in addition to any punishment for the new offence." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_D.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_D.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_D, lookup] <;> grind

end r_CC_732_2_5_D

namespace r_CC_732_2_5_E_CHANGE

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c).
  p3 : Bool -- The prosecutor applies to the court that made the probation order.
  p4 : Bool -- The court hears the prosecutor and the offender.
  p5 : Bool -- The court considers the optional changes desirable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c)." then x.p2 else
  if label = "The prosecutor applies to the court that made the probation order." then x.p3 else
  if label = "The court hears the prosecutor and the offender." then x.p4 else
  if label = "The court considers the optional changes desirable." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_CHANGE.statement =
      "The court may make the changes to optional probation conditions it considers desirable, in addition to any punishment for the new offence." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_CHANGE.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_CHANGE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_CHANGE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_CHANGE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_CHANGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_CHANGE, lookup] <;> grind

end r_CC_732_2_5_E_CHANGE

namespace r_CC_732_2_5_E_EXTEND

structure Findings where
  p1 : Bool -- An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence.
  p2 : Bool -- One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c).
  p3 : Bool -- The prosecutor applies to the court that made the probation order.
  p4 : Bool -- The court hears the prosecutor and the offender.
  p5 : Bool -- The court considers the length of the proposed extension desirable.
  p6 : Bool -- The extension period is at most one year.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender bound by a probation order is convicted of an offence, including a possible s. 733.1 offence." then x.p1 else
  if label = "One of 732.2(5)(a), (b) or (c) is satisfied, subject to the bilingual reservations in (a) and the abandonment limb of (c)." then x.p2 else
  if label = "The prosecutor applies to the court that made the probation order." then x.p3 else
  if label = "The court hears the prosecutor and the offender." then x.p4 else
  if label = "The court considers the length of the proposed extension desirable." then x.p5 else
  if label = "The extension period is at most one year." then x.p6 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_EXTEND.statement =
      "The court may extend the period of the order by a period it considers desirable up to one year, in addition to any punishment for the new offence." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_EXTEND.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_EXTEND.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_EXTEND.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_EXTEND.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_EXTEND.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_E_EXTEND, lookup] <;> grind

end r_CC_732_2_5_E_EXTEND

namespace r_CC_732_2_5_ENDORSE

structure Findings where
  p1 : Bool -- The court acts under s. 732.2(5)(d) or (e).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court acts under s. 732.2(5)(d) or (e)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_ENDORSE.statement =
      "The court must then endorse the probation order to reflect its action under paragraph (d) or (e)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_ENDORSE.kind with
    | .duty => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_ENDORSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_ENDORSE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_ENDORSE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_ENDORSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_ENDORSE, lookup] <;> grind

end r_CC_732_2_5_ENDORSE

namespace r_CC_732_2_5_INFORM

structure Findings where
  p1 : Bool -- The court changes the optional conditions or extends the order under s. 732.2(5).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court changes the optional conditions or extends the order under s. 732.2(5)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_INFORM.statement =
      "On changing optional conditions or extending the order under subsection (5), the court must inform the offender of its action and give them a copy of the endorsed order." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_INFORM.kind with
    | .duty => CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_INFORM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_INFORM.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_INFORM.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_INFORM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_5_INFORM, lookup] <;> grind

end r_CC_732_2_5_INFORM

namespace r_CC_732_2_6

structure Findings where
  p1 : Bool -- There is a proceeding under s. 732.2(3) or (5).
  p2 : Bool -- Only the Parts XVI and XVIII rules on compelling an accused to appear before a justice are incorporated here.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a proceeding under s. 732.2(3) or (5)." then x.p1 else
  if label = "Only the Parts XVI and XVIII rules on compelling an accused to appear before a justice are incorporated here." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_732_2_6.statement =
      "Apply the Parts XVI and XVIII provisions on compelling an accused to appear before a justice, with the modifications the circumstances require, to proceedings under subsection (3) or (5)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_732_2_6.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_732_2_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_6.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_732_2_6, lookup] <;> grind

end r_CC_732_2_6

namespace r_CC_733_1_TRANSFER

structure Findings where
  p1 : Bool -- The offender is bound by a probation order.
  p2 : Bool -- The offender becomes resident in another territorial division, is convicted there of an offence, or is discharged there under s. 730 for an offence. A qualifying offence can include s. 733.1.
  p3 : Bool -- A probation officer applies.
  p4 : Bool -- Given the offender's mode of trial, the recipient court would have had jurisdiction to make the order if the offender had been tried and convicted in that division for the offence underlying the order.
  p5 : Bool -- Subsection (1.1) supplies the applicable consent requirement.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is bound by a probation order." then x.p1 else
  if label = "The offender becomes resident in another territorial division, is convicted there of an offence, or is discharged there under s. 730 for an offence. A qualifying offence can include s. 733.1." then x.p2 else
  if label = "A probation officer applies." then x.p3 else
  if label = "Given the offender's mode of trial, the recipient court would have had jurisdiction to make the order if the offender had been tried and convicted in that division for the offence underlying the order." then x.p4 else
  if label = "Subsection (1.1) supplies the applicable consent requirement." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_TRANSFER.statement =
      "On a probation officer's application, the issuing court may transfer the order to a qualifying court in the other territorial division, subject to subsection (1.1)." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_TRANSFER.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_733_1_TRANSFER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_TRANSFER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_TRANSFER.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_TRANSFER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_TRANSFER, lookup] <;> grind

end r_CC_733_1_TRANSFER

namespace r_CC_733_1_ENFORCE

structure Findings where
  p1 : Bool -- The probation order was transferred to the recipient court under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order was transferred to the recipient court under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_ENFORCE.statement =
      "After transfer, the receiving court may deal with and enforce the probation order in all respects as if it made the order." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_ENFORCE.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_733_1_ENFORCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_ENFORCE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_ENFORCE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_ENFORCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_ENFORCE, lookup] <;> grind

end r_CC_733_1_ENFORCE

namespace r_CC_733_11

structure Findings where
  p1 : Bool -- The court proposes a transfer under s. 733(1).
  p2 : Bool -- If only the interprovincial trigger applies, require the consent under paragraph (a). If only the federal-origin trigger applies, require the consent under paragraph (b). If neither applies, this subsection imposes no consent requirement. If both apply, reserve the result.
  p3 : Bool -- Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court proposes a transfer under s. 733(1)." then x.p1 else
  if label = "If only the interprovincial trigger applies, require the consent under paragraph (a). If only the federal-origin trigger applies, require the consent under paragraph (b). If neither applies, this subsection imposes no consent requirement. If both apply, reserve the result." then x.p2 else
  if label = "Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_11.statement =
      "For a transfer under subsection (1), paragraph (a) addresses transfers between provinces and paragraph (b) proceedings instituted by or on behalf of the Attorney General of Canada. If neither trigger applies, subsection (1.1) imposes no consent requirement. When both triggers apply, the effect of the English “or” and the separately framed French conditions remains reserved." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_11.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_733_11.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_11, lookup] <;> grind

end r_CC_733_11

namespace r_CC_733_11_A

structure Findings where
  p1 : Bool -- A probation transfer is proposed between territorial divisions in different provinces.
  p2 : Bool -- Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention. The Code s. 2 Attorney General definition includes a specific territorial branch.
  p3 : Bool -- If the proceedings were instituted by or for the Attorney General of Canada as well, see the joint-trigger reservation in subsection (1.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A probation transfer is proposed between territorial divisions in different provinces." then x.p1 else
  if label = "Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention. The Code s. 2 Attorney General definition includes a specific territorial branch." then x.p2 else
  if label = "If the proceedings were instituted by or for the Attorney General of Canada as well, see the joint-trigger reservation in subsection (1.1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_11_A.statement =
      "The interprovincial transfer route requires consent of the Attorney General of the province where the order was made." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_11_A.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_733_11_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_11_A, lookup] <;> grind

end r_CC_733_11_A

namespace r_CC_733_11_B

structure Findings where
  p1 : Bool -- A probation transfer is proposed.
  p2 : Bool -- Proceedings leading to the order were instituted by or on behalf of the Attorney General of Canada.
  p3 : Bool -- If the transfer is also between provinces, see the joint-trigger reservation in subsection (1.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A probation transfer is proposed." then x.p1 else
  if label = "Proceedings leading to the order were instituted by or on behalf of the Attorney General of Canada." then x.p2 else
  if label = "If the transfer is also between provinces, see the joint-trigger reservation in subsection (1.1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_11_B.statement =
      "The federal-prosecution transfer route requires consent of the Attorney General of Canada when the proceedings leading to the order were instituted by or on behalf of that Attorney General." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_11_B.kind with
    | .applicationGate => CaLaw.Rules.ProbationAdministration.r_CC_733_11_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_11_B, lookup] <;> grind

end r_CC_733_11_B

namespace r_CC_733_2

structure Findings where
  p1 : Bool -- For any reason the issuing court or the transferee under subsection (1) cannot act.
  p2 : Bool -- The replacement court has equivalent jurisdiction in the same province, applying the Interpretation Act s. 35(1) inclusive definition subject to contrary intention.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "For any reason the issuing court or the transferee under subsection (1) cannot act." then x.p1 else
  if label = "The replacement court has equivalent jurisdiction in the same province, applying the Interpretation Act s. 35(1) inclusive definition subject to contrary intention." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_2.statement =
      "A court of equivalent jurisdiction in the same province may exercise the powers of the court that made or received the probation order if that court is unable to act for any reason." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_2.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_733_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_2.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_2, lookup] <;> grind

end r_CC_733_2

namespace r_CC_733_1_1

structure Findings where
  p1 : Bool -- The offender is bound by a probation order.
  p2 : Bool -- The offender fails or refuses to comply with that order without reasonable excuse.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is bound by a probation order." then x.p1 else
  if label = "The offender fails or refuses to comply with that order without reasonable excuse." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_1.statement =
      "An offender bound by a probation order commits the hybrid breach offence if, without reasonable excuse, they fail or refuse to comply with the order." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_1.kind with
    | .penalty => CaLaw.Rules.ProbationAdministration.r_CC_733_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_1, lookup] <;> grind

end r_CC_733_1_1

namespace r_CC_733_1_1_A

structure Findings where
  p1 : Bool -- The offender is bound by a probation order.
  p2 : Bool -- The offender fails or refuses to comply with that order without reasonable excuse.
  p3 : Bool -- The matter proceeds by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is bound by a probation order." then x.p1 else
  if label = "The offender fails or refuses to comply with that order without reasonable excuse." then x.p2 else
  if label = "The matter proceeds by indictment." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_A.statement =
      "On the indictable branch, the offender is guilty of an indictable offence and liable to imprisonment for up to four years." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_A.kind with
    | .penalty => CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_A, lookup] <;> grind

end r_CC_733_1_1_A

namespace r_CC_733_1_1_B

structure Findings where
  p1 : Bool -- The offender is bound by a probation order.
  p2 : Bool -- The offender fails or refuses to comply with that order without reasonable excuse.
  p3 : Bool -- The prosecution proceeds in summary mode.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is bound by a probation order." then x.p1 else
  if label = "The offender fails or refuses to comply with that order without reasonable excuse." then x.p2 else
  if label = "The prosecution proceeds in summary mode." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_B.statement =
      "On the summary branch, the offender is guilty of an offence punishable on summary conviction. The general Part XXVII punishment rules are an external dependency." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_B.kind with
    | .penalty => CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_1_B, lookup] <;> grind

end r_CC_733_1_1_B

namespace r_CC_733_1_2_VENUE

structure Findings where
  p1 : Bool -- The accused is charged under s. 733.1(1).
  p2 : Bool -- The court has jurisdiction to try that offence in a place listed in subsection (2).
  p3 : Bool -- The s. 733.1(2) consent rule limits institution at the alternative location outside the province of alleged commission.
  p4 : Bool -- Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is charged under s. 733.1(1)." then x.p1 else
  if label = "The court has jurisdiction to try that offence in a place listed in subsection (2)." then x.p2 else
  if label = "The s. 733.1(2) consent rule limits institution at the alternative location outside the province of alleged commission." then x.p3 else
  if label = "Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_VENUE.statement =
      "A competent court may try and punish the accused at the place of alleged commission or the place where the accused is found, arrested or in custody. The restriction in the second clause governs institution of proceedings at the specified alternative place outside the province of alleged commission." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_VENUE.kind with
    | .power => CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_VENUE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_VENUE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_VENUE.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_VENUE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_VENUE, lookup] <;> grind

end r_CC_733_1_2_VENUE

namespace r_CC_733_1_2_CONSENT

structure Findings where
  p1 : Bool -- An authority proposes to institute proceedings for an alleged s. 733.1(1) offence.
  p2 : Bool -- The proposed place of institution is where the person subject to the proposed proceedings is found, arrested or in custody.
  p3 : Bool -- That place is outside the province of alleged commission.
  p4 : Bool -- Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An authority proposes to institute proceedings for an alleged s. 733.1(1) offence." then x.p1 else
  if label = "The proposed place of institution is where the person subject to the proposed proceedings is found, arrested or in custody." then x.p2 else
  if label = "That place is outside the province of alleged commission." then x.p3 else
  if label = "Province includes Yukon, the Northwest Territories and Nunavut under Interpretation Act s. 35(1), subject to contrary intention." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_CONSENT.statement =
      "Proceedings at the place where the accused is found, arrested or in custody, outside the province of alleged commission, must not be instituted there without consent of the Attorney General of the province of alleged commission." then
    match CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_CONSENT.kind with
    | .prohibition => CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_CONSENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_CONSENT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_CONSENT.Findings) :
    reference x ↔ CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_CONSENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ProbationAdministration.r_CC_733_1_2_CONSENT, lookup] <;> grind

end r_CC_733_1_2_CONSENT

end CaLaw.Semantics.ProbationAdministrationMeaning

import CaLaw.Rules.CcCustodyAdministration

/-! cc-custody-administration. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcCustodyAdministrationMeaning
open CaLaw.Rules

namespace CC_746

structure Findings where
  p1 : Bool -- The calculation is for section 745, 745.1, 745.4, 745.5, 745.52 or 745.6 under the applicable version of section 746.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The calculation is for section 745, 745.1, 745.4, 745.5, 745.52 or 745.6 under the applicable version of section 746." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746.statement =
      "In calculating imprisonment served for section 745, 745.1, 745.4, 745.5, 745.52 or 745.6, include the time actually spent in custody in the applicable paragraph (a) or (b) interval. The July 17, 2026 chapeau under S.C. 2026, c. 12, section 14 added section 745.52. The earlier chapeau did not include that purpose; section 18(21) of chapter 12 repealed the rival S.C. 2026, c. 19, section 75 change before it could operate. Each referenced sentencing and parole provision retains its own applicability." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746.kind with
    | .duty => CaLaw.Rules.CcCustodyAdministration.rule_CC_746.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746, lookup] <;> grind

end CC_746

namespace CC_746_a

structure Findings where
  p1 : Bool -- The life sentence was imposed after July 25, 1976.
  p2 : Bool -- The person was arrested and taken into custody for the offence that drew the life sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The life sentence was imposed after July 25, 1976." then x.p1 else
  if label = "The person was arrested and taken into custody for the offence that drew the life sentence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_a.statement =
      "For a sentence of life imprisonment after July 25, 1976, include time actually in custody from arrest and taking into custody for the offence that drew the life sentence to the day the sentence was imposed." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_a.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_a, lookup] <;> grind

end CC_746_a

namespace CC_746_b

structure Findings where
  p1 : Bool -- The death sentence was commuted or is deemed to have been commuted to life imprisonment.
  p2 : Bool -- The person was arrested and taken into custody for the relevant offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The death sentence was commuted or is deemed to have been commuted to life imprisonment." then x.p1 else
  if label = "The person was arrested and taken into custody for the relevant offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_b.statement =
      "For a death sentence actually or deemed commuted to life imprisonment, include actual custody from arrest and taking into custody for the relevant offence to the day of actual or deemed commutation. English names the offence for which death was imposed. French uses the offence of conviction in the chapeau and life imprisonment resulting from commutation. Reserve outcomes that depend on different offence identification in those texts." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_b.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_b, lookup] <;> grind

end CC_746_b

namespace CC_746_1_1

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The specified period of imprisonment has not expired or terminated.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The specified period of imprisonment has not expired or terminated." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_1.statement =
      "A person sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility may neither be considered for parole nor released on a grant of parole under the Corrections and Conditional Release Act or any other federal Act before the specified imprisonment period expires or terminates, unless an Act of Parliament expressly referring to section 746.1 provides otherwise. The express routes in the Corrections and Conditional Release Act have their own conditions, including the exceptional section 121 route." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_1.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_1, lookup] <;> grind

end CC_746_1_1

namespace CC_746_1_2

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The subsection 746.1(3) rule does not apply.
  p3 : Bool -- The person is still before the last three years of the specified period of parole ineligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The subsection 746.1(3) rule does not apply." then x.p2 else
  if label = "The person is still before the last three years of the specified period of parole ineligibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2.statement =
      "For the qualifying life sentence, the paragraph (a) to (c) restrictions apply before the last three years of the specified imprisonment period, subject to the separate rule in subsection (3). The expiry of these restrictions does not authorize the particular form of release." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2, lookup] <;> grind

end CC_746_1_2

namespace CC_746_1_2_a

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The subsection 746.1(3) rule does not apply.
  p3 : Bool -- The person is still before the last three years of the specified period of parole ineligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The subsection 746.1(3) rule does not apply." then x.p2 else
  if label = "The person is still before the last three years of the specified period of parole ineligibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_a.statement =
      "Under subsection (2), day parole may not be granted under the Corrections and Conditional Release Act before the last three years of the qualifying life sentence's specified period of ineligibility. Any express outside displacement must be separately established." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_a.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_a, lookup] <;> grind

end CC_746_1_2_a

namespace CC_746_1_2_b

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The subsection 746.1(3) rule does not apply.
  p3 : Bool -- The person is still before the last three years of the specified period of parole ineligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The subsection 746.1(3) rule does not apply." then x.p2 else
  if label = "The person is still before the last three years of the specified period of parole ineligibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_b.statement =
      "Under subsection (2), an unescorted absence may not be authorized under the Corrections and Conditional Release Act or the Prisons and Reformatories Act before the last three years of the qualifying life sentence's specified period of ineligibility." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_b.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_b, lookup] <;> grind

end CC_746_1_2_b

namespace CC_746_1_2_c

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The subsection 746.1(3) rule does not apply.
  p3 : Bool -- The person is still before the last three years of the specified period of parole ineligibility.
  p4 : Bool -- The proposed escorted absence is neither for medical reasons nor for attending judicial proceedings or a coroner’s inquest, and the Parole Board of Canada has not approved it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The subsection 746.1(3) rule does not apply." then x.p2 else
  if label = "The person is still before the last three years of the specified period of parole ineligibility." then x.p3 else
  if label = "The proposed escorted absence is neither for medical reasons nor for attending judicial proceedings or a coroner’s inquest, and the Parole Board of Canada has not approved it." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_c.statement =
      "Under subsection (2), before the last three years of the qualifying life sentence's specified period, neither governing absence Act may be used to authorize an escorted absence other than for medical reasons or to attend judicial proceedings or a coroner’s inquest without Parole Board of Canada approval. The excluded purposes or approval only remove this restriction." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_c.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_2_c, lookup] <;> grind

end CC_746_1_2_c

namespace CC_746_1_3

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed.
  p3 : Bool -- The person is still before the final one fifth of the specified period of parole ineligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed." then x.p2 else
  if label = "The person is still before the final one fifth of the specified period of parole ineligibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3.statement =
      "For a person convicted of first- or second-degree murder committed before age 18 and sentenced under the Criminal Code to life imprisonment with a specified ineligibility period, the (a) to (c) restrictions apply before the final fifth of that period instead of the general three-year window. French speaks of being eligible, while English describes grants or authorizations for the three branches. Reserve outcomes turning on a distinction between those stages." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3, lookup] <;> grind

end CC_746_1_3

namespace CC_746_1_3_a

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed.
  p3 : Bool -- The person is still before the final one fifth of the specified period of parole ineligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed." then x.p2 else
  if label = "The person is still before the final one fifth of the specified period of parole ineligibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_a.statement =
      "Under the special under-18 murder branch, day parole may not be granted under the Corrections and Conditional Release Act before the final fifth of the specified ineligibility period." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_a.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_a, lookup] <;> grind

end CC_746_1_3_a

namespace CC_746_1_3_b

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed.
  p3 : Bool -- The person is still before the final one fifth of the specified period of parole ineligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed." then x.p2 else
  if label = "The person is still before the final one fifth of the specified period of parole ineligibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_b.statement =
      "Under the special under-18 murder branch, an unescorted absence may not be authorized under the Corrections and Conditional Release Act or the Prisons and Reformatories Act before the final fifth of the specified ineligibility period." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_b.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_b, lookup] <;> grind

end CC_746_1_3_b

namespace CC_746_1_3_c

structure Findings where
  p1 : Bool -- The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility.
  p2 : Bool -- The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed.
  p3 : Bool -- The person is still before the final one fifth of the specified period of parole ineligibility.
  p4 : Bool -- The proposed escorted absence is neither for medical reasons nor for attending judicial proceedings or a coroner’s inquest, and the Parole Board of Canada has not approved it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced under the Criminal Code to life imprisonment with a specified period of parole ineligibility." then x.p1 else
  if label = "The person was convicted of first-degree or second-degree murder and was under 18 when the offence was committed." then x.p2 else
  if label = "The person is still before the final one fifth of the specified period of parole ineligibility." then x.p3 else
  if label = "The proposed escorted absence is neither for medical reasons nor for attending judicial proceedings or a coroner’s inquest, and the Parole Board of Canada has not approved it." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_c.statement =
      "Under the special under-18 murder branch and before the final fifth of the specified period, neither governing absence Act may be used to authorize an escorted absence other than for medical reasons or to attend judicial proceedings or a coroner’s inquest without Parole Board of Canada approval. The excluded purposes or approval only remove this restriction." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_c.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_746_1_3_c, lookup] <;> grind

end CC_746_1_3_c

namespace CC_748_1

structure Findings where
  p1 : Bool -- The person is sentenced to imprisonment under the authority of an Act of Parliament.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is sentenced to imprisonment under the authority of an Act of Parliament." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1.statement =
      "The Sovereign may extend royal mercy to a person sentenced to imprisonment under federal legislation, including a person imprisoned for failing to pay money to another person. Interpretation Act section 35 supplies the statutory Sovereign meaning." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1.kind with
    | .power => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1, lookup] <;> grind

end CC_748_1

namespace CC_748_2

structure Findings where
  p1 : Bool -- The person was convicted of an offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of an offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_2.statement =
      "The Governor in Council may grant a free pardon or a conditional pardon to a person convicted of an offence. Interpretation Act section 35 supplies the Governor in Council meaning." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_2.kind with
    | .power => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_2, lookup] <;> grind

end CC_748_2

namespace CC_748_3

structure Findings where
  p1 : Bool -- The Governor in Council granted the person a free pardon for that offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Governor in Council granted the person a free pardon for that offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_3.statement =
      "From a Governor in Council free pardon onward, the person is deemed never to have committed the offence for which it was granted. The deeming applies to this kind of pardon and its offence." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_3.kind with
    | .definition => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_3, lookup] <;> grind

end CC_748_3

namespace CC_748_4

structure Findings where
  p1 : Bool -- The person received a free or conditional pardon.
  p2 : Bool -- There is a later conviction for a different offence than the one covered by the pardon.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person received a free or conditional pardon." then x.p1 else
  if label = "There is a later conviction for a different offence than the one covered by the pardon." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_4.statement =
      "A free or conditional pardon leaves intact otherwise lawful punishment on a later conviction for a different offence." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_4.kind with
    | .saving => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_4, lookup] <;> grind

end CC_748_4

namespace CC_748_1_1

structure Findings where
  p1 : Bool -- The fine or forfeiture was imposed under an Act of Parliament.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The fine or forfeiture was imposed under an Act of Parliament." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_1.statement =
      "The Governor in Council may remit all or part of a fine or forfeiture imposed under an Act of Parliament, irrespective of the payee or means of recovery." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_1.kind with
    | .power => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_1, lookup] <;> grind

end CC_748_1_1

namespace CC_748_1_2_PROCEEDING_COSTS

structure Findings where
  p1 : Bool -- A remission order under subsection (1) is made.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A remission order under subsection (1) is made." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PROCEEDING_COSTS.statement =
      "An order under subsection (1) may remit costs incurred in the proceedings, except costs to which a private prosecutor is entitled. The statutory term private prosecutor is outside the slice." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PROCEEDING_COSTS.kind with
    | .power => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PROCEEDING_COSTS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PROCEEDING_COSTS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PROCEEDING_COSTS.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PROCEEDING_COSTS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PROCEEDING_COSTS, lookup] <;> grind

end CC_748_1_2_PROCEEDING_COSTS

namespace CC_748_1_2_PRIVATE_COSTS

structure Findings where
  p1 : Bool -- The costs are ones to which a private prosecutor is entitled.
  p2 : Bool -- A remission order under subsection (1) is made.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The costs are ones to which a private prosecutor is entitled." then x.p1 else
  if label = "A remission order under subsection (1) is made." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PRIVATE_COSTS.statement =
      "In a remission order under subsection (1), the Governor in Council may not remit costs to which a private prosecutor is entitled." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PRIVATE_COSTS.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PRIVATE_COSTS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PRIVATE_COSTS.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PRIVATE_COSTS.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PRIVATE_COSTS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_748_1_2_PRIVATE_COSTS, lookup] <;> grind

end CC_748_1_2_PRIVATE_COSTS

namespace CC_749

structure Findings where
  hasRoyalPrerogative : Bool
  hasMercy : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_749.statement =
      "The Criminal Code leaves the Sovereign's royal prerogative of mercy intact. The scope of the prerogative remains external to this slice." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_749.kind with
    | .saving => (if x.hasRoyalPrerogative then x.hasMercy else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_749.Findings) : Prop :=
  (x.hasRoyalPrerogative = true) ∧ (x.hasMercy = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_749.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_749.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_749] <;> grind

end CC_749

namespace CC_750_1

structure Findings where
  p1 : Bool -- The person holds a Crown office or other public employment at conviction.
  p2 : Bool -- The person is convicted of an indictable offence and sentenced for it to imprisonment for at least two years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person holds a Crown office or other public employment at conviction." then x.p1 else
  if label = "The person is convicted of an indictable offence and sentenced for it to imprisonment for at least two years." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_1.statement =
      "Crown office or other public employment held at conviction becomes vacant immediately if its holder is convicted of an indictable offence and sentenced for it to imprisonment for two years or longer." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_1.kind with
    | .definition => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_1, lookup] <;> grind

end CC_750_1

namespace CC_750_2

structure Findings where
  p1 : Bool -- The person is within the scope of subsection 750(1).
  p2 : Bool -- The person has not undergone the imposed or lawfully substituted punishment and has not received a free pardon from the Sovereign; subsection (6) independently applies where a competent authority sets aside the conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is within the scope of subsection 750(1)." then x.p1 else
  if label = "The person has not undergone the imposed or lawfully substituted punishment and has not received a free pardon from the Sovereign; subsection (6) independently applies where a competent authority sets aside the conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_2.statement =
      "The provision states that a person within subsection (1) is incapable of occupying Crown office or other public employment, being elected or sitting or voting as a legislator, or exercising suffrage until the person undergoes the sentence or a punishment substituted by competent authority or receives a free pardon from the Sovereign. Subsection (6) separately removes a disability if the conviction is set aside. Electoral and legislative consequences remain reserved under the Charter, electoral statutes and applicable case law." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_2.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_2, lookup] <;> grind

end CC_750_2

namespace CC_750_3

structure Findings where
  p1 : Bool -- The person was convicted of an offence listed in paragraph (a), (b) or (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of an offence listed in paragraph (a), (b) or (c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3.statement =
      "After conviction of an offence listed in paragraphs (a) to (c), the person cannot contract with the Sovereign, receive any benefit under a contract between the Sovereign and anyone else, or hold office under the Sovereign. No sentence-length threshold applies to this subsection. See subsections (4) to (6) for restoration and removal." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3.kind with
    | .prohibition => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3, lookup] <;> grind

end CC_750_3

namespace CC_750_3_a

structure Findings where
  p1 : Bool -- There is a conviction for an offence under section 121, 124 or 418.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a conviction for an offence under section 121, 124 or 418." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_a.statement =
      "Conviction of an offence under Criminal Code section 121, 124 or 418 triggers the subsection (3) capacity restriction." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_a.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_a, lookup] <;> grind

end CC_750_3_a

namespace CC_750_3_b

structure Findings where
  p1 : Bool -- There is a conviction for an offence under section 380 committed against the Sovereign.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a conviction for an offence under section 380 committed against the Sovereign." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_b.statement =
      "Conviction of a section 380 offence against the Sovereign triggers the subsection (3) capacity restriction." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_b.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_b, lookup] <;> grind

end CC_750_3_b

namespace CC_750_3_c

structure Findings where
  p1 : Bool -- There is a conviction for an offence under Financial Administration Act paragraph 80(1)(d), subsection 80(2) or section 154.01.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a conviction for an offence under Financial Administration Act paragraph 80(1)(d), subsection 80(2) or section 154.01." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_c.statement =
      "Conviction of an offence under Financial Administration Act paragraph 80(1)(d), subsection 80(2) or section 154.01 triggers the subsection (3) capacity restriction." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_c.kind with
    | .applicationGate => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_3_c, lookup] <;> grind

end CC_750_3_c

namespace CC_750_4

structure Findings where
  p1 : Bool -- The person is subject to the capacities restriction in subsection 750(3).
  p2 : Bool -- The application falls before the order of the record suspension applied for, read with the statutory transition for qualifying pending pardon applications.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is subject to the capacities restriction in subsection 750(3)." then x.p1 else
  if label = "The application falls before the order of the record suspension applied for, read with the statutory transition for qualifying pending pardon applications." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_4.statement =
      "Before a record suspension applied for under the Criminal Records Act is ordered, the person may apply to the Governor in Council to restore one or more capacities lost under subsection (3). S.C. 2012, c. 1, section 163(a) also treats a pardon application still pending on its commencement day, March 13, 2012, as within the record-suspension application reference. Reserve application in cases where no record-suspension application or qualifying pending pardon application was made." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_4.kind with
    | .permission => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_4, lookup] <;> grind

end CC_750_4

namespace CC_750_5

structure Findings where
  p1 : Bool -- An application under subsection (4) is made.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An application under subsection (4) is made." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_5.statement =
      "On application under subsection (4), the Governor in Council may restore the applicant's subsection (3) capacities in whole or in part and attach conditions considered desirable in the public interest." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_5.kind with
    | .power => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_5, lookup] <;> grind

end CC_750_5

namespace CC_750_6

structure Findings where
  p1 : Bool -- Competent authority has set aside the conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Competent authority has set aside the conviction." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_750_6.statement =
      "If competent authority sets aside the conviction, all disabilities imposed by section 750 because of it are removed. The text removes statutory disability; it does not specify automatic reinstatement to a previously vacated office." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_750_6.kind with
    | .definition => CaLaw.Rules.CcCustodyAdministration.rule_CC_750_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_750_6, lookup] <;> grind

end CC_750_6

namespace CC_751

structure Findings where
  p1 : Bool -- Judgment is given in the person's favour in proceedings by indictment for defamatory libel.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Judgment is given in the person's favour in proceedings by indictment for defamatory libel." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_751.statement =
      "A person who prevails in proceedings by indictment for defamatory libel is entitled to recover reasonable costs from the opposing party. The court fixes the amount by order." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_751.kind with
    | .permission => CaLaw.Rules.CcCustodyAdministration.rule_CC_751.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_751, lookup] <;> grind

end CC_751

namespace CC_751_1_ENTRY

structure Findings where
  p1 : Bool -- Costs fixed by court order under section 751 have not been paid forthwith.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Costs fixed by court order under section 751 have not been paid forthwith." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENTRY.statement =
      "If costs under section 751 are not paid forthwith, the successful party may enter judgment for that amount by filing the order in a civil court of the province of trial with jurisdiction to enter a judgment for that amount. The French text names filing the judgment in the competent civil court. Reserve outcomes turning on filing instrument or forum wording." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENTRY.kind with
    | .permission => CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENTRY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENTRY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENTRY.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENTRY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENTRY, lookup] <;> grind

end CC_751_1_ENTRY

namespace CC_751_1_ENFORCEMENT

structure Findings where
  p1 : Bool -- Judgment has been entered under section 751.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Judgment has been entered under section 751.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENFORCEMENT.statement =
      "A judgment entered under section 751.1 is enforceable against the opposite party in the same way as a judgment rendered against that party by that court in civil proceedings." then
    match CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENFORCEMENT.kind with
    | .definition => CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENFORCEMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENFORCEMENT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENFORCEMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENFORCEMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcCustodyAdministration.rule_CC_751_1_ENFORCEMENT, lookup] <;> grind

end CC_751_1_ENFORCEMENT

end CaLaw.Semantics.CcCustodyAdministrationMeaning

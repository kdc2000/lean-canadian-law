import CaLaw.Rules.CustodySentenceCalculation

/-! cc-custody-sentence-calculation. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CustodySentenceCalculationMeaning
open CaLaw.Rules

namespace CC_743

structure Findings where
  p1 : Bool -- The person is convicted of an indictable offence.
  p2 : Bool -- No punishment is specially provided for the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted of an indictable offence." then x.p1 else
  if label = "No punishment is specially provided for the offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743.statement =
      "Every person convicted of an indictable offence for which no punishment is specially provided is liable to imprisonment for a term not exceeding five years." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743.kind with
    | .penalty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743, lookup] <;> grind

end CC_743

namespace CC_743_1_1

structure Findings where
  p1 : Bool -- No other provision provides otherwise. The French text specifies that the contrary provision is in this Act or another federal Act.
  p2 : Bool -- The person is sentenced to imprisonment for life, to a term of at least two years, or to consecutive terms each shorter than two years whose aggregate is at least two years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "No other provision provides otherwise. The French text specifies that the contrary provision is in this Act or another federal Act." then x.p1 else
  if label = "The person is sentenced to imprisonment for life, to a term of at least two years, or to consecutive terms each shorter than two years whose aggregate is at least two years." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_1.statement =
      "Except where otherwise provided, a person sentenced to imprisonment for life, for a term of at least two years, or for consecutive terms each shorter than two years whose aggregate is at least two years must be sentenced to imprisonment in a penitentiary." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_1.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_1, lookup] <;> grind

end CC_743_1_1

namespace CC_743_1_2

structure Findings where
  p1 : Bool -- The person was sentenced to imprisonment in a penitentiary.
  p2 : Bool -- Before that sentence expires, the person is sentenced to imprisonment for a term of less than two years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was sentenced to imprisonment in a penitentiary." then x.p1 else
  if label = "Before that sentence expires, the person is sentenced to imprisonment for a term of less than two years." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_2.statement =
      "A person sentenced to imprisonment in a penitentiary must serve in a penitentiary a later term of less than two years imposed before the earlier sentence expires. If the earlier penitentiary sentence is set aside, the person serves the later term under subsection (3)." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_2.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_2, lookup] <;> grind

end CC_743_1_2

namespace CC_743_1_3

structure Findings where
  p1 : Bool -- The person is sentenced to imprisonment.
  p2 : Bool -- The person is not required to be sentenced under subsection (1) or (2).
  p3 : Bool -- No special prison is prescribed by law.
  p4 : Bool -- The provincial prison or other place is one in which the imprisonment may lawfully be executed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is sentenced to imprisonment." then x.p1 else
  if label = "The person is not required to be sentenced under subsection (1) or (2)." then x.p2 else
  if label = "No special prison is prescribed by law." then x.p3 else
  if label = "The provincial prison or other place is one in which the imprisonment may lawfully be executed." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3.statement =
      "A person sentenced to imprisonment who is not required to be sentenced under subsection (1) or (2) is sentenced, unless a special prison is prescribed by law, to a prison or other place of confinement other than a penitentiary, within the province of conviction and where the sentence may lawfully be executed." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3.kind with
    | .applicationGate => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3, lookup] <;> grind

end CC_743_1_3

namespace CC_743_1_3_1

structure Findings where
  p1 : Bool -- The offender is subject to long-term supervision under Part XXIV.
  p2 : Bool -- The offender is sentenced for another offence during the supervision period.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is subject to long-term supervision under Part XXIV." then x.p1 else
  if label = "The offender is sentenced for another offence during the supervision period." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3_1.statement =
      "Despite subsection (3), an offender subject to long-term supervision under Part XXIV who is sentenced for another offence during that supervision must be sentenced to imprisonment in a penitentiary." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3_1.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_3_1, lookup] <;> grind

end CC_743_1_3_1

namespace CC_743_1_4

structure Findings where
  p1 : Bool -- The person is lawfully imprisoned in a place other than a penitentiary when sentenced to penitentiary imprisonment.
  p2 : Bool -- No provision provides otherwise.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is lawfully imprisoned in a place other than a penitentiary when sentenced to penitentiary imprisonment." then x.p1 else
  if label = "No provision provides otherwise." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_4.statement =
      "Except where otherwise provided, a person sentenced to penitentiary imprisonment while lawfully imprisoned elsewhere must be sent immediately to the penitentiary and serve both the unexpired portion of the sentence already being served and the penitentiary sentence." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_4.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_4, lookup] <;> grind

end CC_743_1_4

namespace CC_743_1_5

structure Findings where
  p1 : Bool -- The person is imprisoned in a prison or other place of confinement outside a penitentiary.
  p2 : Bool -- The person is subject to two or more consecutive terms, each shorter than two years.
  p3 : Bool -- The aggregate unexpired portions at the time in question amount to at least two years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is imprisoned in a prison or other place of confinement outside a penitentiary." then x.p1 else
  if label = "The person is subject to two or more consecutive terms, each shorter than two years." then x.p2 else
  if label = "The aggregate unexpired portions at the time in question amount to at least two years." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5.statement =
      "A person serving two or more consecutive terms, each shorter than two years, in a non-penitentiary place must be transferred to a penitentiary when the aggregate unexpired portions at any time amount to at least two years." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5, lookup] <;> grind

end CC_743_1_5

namespace CC_743_1_5_REDUCED

structure Findings where
  p1 : Bool -- The person was transferred under subsection 743.1(5).
  p2 : Bool -- One or more terms is set aside or reduced.
  p3 : Bool -- The unexpired portions of the remaining terms on the day the person was transferred amounted to less than two years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was transferred under subsection 743.1(5)." then x.p1 else
  if label = "One or more terms is set aside or reduced." then x.p2 else
  if label = "The unexpired portions of the remaining terms on the day the person was transferred amounted to less than two years." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5_REDUCED.statement =
      "If, after a subsection (5) transfer, one or more terms is set aside or reduced and the unexpired portions of the remaining terms on the day of transfer amounted to less than two years, the person serves those remaining terms in accordance with subsection (3)." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5_REDUCED.kind with
    | .applicationGate => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5_REDUCED.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5_REDUCED.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5_REDUCED.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5_REDUCED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_5_REDUCED, lookup] <;> grind

end CC_743_1_5_REDUCED

namespace CC_743_1_6_PENITENTIARY

structure Findings where
  p1 : Bool -- This definition is limited to subsection 743.1(3).
  p2 : Bool -- No order of the Governor in Council under this subsection has fixed a day, or the relevant day precedes the day fixed by that order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "This definition is limited to subsection 743.1(3)." then x.p1 else
  if label = "No order of the Governor in Council under this subsection has fixed a day, or the relevant day precedes the day fixed by that order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_6_PENITENTIARY.statement =
      "For subsection (3), penitentiary excludes the provincial correctional facility identified in subsection 15(2) of the Corrections and Conditional Release Act as Her Majesty’s Penitentiary in Newfoundland and Labrador, until the day fixed by an order of the Governor in Council." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_6_PENITENTIARY.kind with
    | .definition => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_6_PENITENTIARY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_6_PENITENTIARY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_6_PENITENTIARY.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_6_PENITENTIARY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_1_6_PENITENTIARY, lookup] <;> grind

end CC_743_1_6_PENITENTIARY

namespace CC_743_2

structure Findings where
  p1 : Bool -- The court sentences or commits a person to penitentiary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court sentences or commits a person to penitentiary." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_2.statement =
      "A court that sentences or commits a person to penitentiary must forward its reasons and recommendation concerning the sentence or committal, relevant reports submitted to the court, and other information relevant to administering it to the Correctional Service of Canada." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_2.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_2.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_2, lookup] <;> grind

end CC_743_2

namespace CC_743_21_1

structure Findings where
  p1 : Bool -- The order identifies the victim, witness or other person.
  p2 : Bool -- The order operates during the custodial period of the sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order identifies the victim, witness or other person." then x.p1 else
  if label = "The order operates during the custodial period of the sentence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_1.statement =
      "During the custodial period of a sentence, the sentencing judge may prohibit an offender from communicating directly or indirectly with a victim, witness or other person identified in the order, except under conditions the judge considers necessary. The English text names the sentencing judge; French says the court. Cases in which that difference changes who may make the order are reserved." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_1.kind with
    | .power => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_1.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_1, lookup] <;> grind

end CC_743_21_1

namespace CC_743_21_2_A

structure Findings where
  p1 : Bool -- The person fails to comply with an order under subsection (1).
  p2 : Bool -- The person has no lawful excuse.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person fails to comply with an order under subsection (1)." then x.p1 else
  if label = "The person has no lawful excuse." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_A.statement =
      "A person who, without lawful excuse, fails to comply with a subsection (1) order is guilty of an indictable offence and liable to imprisonment for a term not exceeding two years." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_A.kind with
    | .penalty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_A, lookup] <;> grind

end CC_743_21_2_A

namespace CC_743_21_2_B

structure Findings where
  p1 : Bool -- The person fails to comply with an order under subsection (1).
  p2 : Bool -- The person has no lawful excuse.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person fails to comply with an order under subsection (1)." then x.p1 else
  if label = "The person has no lawful excuse." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_B.statement =
      "A person who, without lawful excuse, fails to comply with a subsection (1) order is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_B.kind with
    | .penalty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_21_2_B, lookup] <;> grind

end CC_743_21_2_B

namespace CC_743_3

structure Findings where
  hasSentenceOfImprisonment : Bool
  hasInstitutionOfSentence : Bool
  hasApplicableEnactmentsAndRules : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_3.statement =
      "A sentence of imprisonment must be served in accordance with the enactments and rules governing the institution to which the prisoner is sentenced." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_3.kind with
    | .duty => (if (if x.hasSentenceOfImprisonment then x.hasInstitutionOfSentence else false) then x.hasApplicableEnactmentsAndRules else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_3.Findings) : Prop :=
  (x.hasSentenceOfImprisonment = true) ∧ (x.hasInstitutionOfSentence = true) ∧ (x.hasApplicableEnactmentsAndRules = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_3.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_3] <;> grind

end CC_743_3

namespace CC_743_5_1

structure Findings where
  p1 : Bool -- The young person or adult is or has been sentenced to imprisonment for an offence while subject to a disposition under Young Offenders Act paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act sentence under paragraph 42(2)(n), (o), (q) or (r).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The young person or adult is or has been sentenced to imprisonment for an offence while subject to a disposition under Young Offenders Act paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act sentence under paragraph 42(2)(n), (o), (q) or (r)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_1.statement =
      "When a young person or adult is or has been sentenced to imprisonment for an offence while subject to a specified former Young Offenders Act disposition or Youth Criminal Justice Act youth sentence, the remaining disposition or youth sentence is dealt with for all purposes under this Act or another Act of Parliament as if imposed under this Act." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_1.kind with
    | .definition => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_1.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_1, lookup] <;> grind

end CC_743_5_1

namespace CC_743_5_2

structure Findings where
  p1 : Bool -- The person is a young person or adult under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act.
  p2 : Bool -- While that sentence is in force, the person becomes subject to a disposition under paragraphs 20(1)(k) or (k.1) of the Young Offenders Act, or a youth sentence under paragraphs 42(2)(n), (o), (q) or (r) of the Youth Criminal Justice Act.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is a young person or adult under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act." then x.p1 else
  if label = "While that sentence is in force, the person becomes subject to a disposition under paragraphs 20(1)(k) or (k.1) of the Young Offenders Act, or a youth sentence under paragraphs 42(2)(n), (o), (q) or (r) of the Youth Criminal Justice Act." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_2.statement =
      "When a young person or adult under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act becomes subject to a disposition under Young Offenders Act paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r), the disposition or youth sentence is dealt with for all purposes under this Act or another Act of Parliament as if imposed under this Act." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_2.kind with
    | .definition => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_2.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_2, lookup] <;> grind

end CC_743_5_2

namespace CC_743_5_3_A

structure Findings where
  p1 : Bool -- The rule is applied for section 139 of the Corrections and Conditional Release Act.
  p2 : Bool -- The person is or has been sentenced to imprisonment for an offence while subject to a Young Offenders Act disposition under paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r).
  p3 : Bool -- This is the paragraph (a) pairing: the remainder of that youth disposition or sentence and the subsequent imprisonment term are deemed to be one sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The rule is applied for section 139 of the Corrections and Conditional Release Act." then x.p1 else
  if label = "The person is or has been sentenced to imprisonment for an offence while subject to a Young Offenders Act disposition under paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r)." then x.p2 else
  if label = "This is the paragraph (a) pairing: the remainder of that youth disposition or sentence and the subsequent imprisonment term are deemed to be one sentence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_A.statement =
      "For section 139 of the Corrections and Conditional Release Act, the remainder of the youth disposition or sentence and the later imprisonment term under subsection (1) are deemed to be one sentence of imprisonment." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_A.kind with
    | .definition => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_A.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_A, lookup] <;> grind

end CC_743_5_3_A

namespace CC_743_5_3_B

structure Findings where
  p1 : Bool -- The rule is applied for section 139 of the Corrections and Conditional Release Act.
  p2 : Bool -- The young person or adult is under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act.
  p3 : Bool -- A Young Offenders Act disposition under paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r), is imposed while that imprisonment sentence is in force.
  p4 : Bool -- This is the paragraph (b) pairing: that imprisonment term and the subsequent youth disposition or sentence are deemed to be one sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The rule is applied for section 139 of the Corrections and Conditional Release Act." then x.p1 else
  if label = "The young person or adult is under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act." then x.p2 else
  if label = "A Young Offenders Act disposition under paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r), is imposed while that imprisonment sentence is in force." then x.p3 else
  if label = "This is the paragraph (b) pairing: that imprisonment term and the subsequent youth disposition or sentence are deemed to be one sentence." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_B.statement =
      "For section 139 of the Corrections and Conditional Release Act, the imprisonment term and later youth disposition or sentence under subsection (2) are deemed to be one sentence of imprisonment." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_B.kind with
    | .definition => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_B.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_5_3_B, lookup] <;> grind

end CC_743_5_3_B

namespace CC_743_6_1

structure Findings where
  p1 : Bool -- The offender receives the sentence on or after November 1, 1992.
  p2 : Bool -- The sentence is at least two years, including life imprisonment that is not a minimum punishment.
  p3 : Bool -- The offence is set out in Schedule I or II to the Corrections and Conditional Release Act and was prosecuted by indictment.
  p4 : Bool -- Having regard to the offence circumstances and the offender's character and circumstances, the court is satisfied that denunciation or specific or general deterrence so requires.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender receives the sentence on or after November 1, 1992." then x.p1 else
  if label = "The sentence is at least two years, including life imprisonment that is not a minimum punishment." then x.p2 else
  if label = "The offence is set out in Schedule I or II to the Corrections and Conditional Release Act and was prosecuted by indictment." then x.p3 else
  if label = "Having regard to the offence circumstances and the offender's character and circumstances, the court is satisfied that denunciation or specific or general deterrence so requires." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1.statement =
      "For a qualifying offence sentenced on or after November 1, 1992, the court may order that the portion served before full parole is the lesser of one half of the sentence and ten years, if the statutory offence, sentence and indictment conditions hold and the court is satisfied that denunciation or specific or general deterrence so requires. English refers to when the offender may be released on full parole, while French expressly refers to eligibility. The common minimum-service rule is preserved and cases turning on that wording are reserved. English refers to specific or general deterrence, while French refers to the deterrent effect of the order. Cases turning on that wording are reserved. The typed formula covers finite sentence terms; life sentences are within the statutory trigger but are not represented by a finite sentenceYears input." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1.kind with
    | .power => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1, lookup] <;> grind

end CC_743_6_1

namespace CC_743_6_1_1

structure Findings where
  p1 : Bool -- The sentence is at least two years, including life imprisonment imposed otherwise than as a minimum punishment.
  p2 : Bool -- The offence is a criminal organization offence other than an offence under sections 467.11, 467.111, 467.12 or 467.13.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sentence is at least two years, including life imprisonment imposed otherwise than as a minimum punishment." then x.p1 else
  if label = "The offence is a criminal organization offence other than an offence under sections 467.11, 467.111, 467.12 or 467.13." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_1.statement =
      "On conviction for a criminal organization offence other than an offence under sections 467.11, 467.111, 467.12 or 467.13, where the offender receives a sentence of at least two years, the court may order that the portion served before full parole is the lesser of one half of the sentence and ten years. English refers to when the offender may be released on full parole, while French expressly refers to eligibility. The common minimum-service rule is preserved and cases turning on that wording are reserved. The typed formula covers finite sentence terms; a life sentence is within the statutory trigger but is not represented by a finite sentenceYears input." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_1.kind with
    | .power => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_1, lookup] <;> grind

end CC_743_6_1_1

namespace CC_743_6_1_2

structure Findings where
  p1 : Bool -- The sentence is at least two years, including life imprisonment.
  p2 : Bool -- The offence is a terrorism offence or an offence under sections 467.11, 467.111, 467.12 or 467.13.
  p3 : Bool -- The court is not satisfied, having regard to the offence circumstances and offender's character and circumstances, that denunciation and specific and general deterrence would be adequately served by a period determined under the Corrections and Conditional Release Act.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sentence is at least two years, including life imprisonment." then x.p1 else
  if label = "The offence is a terrorism offence or an offence under sections 467.11, 467.111, 467.12 or 467.13." then x.p2 else
  if label = "The court is not satisfied, having regard to the offence circumstances and offender's character and circumstances, that denunciation and specific and general deterrence would be adequately served by a period determined under the Corrections and Conditional Release Act." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_2.statement =
      "For an offender sentenced to at least two years for a terrorism offence or an offence under sections 467.11, 467.111, 467.12 or 467.13, the court must order that the portion served before full parole is the lesser of one half of the sentence and ten years unless it is satisfied that denunciation and specific and general deterrence would be adequately served by the period under the Corrections and Conditional Release Act. English refers to when the offender may be released on full parole, while French expressly refers to eligibility. The common minimum-service rule is preserved and cases turning on that wording are reserved. English refers to specific and general deterrence, while French refers to the deterrent effect of the order. Cases turning on that wording are reserved. The typed formula covers finite sentence terms; a life sentence is within the statutory trigger but is not represented by a finite sentenceYears input." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_2.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_1_2, lookup] <;> grind

end CC_743_6_1_2

namespace CC_743_6_2

structure Findings where
  p1 : Bool -- This priority applies to the court's section 743.6 function.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "This priority applies to the court's section 743.6 function." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_2.statement =
      "The paramount principles guiding the court under section 743.6 are denunciation and specific or general deterrence; rehabilitation is subordinate to them in every case. The French text states denunciation and deterrence generally without the English specific-or-general distinction; a case turning on that difference is reserved." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_2.kind with
    | .definition => CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_743_6_2, lookup] <;> grind

end CC_743_6_2

namespace CC_744_ARREST

structure Findings where
  p1 : Bool -- A warrant of committal authorized by this or another federal Act is directed to the person.
  p2 : Bool -- Arrest is necessary to take the named or described person into custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A warrant of committal authorized by this or another federal Act is directed to the person." then x.p1 else
  if label = "Arrest is necessary to take the named or described person into custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_ARREST.statement =
      "A person to whom a warrant of committal authorized by this or another federal Act is directed must arrest the person named or described in it when arrest is necessary to take that person into custody." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_ARREST.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_ARREST.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_ARREST.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_ARREST.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_ARREST.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_ARREST, lookup] <;> grind

end CC_744_ARREST

namespace CC_744_CONVEY

structure Findings where
  p1 : Bool -- The person is the peace officer or other person to whom the warrant of committal is directed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is the peace officer or other person to whom the warrant of committal is directed." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_CONVEY.statement =
      "A person executing the warrant must convey the person named or described in it to the prison mentioned in the warrant." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_CONVEY.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_CONVEY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_CONVEY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_CONVEY.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_CONVEY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_CONVEY, lookup] <;> grind

end CC_744_CONVEY

namespace CC_744_DELIVER

structure Findings where
  p1 : Bool -- The person is the peace officer or other person to whom the warrant of committal is directed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is the peace officer or other person to whom the warrant of committal is directed." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_DELIVER.statement =
      "A person executing the warrant must deliver the prisoner together with the warrant to the keeper of the prison named in the warrant." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_DELIVER.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_DELIVER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_DELIVER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_DELIVER.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_DELIVER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_DELIVER, lookup] <;> grind

end CC_744_DELIVER

namespace CC_744_RECEIPT

structure Findings where
  p1 : Bool -- The prisoner and warrant have been delivered to the keeper.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prisoner and warrant have been delivered to the keeper." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_RECEIPT.statement =
      "When the prisoner and warrant are delivered, the keeper must give the delivering person a Form 43 receipt stating the prisoner's state and condition when delivered into custody." then
    match CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_RECEIPT.kind with
    | .duty => CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_RECEIPT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_RECEIPT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_RECEIPT.Findings) :
    reference x ↔ CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_RECEIPT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CustodySentenceCalculation.rule_CC_744_RECEIPT, lookup] <;> grind

end CC_744_RECEIPT

end CaLaw.Semantics.CustodySentenceCalculationMeaning

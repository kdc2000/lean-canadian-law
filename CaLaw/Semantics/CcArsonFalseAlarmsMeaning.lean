import CaLaw.Rules.CcArsonFalseAlarms

/-! cc-arson-false-alarms. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcArsonFalseAlarmsMeaning
open CaLaw.Rules

namespace CC_433_a

structure Findings where
  p1 : Bool -- The person intentionally or recklessly causes damage to property by fire or explosion.
  p2 : Bool -- The person knows the property is inhabited or occupied or is reckless about that fact.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person intentionally or recklessly causes damage to property by fire or explosion." then x.p1 else
  if label = "The person knows the property is inhabited or occupied or is reckless about that fact." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_a.statement =
      "Intentionally or recklessly causing damage by fire or explosion to property is an offence where the actor knows it is inhabited or occupied or is reckless about whether it is inhabited or occupied. Ownership is immaterial to this branch." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_a.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_a, lookup] <;> grind

end CC_433_a

namespace CC_433_b

structure Findings where
  p1 : Bool -- The person intentionally or recklessly causes damage to property by fire or explosion.
  p2 : Bool -- The fire or explosion causes bodily harm to another person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person intentionally or recklessly causes damage to property by fire or explosion." then x.p1 else
  if label = "The fire or explosion causes bodily harm to another person." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_b.statement =
      "Intentionally or recklessly causing damage by fire or explosion to property is an offence where that event causes bodily harm to another person. Ownership is immaterial to this branch." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_b.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433_b, lookup] <;> grind

end CC_433_b

namespace CC_433

structure Findings where
  p1 : Bool -- The person is convicted of the section 433 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted of the section 433 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433.statement =
      "The section 433 offence under either paragraph is indictable and punishable by life imprisonment as the maximum." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_433, lookup] <;> grind

end CC_433

namespace CC_434_OFFENCE

structure Findings where
  p1 : Bool -- The person intentionally or recklessly causes damage to property by fire or explosion.
  p2 : Bool -- The person does not wholly own the property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person intentionally or recklessly causes damage to property by fire or explosion." then x.p1 else
  if label = "The person does not wholly own the property." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_OFFENCE.statement =
      "Intentionally or recklessly causing damage by fire or explosion to property the person does not wholly own constitutes an offence." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_OFFENCE.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_OFFENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_OFFENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_OFFENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_OFFENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_OFFENCE, lookup] <;> grind

end CC_434_OFFENCE

namespace CC_434_PENALTY

structure Findings where
  p1 : Bool -- The person is convicted of the section 434 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted of the section 434 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_PENALTY.statement =
      "The section 434 offence is indictable and punishable by imprisonment up to fourteen years." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_PENALTY.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_PENALTY, lookup] <;> grind

end CC_434_PENALTY

namespace CC_434_dot_1_OFFENCE

structure Findings where
  p1 : Bool -- The person intentionally or recklessly causes damage to property by fire or explosion.
  p2 : Bool -- The person owns the property, in whole or in part.
  p3 : Bool -- The event seriously threatens another person’s health, safety or property in the shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person intentionally or recklessly causes damage to property by fire or explosion." then x.p1 else
  if label = "The person owns the property, in whole or in part." then x.p2 else
  if label = "The event seriously threatens another person’s health, safety or property in the shared case." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_OFFENCE.statement =
      "Intentionally or recklessly causing damage by fire or explosion to property the person owns in whole or in part constitutes an offence where the event seriously threatens another person’s health, safety or property. English uses the serious-threat wording for all three interests. French describes a grave threat to health or safety and a serious risk to property. A case turning on that wording difference is reserved." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_OFFENCE.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_OFFENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_OFFENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_OFFENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_OFFENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_OFFENCE, lookup] <;> grind

end CC_434_dot_1_OFFENCE

namespace CC_434_dot_1_PENALTY

structure Findings where
  p1 : Bool -- The person is convicted of the section 434.1 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted of the section 434.1 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_PENALTY.statement =
      "The section 434.1 offence is indictable and punishable by imprisonment up to fourteen years." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_PENALTY.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_434_dot_1_PENALTY, lookup] <;> grind

end CC_434_dot_1_PENALTY

namespace CC_435_1

structure Findings where
  p1 : Bool -- The person causes damage to property by fire or explosion.
  p2 : Bool -- The person intends to defraud another person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person causes damage to property by fire or explosion." then x.p1 else
  if label = "The person intends to defraud another person." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1.statement =
      "Causing damage by fire or explosion to property with intent to defraud another person constitutes an offence regardless of the actor’s whole or partial ownership of the property." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1, lookup] <;> grind

end CC_435_1

namespace CC_435_1_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the subsection 435(1) offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the subsection 435(1) offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_a.statement =
      "On indictment, the subsection 435(1) offence is punishable by imprisonment up to ten years." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_a.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_a, lookup] <;> grind

end CC_435_1_a

namespace CC_435_1_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 435(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 435(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_b.statement =
      "The offence under subsection 435(1) may be prosecuted on summary conviction. The general summary penalty provision applies where appropriate." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_b.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_1_b, lookup] <;> grind

end CC_435_1_b

namespace CC_435_2

structure Findings where
  p1 : Bool -- The person is charged under subsection 435(1).
  p2 : Bool -- The person was the holder or a named beneficiary of a fire insurance policy relating to the property identified in the charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is charged under subsection 435(1)." then x.p1 else
  if label = "The person was the holder or a named beneficiary of a fire insurance policy relating to the property identified in the charge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_2.statement =
      "When deciding a subsection (1) charge, the court may infer intent to defraud from the person’s status as holder or named beneficiary of a fire insurance policy relating to the property at issue." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_2.kind with
    | .permission => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_435_2, lookup] <;> grind

end CC_435_2

namespace CC_436_1

structure Findings where
  p1 : Bool -- The person owns the property in whole or in part or controls it in the shared case.
  p2 : Bool -- The person markedly departs from the care a reasonably prudent person would use to prevent or control the spread of fires or prevent explosions.
  p3 : Bool -- As a result of that departure, the person is a cause of a fire or explosion in that property in the shared case.
  p4 : Bool -- The event causes bodily harm to another person or property damage.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person owns the property in whole or in part or controls it in the shared case." then x.p1 else
  if label = "The person markedly departs from the care a reasonably prudent person would use to prevent or control the spread of fires or prevent explosions." then x.p2 else
  if label = "As a result of that departure, the person is a cause of a fire or explosion in that property in the shared case." then x.p3 else
  if label = "The event causes bodily harm to another person or property damage." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1.statement =
      "A whole or partial owner or controller of property commits the offence if a marked departure from the specified reasonably prudent standard causes or contributes to a fire or explosion in that property and the event causes bodily harm to another person or property damage. English names a controller and ‘is a cause’. French uses ‘responsable’ and ‘contribue à provoquer’. A case turning on the status or causal wording remains reserved." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1, lookup] <;> grind

end CC_436_1

namespace CC_436_1_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the subsection 436(1) offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the subsection 436(1) offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_a.statement =
      "On indictment, the subsection 436(1) offence is punishable by imprisonment up to five years." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_a.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_a, lookup] <;> grind

end CC_436_1_a

namespace CC_436_1_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 436(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 436(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_b.statement =
      "The offence under subsection 436(1) may be prosecuted on summary conviction. The general summary penalty provision applies where appropriate." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_b.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_1_b, lookup] <;> grind

end CC_436_1_b

namespace CC_436_2

structure Findings where
  p1 : Bool -- The person is charged under subsection 436(1).
  p2 : Bool -- The person did not comply with a law governing prevention or control of fires or explosions in the property in the shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is charged under subsection 436(1)." then x.p1 else
  if label = "The person did not comply with a law governing prevention or control of fires or explosions in the property in the shared case." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_2.statement =
      "On a subsection (1) charge, the court may infer the statutory marked departure from a failure to comply with a law respecting prevention or control of fires or explosions in that property. French expressly also names limiting consequences. A case turning on a mitigation-only law is reserved." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_2.kind with
    | .permission => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_2, lookup] <;> grind

end CC_436_2

namespace CC_436_dot_1

structure Findings where
  p1 : Bool -- The person possesses an incendiary material, incendiary device or explosive substance within section 436.1.
  p2 : Bool -- The person's purpose is to commit an offence under sections 433 to 436 within the shared scope.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person possesses an incendiary material, incendiary device or explosive substance within section 436.1." then x.p1 else
  if label = "The person's purpose is to commit an offence under sections 433 to 436 within the shared scope." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1.statement =
      "Possessing an incendiary material, incendiary device or explosive substance constitutes an offence when the purpose is to commit an offence under sections 433 to 436. Explosive substance is defined in section 2. English refers to an offence and French to an ‘acte criminel’. The shared case covers a qualifying target that can proceed by indictment. A case turning on classification or prosecution mode is reserved, including the separate relevance of paragraph 34(1)(a) of the Interpretation Act." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1, lookup] <;> grind

end CC_436_dot_1

namespace CC_436_dot_1_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the section 436.1 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the section 436.1 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_a.statement =
      "On indictment, the section 436.1 offence is punishable by imprisonment up to five years." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_a.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_a, lookup] <;> grind

end CC_436_dot_1_a

namespace CC_436_dot_1_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under section 436.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under section 436.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_b.statement =
      "The offence under section 436.1 may be prosecuted on summary conviction. The general summary penalty provision applies where appropriate." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_b.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_436_dot_1_b, lookup] <;> grind

end CC_436_dot_1_b

namespace CC_437

structure Findings where
  p1 : Bool -- The person wilfully makes or circulates, or causes to be made or circulated, a fire alarm.
  p2 : Bool -- The person acts without reasonable cause.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person wilfully makes or circulates, or causes to be made or circulated, a fire alarm." then x.p1 else
  if label = "The person acts without reasonable cause." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437.statement =
      "Wilfully making or circulating a fire alarm, or causing one to be made or circulated, constitutes an offence when done without reasonable cause. The provision covers an alarm made or circulated in any manner." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437.kind with
    | .prohibition => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437, lookup] <;> grind

end CC_437

namespace CC_437_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the section 437 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the section 437 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_a.statement =
      "On indictment, the section 437 offence is punishable by imprisonment up to two years." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_a.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_a, lookup] <;> grind

end CC_437_a

namespace CC_437_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under section 437.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under section 437." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_b.statement =
      "The offence under section 437 may be prosecuted on summary conviction. The general summary penalty provision applies where appropriate." then
    match CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_b.kind with
    | .penalty => CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcArsonFalseAlarms.rule_CC_437_b, lookup] <;> grind

end CC_437_b

end CaLaw.Semantics.CcArsonFalseAlarmsMeaning

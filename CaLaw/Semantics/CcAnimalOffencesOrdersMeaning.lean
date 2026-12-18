import CaLaw.Rules.CcAnimalOffencesOrders

/-! cc-animal-offences-orders. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAnimalOffencesOrdersMeaning
open CaLaw.Rules

namespace CC_445_1_a

structure Findings where
  p1 : Bool -- The animal or bird is kept for a lawful purpose in the shared case.
  p2 : Bool -- The person acts wilfully and without lawful excuse.
  p3 : Bool -- The person causes a death or injury listed in paragraph 445(1)(a).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The animal or bird is kept for a lawful purpose in the shared case." then x.p1 else
  if label = "The person acts wilfully and without lawful excuse." then x.p2 else
  if label = "The person causes a death or injury listed in paragraph 445(1)(a)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_a.statement =
      "Wilfully causing a form of death or injury listed in paragraph 445(1)(a) to a dog, bird or other animal kept for a lawful purpose is an offence when there is no lawful excuse." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_a.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_a, lookup] <;> grind

end CC_445_1_a

namespace CC_445_1_b

structure Findings where
  p1 : Bool -- The animal or bird is kept for a lawful purpose in the shared case.
  p2 : Bool -- The person acts wilfully and without lawful excuse.
  p3 : Bool -- The person places the hazard in the situation described in paragraph 445(1)(b), such that it can be readily consumed by the qualifying animal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The animal or bird is kept for a lawful purpose in the shared case." then x.p1 else
  if label = "The person acts wilfully and without lawful excuse." then x.p2 else
  if label = "The person places the hazard in the situation described in paragraph 445(1)(b), such that it can be readily consumed by the qualifying animal." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_b.statement =
      "Wilfully exposing a dog, bird or other animal kept for a lawful purpose to a readily accessible poisonous hazard described in paragraph 445(1)(b) is an offence when there is no lawful excuse. The statutory predicate concerns ready consumption without requiring actual harm." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_b.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_1_b, lookup] <;> grind

end CC_445_1_b

namespace CC_445_2_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence under subsection 445(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence under subsection 445(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_a.statement =
      "On indictment, the offence under subsection 445(1) is punishable by imprisonment up to five years." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_a.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_a, lookup] <;> grind

end CC_445_2_a

namespace CC_445_2_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 445(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 445(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_b.statement =
      "On summary conviction of the offence under subsection 445(1), the maximum fine is $10,000 and the maximum imprisonment is two years less a day. Either or both may be imposed." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_b.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_2_b, lookup] <;> grind

end CC_445_2_b

namespace CC_445_dot_01_1_LAW_ENFORCEMENT

structure Findings where
  p1 : Bool -- The person acts wilfully and without lawful excuse.
  p2 : Bool -- The person causes a death or injury listed in subsection 445.01(1).
  p3 : Bool -- The qualifying law enforcement animal is aiding a law enforcement officer in carrying out that officer’s duties.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully and without lawful excuse." then x.p1 else
  if label = "The person causes a death or injury listed in subsection 445.01(1)." then x.p2 else
  if label = "The qualifying law enforcement animal is aiding a law enforcement officer in carrying out that officer’s duties." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_LAW_ENFORCEMENT.statement =
      "Wilfully causing a listed form of death or injury without lawful excuse is an offence where the affected law enforcement animal is aiding a law enforcement officer in performing that officer’s duties." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_LAW_ENFORCEMENT.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_LAW_ENFORCEMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_LAW_ENFORCEMENT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_LAW_ENFORCEMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_LAW_ENFORCEMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_LAW_ENFORCEMENT, lookup] <;> grind

end CC_445_dot_01_1_LAW_ENFORCEMENT

namespace CC_445_dot_01_1_MILITARY

structure Findings where
  p1 : Bool -- The person acts wilfully and without lawful excuse.
  p2 : Bool -- The person causes a death or injury listed in subsection 445.01(1).
  p3 : Bool -- The qualifying military animal is aiding a Canadian Forces member in carrying out that member’s duties.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully and without lawful excuse." then x.p1 else
  if label = "The person causes a death or injury listed in subsection 445.01(1)." then x.p2 else
  if label = "The qualifying military animal is aiding a Canadian Forces member in carrying out that member’s duties." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_MILITARY.statement =
      "Wilfully causing a listed form of death or injury without lawful excuse is an offence where the affected military animal is aiding a Canadian Forces member in performing official duties." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_MILITARY.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_MILITARY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_MILITARY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_MILITARY.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_MILITARY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_MILITARY, lookup] <;> grind

end CC_445_dot_01_1_MILITARY

namespace CC_445_dot_01_1_SERVICE

structure Findings where
  p1 : Bool -- The person acts wilfully and without lawful excuse.
  p2 : Bool -- The affected animal is a service animal within subsection (4).
  p3 : Bool -- The person causes a death or injury listed in subsection 445.01(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully and without lawful excuse." then x.p1 else
  if label = "The affected animal is a service animal within subsection (4)." then x.p2 else
  if label = "The person causes a death or injury listed in subsection 445.01(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_SERVICE.statement =
      "Wilfully causing a listed form of death or injury to a service animal as defined in subsection (4), without lawful excuse, constitutes the service-animal branch of the offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_SERVICE.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_SERVICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_SERVICE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_SERVICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_SERVICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_1_SERVICE, lookup] <;> grind

end CC_445_dot_01_1_SERVICE

namespace CC_445_dot_01_2_a_MAXIMUM

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence under subsection 445.01(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence under subsection 445.01(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MAXIMUM.statement =
      "On indictment the offence under subsection 445.01(1) is punishable by imprisonment up to five years. The statutory minimum for a specified killing of a law enforcement animal is recorded separately." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MAXIMUM.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MAXIMUM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MAXIMUM.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MAXIMUM.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MAXIMUM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MAXIMUM, lookup] <;> grind

end CC_445_dot_01_2_a_MAXIMUM

namespace CC_445_dot_01_2_a_MINIMUM

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence under subsection 445.01(1).
  p2 : Bool -- A law enforcement animal was killed in the commission of the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence under subsection 445.01(1)." then x.p1 else
  if label = "A law enforcement animal was killed in the commission of the offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MINIMUM.statement =
      "The enacted minimum on indictment is six months of imprisonment when a law enforcement animal is killed in the commission of the subsection 445.01(1) offence. Case-specific constitutional application and the separate section 718.4 sentencing rule are reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MINIMUM.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MINIMUM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MINIMUM.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MINIMUM.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MINIMUM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_a_MINIMUM, lookup] <;> grind

end CC_445_dot_01_2_a_MINIMUM

namespace CC_445_dot_01_2_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 445.01(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 445.01(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_b.statement =
      "On summary conviction of the offence under subsection 445.01(1), the maximum fine is $10,000 and the maximum imprisonment is two years less a day. Either or both may be imposed." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_b.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_2_b, lookup] <;> grind

end CC_445_dot_01_2_b

namespace CC_445_dot_01_3

structure Findings where
  p1 : Bool -- The person is sentenced for the subsection (1) offence committed against a law enforcement animal.
  p2 : Bool -- The person also receives punishment for another offence from the same event or series, insofar as the shared same-facts criterion is satisfied.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is sentenced for the subsection (1) offence committed against a law enforcement animal." then x.p1 else
  if label = "The person also receives punishment for another offence from the same event or series, insofar as the shared same-facts criterion is satisfied." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_3.statement =
      "Require the sentence for the subsection (1) offence against a law enforcement animal to be served consecutively to any other punishment for an offence arising from the same event or series of events. English names ‘the same event or series of events’, French ‘les mêmes faits’. Outcome-sensitive series cases are reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_3.kind with
    | .duty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_3, lookup] <;> grind

end CC_445_dot_01_3

namespace CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL

structure Findings where
  p1 : Bool -- The definition is applied within section 445.01.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied within section 445.01." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.statement =
      "For section 445.01, a law enforcement animal is a dog or horse trained to aid a law enforcement officer in carrying out the officer’s duties." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL, lookup] <;> grind

end CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL

namespace CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER

structure Findings where
  p1 : Bool -- The definition is applied within section 445.01.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied within section 445.01." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.statement =
      "For section 445.01, a law enforcement officer is a police officer or police constable, or a person covered by paragraph (b), (c.1), (d), (d.1), (e) or (g) of the section 2 peace officer definition." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER, lookup] <;> grind

end CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER

namespace CC_445_dot_01_4_MILITARY_ANIMAL

structure Findings where
  p1 : Bool -- The definition is applied within section 445.01.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied within section 445.01." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_MILITARY_ANIMAL.statement =
      "For section 445.01, a military animal is an animal trained to aid a Canadian Forces member in performing the member’s duties." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_MILITARY_ANIMAL.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_MILITARY_ANIMAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_MILITARY_ANIMAL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_MILITARY_ANIMAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_MILITARY_ANIMAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_MILITARY_ANIMAL, lookup] <;> grind

end CC_445_dot_01_4_MILITARY_ANIMAL

namespace CC_445_dot_01_4_SERVICE_ANIMAL

structure Findings where
  p1 : Bool -- The definition is applied within section 445.01.
  p2 : Bool -- The person with a disability requires the animal for assistance and there is a written certificate of qualifying training in the shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied within section 445.01." then x.p1 else
  if label = "The person with a disability requires the animal for assistance and there is a written certificate of qualifying training in the shared case." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_SERVICE_ANIMAL.statement =
      "For section 445.01, a service animal is required by a person with a disability for assistance and is certified as having been trained by a professional service-animal institution to assist a person with a disability. English expressly says ‘in writing’ and French refers to a certificate. A case turning on the express written wording is reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_SERVICE_ANIMAL.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_SERVICE_ANIMAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_SERVICE_ANIMAL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_SERVICE_ANIMAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_SERVICE_ANIMAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_01_4_SERVICE_ANIMAL, lookup] <;> grind

end CC_445_dot_01_4_SERVICE_ANIMAL

namespace CC_445_dot_1_1_a

structure Findings where
  p1 : Bool -- The person wilfully causes unnecessary pain, suffering or injury to an animal or bird, or owns the animal or bird and wilfully permits that unnecessary pain, suffering or injury.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person wilfully causes unnecessary pain, suffering or injury to an animal or bird, or owns the animal or bird and wilfully permits that unnecessary pain, suffering or injury." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_a.statement =
      "Wilfully causing unnecessary pain, suffering or injury to an animal or bird, or wilfully permitting such an outcome as its owner, constitutes an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_a.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_a, lookup] <;> grind

end CC_445_dot_1_1_a

namespace CC_445_dot_1_1_b_i

structure Findings where
  p1 : Bool -- The person takes one of the roles specified in paragraph (1)(b) with respect to fighting or baiting involving animals or birds.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person takes one of the roles specified in paragraph (1)(b) with respect to fighting or baiting involving animals or birds." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_i.statement =
      "Encouraging, aiding, promoting, arranging, assisting at, receiving money for or taking part in the fighting or baiting of animals or birds constitutes an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_i.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_i.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_i, lookup] <;> grind

end CC_445_dot_1_1_b_i

namespace CC_445_dot_1_1_b_ii

structure Findings where
  p1 : Bool -- The person takes one of the roles specified in paragraph (1)(b) with respect to the training, transporting or breeding of animals or birds for the purpose specified in subparagraph (i).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person takes one of the roles specified in paragraph (1)(b) with respect to the training, transporting or breeding of animals or birds for the purpose specified in subparagraph (i)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_ii.statement =
      "Taking any role specified in paragraph (1)(b) with respect to training, transporting or breeding animals or birds for the fighting or baiting named in subparagraph (i) constitutes an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_ii.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_ii.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_b_ii, lookup] <;> grind

end CC_445_dot_1_1_b_ii

namespace CC_445_dot_1_1_c_DIRECT

structure Findings where
  p1 : Bool -- The animal or bird is domestic or wild by nature and held in captivity.
  p2 : Bool -- The person wilfully administers a substance described in paragraph (1)(c) and has no reasonable excuse.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The animal or bird is domestic or wild by nature and held in captivity." then x.p1 else
  if label = "The person wilfully administers a substance described in paragraph (1)(c) and has no reasonable excuse." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_DIRECT.statement =
      "Wilfully administering a substance of the kind prohibited in paragraph (1)(c), without reasonable excuse, to a domestic animal or bird or a captive wild animal or bird constitutes an offence. The separate owner-permission route is addressed in this paragraph." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_DIRECT.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_DIRECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_DIRECT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_DIRECT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_DIRECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_DIRECT, lookup] <;> grind

end CC_445_dot_1_1_c_DIRECT

namespace CC_445_dot_1_1_c_PERMISSION

structure Findings where
  p1 : Bool -- The owner owns the domestic animal or bird or the animal or bird wild by nature and held in captivity.
  p2 : Bool -- The owner wilfully permits the administration described in paragraph (1)(c) and lacks a reasonable excuse in the common case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The owner owns the domestic animal or bird or the animal or bird wild by nature and held in captivity." then x.p1 else
  if label = "The owner wilfully permits the administration described in paragraph (1)(c) and lacks a reasonable excuse in the common case." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_PERMISSION.statement =
      "An owner who wilfully permits the administration of a substance described in paragraph (1)(c) to their domestic animal or bird or captive wild animal or bird commits the stated owner-permission offence in the shared case. Cases turning on how the reasonable-excuse words extend to owner permission remain reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_PERMISSION.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_PERMISSION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_PERMISSION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_PERMISSION.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_PERMISSION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_c_PERMISSION, lookup] <;> grind

end CC_445_dot_1_1_c_PERMISSION

namespace CC_445_dot_1_1_d

structure Findings where
  p1 : Bool -- An event satisfies paragraph (1)(d)’s captive-bird release and immediate shooting-purpose criteria.
  p2 : Bool -- The person takes a role listed in paragraph (1)(d) in respect of that event.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An event satisfies paragraph (1)(d)’s captive-bird release and immediate shooting-purpose criteria." then x.p1 else
  if label = "The person takes a role listed in paragraph (1)(d) in respect of that event." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_d.statement =
      "Taking a listed role in the specifically prohibited captive-bird event constitutes an offence. The actor’s role is promoting, arranging, conducting, assisting in, receiving money for or taking part, and the event must satisfy the release and immediate shooting-purpose criteria in paragraph (1)(d)." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_d.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_d, lookup] <;> grind

end CC_445_dot_1_1_d

namespace CC_445_dot_1_1_e

structure Findings where
  p1 : Bool -- The person owns, occupies or is in charge of the premises.
  p2 : Bool -- The person permits all or part of those premises to be used for a paragraph (1)(d) purpose.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person owns, occupies or is in charge of the premises." then x.p1 else
  if label = "The person permits all or part of those premises to be used for a paragraph (1)(d) purpose." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_e.statement =
      "An owner, occupier or person in charge who permits any part of the premises to be used for a purpose described in paragraph (1)(d) commits an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_e.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_e.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_1_e, lookup] <;> grind

end CC_445_dot_1_1_e

namespace CC_445_dot_1_2_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence under subsection 445.1(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence under subsection 445.1(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_a.statement =
      "On indictment, the offence under subsection 445.1(1) is punishable by imprisonment up to five years." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_a.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_a, lookup] <;> grind

end CC_445_dot_1_2_a

namespace CC_445_dot_1_2_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 445.1(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 445.1(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_b.statement =
      "On summary conviction of the offence under subsection 445.1(1), the maximum fine is $10,000 and the maximum imprisonment is two years less a day. Either or both may be imposed." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_b.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_2_b, lookup] <;> grind

end CC_445_dot_1_2_b

namespace CC_445_dot_1_3

structure Findings where
  p1 : Bool -- The proceedings concern paragraph 445.1(1)(a).
  p2 : Bool -- Evidence shows that the person failed to exercise reasonable care or supervision of the animal or bird and thereby caused pain, suffering or injury.
  p3 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings concern paragraph 445.1(1)(a)." then x.p1 else
  if label = "Evidence shows that the person failed to exercise reasonable care or supervision of the animal or bird and thereby caused pain, suffering or injury." then x.p2 else
  if label = "There is no evidence to the contrary." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_3.statement =
      "In paragraph (1)(a) proceedings, evidence that failure to provide reasonable care or supervision caused pain, suffering or injury proves wilful causation or wilful permission as applicable, in the absence of contrary evidence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_3.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_3, lookup] <;> grind

end CC_445_dot_1_3

namespace CC_445_dot_1_4

structure Findings where
  p1 : Bool -- The proceedings concern paragraph 445.1(1)(b).
  p2 : Bool -- Evidence shows the accused was present at the actual fighting or baiting involving animals or birds.
  p3 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings concern paragraph 445.1(1)(b)." then x.p1 else
  if label = "Evidence shows the accused was present at the actual fighting or baiting involving animals or birds." then x.p2 else
  if label = "There is no evidence to the contrary." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_4.statement =
      "In paragraph (1)(b) proceedings, evidence of the accused’s presence at the fighting or baiting proves encouragement, aid or assistance at that fighting or baiting, in the absence of contrary evidence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_4.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_1_4, lookup] <;> grind

end CC_445_dot_1_4

namespace CC_445_dot_2_1

structure Findings where
  p1 : Bool -- The definition is applied within section 445.2.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied within section 445.2." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_1.statement =
      "For section 445.2, cetacean includes any member of the cetacean order. Whales, dolphins and porpoises are examples." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_1.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_1, lookup] <;> grind

end CC_445_dot_2_1

namespace CC_445_dot_2_2

structure Findings where
  p1 : Bool -- The court considers a charge under one of the three paragraphs of subsection 445.2(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court considers a charge under one of the three paragraphs of subsection 445.2(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2.statement =
      "The three offence routes in paragraphs (a) through (c) are subject to the distinct non-application provisions in subsections (2.1) through (3.1). Separate Fisheries Act exceptions have their own predicates." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2, lookup] <;> grind

end CC_445_dot_2_2

namespace CC_445_dot_2_2_a

structure Findings where
  p1 : Bool -- The subject is a cetacean kept in captivity.
  p2 : Bool -- The person owns, has custody of or controls the cetacean in the shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The subject is a cetacean kept in captivity." then x.p1 else
  if label = "The person owns, has custody of or controls the cetacean in the shared case." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_a.statement =
      "Owning or having custody or control of a cetacean kept in captivity is an offence under this paragraph, subject to the applicable statutory exceptions. French uses ‘a la garde ou assure la surveillance’. A case that turns on custody, control or oversight wording is reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_a.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_a, lookup] <;> grind

end CC_445_dot_2_2_a

namespace CC_445_dot_2_2_b

structure Findings where
  p1 : Bool -- The person breeds or impregnates a cetacean.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person breeds or impregnates a cetacean." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_b.statement =
      "Breeding or impregnating a cetacean constitutes an offence under this paragraph, subject to the applicable statutory exceptions." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_b.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_b, lookup] <;> grind

end CC_445_dot_2_2_b

namespace CC_445_dot_2_2_c

structure Findings where
  p1 : Bool -- The person possesses or seeks to obtain reproductive material of a cetacean.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person possesses or seeks to obtain reproductive material of a cetacean." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_c.statement =
      "Possessing or seeking to obtain reproductive material of a cetacean constitutes an offence under this paragraph, subject to the applicable statutory exceptions." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_c.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_c, lookup] <;> grind

end CC_445_dot_2_2_c

namespace CC_445_dot_2_2_dot_1

structure Findings where
  p1 : Bool -- The cetacean was gestating on June 21, 2019, the day subsection 445.2(2.1) came into force.
  p2 : Bool -- The act concerns the same cetacean during that same gestation period.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The cetacean was gestating on June 21, 2019, the day subsection 445.2(2.1) came into force." then x.p1 else
  if label = "The act concerns the same cetacean during that same gestation period." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_1.statement =
      "Paragraphs (2)(b) and (c) do not apply in respect of a cetacean that was gestating at the June 21, 2019 commencement, for the gestation that includes that day." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_1.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_1, lookup] <;> grind

end CC_445_dot_2_2_dot_1

namespace CC_445_dot_2_2_dot_2

structure Findings where
  p1 : Bool -- The offspring was born immediately after a gestation including June 21, 2019, the day subsection (2.2) came into force.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offspring was born immediately after a gestation including June 21, 2019, the day subsection (2.2) came into force." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_2.statement =
      "Paragraph (2)(a) does not apply to offspring born immediately after a gestation that included the June 21, 2019 commencement. The exception concerns offspring from that specific gestation." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_2.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_2_dot_2, lookup] <;> grind

end CC_445_dot_2_2_dot_2

namespace CC_445_dot_2_3

structure Findings where
  p1 : Bool -- The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a).
  p2 : Bool -- The circumstances satisfy at least one of paragraphs 445.2(3)(a) through (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a)." then x.p1 else
  if label = "The circumstances satisfy at least one of paragraphs 445.2(3)(a) through (c)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3.statement =
      "The offence in paragraph (2)(a) of owning or having custody or control of a cetacean kept in captivity does not apply where any of paragraphs (3)(a), (b) or (c) applies." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3, lookup] <;> grind

end CC_445_dot_2_3

namespace CC_445_dot_2_3_a

structure Findings where
  p1 : Bool -- The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a).
  p2 : Bool -- The person owns, has custody of or controls the cetacean, which was kept in captivity at the section’s commencement and continuously thereafter.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a)." then x.p1 else
  if label = "The person owns, has custody of or controls the cetacean, which was kept in captivity at the section’s commencement and continuously thereafter." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_a.statement =
      "For paragraph (2)(a), the continuing-captivity exception covers an owner or person with custody or control of a cetacean that was captive at commencement on June 21, 2019 and has remained continuously captive thereafter." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_a.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_a, lookup] <;> grind

end CC_445_dot_2_3_a

namespace CC_445_dot_2_3_b

structure Findings where
  p1 : Bool -- The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a).
  p2 : Bool -- In the shared case the person has custody or control of the captive cetacean to assist, care for or rehabilitate it following injury or distress.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a)." then x.p1 else
  if label = "In the shared case the person has custody or control of the captive cetacean to assist, care for or rehabilitate it following injury or distress." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_b.statement =
      "For paragraph (2)(a), a person having custody or control of a captive cetacean may qualify on the statutory assistance, care or rehabilitation purpose following injury or another state of distress. Cases turning on whether the final injury-or-distress wording also attaches to the independent assistance or care purposes are reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_b.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_b, lookup] <;> grind

end CC_445_dot_2_3_b

namespace CC_445_dot_2_3_c

structure Findings where
  p1 : Bool -- The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a).
  p2 : Bool -- A licence authorizes the person to keep the cetacean in captivity in the best interests of its welfare.
  p3 : Bool -- The licence was issued by the provincial Lieutenant Governor in Council or the person or authority in the province it specified.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue concerns the ownership, custody or control offence in paragraph 445.2(2)(a)." then x.p1 else
  if label = "A licence authorizes the person to keep the cetacean in captivity in the best interests of its welfare." then x.p2 else
  if label = "The licence was issued by the provincial Lieutenant Governor in Council or the person or authority in the province it specified." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_c.statement =
      "For paragraph (2)(a), authorization under the specified provincial licence to keep a cetacean captive in the best interests of its welfare qualifies for the exception." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_c.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_c, lookup] <;> grind

end CC_445_dot_2_3_c

namespace CC_445_dot_2_3_dot_1

structure Findings where
  p1 : Bool -- The person is conducting scientific research under a licence issued by the provincial Lieutenant Governor in Council or a person or authority it specified in the province.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is conducting scientific research under a licence issued by the provincial Lieutenant Governor in Council or a person or authority it specified in the province." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_dot_1.statement =
      "Subsection (2) does not apply to a person conducting scientific research pursuant to the specified provincial licence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_dot_1.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_dot_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_3_dot_1, lookup] <;> grind

end CC_445_dot_2_3_dot_1

namespace CC_445_dot_2_4

structure Findings where
  p1 : Bool -- The person promotes, arranges, conducts, assists in, receives money for or takes part in a qualifying event.
  p2 : Bool -- Captive cetaceans are used in the event for an entertainment performance in the shared domestic case.
  p3 : Bool -- The performance lacks a licence issued by the Lieutenant Governor in Council of a province or by an authority in the province it specified in the shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person promotes, arranges, conducts, assists in, receives money for or takes part in a qualifying event." then x.p1 else
  if label = "Captive cetaceans are used in the event for an entertainment performance in the shared domestic case." then x.p2 else
  if label = "The performance lacks a licence issued by the Lieutenant Governor in Council of a province or by an authority in the province it specified in the shared case." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_4.statement =
      "Taking a role named in subsection (4) in an event in the shared domestic captive-cetacean entertainment case is an offence unless the performance is authorized by the specified provincial licence. English expressly describes captive cetaceans and performance in Canada, and identifies a specified authority as alternate issuer. French locates the conduct in Canada, refers to cetaceans presented in a show, and includes a specified person or authority. Outcome-sensitive cases remain reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_4.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_4, lookup] <;> grind

end CC_445_dot_2_4

namespace CC_445_dot_2_5

structure Findings where
  p1 : Bool -- The person is convicted under subsection 445.2(2) or 445.2(4).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted under subsection 445.2(2) or 445.2(4)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_5.statement =
      "An offence under subsection (2) or (4) is punishable on summary conviction by a fine up to $200,000." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_5.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_445_dot_2_5, lookup] <;> grind

end CC_445_dot_2_5

namespace CC_446_1_a

structure Findings where
  p1 : Bool -- The animals or birds are being driven or conveyed.
  p2 : Bool -- The person causes damage or injury to them by wilful neglect.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The animals or birds are being driven or conveyed." then x.p1 else
  if label = "The person causes damage or injury to them by wilful neglect." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_a.statement =
      "Causing damage or injury to animals or birds by wilful neglect while they are being driven or conveyed constitutes an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_a.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_a, lookup] <;> grind

end CC_446_1_a

namespace CC_446_1_b_ABANDONMENT

structure Findings where
  p1 : Bool -- The person owns or has custody or control of the domestic or captive wild animal or bird.
  p2 : Bool -- The person abandons it in distress.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person owns or has custody or control of the domestic or captive wild animal or bird." then x.p1 else
  if label = "The person abandons it in distress." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_ABANDONMENT.statement =
      "Abandoning the animal or bird in distress constitutes an offence when the person is its owner or has its custody or control, and it is domestic or is wild by nature and held in captivity." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_ABANDONMENT.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_ABANDONMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_ABANDONMENT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_ABANDONMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_ABANDONMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_ABANDONMENT, lookup] <;> grind

end CC_446_1_b_ABANDONMENT

namespace CC_446_1_b_CARE

structure Findings where
  p1 : Bool -- The person owns or has custody or control of the domestic or captive wild animal or bird.
  p2 : Bool -- In the shared case the person wilfully neglects or wilfully fails to provide suitable and adequate food, water, shelter and care.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person owns or has custody or control of the domestic or captive wild animal or bird." then x.p1 else
  if label = "In the shared case the person wilfully neglects or wilfully fails to provide suitable and adequate food, water, shelter and care." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_CARE.statement =
      "The owner or person having custody or control of the domestic or captive wild animal or bird commits the care offence by wilfully neglecting or failing to provide suitable and adequate food, water, shelter and care in the shared case. English says ‘wilfully neglects or fails’ and French ‘volontairement néglige ou omet’. Cases involving a disputed mental element on the failure alternative are reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_CARE.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_CARE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_CARE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_CARE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_CARE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_1_b_CARE, lookup] <;> grind

end CC_446_1_b_CARE

namespace CC_446_2_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence under subsection 446(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence under subsection 446(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_a.statement =
      "On indictment, the subsection 446(1) offence is punishable by imprisonment up to two years." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_a.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_a, lookup] <;> grind

end CC_446_2_a

namespace CC_446_2_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 446(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 446(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_b.statement =
      "The subsection 446(1) offence may be prosecuted on summary conviction. Paragraph (2)(b) supplies the classification, with any general punishment governed by the separate section 787 rule as applicable." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_b.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_2_b, lookup] <;> grind

end CC_446_2_b

namespace CC_446_3

structure Findings where
  p1 : Bool -- Proceedings concern paragraph 446(1)(a).
  p2 : Bool -- Evidence shows that the person failed to exercise reasonable care or supervision of the animal or bird and thereby caused damage or injury.
  p3 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings concern paragraph 446(1)(a)." then x.p1 else
  if label = "Evidence shows that the person failed to exercise reasonable care or supervision of the animal or bird and thereby caused damage or injury." then x.p2 else
  if label = "There is no evidence to the contrary." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_3.statement =
      "In proceedings under paragraph (1)(a), evidence that failure of reasonable care or supervision caused damage or injury to the animal or bird proves the damage or injury was caused by wilful neglect, in the absence of contrary evidence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_3.kind with
    | .definition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_446_3, lookup] <;> grind

end CC_446_3

namespace CC_447_1_ACTING

structure Findings where
  p1 : Bool -- The person owns or occupies the premises.
  p2 : Bool -- The person builds, makes, maintains or keeps an animal fighting arena there.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person owns or occupies the premises." then x.p1 else
  if label = "The person builds, makes, maintains or keeps an animal fighting arena there." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ACTING.statement =
      "Building, making, maintaining or keeping an arena for animal fighting on premises owned or occupied by the person constitutes an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ACTING.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ACTING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ACTING.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ACTING.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ACTING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ACTING, lookup] <;> grind

end CC_447_1_ACTING

namespace CC_447_1_ALLOWING

structure Findings where
  p1 : Bool -- The person owns or occupies the premises.
  p2 : Bool -- The person allows the arena for animal fighting to be built, made, maintained or kept there.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person owns or occupies the premises." then x.p1 else
  if label = "The person allows the arena for animal fighting to be built, made, maintained or kept there." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ALLOWING.statement =
      "Allowing the creation, maintenance or keeping of an arena for animal fighting on premises owned or occupied by the person independently constitutes an offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ALLOWING.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ALLOWING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ALLOWING.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ALLOWING.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ALLOWING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_1_ALLOWING, lookup] <;> grind

end CC_447_1_ALLOWING

namespace CC_447_2_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence under subsection 447(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence under subsection 447(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_a.statement =
      "On indictment, the offence under subsection 447(1) is punishable by imprisonment up to five years." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_a.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_a, lookup] <;> grind

end CC_447_2_a

namespace CC_447_2_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence under subsection 447(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence under subsection 447(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_b.statement =
      "On summary conviction of the offence under subsection 447(1), the maximum fine is $10,000 and the maximum imprisonment is two years less a day. Either or both may be imposed." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_b.kind with
    | .penalty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_2_b, lookup] <;> grind

end CC_447_2_b

namespace CC_447_dot_1_1_a_ORDER

structure Findings where
  p1 : Bool -- Sentencing concerns a conviction punishable under subsection 445(2), 445.1(2), 446(2) or 447(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sentencing concerns a conviction punishable under subsection 445(2), 445.1(2), 446(2) or 447(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_ORDER.statement =
      "In addition to any sentence under one of the four listed punishment subsections, the court may prohibit the accused from owning, having custody or control of, or residing at the same premises as, an animal or bird, for a period the court considers appropriate. The second or subsequent offence minimum applies if an order is made. The French residence words name an animal, while English expressly names an animal or bird. A residence case turning on the wording is reserved." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_ORDER.kind with
    | .power => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_ORDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_ORDER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_ORDER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_ORDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_ORDER, lookup] <;> grind

end CC_447_dot_1_1_a_ORDER

namespace CC_447_dot_1_1_a_MINIMUM

structure Findings where
  p1 : Bool -- Sentencing concerns a conviction punishable under subsection 445(2), 445.1(2), 446(2) or 447(2).
  p2 : Bool -- The court makes a paragraph 447.1(1)(a) order for a second or subsequent qualifying offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sentencing concerns a conviction punishable under subsection 445(2), 445.1(2), 446(2) or 447(2)." then x.p1 else
  if label = "The court makes a paragraph 447.1(1)(a) order for a second or subsequent qualifying offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_MINIMUM.statement =
      "If the court makes the prohibition order for a second or subsequent qualifying offence, set its period at no less than five years." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_MINIMUM.kind with
    | .duty => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_MINIMUM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_MINIMUM.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_MINIMUM.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_MINIMUM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_a_MINIMUM, lookup] <;> grind

end CC_447_dot_1_1_a_MINIMUM

namespace CC_447_dot_1_1_b

structure Findings where
  p1 : Bool -- Sentencing concerns a conviction punishable under subsection 445(2), 445.1(2), 446(2) or 447(2).
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- The payee is a person or organization that took care of the animal or bird because of the offence.
  p4 : Bool -- The care costs are reasonable and readily ascertainable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sentencing concerns a conviction punishable under subsection 445(2), 445.1(2), 446(2) or 447(2)." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "The payee is a person or organization that took care of the animal or bird because of the offence." then x.p3 else
  if label = "The care costs are reasonable and readily ascertainable." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_b.statement =
      "On the Attorney General’s application or on the court’s own motion, the court may order the accused to pay the readily ascertainable reasonable costs incurred by the person or organization in caring for the animal or bird because of the offence." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_b.kind with
    | .power => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_1_b, lookup] <;> grind

end CC_447_dot_1_1_b

namespace CC_447_dot_1_2

structure Findings where
  p1 : Bool -- The order was made under paragraph 447.1(1)(a).
  p2 : Bool -- The person contravenes that order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order was made under paragraph 447.1(1)(a)." then x.p1 else
  if label = "The person contravenes that order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_2.statement =
      "Contravening a prohibition order made under paragraph (1)(a) is an offence punishable on summary conviction." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_2.kind with
    | .prohibition => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_2, lookup] <;> grind

end CC_447_dot_1_2

namespace CC_447_dot_1_3

structure Findings where
  p1 : Bool -- The order was made under paragraph 447.1(1)(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order was made under paragraph 447.1(1)(b)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_3.statement =
      "Apply sections 740 to 741.2 with the modifications required by the circumstances to a restitution order under paragraph (1)(b)." then
    match CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_3.kind with
    | .applicationGate => CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAnimalOffencesOrders.rule_CC_447_dot_1_3, lookup] <;> grind

end CC_447_dot_1_3

end CaLaw.Semantics.CcAnimalOffencesOrdersMeaning

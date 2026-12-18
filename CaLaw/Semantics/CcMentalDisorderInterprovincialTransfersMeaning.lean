import CaLaw.Rules.CcMentalDisorderInterprovincialTransfers

/-! cc-mental-disorder-interprovincial-transfers. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning
open CaLaw.Rules

namespace CC_672_dot_86_1

structure Findings where
  p1 : Bool -- The accused is detained in custody or directed to attend at a hospital pursuant to a disposition made by a court or Review Board under paragraph 672.54(c), or made by a court under section 672.58.
  p2 : Bool -- The Review Board of the province where the accused is detained or directed to attend recommends transfer for reintegration into society, recovery, treatment or custody.
  p3 : Bool -- Each province gives consent through its Attorney General or through an officer authorized by that same Attorney General.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is detained in custody or directed to attend at a hospital pursuant to a disposition made by a court or Review Board under paragraph 672.54(c), or made by a court under section 672.58." then x.p1 else
  if label = "The Review Board of the province where the accused is detained or directed to attend recommends transfer for reintegration into society, recovery, treatment or custody." then x.p2 else
  if label = "Each province gives consent through its Attorney General or through an officer authorized by that same Attorney General." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_1.statement =
      "The accused may be transferred to another place in Canada on the required recommendation and with consent from both provincial sides. The French text expresses officer designation as ‘le fonctionnaire que désigne l’un ou l’autre’. Cases turning on that formulation, including a claimed single-officer consent on both sides, are reserved." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_1.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_1, lookup] <;> grind

end CC_672_dot_86_1

namespace CC_672_dot_86_2

structure Findings where
  p1 : Bool -- An accused who is detained in custody is to be transferred under the statutory transfer procedure.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An accused who is detained in custody is to be transferred under the statutory transfer procedure." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2.statement =
      "The authorized officer shall sign a warrant specifying the place in Canada to which the accused is to be transferred. The French text expressly makes the signed destination warrant necessary to carry out the custody transfer." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2, lookup] <;> grind

end CC_672_dot_86_2

namespace CC_672_dot_86_2_dot_1

structure Findings where
  p1 : Bool -- The accused is not detained in custody.
  p2 : Bool -- The Review Board of the province from which the accused is to be transferred recommends transfer for reintegration into society, recovery or treatment.
  p3 : Bool -- Each province gives consent through its Attorney General or through an officer authorized by that same Attorney General.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is not detained in custody." then x.p1 else
  if label = "The Review Board of the province from which the accused is to be transferred recommends transfer for reintegration into society, recovery or treatment." then x.p2 else
  if label = "Each province gives consent through its Attorney General or through an officer authorized by that same Attorney General." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2_dot_1.statement =
      "An accused who is outside custody may be transferred to another place in Canada on the required recommendation and with consent from both provincial sides. The French text expressly adds custody as a purpose and uses ‘en liberté’ for the accused’s status. Cases turning on custody as the sole purpose or on the status wording are reserved. The French text expresses officer designation as ‘le fonctionnaire que désigne l’un ou l’autre’. Cases turning on that formulation, including a claimed single-officer consent on both sides, are reserved." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2_dot_1.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_2_dot_1, lookup] <;> grind

end CC_672_dot_86_2_dot_1

namespace CC_672_dot_86_3

structure Findings where
  p1 : Bool -- The accused is being transferred in accordance with subsection 672.86(2.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is being transferred in accordance with subsection 672.86(2.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3.statement =
      "Make an order directing either custody and transfer under the subsection (2) warrant route or attendance at a specified place in Canada with any conditions considered appropriate by either Board." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3, lookup] <;> grind

end CC_672_dot_86_3

namespace CC_672_dot_86_3_a

structure Findings where
  p1 : Bool -- The accused is being transferred in accordance with subsection 672.86(2.1).
  p2 : Bool -- The Board selects the custody-and-warrant route.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is being transferred in accordance with subsection 672.86(2.1)." then x.p1 else
  if label = "The Board selects the custody-and-warrant route." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_a.statement =
      "In the custody branch, order that the accused be taken into custody and transferred under a subsection 672.86(2) warrant." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_a, lookup] <;> grind

end CC_672_dot_86_3_a

namespace CC_672_dot_86_3_b

structure Findings where
  p1 : Bool -- The accused is being transferred in accordance with subsection 672.86(2.1).
  p2 : Bool -- The Board selects the attendance route.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is being transferred in accordance with subsection 672.86(2.1)." then x.p1 else
  if label = "The Board selects the attendance route." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_b.statement =
      "In the attendance branch, order the accused to attend at a specified place in Canada subject to any conditions the receiving or sending Review Board considers appropriate." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_86_3_b, lookup] <;> grind

end CC_672_dot_86_3_b

namespace CC_672_dot_87_a

structure Findings where
  p1 : Bool -- There is a warrant described in subsection 672.86(2).
  p2 : Bool -- The actor is responsible for custody of the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a warrant described in subsection 672.86(2)." then x.p1 else
  if label = "The actor is responsible for custody of the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_a.statement =
      "The warrant authorizes that custodian to have the accused taken into custody and conveyed to the person in charge of the place specified in the warrant." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_a.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_a, lookup] <;> grind

end CC_672_dot_87_a

namespace CC_672_dot_87_b

structure Findings where
  p1 : Bool -- There is a warrant described in subsection 672.86(2).
  p2 : Bool -- An operative disposition under paragraph 672.54(c) governs the accused’s detention.
  p3 : Bool -- The actor is the person specified in the warrant.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a warrant described in subsection 672.86(2)." then x.p1 else
  if label = "An operative disposition under paragraph 672.54(c) governs the accused’s detention." then x.p2 else
  if label = "The actor is the person specified in the warrant." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_b.statement =
      "The warrant authorizes the specified person to detain the accused in accordance with the applicable paragraph 672.54(c) disposition." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_87_b, lookup] <;> grind

end CC_672_dot_87_b

namespace CC_672_dot_88_1_JURISDICTION

structure Findings where
  p1 : Bool -- The accused was transferred under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was transferred under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_JURISDICTION.statement =
      "The receiving Board has exclusive jurisdiction over the accused. For the specified powers and duties under sections 672.5 and 672.81 to 672.84, treat the receiving Board as having made the disposition." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_JURISDICTION.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_JURISDICTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_JURISDICTION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_JURISDICTION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_JURISDICTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_JURISDICTION, lookup] <;> grind

end CC_672_dot_88_1_JURISDICTION

namespace CC_672_dot_88_1_POWERS

structure Findings where
  p1 : Bool -- The accused was transferred under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was transferred under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_POWERS.statement =
      "The receiving Board may exercise the powers specified in sections 672.5 and 672.81 to 672.84 as if it had made the disposition." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_POWERS.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_POWERS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_POWERS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_POWERS.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_POWERS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_POWERS, lookup] <;> grind

end CC_672_dot_88_1_POWERS

namespace CC_672_dot_88_1_DUTIES

structure Findings where
  p1 : Bool -- The accused was transferred under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was transferred under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_DUTIES.statement =
      "The receiving Board shall perform the applicable duties specified in sections 672.5 and 672.81 to 672.84 as if it had made the disposition. The French text uses ‘peut exercer toutes les attributions’. Any dispute that turns on the modal wording is reserved." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_DUTIES.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_DUTIES.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_DUTIES.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_DUTIES.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_DUTIES.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_1_DUTIES, lookup] <;> grind

end CC_672_dot_88_1_DUTIES

namespace CC_672_dot_88_2

structure Findings where
  p1 : Bool -- The accused was transferred under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was transferred under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_2.statement =
      "The receiving Attorney General may make an agreement subject to the Criminal Code with the sending Attorney General that enables the sending Board to exercise the specified powers and perform the duties under sections 672.5 and 672.81 to 672.84. The agreement governs the circumstances and terms of that authority." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_88_2, lookup] <;> grind

end CC_672_dot_88_2

namespace CC_672_dot_89_1_JURISDICTION

structure Findings where
  p1 : Bool -- The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_JURISDICTION.statement =
      "The sending Board retains exclusive jurisdiction over the accused." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_JURISDICTION.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_JURISDICTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_JURISDICTION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_JURISDICTION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_JURISDICTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_JURISDICTION, lookup] <;> grind

end CC_672_dot_89_1_JURISDICTION

namespace CC_672_dot_89_1_POWERS

structure Findings where
  p1 : Bool -- The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_POWERS.statement =
      "The sending Board may continue to exercise the powers specified in sections 672.5 and 672.81 to 672.84." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_POWERS.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_POWERS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_POWERS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_POWERS.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_POWERS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_POWERS, lookup] <;> grind

end CC_672_dot_89_1_POWERS

namespace CC_672_dot_89_1_DUTIES

structure Findings where
  p1 : Bool -- The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_DUTIES.statement =
      "The sending Board shall continue to perform the applicable duties specified in sections 672.5 and 672.81 to 672.84. The French text uses ‘peut continuer à exercer les attributions’. Any dispute that turns on the modal wording is reserved." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_DUTIES.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_DUTIES.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_DUTIES.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_DUTIES.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_DUTIES.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_1_DUTIES, lookup] <;> grind

end CC_672_dot_89_1_DUTIES

namespace CC_672_dot_89_2

structure Findings where
  p1 : Bool -- The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused, while detained in custody under a Review Board disposition, was transferred to another province otherwise than under section 672.86." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_2.statement =
      "After that transfer, the Attorneys General may make an agreement subject to the Criminal Code that enables the receiving Board to exercise the specified powers and perform the duties under sections 672.5 and 672.81 to 672.84. The agreement governs the circumstances and terms of that authority." then
    match CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderInterprovincialTransfers.rule_CC_672_dot_89_2, lookup] <;> grind

end CC_672_dot_89_2

end CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning

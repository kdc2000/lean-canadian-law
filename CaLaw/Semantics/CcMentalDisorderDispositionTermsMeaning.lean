import CaLaw.Rules.CcMentalDisorderDispositionTerms

/-! cc-mental-disorder-disposition-terms. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning
open CaLaw.Rules

namespace CC_672_dot_54

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54.statement =
      "Make one of the listed dispositions that is necessary and appropriate in the circumstances. Consider public safety as the paramount consideration and also consider the accused’s mental condition, reintegration into society and other needs. For the cross-reference to subsection 672.64(3), that subsection requires a paragraph (c) hospital disposition after a high-risk finding." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54, lookup] <;> grind

end CC_672_dot_54

namespace CC_672_dot_54_a

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84.
  p2 : Bool -- An NCR verdict has been rendered in respect of the accused.
  p3 : Bool -- The court or Review Board is of the opinion that the accused is not a significant threat to public safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84." then x.p1 else
  if label = "An NCR verdict has been rendered in respect of the accused." then x.p2 else
  if label = "The court or Review Board is of the opinion that the accused is not a significant threat to public safety." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_a.statement =
      "By order, absolutely discharge the accused who has received an NCR verdict where the court or Board is of the opinion that the accused is not a significant threat to public safety within section 672.5401." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_a, lookup] <;> grind

end CC_672_dot_54_a

namespace CC_672_dot_54_b

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84.
  p2 : Bool -- A conditional discharge is the necessary and appropriate disposition in the circumstances under section 672.54.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84." then x.p1 else
  if label = "A conditional discharge is the necessary and appropriate disposition in the circumstances under section 672.54." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_b.statement =
      "By order, discharge the accused subject to the conditions the court or Review Board considers appropriate, as a disposition governed by section 672.54’s selection duty." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_b, lookup] <;> grind

end CC_672_dot_54_b

namespace CC_672_dot_54_c

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84.
  p2 : Bool -- Custody in hospital is the necessary and appropriate disposition in the circumstances under section 672.54.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under subsection 672.45(2), section 672.47, subsection 672.64(3), section 672.83 or section 672.84." then x.p1 else
  if label = "Custody in hospital is the necessary and appropriate disposition in the circumstances under section 672.54." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_c.statement =
      "By order, detain the accused in custody in a hospital subject to the conditions the court or Review Board considers appropriate, as a disposition governed by section 672.54’s selection duty. Subsection 672.64(3) prescribes this route and limits the terms in its high-risk circumstances." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_c.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_54_c, lookup] <;> grind

end CC_672_dot_54_c

namespace CC_672_dot_5401

structure Findings where
  p1 : Bool -- The definition is used for section 672.54.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 672.54." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_5401.statement =
      "For section 672.54, a significant threat to public safety is a risk of serious physical or psychological harm to members of the public arising from conduct criminal in nature, whether or not violent. Members of the public include offence victims and witnesses and persons under eighteen." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_5401.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_5401.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_5401.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_5401.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_5401.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_5401, lookup] <;> grind

end CC_672_dot_5401

namespace CC_672_dot_541_a

structure Findings where
  p1 : Bool -- An NCR verdict has been rendered in respect of the accused.
  p2 : Bool -- A victim filed the statement in accordance with subsection 672.5(14).
  p3 : Bool -- The hearing is held under section 672.45, 672.47, 672.64, 672.81 or 672.82, or subsection 672.84(5).
  p4 : Bool -- Consider the statement only to the extent relevant to the section 672.54 criteria.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An NCR verdict has been rendered in respect of the accused." then x.p1 else
  if label = "A victim filed the statement in accordance with subsection 672.5(14)." then x.p2 else
  if label = "The hearing is held under section 672.45, 672.47, 672.64, 672.81 or 672.82, or subsection 672.84(5)." then x.p3 else
  if label = "Consider the statement only to the extent relevant to the section 672.54 criteria." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_a.statement =
      "When determining the appropriate disposition or conditions under section 672.54, take into consideration every victim statement filed under subsection 672.5(14) to the extent relevant to the section 672.54 criteria." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_a, lookup] <;> grind

end CC_672_dot_541_a

namespace CC_672_dot_541_b

structure Findings where
  p1 : Bool -- An NCR verdict has been rendered in respect of the accused.
  p2 : Bool -- A victim filed the statement in accordance with subsection 672.5(14).
  p3 : Bool -- The hearing is under section 672.64 for the designation or subsection 672.84(3) for revocation.
  p4 : Bool -- Consider the statement only to the extent relevant to the applicable designation or revocation criteria.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An NCR verdict has been rendered in respect of the accused." then x.p1 else
  if label = "A victim filed the statement in accordance with subsection 672.5(14)." then x.p2 else
  if label = "The hearing is under section 672.64 for the designation or subsection 672.84(3) for revocation." then x.p3 else
  if label = "Consider the statement only to the extent relevant to the applicable designation or revocation criteria." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_b.statement =
      "In deciding whether to find the accused high-risk or revoke that finding, take into consideration each victim statement filed under subsection 672.5(14) to the extent relevant to the corresponding criteria in subsection 672.64(1) or 672.84(3)." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_b, lookup] <;> grind

end CC_672_dot_541_b

namespace CC_672_dot_541_c

structure Findings where
  p1 : Bool -- An NCR verdict has been rendered in respect of the accused.
  p2 : Bool -- A victim filed the statement in accordance with subsection 672.5(14).
  p3 : Bool -- The hearing is under section 672.81 or 672.82 and concerns a high-risk accused.
  p4 : Bool -- Consider the statement only to the extent relevant to the subsection 672.84(1) criteria.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An NCR verdict has been rendered in respect of the accused." then x.p1 else
  if label = "A victim filed the statement in accordance with subsection 672.5(14)." then x.p2 else
  if label = "The hearing is under section 672.81 or 672.82 and concerns a high-risk accused." then x.p3 else
  if label = "Consider the statement only to the extent relevant to the subsection 672.84(1) criteria." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_c.statement =
      "When determining whether to refer the finding that the accused is high-risk to the court for review, take into consideration each victim statement filed under subsection 672.5(14) to the extent relevant to subsection 672.84(1)’s criteria." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_c.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_541_c, lookup] <;> grind

end CC_672_dot_541_c

namespace CC_672_dot_542

structure Findings where
  p1 : Bool -- The court or Review Board holds a hearing referred to in section 672.5.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board holds a hearing referred to in section 672.5." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542.statement =
      "Consider whether it is desirable for anyone’s safety and security to include a condition described in paragraphs (a) or (b) in the disposition. Give particular consideration to victims or witnesses of the offence and justice system participants, whose meaning comes from section 2. French expressly refers to including all or part of the listed obligations. English presents the alternatives with ‘or’. A case turning on the permissible combination is reserved." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542, lookup] <;> grind

end CC_672_dot_542

namespace CC_672_dot_542_a_CONTACT

structure Findings where
  p1 : Bool -- The court or Review Board holds a hearing referred to in section 672.5.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board holds a hearing referred to in section 672.5." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_CONTACT.statement =
      "Consider whether a desirable protective condition would require the accused to refrain from communicating directly or indirectly with a victim, witness or other person identified in the disposition." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_CONTACT.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_CONTACT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_CONTACT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_CONTACT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_CONTACT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_CONTACT, lookup] <;> grind

end CC_672_dot_542_a_CONTACT

namespace CC_672_dot_542_a_PLACE

structure Findings where
  p1 : Bool -- The court or Review Board holds a hearing referred to in section 672.5.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board holds a hearing referred to in section 672.5." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_PLACE.statement =
      "Consider whether a desirable protective condition would require the accused to stay away from a place specified in the disposition." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_PLACE.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_PLACE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_PLACE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_PLACE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_PLACE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_a_PLACE, lookup] <;> grind

end CC_672_dot_542_a_PLACE

namespace CC_672_dot_542_b

structure Findings where
  p1 : Bool -- The court or Review Board holds a hearing referred to in section 672.5.
  p2 : Bool -- For this category, the court or Review Board considers the other condition necessary to ensure the relevant persons’ safety and security.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board holds a hearing referred to in section 672.5." then x.p1 else
  if label = "For this category, the court or Review Board considers the other condition necessary to ensure the relevant persons’ safety and security." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_b.statement =
      "Consider whether it is desirable to require the accused to comply with any other condition specified in the disposition that the court or Board considers necessary to ensure the safety and security of the persons described in section 672.542." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_542_b, lookup] <;> grind

end CC_672_dot_542_b

namespace CC_672_dot_55_1_DIRECTION

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under section 672.54.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under section 672.54." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_DIRECTION.statement =
      "A section 672.54 disposition must not direct that psychiatric or other treatment be carried out or that the accused submit to it. The exception permits a condition regarding treatment within the limits separately stated in this subsection." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_DIRECTION.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_DIRECTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_DIRECTION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_DIRECTION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_DIRECTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_DIRECTION, lookup] <;> grind

end CC_672_dot_55_1_DIRECTION

namespace CC_672_dot_55_1_CONDITION

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under section 672.54.
  p2 : Bool -- The accused consents to the condition regarding the psychiatric or other treatment.
  p3 : Bool -- The court or Review Board considers the condition reasonable and necessary in the interests of the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under section 672.54." then x.p1 else
  if label = "The accused consents to the condition regarding the psychiatric or other treatment." then x.p2 else
  if label = "The court or Review Board considers the condition reasonable and necessary in the interests of the accused." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_CONDITION.statement =
      "Include a condition concerning psychiatric or other treatment in a section 672.54 disposition if the accused consents to the condition and the court or Review Board considers it both reasonable and necessary in the accused’s interests." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_CONDITION.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_CONDITION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_CONDITION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_CONDITION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_CONDITION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_55_1_CONDITION, lookup] <;> grind

end CC_672_dot_55_1_CONDITION

namespace CC_672_dot_56_1_DELEGATION

structure Findings where
  p1 : Bool -- The Review Board makes a disposition in respect of the accused under paragraph 672.54(b) or (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes a disposition in respect of the accused under paragraph 672.54(b) or (c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DELEGATION.statement =
      "Delegate to the person in charge of the hospital authority to increase or decrease the accused’s restrictions on liberty within any limits and subject to any conditions specified in the disposition." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DELEGATION.kind with
    | .power => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DELEGATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DELEGATION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DELEGATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DELEGATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DELEGATION, lookup] <;> grind

end CC_672_dot_56_1_DELEGATION

namespace CC_672_dot_56_1_DEEMING

structure Findings where
  p1 : Bool -- The Review Board delegates authority under subsection 672.56(1) within the disposition’s limits and conditions.
  p2 : Bool -- The hospital official in charge makes a direction under the delegated authority, within the disposition’s limits and conditions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board delegates authority under subsection 672.56(1) within the disposition’s limits and conditions." then x.p1 else
  if label = "The hospital official in charge makes a direction under the delegated authority, within the disposition’s limits and conditions." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DEEMING.statement =
      "For purposes of the Criminal Code, a direction properly made under this delegation is deemed to be a Review Board disposition." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DEEMING.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DEEMING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DEEMING.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DEEMING.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DEEMING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_DEEMING, lookup] <;> grind

end CC_672_dot_56_1_DEEMING

namespace CC_672_dot_56_1_dot_1

structure Findings where
  p1 : Bool -- The Review Board delegates authority under subsection 672.56(1) within the disposition’s limits and conditions.
  p2 : Bool -- The accused is a high-risk accused.
  p3 : Bool -- The proposed direction relaxes restrictions in the clear shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board delegates authority under subsection 672.56(1) within the disposition’s limits and conditions." then x.p1 else
  if label = "The accused is a high-risk accused." then x.p2 else
  if label = "The proposed direction relaxes restrictions in the clear shared case." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_dot_1.statement =
      "A delegated direction concerning a high-risk accused is subject to subsection 672.64(3) within the shared scope. English makes ‘any direction’ subject to those restrictions. French specifically refers to the power to relax restrictions. A case that turns on applying this subsection to an increase-only direction is reserved." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_dot_1.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_1_dot_1, lookup] <;> grind

end CC_672_dot_56_1_dot_1

namespace CC_672_dot_56_2_a

structure Findings where
  p1 : Bool -- Acting under the Review Board’s delegated authority, the person significantly increases the restrictions on the accused’s liberty in the common covered case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Acting under the Review Board’s delegated authority, the person significantly increases the restrictions on the accused’s liberty in the common covered case." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_a.statement =
      "Make a record of the significant increase in liberty restrictions on the accused’s file. English describes a person who increases the restrictions, and French describes the person’s decision to increase them and requires that decision to be recorded. A case turning on the interval between decision and implementation is reserved." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_a, lookup] <;> grind

end CC_672_dot_56_2_a

namespace CC_672_dot_56_2_b_ACCUSED

structure Findings where
  p1 : Bool -- Acting under the Review Board’s delegated authority, the person significantly increases the restrictions on the accused’s liberty in the common covered case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Acting under the Review Board’s delegated authority, the person significantly increases the restrictions on the accused’s liberty in the common covered case." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_ACCUSED.statement =
      "Give the accused notice of the significant increase as soon as practicable. French attaches notice to the decision to increase and English describes giving notice of the increase. A notice-timing case turning on decision before implementation is reserved." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_ACCUSED.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_ACCUSED.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_ACCUSED.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_ACCUSED.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_ACCUSED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_ACCUSED, lookup] <;> grind

end CC_672_dot_56_2_b_ACCUSED

namespace CC_672_dot_56_2_b_BOARD

structure Findings where
  p1 : Bool -- Acting under the Review Board’s delegated authority, the person significantly increases the restrictions on the accused’s liberty in the common covered case.
  p2 : Bool -- The increased restrictions remain in force for more than seven days.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Acting under the Review Board’s delegated authority, the person significantly increases the restrictions on the accused’s liberty in the common covered case." then x.p1 else
  if label = "The increased restrictions remain in force for more than seven days." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_BOARD.statement =
      "Give the Review Board notice of the significant increase as soon as practicable when the increased restrictions remain in force for more than seven days. The decision-versus-implementation wording is reserved where it matters." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_BOARD.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_BOARD.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_BOARD.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_BOARD.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_BOARD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_56_2_b_BOARD, lookup] <;> grind

end CC_672_dot_56_2_b_BOARD

namespace CC_672_dot_57_WARRANT

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under paragraph 672.54(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under paragraph 672.54(c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_WARRANT.statement =
      "Issue a warrant of committal of the accused on a paragraph 672.54(c) disposition. French frames the duty as causing a warrant to issue. The separate form rule records the difference concerning Form 49." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_WARRANT.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_WARRANT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_WARRANT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_WARRANT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_WARRANT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_WARRANT, lookup] <;> grind

end CC_672_dot_57_WARRANT

namespace CC_672_dot_57_FORM

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition under paragraph 672.54(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition under paragraph 672.54(c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_FORM.statement =
      "Form 49 is valid for the required warrant. English says the warrant may be in Form 49. French says to cause it to issue according to that form. A case concerning use of a different form is reserved." then
    match CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_FORM.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_FORM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_FORM.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_FORM.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_FORM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDispositionTerms.rule_CC_672_dot_57_FORM, lookup] <;> grind

end CC_672_dot_57_FORM

end CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning

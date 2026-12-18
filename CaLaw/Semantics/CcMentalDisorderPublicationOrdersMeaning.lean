import CaLaw.Rules.CcMentalDisorderPublicationOrders

/-! cc-mental-disorder-publication-orders. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning
open CaLaw.Rules

namespace CC_672_501_1

structure Findings where
  p1 : Bool -- The Review Board holds a hearing referred to in section 672.5 in respect of an accused found not criminally responsible on account of mental disorder or unfit to stand trial.
  p2 : Bool -- The offence is referred to in subsection 486.4(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board holds a hearing referred to in section 672.5 in respect of an accused found not criminally responsible on account of mental disorder or unfit to stand trial." then x.p1 else
  if label = "The offence is referred to in subsection 486.4(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_1.statement =
      "At a hearing referred to in section 672.5 for an accused declared not criminally responsible on account of mental disorder or unfit to stand trial for an offence referred to in subsection 486.4(1), the Review Board must order that information that could identify a victim or a witness under 18 may not be published in a document, broadcast or transmitted in any way." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_1, lookup] <;> grind

end CC_672_501_1

namespace CC_672_501_2

structure Findings where
  p1 : Bool -- The Review Board holds a hearing referred to in section 672.5 in respect of an accused found not criminally responsible on account of mental disorder or unfit to stand trial.
  p2 : Bool -- The offence is referred to in section 163.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board holds a hearing referred to in section 672.5 in respect of an accused found not criminally responsible on account of mental disorder or unfit to stand trial." then x.p1 else
  if label = "The offence is referred to in section 163.1." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_2.statement =
      "At a hearing referred to in section 672.5 for an accused declared not criminally responsible on account of mental disorder or unfit to stand trial for an offence referred to in section 163.1, the Review Board must make an order prohibiting publication in a document, broadcasting or transmission in any way of information that could identify a witness under 18 or anyone who is the subject of a representation, written material or recording that constitutes child sexual abuse and exploitation material within the meaning of section 163.1. The pinned subsection 486.4(1) also lists section 163.1, so both mandatory branches can apply." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_2, lookup] <;> grind

end CC_672_501_2

namespace CC_672_501_3

structure Findings where
  p1 : Bool -- The Review Board holds a hearing referred to in section 672.5 in respect of an accused found not criminally responsible on account of mental disorder or unfit to stand trial.
  p2 : Bool -- The offence is outside subsections (1) and (2).
  p3 : Bool -- The prosecutor, a victim or a witness applies.
  p4 : Bool -- The Review Board is satisfied the order is necessary for the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board holds a hearing referred to in section 672.5 in respect of an accused found not criminally responsible on account of mental disorder or unfit to stand trial." then x.p1 else
  if label = "The offence is outside subsections (1) and (2)." then x.p2 else
  if label = "The prosecutor, a victim or a witness applies." then x.p3 else
  if label = "The Review Board is satisfied the order is necessary for the proper administration of justice." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_3.statement =
      "At a hearing referred to in section 672.5 for an accused declared not criminally responsible on account of mental disorder or unfit to stand trial for an offence outside subsections (1) and (2), the Review Board may order that information that could identify the victim or witness may not be published in a document, broadcast or transmitted in any way. The prosecutor, a victim or a witness must apply, and the Board must be satisfied that the order is necessary for the proper administration of justice." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_3.kind with
    | .power => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_3, lookup] <;> grind

end CC_672_501_3

namespace CC_672_501_4

structure Findings where
  p1 : Bool -- The information is disclosed in the course of the administration of justice.
  p2 : Bool -- The disclosure does not have the purpose of making the information known in the community.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is disclosed in the course of the administration of justice." then x.p1 else
  if label = "The disclosure does not have the purpose of making the information known in the community." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_4.statement =
      "An order under subsection (1), (2) or (3) does not apply to disclosure of information in the administration of justice when the disclosure is not intended to make that information known in the community." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_4.kind with
    | .exemption => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_4, lookup] <;> grind

end CC_672_501_4

namespace CC_672_501_5_a

structure Findings where
  p1 : Bool -- The person applies for an order under subsection 672.501(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person applies for an order under subsection 672.501(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_a.statement =
      "An applicant for a subsection (3) order must apply to the Review Board in writing." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_a, lookup] <;> grind

end CC_672_501_5_a

namespace CC_672_501_5_b

structure Findings where
  p1 : Bool -- The person applies for an order under subsection 672.501(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person applies for an order under subsection 672.501(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_b.statement =
      "An applicant for a subsection (3) order must give notice to the prosecutor, the accused and any other person affected by the order whom the Review Board specifies." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_5_b, lookup] <;> grind

end CC_672_501_5_b

namespace CC_672_501_6

structure Findings where
  p1 : Bool -- The person applies for an order under subsection 672.501(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person applies for an order under subsection 672.501(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_6.statement =
      "An applicant for a subsection (3) order must state in the application the grounds relied on to establish that the order is necessary for the proper administration of justice. The French describes the grounds showing the order would serve the proper administration of justice. Reserve disputes that turn on the difference." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_6.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_6, lookup] <;> grind

end CC_672_501_6

namespace CC_672_501_7

structure Findings where
  p1 : Bool -- The Review Board is determining whether to make a subsection (3) order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board is determining whether to make a subsection (3) order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_7.statement =
      "The Review Board may hold a hearing to decide whether it should make a subsection (3) order and may hold that hearing in private." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_7.kind with
    | .power => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_7, lookup] <;> grind

end CC_672_501_7

namespace CC_672_501_8

structure Findings where
  p1 : Bool -- The Review Board is determining whether to make a subsection (3) order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board is determining whether to make a subsection (3) order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_8.statement =
      "When deciding whether to make a subsection (3) order, the Review Board must consider the right to a fair and public hearing, whether disclosure of identity poses a real and substantial risk of significant harm to the victim or witness, whether they need the order for security or protection from intimidation or retaliation, society's interest in reporting and participation by victims and witnesses, any effective identity-protection alternatives, beneficial and adverse effects, effects on freedom of expression of people affected, and any other relevant factor. The French risk and harm wording is risque sérieux de préjudice grave. Reserve cases that turn on differences in the wording of that factor." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_8.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_8, lookup] <;> grind

end CC_672_501_8

namespace CC_672_501_9

structure Findings where
  p1 : Bool -- The Review Board makes an order under subsection (3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes an order under subsection (3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_9.statement =
      "The Review Board may attach any conditions it thinks fit to a subsection (3) order." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_9.kind with
    | .power => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_9.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_9.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_9, lookup] <;> grind

end CC_672_501_9

namespace CC_672_501_10

structure Findings where
  p1 : Bool -- The Review Board has not refused to make the order under subsection 672.501(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has not refused to make the order under subsection 672.501(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10.statement =
      "The publication restriction in paragraphs (a) to (c) applies unless the Review Board refuses to make the subsection (3) order. The exception is confined to the publication restriction in this subsection." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10, lookup] <;> grind

end CC_672_501_10

namespace CC_672_501_10_a

structure Findings where
  p1 : Bool -- The Review Board has not refused to make the order under subsection 672.501(3).
  p2 : Bool -- The material is the contents of the subsection (3) application.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has not refused to make the order under subsection 672.501(3)." then x.p1 else
  if label = "The material is the contents of the subsection (3) application." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_a.statement =
      "Unless the Review Board refuses to make the subsection (3) order, no person may publish in a document, broadcast or transmit in any way the contents of the application." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_a.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_a, lookup] <;> grind

end CC_672_501_10_a

namespace CC_672_501_10_b

structure Findings where
  p1 : Bool -- The Review Board has not refused to make the order under subsection 672.501(3).
  p2 : Bool -- The material is evidence, information or submissions from the subsection (7) hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has not refused to make the order under subsection 672.501(3)." then x.p1 else
  if label = "The material is evidence, information or submissions from the subsection (7) hearing." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_b.statement =
      "Unless the Review Board refuses to make the subsection (3) order, no person may publish in a document, broadcast or transmit in any way evidence taken, information given or submissions made at a hearing under subsection (7)." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_b.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_b, lookup] <;> grind

end CC_672_501_10_b

namespace CC_672_501_10_c

structure Findings where
  p1 : Bool -- The Review Board has not refused to make the order under subsection 672.501(3).
  p2 : Bool -- The other information could identify the person to whom the application relates as a victim or witness in the proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has not refused to make the order under subsection 672.501(3)." then x.p1 else
  if label = "The other information could identify the person to whom the application relates as a victim or witness in the proceedings." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_c.statement =
      "Unless the Review Board refuses to make the subsection (3) order, no person may publish in a document, broadcast or transmit in any way other information that could identify the person to whom the application relates as a victim or witness in the proceedings. The French refers to identifying the victim or witness without the separate wording about the person to whom the application relates. Reserve cases that turn on that difference." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_c.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_10_c, lookup] <;> grind

end CC_672_501_10_c

namespace CC_672_501_11

structure Findings where
  p1 : Bool -- A person fails to comply with an order made under subsection (1), (2) or (3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A person fails to comply with an order made under subsection (1), (2) or (3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_11.statement =
      "Failure to comply with an order made under subsection (1), (2) or (3) is an offence punishable on summary conviction. The default summary-conviction penalty in subsection 787(1) is an external provision." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_11.kind with
    | .penalty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_11.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_11.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_11.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_11, lookup] <;> grind

end CC_672_501_11

namespace CC_672_501_12

structure Findings where
  p1 : Bool -- Proceedings are taken against a person who fails to comply with the order referred to in subsection (11).
  p2 : Bool -- The information could identify a victim or witness protected by that order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings are taken against a person who fails to comply with the order referred to in subsection (11)." then x.p1 else
  if label = "The information could identify a victim or witness protected by that order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_12.statement =
      "In proceedings taken against a person who fails to comply with an order referred to in subsection (11), that order also prohibits publishing in a document, broadcasting or transmitting in any way information that could identify a victim or witness protected by it." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_12.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_12.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_12.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_12.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_12.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_501_12, lookup] <;> grind

end CC_672_501_12

namespace CC_672_5011_1

structure Findings where
  p1 : Bool -- The application concerns an order made under section 672.501 and is made by the order subject or another person, including a prosecutor, acting on their behalf.
  p2 : Bool -- The Review Board is not of the opinion that variation or revocation may affect the privacy interests of a person protected by any qualifying identity-publication order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application concerns an order made under section 672.501 and is made by the order subject or another person, including a prosecutor, acting on their behalf." then x.p1 else
  if label = "The Review Board is not of the opinion that variation or revocation may affect the privacy interests of a person protected by any qualifying identity-publication order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_1.statement =
      "On application by the subject of a section 672.501 order or another person acting on their behalf, including a prosecutor, the Review Board must vary or revoke the order without a hearing unless the Board considers that doing so may affect the privacy interests of any person protected by any order barring publication in a document, broadcast or transmission in any way of identifying information. The French refers to potential harm to the right to privacy. Reserve cases that turn on that difference. From July 18, 2026 the procedure also reaches earlier section 672.501 orders under section 110 of S.C. 2026, c. 19." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_1, lookup] <;> grind

end CC_672_5011_1

namespace CC_672_5011_2

structure Findings where
  p1 : Bool -- The person who is the subject of a section 672.501 order requests that a prosecutor have it varied or revoked.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person who is the subject of a section 672.501 order requests that a prosecutor have it varied or revoked." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_2.statement =
      "If the subject asks a prosecutor to have their order varied or revoked, the prosecutor must apply on their behalf as soon as feasible." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_2, lookup] <;> grind

end CC_672_5011_2

namespace CC_672_5011_3

structure Findings where
  p1 : Bool -- There is a qualifying variation or revocation application under subsection 672.5011(1).
  p2 : Bool -- The Review Board is of the opinion that variation or revocation may affect the privacy interests of a person protected by any qualifying identity-publication order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a qualifying variation or revocation application under subsection 672.5011(1)." then x.p1 else
  if label = "The Review Board is of the opinion that variation or revocation may affect the privacy interests of a person protected by any qualifying identity-publication order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_3.statement =
      "On an application under subsection (1), if the Review Board thinks varying or revoking the order may affect the privacy interests of a person protected by any order barring publication in a document, broadcast or transmission in any way of identifying information, it must hold a hearing to determine whether to vary or revoke the order. The French refers to potential harm to the right to privacy. Reserve cases that turn on that difference." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_3, lookup] <;> grind

end CC_672_5011_3

namespace CC_672_5011_4

structure Findings where
  p1 : Bool -- There is a qualifying variation or revocation application under subsection 672.5011(1).
  p2 : Bool -- The Review Board is deciding whether the order should be varied.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a qualifying variation or revocation application under subsection 672.5011(1)." then x.p1 else
  if label = "The Review Board is deciding whether the order should be varied." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_4.statement =
      "When deciding whether to vary the order on an application under subsection (1), the Review Board must consider whether it can do so in a way that protects the privacy interests of any other person protected by any order barring publication in a document, broadcast or transmission in any way of identifying information. The French describes that protection as the right to privacy." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_4, lookup] <;> grind

end CC_672_5011_4

namespace CC_672_5011_5

structure Findings where
  p1 : Bool -- The applicant has made a variation or revocation application under this section.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The applicant has made a variation or revocation application under this section." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_5.statement =
      "The applicant does not have to notify the accused of the application to vary or revoke the order." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_5.kind with
    | .exemption => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_5, lookup] <;> grind

end CC_672_5011_5

namespace CC_672_5011_6

structure Findings where
  p1 : Bool -- There is a variation or revocation application under this section.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a variation or revocation application under this section." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_6.statement =
      "The accused may not make submissions in relation to the application to vary or revoke the order." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_6.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_6, lookup] <;> grind

end CC_672_5011_6

namespace CC_672_5011_7

structure Findings where
  p1 : Bool -- The section 672.501 order is varied or revoked under this procedure.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The section 672.501 order is varied or revoked under this procedure." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_7.statement =
      "If the section 672.501 order is varied or revoked under this procedure, the prosecutor must notify the accused." then
    match CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_7.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderPublicationOrders.rule_CC_672_5011_7, lookup] <;> grind

end CC_672_5011_7

end CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning

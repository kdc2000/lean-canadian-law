import CaLaw.Rules.CcMentalDisorderAssessmentOrders

/-! cc-mental-disorder-assessment-orders. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning
open CaLaw.Rules

namespace CC_672_dot_11

structure Findings where
  p1 : Bool -- The court has jurisdiction over the accused in respect of an offence.
  p2 : Bool -- The court has reasonable grounds to believe mental-condition evidence is necessary for a purpose listed in section 672.11.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has jurisdiction over the accused in respect of an offence." then x.p1 else
  if label = "The court has reasonable grounds to believe mental-condition evidence is necessary for a purpose listed in section 672.11." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11.statement =
      "Order an assessment of the accused’s mental condition for one of the purposes in paragraphs (a) to (e), including (d.1), on reasonable grounds to believe mental-condition evidence necessary for that purpose. English says the court has jurisdiction over the accused in respect of an offence. French says it has jurisdiction over the accused. Cases turning on the additional English words are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11, lookup] <;> grind

end CC_672_dot_11

namespace CC_672_dot_11_a

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The assessment is to determine whether the accused is unfit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The assessment is to determine whether the accused is unfit to stand trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_a.statement =
      "Fitness to stand trial is a permitted court assessment purpose. The prosecutor’s summary-conviction application has the additional conditions in subsection 672.12(2)." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_a.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_a, lookup] <;> grind

end CC_672_dot_11_a

namespace CC_672_dot_11_b

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The inquiry concerns exemption under subsection 16(1) at the time of the alleged offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The inquiry concerns exemption under subsection 16(1) at the time of the alleged offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_b.statement =
      "The court may use the assessment route to determine whether, at the time of the alleged offence, the accused suffered from a mental disorder making them exempt from criminal responsibility under subsection 16(1). Subsection 672.12(3) supplies an additional application gate with an English/French scope reservation." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_b.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_b, lookup] <;> grind

end CC_672_dot_11_b

namespace CC_672_dot_11_c

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The accused is a female person charged with an offence arising from the death of her newly born child.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The accused is a female person charged with an offence arising from the death of her newly born child." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_c.statement =
      "The court may use the assessment route to determine whether the accused’s balance of mind was disturbed at the time of the alleged offence, where the accused is a female person charged with an offence arising out of the death of her newly born child. Section 2 defines a newly-born child as a person under one year of age." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_c.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_c, lookup] <;> grind

end CC_672_dot_11_c

namespace CC_672_dot_11_d

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- An NCR or unfit-to-stand-trial verdict has been rendered in respect of the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "An NCR or unfit-to-stand-trial verdict has been rendered in respect of the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d.statement =
      "The court may use the assessment route to determine the appropriate disposition after an NCR or unfit-to-stand-trial verdict has been rendered in respect of the accused." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d, lookup] <;> grind

end CC_672_dot_11_d

namespace CC_672_dot_11_d_dot_1

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The inquiry concerns possible revocation of the high-risk accused finding under subsection 672.84(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The inquiry concerns possible revocation of the high-risk accused finding under subsection 672.84(3)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d_dot_1.statement =
      "The court may use the assessment route to determine whether a high-risk accused finding should be revoked under subsection 672.84(3)." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d_dot_1.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_d_dot_1, lookup] <;> grind

end CC_672_dot_11_d_dot_1

namespace CC_672_dot_11_e

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- A verdict of unfit to stand trial has been rendered against the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "A verdict of unfit to stand trial has been rendered against the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_e.statement =
      "The court may use the assessment route to determine whether proceedings should be stayed by order under section 672.851 after an unfit-to-stand-trial verdict against the accused." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_e.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_e.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_11_e, lookup] <;> grind

end CC_672_dot_11_e

namespace CC_672_dot_12_1

structure Findings where
  p1 : Bool -- There are proceedings against the accused, and the court initiates the order or the accused or prosecutor applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There are proceedings against the accused, and the court initiates the order or the accused or prosecutor applies." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_1.statement =
      "At any stage of proceedings against the accused, make an assessment order on the court’s own motion, on the accused’s application, or on the prosecutor’s application subject to subsections (2) and (3). Subsection (3)’s English and French scope differs as recorded there." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_1, lookup] <;> grind

end CC_672_dot_12_1

namespace CC_672_dot_12_2

structure Findings where
  p1 : Bool -- The prosecutor applies to assess fitness to stand trial and the offence is prosecuted by way of summary conviction.
  p2 : Bool -- Either the accused raised fitness or the prosecutor satisfies the court there are reasonable grounds to doubt fitness.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor applies to assess fitness to stand trial and the offence is prosecuted by way of summary conviction." then x.p1 else
  if label = "Either the accused raised fitness or the prosecutor satisfies the court there are reasonable grounds to doubt fitness." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_2.statement =
      "For a prosecutor’s assessment application to determine fitness in a summary conviction prosecution, order the assessment only if the accused raised fitness or the prosecutor satisfies the court that reasonable grounds exist to doubt fitness." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_2.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_2, lookup] <;> grind

end CC_672_dot_12_2

namespace CC_672_dot_12_3

structure Findings where
  p1 : Bool -- In the shared covered case the prosecutor seeks assessment of whether a mental disorder at the time of the alleged offence exempted the accused from criminal responsibility.
  p2 : Bool -- Either the accused puts their mental capacity to form the criminal intent into issue, or the prosecutor satisfies the court that mental disorder gives reasonable grounds to doubt the accused’s responsibility for the alleged offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "In the shared covered case the prosecutor seeks assessment of whether a mental disorder at the time of the alleged offence exempted the accused from criminal responsibility." then x.p1 else
  if label = "Either the accused puts their mental capacity to form the criminal intent into issue, or the prosecutor satisfies the court that mental disorder gives reasonable grounds to doubt the accused’s responsibility for the alleged offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_3.statement =
      "An assessment sought by the prosecutor to determine criminal-responsibility exemption at the time of the alleged offence requires one of the two statutory alternatives. English expressly limits this subsection to a prosecutor’s application. French does not repeat that restriction in subsection (3), although subsection (1) expressly attaches its cross-reference to the prosecutor’s application. Own-motion and accused-application cases turning on that difference are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_3.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_12_3, lookup] <;> grind

end CC_672_dot_12_3

namespace CC_672_dot_121

structure Findings where
  p1 : Bool -- The Review Board has jurisdiction over the accused, who was found not criminally responsible on account of mental disorder or unfit to stand trial.
  p2 : Bool -- The Review Board acts on its own motion or the prosecutor or accused applies.
  p3 : Bool -- The Review Board has reasonable grounds to believe mental-condition evidence necessary for a purpose listed in section 672.121.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has jurisdiction over the accused, who was found not criminally responsible on account of mental disorder or unfit to stand trial." then x.p1 else
  if label = "The Review Board acts on its own motion or the prosecutor or accused applies." then x.p2 else
  if label = "The Review Board has reasonable grounds to believe mental-condition evidence necessary for a purpose listed in section 672.121." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121.statement =
      "Order an assessment of the accused’s mental condition for one of the purposes specified in paragraphs (a) to (c), on reasonable grounds to believe mental-condition evidence necessary for that purpose." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121, lookup] <;> grind

end CC_672_dot_121

namespace CC_672_dot_121_a

structure Findings where
  p1 : Bool -- The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The evidence is sought for a recommendation to the court under subsection 672.851(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The evidence is sought for a recommendation to the court under subsection 672.851(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_a.statement =
      "The assessment power covers the Board’s consideration of a recommendation to the court under subsection 672.851(1). English says evidence is necessary to make a recommendation. French says evidence is necessary to determine whether to make one. Cases turning on this difference are reserved. This assessment provision imposes no duty to make a recommendation." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_a.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_a, lookup] <;> grind

end CC_672_dot_121_a

namespace CC_672_dot_121_b

structure Findings where
  p1 : Bool -- The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The purpose is to make a disposition under section 672.54.
  p3 : Bool -- At least one applies: No assessment report on the accused’s mental condition is available. No assessment of the accused’s mental condition was conducted in the last twelve months. The accused was transferred from another province under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The purpose is to make a disposition under section 672.54." then x.p2 else
  if label = "At least one applies: No assessment report on the accused’s mental condition is available. No assessment of the accused’s mental condition was conducted in the last twelve months. The accused was transferred from another province under section 672.86." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b.statement =
      "Making a section 672.54 disposition is a permitted Board assessment purpose when at least one of subparagraphs (i), (ii) or (iii) applies." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b, lookup] <;> grind

end CC_672_dot_121_b

namespace CC_672_dot_121_b_i

structure Findings where
  p1 : Bool -- The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The purpose is to make a disposition under section 672.54.
  p3 : Bool -- No assessment report on the accused’s mental condition is available.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The purpose is to make a disposition under section 672.54." then x.p2 else
  if label = "No assessment report on the accused’s mental condition is available." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_i.statement =
      "An unavailable mental-condition assessment report is one qualifying circumstance for a disposition-purpose Board assessment." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_i.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_i, lookup] <;> grind

end CC_672_dot_121_b_i

namespace CC_672_dot_121_b_ii

structure Findings where
  p1 : Bool -- The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The purpose is to make a disposition under section 672.54.
  p3 : Bool -- No assessment of the accused’s mental condition was conducted in the last twelve months.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The purpose is to make a disposition under section 672.54." then x.p2 else
  if label = "No assessment of the accused’s mental condition was conducted in the last twelve months." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_ii.statement =
      "No mental-condition assessment in the last twelve months is one qualifying circumstance for a disposition-purpose Board assessment." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_ii.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_ii, lookup] <;> grind

end CC_672_dot_121_b_ii

namespace CC_672_dot_121_b_iii

structure Findings where
  p1 : Bool -- The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The purpose is to make a disposition under section 672.54.
  p3 : Bool -- The accused was transferred from another province under section 672.86.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The purpose is to make a disposition under section 672.54." then x.p2 else
  if label = "The accused was transferred from another province under section 672.86." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_iii.statement =
      "A transfer of the accused from another province under section 672.86 is one qualifying circumstance for a disposition-purpose Board assessment." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_iii.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_iii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_iii.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_b_iii, lookup] <;> grind

end CC_672_dot_121_b_iii

namespace CC_672_dot_121_c

structure Findings where
  p1 : Bool -- The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose.
  p2 : Bool -- The Board considers whether to refer the finding for court review under subsection 672.84(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board has reasonable grounds to believe that evidence about the accused’s mental condition is necessary for this purpose." then x.p1 else
  if label = "The Board considers whether to refer the finding for court review under subsection 672.84(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_c.statement =
      "Determining whether to refer a high-risk accused finding to the court for review under subsection 672.84(1) is a permitted Board assessment purpose." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_c.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_121_c, lookup] <;> grind

end CC_672_dot_121_c

namespace CC_672_dot_13_1_a

structure Findings where
  p1 : Bool -- The court or Board makes an assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Board makes an assessment order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_a.statement =
      "Specify in the assessment order the service or person who will make the assessment, or the hospital where it will take place." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_a, lookup] <;> grind

end CC_672_dot_13_1_a

namespace CC_672_dot_13_1_b

structure Findings where
  p1 : Bool -- The court or Board makes an assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Board makes an assessment order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_b.statement =
      "Specify whether the accused is to be detained in custody during the assessment order’s validity. French frames this as whether the accused must remain in custody. Section 672.16 controls the custody authority itself." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_b, lookup] <;> grind

end CC_672_dot_13_1_b

namespace CC_672_dot_13_1_c

structure Findings where
  p1 : Bool -- The court or Board makes an assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Board makes an assessment order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_c.statement =
      "Specify the order’s period of force, including time needed for the assessment and the accused’s travel to and from the assessment place." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_c.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_1_c, lookup] <;> grind

end CC_672_dot_13_1_c

namespace CC_672_dot_13_2

structure Findings where
  p1 : Bool -- The court or Board makes an assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Board makes an assessment order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_2.statement =
      "Use Criminal Code Form 48 or Form 48.1 for the assessment order." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_2.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_13_2, lookup] <;> grind

end CC_672_dot_13_2

namespace CC_672_dot_14_1

structure Findings where
  p1 : Bool -- The court or Board makes an assessment order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Board makes an assessment order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_1.statement =
      "An assessment order may remain in force for at most thirty days under the general rule. Subsection (2) supplies the fitness-specific cap, and subsection (3) authorizes a sixty-day order in compelling circumstances." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_1.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_1, lookup] <;> grind

end CC_672_dot_14_1

namespace CC_672_dot_14_2

structure Findings where
  p1 : Bool -- The order is to determine whether the accused is unfit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order is to determine whether the accused is unfit to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_2.statement =
      "For a fitness assessment, the ordinary cap is five days excluding holidays and necessary travel to and from the assessment place. If the accused and prosecutor agree, a longer period may be set up to thirty days. Subsection (3) supplies a separate compelling-circumstances power." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_2.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_2, lookup] <;> grind

end CC_672_dot_14_2

namespace CC_672_dot_14_3

structure Findings where
  p1 : Bool -- The issuing court or Review Board is satisfied that compelling circumstances warrant a sixty-day order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issuing court or Review Board is satisfied that compelling circumstances warrant a sixty-day order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_3.statement =
      "Make an assessment order that remains in force for sixty days if satisfied that compelling circumstances warrant it. English uses ‘compelling circumstances’ that warrant the order. French uses exceptional circumstances that require it. Cases turning on that wording are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_3.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_14_3, lookup] <;> grind

end CC_672_dot_14_3

namespace CC_672_dot_15_1

structure Findings where
  p1 : Bool -- In the court’s or Review Board’s opinion, the further period is required to complete the assessment.
  p2 : Bool -- The court or Board acts of its own motion, or the accused or prosecutor applied during or at the end of the order’s period in force.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "In the court’s or Review Board’s opinion, the further period is required to complete the assessment." then x.p1 else
  if label = "The court or Board acts of its own motion, or the accused or prosecutor applied during or at the end of the order’s period in force." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_1.statement =
      "Extend the assessment order for the further period needed to complete the assessment, within subsection (2)’s caps. A court or Board may act on its own motion or on an accused or prosecutor application made during or at the end of the order’s period in force. The express timing words attach to the application. Post-expiry own-motion authority is reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_1, lookup] <;> grind

end CC_672_dot_15_1

namespace CC_672_dot_15_2

structure Findings where
  p1 : Bool -- The court or Board sets an extension under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Board sets an extension under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_2.statement =
      "Do not extend an assessment order by more than thirty days on any extension or beyond sixty days for the initial order and all extensions together." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_2.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_15_2, lookup] <;> grind

end CC_672_dot_15_2

namespace CC_672_dot_16_1

structure Findings where
  p1 : Bool -- A court makes an assessment order in respect of the accused.
  p2 : Bool -- None of the custody circumstances in paragraphs (a) through (c) applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court makes an assessment order in respect of the accused." then x.p1 else
  if label = "None of the custody circumstances in paragraphs (a) through (c) applies." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1.statement =
      "Do not detain the accused under the court’s order unless one of paragraphs (a) through (c) applies. Subsection (3) supplies a separate duty to continue specified detention unless the accused makes the statutory showing." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1, lookup] <;> grind

end CC_672_dot_16_1

namespace CC_672_dot_16_1_a

structure Findings where
  p1 : Bool -- A court makes an assessment order in respect of the accused.
  p2 : Bool -- The decision-maker is satisfied on the evidence that custody is necessary for assessment, or is satisfied on a medical practitioner’s evidence that custody is desirable for assessment and the accused consents to custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court makes an assessment order in respect of the accused." then x.p1 else
  if label = "The decision-maker is satisfied on the evidence that custody is necessary for assessment, or is satisfied on a medical practitioner’s evidence that custody is desirable for assessment and the accused consents to custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_a.statement =
      "The general bar to custody under the court’s assessment order permits custody where the court is satisfied on the evidence that custody is necessary for assessment, or is satisfied on a medical practitioner’s evidence that custody is desirable for assessment and the accused consents." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_a, lookup] <;> grind

end CC_672_dot_16_1_a

namespace CC_672_dot_16_1_b

structure Findings where
  p1 : Bool -- A court makes an assessment order in respect of the accused.
  p2 : Bool -- Another matter or another provision of the Criminal Code requires the accused’s custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court makes an assessment order in respect of the accused." then x.p1 else
  if label = "Another matter or another provision of the Criminal Code requires the accused’s custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_b.statement =
      "Separate custody required for another matter or by another Criminal Code provision satisfies an exception to the general bar to custody under the court’s assessment order." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_b, lookup] <;> grind

end CC_672_dot_16_1_b

namespace CC_672_dot_16_1_c

structure Findings where
  p1 : Bool -- A court makes an assessment order in respect of the accused.
  p2 : Bool -- The prosecutor received a reasonable opportunity and showed the justification for detention under subsection 515(10), within the shared scope of the English and French cross-reference.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court makes an assessment order in respect of the accused." then x.p1 else
  if label = "The prosecutor received a reasonable opportunity and showed the justification for detention under subsection 515(10), within the shared scope of the English and French cross-reference." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_c.statement =
      "The prosecutor can satisfy a custody exception after a reasonable chance to show that detention is justified under subsection 515(10). English refers to ‘either of the grounds’ although that subsection now lists three. French refers to its grounds without that qualifier. Cases turning on the mismatch, including reliance solely on paragraph 515(10)(c), are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_c.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_c, lookup] <;> grind

end CC_672_dot_16_1_c

namespace CC_672_dot_16_1_dot_1

structure Findings where
  p1 : Bool -- The Review Board makes an assessment order under section 672.121 in respect of the accused.
  p2 : Bool -- None of the custody circumstances in paragraphs (a) through (c) applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes an assessment order under section 672.121 in respect of the accused." then x.p1 else
  if label = "None of the custody circumstances in paragraphs (a) through (c) applies." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1.statement =
      "Do not detain the accused under the Board’s assessment order unless one of paragraphs (a) through (c) applies." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1, lookup] <;> grind

end CC_672_dot_16_1_dot_1

namespace CC_672_dot_16_1_dot_1_a

structure Findings where
  p1 : Bool -- The Review Board makes an assessment order under section 672.121 in respect of the accused.
  p2 : Bool -- The accused is currently subject to a disposition under paragraph 672.54(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes an assessment order under section 672.121 in respect of the accused." then x.p1 else
  if label = "The accused is currently subject to a disposition under paragraph 672.54(c)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_a.statement =
      "A current paragraph 672.54(c) disposition satisfies an exception to the general bar to custody under the Board’s assessment order." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_a, lookup] <;> grind

end CC_672_dot_16_1_dot_1_a

namespace CC_672_dot_16_1_dot_1_b

structure Findings where
  p1 : Bool -- The Review Board makes an assessment order under section 672.121 in respect of the accused.
  p2 : Bool -- The decision-maker is satisfied on the evidence that custody is necessary for assessment, or is satisfied on a medical practitioner’s evidence that custody is desirable for assessment and the accused consents to custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes an assessment order under section 672.121 in respect of the accused." then x.p1 else
  if label = "The decision-maker is satisfied on the evidence that custody is necessary for assessment, or is satisfied on a medical practitioner’s evidence that custody is desirable for assessment and the accused consents to custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_b.statement =
      "The general bar to custody under the Board’s assessment order permits custody where the Board is satisfied on the evidence that custody is necessary for assessment, or is satisfied on a medical practitioner’s evidence that custody is desirable for assessment and the accused consents." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_b, lookup] <;> grind

end CC_672_dot_16_1_dot_1_b

namespace CC_672_dot_16_1_dot_1_c

structure Findings where
  p1 : Bool -- The Review Board makes an assessment order under section 672.121 in respect of the accused.
  p2 : Bool -- Another matter or another provision of the Criminal Code requires the accused’s custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes an assessment order under section 672.121 in respect of the accused." then x.p1 else
  if label = "Another matter or another provision of the Criminal Code requires the accused’s custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_c.statement =
      "Separate custody required for another matter or by another Criminal Code provision satisfies an exception to the general bar to custody under the Board’s assessment order." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_c.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_1_c, lookup] <;> grind

end CC_672_dot_16_1_dot_1_c

namespace CC_672_dot_16_1_dot_2

structure Findings where
  p1 : Bool -- The Review Board makes an assessment order under section 672.121 in respect of the accused.
  p2 : Bool -- A paragraph 672.54(b) disposition requires the accused to reside at a specified place.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes an assessment order under section 672.121 in respect of the accused." then x.p1 else
  if label = "A paragraph 672.54(b) disposition requires the accused to reside at a specified place." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_2.statement =
      "Require the accused to continue residing at the place specified by a paragraph 672.54(b) disposition, subject to the custody exceptions in paragraphs 672.16(1.1)(b) and (c)." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_1_dot_2, lookup] <;> grind

end CC_672_dot_16_1_dot_2

namespace CC_672_dot_16_2

structure Findings where
  p1 : Bool -- The evidence is for paragraph (1)(a) or (1.1)(b).
  p2 : Bool -- Both the prosecutor and the accused agree to the written form.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is for paragraph (1)(a) or (1.1)(b)." then x.p1 else
  if label = "Both the prosecutor and the accused agree to the written form." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_2.statement =
      "Receive medical-practitioner evidence in the form of a written report for the purposes of paragraph (1)(a) or (1.1)(b), if the accused and prosecutor agree." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_2.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_2, lookup] <;> grind

end CC_672_dot_16_2

namespace CC_672_dot_16_3

structure Findings where
  p1 : Bool -- The accused is already detained under subsection 515(6) or 522(2) in the shared covered case.
  p2 : Bool -- The accused has not shown custody to be unjustified under the applicable subsection.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is already detained under subsection 515(6) or 522(2) in the shared covered case." then x.p1 else
  if label = "The accused has not shown custody to be unjustified under the applicable subsection." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_3.statement =
      "For an accused already detained under subsection 515(6) or 522(2), require custody under the same applicable circumstances unless the accused shows that custody is unjustified under that subsection. English expressly identifies the accused as already detained under the cited subsection. French describes detention under the circumstances and conditions of the applicable subsection. Cases in which the French words could apply without existing detention are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_16_3, lookup] <;> grind

end CC_672_dot_16_3

namespace CC_672_dot_17

structure Findings where
  p1 : Bool -- The court’s assessment order remains in force.
  p2 : Bool -- The court’s assessment order concerns an accused charged with an offence.
  p3 : Bool -- The proposed order concerns the offence charged or an included offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court’s assessment order remains in force." then x.p1 else
  if label = "The court’s assessment order concerns an accused charged with an offence." then x.p2 else
  if label = "The proposed order concerns the offence charged or an included offence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_17.statement =
      "While a court-issued assessment order is in force, do not make a Part XVI or section 679 interim release or detention order concerning the same charged offence or an included offence." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_17.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_17.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_17.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_17.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_17.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_17, lookup] <;> grind

end CC_672_dot_17

namespace CC_672_dot_18

structure Findings where
  p1 : Bool -- The court’s assessment order remains in force.
  p2 : Bool -- The accused or prosecutor shows cause for varying the interim-release or detention terms.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court’s assessment order remains in force." then x.p1 else
  if label = "The accused or prosecutor shows cause for varying the interim-release or detention terms." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_18.statement =
      "On cause shown by the prosecutor or accused, vary the operative assessment order’s conditions respecting the accused’s interim release or detention in the way the court considers appropriate. French frames the showing as demonstrating the necessity of the variation. Cases turning on that wording are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_18.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_18.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_18.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_18.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_18.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_18, lookup] <;> grind

end CC_672_dot_18

namespace CC_672_dot_19

structure Findings where
  p1 : Bool -- The contemplated direction would be in an assessment order and would direct treatment of the accused or direct the accused to submit to treatment. The shared prohibition covers such directions without the accused’s consent.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The contemplated direction would be in an assessment order and would direct treatment of the accused or direct the accused to submit to treatment. The shared prohibition covers such directions without the accused’s consent." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_19.statement =
      "English prohibits an assessment order directing any psychiatric or other treatment of the accused or directing the accused to submit to treatment. French expressly adds ‘sans son consentement’. Both prohibit those directions without the accused’s consent. Consent-dependent cases are reserved. Treatment powers in other provisions have their own requirements." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_19.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_19.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_19.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_19.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_19.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_19, lookup] <;> grind

end CC_672_dot_19

namespace CC_672_dot_191

structure Findings where
  p1 : Bool -- A court or Board made the assessment order in respect of the accused.
  p2 : Bool -- The assessment of the accused is completed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court or Board made the assessment order in respect of the accused." then x.p1 else
  if label = "The assessment of the accused is completed." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_191.statement =
      "Appear before the court or Review Board that made the assessment order as soon as practicable after completion, and by the last day of the order’s period in force. The French text requires appearance before the period expires. Cases turning on the difference between the last calendar day and expiry are reserved." then
    match CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_191.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_191.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_191.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_191.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_191.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAssessmentOrders.rule_CC_672_dot_191, lookup] <;> grind

end CC_672_dot_191

end CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning

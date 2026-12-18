import CaLaw.Rules.CcMentalDisorderTreatmentOrders

/-! cc-mental-disorder-treatment-orders. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning
open CaLaw.Rules

namespace CC_672_58_TREATMENT

structure Findings where
  p1 : Bool -- A verdict of unfit to stand trial has been rendered respecting the accused.
  p2 : Bool -- The court has made no disposition under section 672.54 respecting the accused.
  p3 : Bool -- The prosecutor applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of unfit to stand trial has been rendered respecting the accused." then x.p1 else
  if label = "The court has made no disposition under section 672.54 respecting the accused." then x.p2 else
  if label = "The prosecutor applies." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_TREATMENT.statement =
      "After a verdict of unfit to stand trial, if the court has made no disposition concerning the accused under section 672.54, it may on the prosecutor's application order a specified period of treatment of at most 60 days, on conditions it considers appropriate. The treatment disposition remains subject to the distinct statutory safeguards in sections 672.59 to 672.62." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_TREATMENT.kind with
    | .power => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_TREATMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_TREATMENT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_TREATMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_TREATMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_TREATMENT, lookup] <;> grind

end CC_672_58_TREATMENT

namespace CC_672_58_NONCUSTODIAL

structure Findings where
  p1 : Bool -- The court makes the treatment order under section 672.58.
  p2 : Bool -- The accused is not detained in custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes the treatment order under section 672.58." then x.p1 else
  if label = "The accused is not detained in custody." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_NONCUSTODIAL.statement =
      "In the section 672.58 treatment order, the court may direct an accused not detained in custody to submit to the treatment by the specified person or at the specified hospital. The French describes submission and attendance at the named person or hospital." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_NONCUSTODIAL.kind with
    | .power => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_NONCUSTODIAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_NONCUSTODIAL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_NONCUSTODIAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_NONCUSTODIAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_58_NONCUSTODIAL, lookup] <;> grind

end CC_672_58_NONCUSTODIAL

namespace CC_672_59_1

structure Findings where
  p1 : Bool -- The court is considering a disposition under section 672.58.
  p2 : Bool -- The testimony of a medical practitioner satisfies the court that a specific treatment should be administered for the purpose of making the accused fit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is considering a disposition under section 672.58." then x.p1 else
  if label = "The testimony of a medical practitioner satisfies the court that a specific treatment should be administered for the purpose of making the accused fit to stand trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_1.statement =
      "The court may make a section 672.58 disposition only if the testimony of a medical practitioner satisfies it that a specific treatment should be administered to make the accused fit to stand trial." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_1.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_1, lookup] <;> grind

end CC_672_59_1

namespace CC_672_59_2

structure Findings where
  p1 : Bool -- The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2.statement =
      "To satisfy subsection (1), the offered testimony must state that the medical practitioner assessed the accused and give the practitioner's opinions, with specified grounds, on each matter in paragraphs (a) to (d)." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2, lookup] <;> grind

end CC_672_59_2

namespace CC_672_59_2_a

structure Findings where
  p1 : Bool -- The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_a.statement =
      "To satisfy subsection (1), the testimony must include the medical practitioner's reasoned opinion that the accused was unfit to stand trial at the time of the assessment." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_a, lookup] <;> grind

end CC_672_59_2_a

namespace CC_672_59_2_b

structure Findings where
  p1 : Bool -- The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_b.statement =
      "To satisfy subsection (1), the testimony must include the medical practitioner's reasoned opinion that the specified psychiatric treatment and any specified related medical treatment will likely make the accused fit to stand trial within 60 days, and that without that treatment the accused is likely to remain unfit." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_b, lookup] <;> grind

end CC_672_59_2_b

namespace CC_672_59_2_c

structure Findings where
  p1 : Bool -- The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_c.statement =
      "To satisfy subsection (1), the testimony must include the medical practitioner's reasoned opinion that the risk of harm to the accused from the specified psychiatric and related medical treatment is not disproportionate to its anticipated benefit." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_c.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_c, lookup] <;> grind

end CC_672_59_2_c

namespace CC_672_59_2_d

structure Findings where
  p1 : Bool -- The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The medical practitioner's testimony is offered to satisfy the disposition gate in subsection 672.59(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_d.statement =
      "To satisfy subsection (1), the testimony must include the medical practitioner's reasoned opinion that the specified psychiatric and related medical treatment is the least restrictive and least intrusive available in the circumstances to restore fitness, considering the opinions in paragraphs (b) and (c). The French expresses the criterion in terms of severity and deprivation of liberty. Reserve disputes that depend on the wording difference." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_d.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_59_2_d, lookup] <;> grind

end CC_672_59_2_d

namespace CC_672_6_1

structure Findings where
  p1 : Bool -- The court is considering a disposition under section 672.58.
  p2 : Bool -- The prosecutor has notified the accused of the application in writing as soon as practicable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is considering a disposition under section 672.58." then x.p1 else
  if label = "The prosecutor has notified the accused of the application in writing as soon as practicable." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_1.statement =
      "The court must refrain from making a section 672.58 disposition unless the prosecutor notifies the accused in writing of the application as soon as practicable." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_1.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_1, lookup] <;> grind

end CC_672_6_1

namespace CC_672_6_2

structure Findings where
  p1 : Bool -- The accused has received the subsection (1) notice, with the precise bilingual timing reserved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused has received the subsection (1) notice, with the precise bilingual timing reserved." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_2.statement =
      "On receiving the subsection (1) notice, the accused may challenge the application and adduce evidence for that purpose. The French refers to the accused who is the subject of the application in subsection (1). Reserve disputes that turn on when the right can be exercised." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_2.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_6_2, lookup] <;> grind

end CC_672_6_2

namespace CC_672_61_1

structure Findings where
  p1 : Bool -- The proposed treatment is psychosurgery, electro-convulsive therapy or another treatment prohibited by an applicable prescription under section 672.95.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proposed treatment is psychosurgery, electro-convulsive therapy or another treatment prohibited by an applicable prescription under section 672.95." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_1.statement =
      "The court must not direct, and a section 672.58 disposition must not include or be read as authorizing, psychosurgery, electro-convulsive therapy or another prohibited treatment prescribed by regulation under section 672.95." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_1.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_1, lookup] <;> grind

end CC_672_61_1

namespace CC_672_61_2_ECT

structure Findings where
  hasBrainStimulation : Bool
  hasInducedGeneralisedConvulsions : Bool
  hasTreatment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_2_ECT.statement =
      "For section 672.61, electro-convulsive therapy is a procedure for treating certain mental disorders in which electrical stimulation of the brain induces a series of generalized convulsions. The French describes the treatment of mental disorders without the express qualification certain. Reserve any classification that turns on the disorder scope in either text." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_2_ECT.kind with
    | .definition => (if (if x.hasBrainStimulation then x.hasInducedGeneralisedConvulsions else false) then x.hasTreatment else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_ECT.Findings) : Prop :=
  (x.hasBrainStimulation = true) ∧ (x.hasInducedGeneralisedConvulsions = true) ∧ (x.hasTreatment = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_ECT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_ECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_2_ECT] <;> grind

end CC_672_61_2_ECT

namespace CC_672_61_2_PSYCHOSURGERY

structure Findings where
  hasBrainAccess : Bool
  hasTissueInterruption : Bool
  hasCoveredImplant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_2_PSYCHOSURGERY.statement =
      "For section 672.61, psychosurgery has the statutory meaning concerning procedures with direct or indirect brain access that remove, destroy or interrupt histologically normal brain tissue or implant indwelling electrodes for pulsed electrical stimulation for behavioural alteration or psychiatric treatment. It excludes neurological procedures to diagnose or treat intractable physical pain, organic brain conditions or epilepsy where the relevant condition is clearly demonstrable. The French describes the condition as actually existing (existe réellement). It also describes removal or destruction of brain cells, interruption of histologically normal tissue, and stimulation to modify behaviour or treat psychiatric illness. Reserve cases that turn on the different wording of these classifications." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_2_PSYCHOSURGERY.kind with
    | .definition => (if x.hasBrainAccess then (if x.hasTissueInterruption then true else x.hasCoveredImplant) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_PSYCHOSURGERY.Findings) : Prop :=
  (x.hasBrainAccess = true) ∧ ((x.hasTissueInterruption = true) ∨ (x.hasCoveredImplant = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_PSYCHOSURGERY.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_PSYCHOSURGERY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_61_2_PSYCHOSURGERY] <;> grind

end CC_672_61_2_PSYCHOSURGERY

namespace CC_672_62_1

structure Findings where
  p1 : Bool -- The court is considering a disposition under section 672.58.
  p2 : Bool -- The person in charge of the treating hospital, or the person the court assigns responsibility for treating the accused, consents to the disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is considering a disposition under section 672.58." then x.p1 else
  if label = "The person in charge of the treating hospital, or the person the court assigns responsibility for treating the accused, consents to the disposition." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_1.statement =
      "The court may make a section 672.58 disposition only with consent of the person in charge of the hospital where the accused is to be treated or of the person to whom the court assigns treatment responsibility. The consent concerns the disposition and its terms, including timing, as explained in R. v. Conception." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_1.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_1, lookup] <;> grind

end CC_672_62_1

namespace CC_672_62_2

structure Findings where
  p1 : Bool -- The treatment is carried out pursuant to a disposition under section 672.58.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The treatment is carried out pursuant to a disposition under section 672.58." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_2.statement =
      "The court may direct treatment under a disposition made pursuant to section 672.58 without the consent of the accused or of a person authorized to consent for the accused under the law of the province where the disposition is made. The subsection (1) provider-consent requirement remains applicable." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_2.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_62_2, lookup] <;> grind

end CC_672_62_2

namespace CC_672_63_START

structure Findings where
  p1 : Bool -- A court or Review Board has made a disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court or Review Board has made a disposition." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_START.statement =
      "A disposition comes into force on the day it is made unless the court or Review Board specifies a later day in it. If it does, the disposition comes into force on that later day." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_START.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_START.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_START.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_START.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_START.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_START, lookup] <;> grind

end CC_672_63_START

namespace CC_672_63_DURATION

structure Findings where
  p1 : Bool -- A disposition is in force.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A disposition is in force." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_DURATION.statement =
      "A disposition remains in force until the Review Board holds a hearing to review it and makes another disposition. This general rule does not enlarge the specified treatment duration under section 672.58." then
    match CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_DURATION.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_DURATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_DURATION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_DURATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_DURATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderTreatmentOrders.rule_CC_672_63_DURATION, lookup] <;> grind

end CC_672_63_DURATION

end CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning

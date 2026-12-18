import CaLaw.Rules.CcMentalDisorderHighRiskDualStatus

/-! cc-mental-disorder-high-risk-dual-status. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning
open CaLaw.Rules

namespace CC_672_64_1

structure Findings where
  p1 : Bool -- The prosecutor applied before any disposition discharging the accused absolutely.
  p2 : Bool -- The accused was found not criminally responsible on account of mental disorder for a serious personal injury offence as defined in subsection 672.81(1.3).
  p3 : Bool -- The accused was at least 18 when the offence was committed.
  p4 : Bool -- The court is at the conclusion of the hearing and paragraph (a) or (b) is met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor applied before any disposition discharging the accused absolutely." then x.p1 else
  if label = "The accused was found not criminally responsible on account of mental disorder for a serious personal injury offence as defined in subsection 672.81(1.3)." then x.p2 else
  if label = "The accused was at least 18 when the offence was committed." then x.p3 else
  if label = "The court is at the conclusion of the hearing and paragraph (a) or (b) is met." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1.statement =
      "The court may find the accused to be a high-risk accused at the conclusion of a hearing on a prosecutor's application made before any disposition discharging the accused absolutely. The accused must have an NCR verdict for a serious personal injury offence as defined in subsection 672.81(1.3), be at least 18 at the time of the offence, and meet paragraph (a) or (b)." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1, lookup] <;> grind

end CC_672_64_1

namespace CC_672_64_1_a

structure Findings where
  p1 : Bool -- The court considers a finding under subsection (1).
  p2 : Bool -- The court is satisfied that there is a substantial likelihood the accused will use violence that could endanger another person's life or safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court considers a finding under subsection (1)." then x.p1 else
  if label = "The court is satisfied that there is a substantial likelihood the accused will use violence that could endanger another person's life or safety." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_a.statement =
      "Under subsection (1), the violence ground is satisfied where the court is satisfied that there is a substantial likelihood the accused will use violence that could endanger another person's life or safety." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_a, lookup] <;> grind

end CC_672_64_1_a

namespace CC_672_64_1_b

structure Findings where
  p1 : Bool -- The court considers a finding under subsection (1).
  p2 : Bool -- The court considers the acts constituting the offence so brutal as to indicate a risk of grave physical or psychological harm to another person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court considers a finding under subsection (1)." then x.p1 else
  if label = "The court considers the acts constituting the offence so brutal as to indicate a risk of grave physical or psychological harm to another person." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_b.statement =
      "Under subsection (1), the brutality ground is satisfied where the court considers the acts constituting the offence so brutal as to indicate a risk of grave physical or psychological harm to another person." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_1_b, lookup] <;> grind

end CC_672_64_1_b

namespace CC_672_64_2

structure Findings where
  p1 : Bool -- The court is deciding whether to make a high-risk finding under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is deciding whether to make a high-risk finding under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_2.statement =
      "When deciding whether to make a high-risk finding, the court must consider all relevant evidence, including the offence's nature and circumstances, any repetitive behaviour pattern of which the offence forms part, the accused's current mental condition, their past and expected treatment course and willingness to follow treatment, and opinions of experts who examined the accused. The French refers to repetition of acts like the act behind the offence. Reserve disputes whose result turns on that formulation." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_2, lookup] <;> grind

end CC_672_64_2

namespace CC_672_64_3_DETENTION

structure Findings where
  p1 : Bool -- The court finds that the accused is a high-risk accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court finds that the accused is a high-risk accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_DETENTION.statement =
      "If the court finds the accused to be a high-risk accused, it must make a disposition under paragraph 672.54(c), with the hospital-absence restrictions below." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_DETENTION.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_DETENTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_DETENTION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_DETENTION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_DETENTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_DETENTION, lookup] <;> grind

end CC_672_64_3_DETENTION

namespace CC_672_64_3_ABSENCE

structure Findings where
  p1 : Bool -- The court sets conditions on detention of the accused under subsection (3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court sets conditions on detention of the accused under subsection (3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_ABSENCE.statement =
      "The detention conditions must not permit the high-risk accused to be absent from the hospital unless its person in charge considers the absence appropriate for medical reasons or for a purpose necessary for treatment, the accused is escorted by someone that person authorizes, a structured plan addresses any absence-related risk, and as a result there is no undue risk to the public. The French describes no unacceptable risk. Reserve any case that turns on that wording." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_ABSENCE.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_ABSENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_ABSENCE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_ABSENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_ABSENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_3_ABSENCE, lookup] <;> grind

end CC_672_64_3_ABSENCE

namespace CC_672_64_4

structure Findings where
  p1 : Bool -- The court decides against finding the accused to be a high-risk accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court decides against finding the accused to be a high-risk accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_4.statement =
      "A decision against finding the accused to be a high-risk accused is deemed a disposition for sections 672.72 to 672.78. The French applies those appeal provisions directly." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_4.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_4, lookup] <;> grind

end CC_672_64_4

namespace CC_672_64_5

structure Findings where
  p1 : Bool -- The court finds that the accused is a high-risk accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court finds that the accused is a high-risk accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_5.statement =
      "A finding that the accused is a high-risk accused is a disposition, and sections 672.72 to 672.78 apply to it." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_5.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_64_5, lookup] <;> grind

end CC_672_64_5

namespace CC_672_67_1

structure Findings where
  p1 : Bool -- A court imposes a sentence of imprisonment on an offender who is or thereby becomes a dual status offender.
  p2 : Bool -- A prior custodial disposition exists and the Review Board has yet to make a placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court imposes a sentence of imprisonment on an offender who is or thereby becomes a dual status offender." then x.p1 else
  if label = "A prior custodial disposition exists and the Review Board has yet to make a placement decision." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_1.statement =
      "A new court sentence of imprisonment imposed on an offender who is or thereby becomes a dual status offender prevails over a prior custodial disposition pending a placement decision by the Review Board. The French uses peine for the new sentence. Reserve a case turning on the unqualified French and specific English wording." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_1.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_1, lookup] <;> grind

end CC_672_67_1

namespace CC_672_67_2

structure Findings where
  p1 : Bool -- A court imposes a custodial disposition on an accused who is or thereby becomes a dual status offender.
  p2 : Bool -- A prior imprisonment sentence exists and the Review Board has yet to make a placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court imposes a custodial disposition on an accused who is or thereby becomes a dual status offender." then x.p1 else
  if label = "A prior imprisonment sentence exists and the Review Board has yet to make a placement decision." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_2.statement =
      "A new court custodial disposition for an accused who is or thereby becomes a dual status offender prevails over a prior imprisonment sentence pending a Review Board placement decision." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_2.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_67_2, lookup] <;> grind

end CC_672_67_2

namespace CC_672_68_1

structure Findings where
  hasPublicSafetyMinister : Bool
  hasResponsibleProvincialCorrectionsMinister : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_1.statement =
      "In sections 672.68, 672.69 and 672.7, Minister means the Minister of Public Safety and Emergency Preparedness or the Minister responsible for correctional services of the province to which the dual status offender may be sent under an imprisonment sentence." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_1.kind with
    | .definition => (if x.hasPublicSafetyMinister then true else x.hasResponsibleProvincialCorrectionsMinister)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_1.Findings) : Prop :=
  ((x.hasPublicSafetyMinister = true) ∨ (x.hasResponsibleProvincialCorrectionsMinister = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_1] <;> grind

end CC_672_68_1

namespace CC_672_68_2

structure Findings where
  p1 : Bool -- The Minister applies or the Review Board acts on its own motion.
  p2 : Bool -- The Review Board considers the existing place of custody under a court sentence or custodial disposition inappropriate for the offender's mental health needs or for safeguarding others' well-being.
  p3 : Bool -- Reasonable notice is given to the offender and Minister, with the precise bilingual scope reserved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister applies or the Review Board acts on its own motion." then x.p1 else
  if label = "The Review Board considers the existing place of custody under a court sentence or custodial disposition inappropriate for the offender's mental health needs or for safeguarding others' well-being." then x.p2 else
  if label = "Reasonable notice is given to the offender and Minister, with the precise bilingual scope reserved." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_2.statement =
      "On the Minister's application or on its own motion, the Review Board must decide whether to place the dual status offender in custody in a hospital or prison, if it considers the court-ordered place of custody under the imprisonment sentence or custodial disposition inappropriate for the offender's mental health needs or for safeguarding others' well-being. The English requires reasonable notice to both the offender and Minister before decision. The French attaches notice more closely to the own-motion route and qualifies the Minister recipient with s’il y a lieu. Reserve results turning on that difference." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_2, lookup] <;> grind

end CC_672_68_2

namespace CC_672_68_3

structure Findings where
  p1 : Bool -- The Review Board is making a placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board is making a placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_3.statement =
      "In making the placement decision, the Review Board must consider public protection from dangerous persons, treatment needs and the availability of suitable resources, whether the offender would consent or is suitable for treatment, submissions by the offender or any other party and written assessment reports submitted to it, and any other relevant factor. The French links consent and potential response to treatment with a conjunction. Reserve disputes that turn on that difference in the required considerations." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_3, lookup] <;> grind

end CC_672_68_3

namespace CC_672_68_4

structure Findings where
  p1 : Bool -- The Review Board receives an application from the Minister or gives notice to the Minister under subsection (2), subject to the bilingual trigger reservation.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board receives an application from the Minister or gives notice to the Minister under subsection (2), subject to the bilingual trigger reservation." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_4.statement =
      "The Review Board must make its placement decision as soon as practicable and within 30 days after receiving the Minister's application or giving subsection (2) notice to the Minister, unless they agree on a longer period of at most 60 days. The French refers to sending the subsection (2) notice. Reserve disputes turning on the precise recipient or notice trigger." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_4, lookup] <;> grind

end CC_672_68_4

namespace CC_672_68_5

structure Findings where
  p1 : Bool -- The offender is detained in a prison pursuant to the Board's placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is detained in a prison pursuant to the Board's placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_5.statement =
      "The Minister is responsible for supervising and controlling the offender where the offender is detained in prison under the Review Board's placement decision." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_5.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_68_5, lookup] <;> grind

end CC_672_68_5

namespace CC_672_69_1

structure Findings where
  p1 : Bool -- A placement decision has been made for the dual status offender.
  p2 : Bool -- The purpose is reviewing the sentence or disposition imposed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A placement decision has been made for the dual status offender." then x.p1 else
  if label = "The purpose is reviewing the sentence or disposition imposed." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_1.statement =
      "The Minister and Review Board are entitled to access the dual status offender who is subject to a placement decision, for a review of the sentence or disposition imposed." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_1.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_1, lookup] <;> grind

end CC_672_69_1

namespace CC_672_69_2

structure Findings where
  p1 : Bool -- The Minister or affected dual status offender applies to review the placement decision.
  p2 : Bool -- The Board is satisfied a significant change in circumstances requires the review, subject to the precise bilingual wording.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister or affected dual status offender applies to review the placement decision." then x.p1 else
  if label = "The Board is satisfied a significant change in circumstances requires the review, subject to the precise bilingual wording." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_2.statement =
      "On application by the Minister or affected dual status offender, the Review Board must hold a placement review hearing as soon as practicable if satisfied a significant change in circumstances requires it. The French states satisfaction that a significant change has occurred. Reserve cases turning on that difference." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_2, lookup] <;> grind

end CC_672_69_2

namespace CC_672_69_3

structure Findings where
  p1 : Bool -- The Review Board acts on its own motion.
  p2 : Bool -- It has given reasonable notice to the Minister and the affected offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board acts on its own motion." then x.p1 else
  if label = "It has given reasonable notice to the Minister and the affected offender." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_3.statement =
      "The Review Board may hold a hearing on its own motion to review a placement decision after giving reasonable notice to the Minister and the affected dual status offender." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_3.kind with
    | .power => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_3, lookup] <;> grind

end CC_672_69_3

namespace CC_672_69_4

structure Findings where
  p1 : Bool -- Proceedings relate to the placement of a dual status offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings relate to the placement of a dual status offender." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_4.statement =
      "The Minister must be a party to all proceedings relating to the placement of a dual status offender." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_69_4, lookup] <;> grind

end CC_672_69_4

namespace CC_672_7_1

structure Findings where
  p1 : Bool -- The Minister or the Review Board intends to discharge a dual status offender from custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister or the Review Board intends to discharge a dual status offender from custody." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_1.statement =
      "If the Minister or Review Board intends to discharge the dual status offender from custody, the intending authority must give the other written notice stating the time, place and conditions of discharge." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_1, lookup] <;> grind

end CC_672_7_1

namespace CC_672_7_2

structure Findings where
  p1 : Bool -- The Review Board makes a placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board makes a placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_2.statement =
      "A Review Board that makes a placement decision must issue a warrant of committal of the accused. The English permits Form 50 while the French directs issuing according to that form. Reserve the consequence of using a different or deviating form." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_7_2, lookup] <;> grind

end CC_672_7_2

namespace CC_672_71_1_SERVICE

structure Findings where
  p1 : Bool -- The dual status offender is detained pursuant to a placement decision or custodial disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The dual status offender is detained pursuant to a placement decision or custodial disposition." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_SERVICE.statement =
      "Each day of a dual status offender's detention under a placement decision or custodial disposition counts as a day of service of the imprisonment term. The French also treats the qualifying detention as service of the sentence." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_SERVICE.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_SERVICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_SERVICE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_SERVICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_SERVICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_SERVICE, lookup] <;> grind

end CC_672_71_1_SERVICE

namespace CC_672_71_1_CONFINEMENT

structure Findings where
  p1 : Bool -- The dual status offender is detained pursuant to a placement decision or custodial disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The dual status offender is detained pursuant to a placement decision or custodial disposition." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_CONFINEMENT.statement =
      "The accused is deemed lawfully confined in prison during qualifying detention of a dual status offender pursuant to a placement decision or custodial disposition. English adds for all purposes. Reserve disputes that turn on the precise scope of those words." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_CONFINEMENT.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_CONFINEMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_CONFINEMENT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_CONFINEMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_CONFINEMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_1_CONFINEMENT, lookup] <;> grind

end CC_672_71_1_CONFINEMENT

namespace CC_672_71_2

structure Findings where
  p1 : Bool -- The dual status offender is convicted or discharged on conditions in a probation order under section 730 respecting an offence, without being sentenced to imprisonment.
  p2 : Bool -- The exact instrument gaining priority is subject to the stated bilingual reservation.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The dual status offender is convicted or discharged on conditions in a probation order under section 730 respecting an offence, without being sentenced to imprisonment." then x.p1 else
  if label = "The exact instrument gaining priority is subject to the stated bilingual reservation." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_2.statement =
      "When a dual status offender is convicted of the offence or discharged on probation conditions under section 730, and receives no imprisonment sentence for that offence, the English text brings the custodial disposition into force and gives it priority over any probation order for the offence despite subsection 732.2(1). The French gives that effect to the placement order. Reserve the operative outcome in a case that turns on which of these distinct instruments is in issue." then
    match CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_2.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHighRiskDualStatus.rule_CC_672_71_2, lookup] <;> grind

end CC_672_71_2

end CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning

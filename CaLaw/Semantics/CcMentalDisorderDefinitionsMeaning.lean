import CaLaw.Rules.CcMentalDisorderDefinitions

/-! cc-mental-disorder-definitions. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning
open CaLaw.Rules

namespace CC_672_1_ACCUSED

structure Findings where
  hasSummaryDefendant : Bool
  hasIncludedAccused : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ACCUSED.statement =
      "In Part XX.1, accused includes a defendant in summary conviction proceedings and an accused in respect of whom a verdict of not criminally responsible on account of mental disorder has been rendered." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ACCUSED.kind with
    | .definition => (if x.hasSummaryDefendant then true else x.hasIncludedAccused)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ACCUSED.Findings) : Prop :=
  ((x.hasSummaryDefendant = true) ∨ (x.hasIncludedAccused = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ACCUSED.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ACCUSED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ACCUSED] <;> grind

end CC_672_1_ACCUSED

namespace CC_672_1_ASSESSMENT

structure Findings where
  p1 : Bool -- The underlying mental-condition assessment is pursuant to an order under section 672.11 or 672.121 and is conducted by a medical practitioner or a person designated by the Attorney General as qualified.
  p2 : Bool -- For an incidental observation or examination of the accused, it relates to that underlying assessment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The underlying mental-condition assessment is pursuant to an order under section 672.11 or 672.121 and is conducted by a medical practitioner or a person designated by the Attorney General as qualified." then x.p1 else
  if label = "For an incidental observation or examination of the accused, it relates to that underlying assessment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ASSESSMENT.statement =
      "In Part XX.1, assessment is an assessment of the accused's mental condition under an assessment order made under section 672.11 or 672.121, by a medical practitioner or another person the Attorney General has designated as qualified to do it. Incidental observation and examination of the accused are included." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ASSESSMENT.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ASSESSMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ASSESSMENT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ASSESSMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ASSESSMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_ASSESSMENT, lookup] <;> grind

end CC_672_1_ASSESSMENT

namespace CC_672_1_CHAIRPERSON

structure Findings where
  hasAlternate : Bool
  hasDesignatedUnderPart : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_CHAIRPERSON.statement =
      "In Part XX.1, chairperson includes an alternate designated by the Review Board's chairperson to act on their behalf." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_CHAIRPERSON.kind with
    | .definition => (if x.hasAlternate then x.hasDesignatedUnderPart else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_CHAIRPERSON.Findings) : Prop :=
  (x.hasAlternate = true) ∧ (x.hasDesignatedUnderPart = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_CHAIRPERSON.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_CHAIRPERSON.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_CHAIRPERSON] <;> grind

end CC_672_1_CHAIRPERSON

namespace CC_672_1_COURT

structure Findings where
  hasSummaryCourt : Bool
  hasOtherIncludedCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_COURT.statement =
      "In Part XX.1, court includes a summary conviction court as defined in section 785, a judge, a justice, and a judge of the court of appeal as defined in section 673." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_COURT.kind with
    | .definition => (if x.hasSummaryCourt then true else x.hasOtherIncludedCourt)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_COURT.Findings) : Prop :=
  ((x.hasSummaryCourt = true) ∨ (x.hasOtherIncludedCourt = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_COURT] <;> grind

end CC_672_1_COURT

namespace CC_672_1_DISPOSITION

structure Findings where
  hasOrder672_54 : Bool
  hasOrder672_58 : Bool
  hasFinding672_64 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DISPOSITION.statement =
      "In Part XX.1, disposition is a court or Review Board order under section 672.54, a court order under section 672.58, or a court finding under subsection 672.64(1)." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DISPOSITION.kind with
    | .definition => (if (if x.hasOrder672_54 then true else x.hasOrder672_58) then true else x.hasFinding672_64)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DISPOSITION.Findings) : Prop :=
  ((x.hasOrder672_54 = true) ∨ (x.hasOrder672_58 = true) ∨ (x.hasFinding672_64 = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DISPOSITION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DISPOSITION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DISPOSITION] <;> grind

end CC_672_1_DISPOSITION

namespace CC_672_1_DUAL_STATUS

structure Findings where
  p1 : Bool -- The offender has a sentence of imprisonment for one offence.
  p2 : Bool -- A custodial disposition under paragraph 672.54(c) relates to a different offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender has a sentence of imprisonment for one offence." then x.p1 else
  if label = "A custodial disposition under paragraph 672.54(c) relates to a different offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DUAL_STATUS.statement =
      "In Part XX.1, a dual status offender is an offender subject to a sentence of imprisonment for one offence and a custodial disposition under paragraph 672.54(c) for another offence. The general section 2 offender definition is an external dependency without a reusable link in this slice." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DUAL_STATUS.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DUAL_STATUS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DUAL_STATUS.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DUAL_STATUS.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DUAL_STATUS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_DUAL_STATUS, lookup] <;> grind

end CC_672_1_DUAL_STATUS

namespace CC_672_1_HIGH_RISK

structure Findings where
  p1 : Bool -- A court has made the finding under subsection 672.64(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court has made the finding under subsection 672.64(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HIGH_RISK.statement =
      "In Part XX.1, a high-risk accused is an accused that a court has found to be a high-risk accused under subsection 672.64(1)." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HIGH_RISK.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HIGH_RISK.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HIGH_RISK.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HIGH_RISK.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HIGH_RISK.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HIGH_RISK, lookup] <;> grind

end CC_672_1_HIGH_RISK

namespace CC_672_1_HOSPITAL

structure Findings where
  p1 : Bool -- The province's Minister of Health designates the place for the stated purposes.
  p2 : Bool -- The accused is subject to an assessment order, a disposition or a placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The province's Minister of Health designates the place for the stated purposes." then x.p1 else
  if label = "The accused is subject to an assessment order, a disposition or a placement decision." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HOSPITAL.statement =
      "In Part XX.1, hospital is a place in a province designated by that province's Minister of Health for custody, treatment or assessment of an accused in respect of whom an assessment order, disposition or placement decision is made." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HOSPITAL.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HOSPITAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HOSPITAL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HOSPITAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HOSPITAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_HOSPITAL, lookup] <;> grind

end CC_672_1_HOSPITAL

namespace CC_672_1_MEDICAL_PRACTITIONER

structure Findings where
  hasProvincialEntitlement : Bool
  hasMedicalPractice : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_MEDICAL_PRACTITIONER.statement =
      "In Part XX.1, a medical practitioner is a person whom the laws of a province entitle to practise medicine." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_MEDICAL_PRACTITIONER.kind with
    | .definition => (if x.hasProvincialEntitlement then x.hasMedicalPractice else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_MEDICAL_PRACTITIONER.Findings) : Prop :=
  (x.hasProvincialEntitlement = true) ∧ (x.hasMedicalPractice = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_MEDICAL_PRACTITIONER.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_MEDICAL_PRACTITIONER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_MEDICAL_PRACTITIONER] <;> grind

end CC_672_1_MEDICAL_PRACTITIONER

namespace CC_672_1_PARTY

structure Findings where
  p1 : Bool -- The proceeding is before a court or Review Board to make or review a disposition.
  p2 : Bool -- Alternative (a): the person is the accused.
  p3 : Bool -- Alternative (b): the person is in charge of the hospital where the accused is detained or is to attend under an assessment order or disposition.
  p4 : Bool -- Alternative (c): the person is an Attorney General designated by the court or Review Board under subsection 672.5(3).
  p5 : Bool -- Alternative (d): the person is an interested person designated by the court or Review Board under subsection 672.5(4).
  p6 : Bool -- Alternative (e): the court is to make the disposition and the person is the prosecutor of the charge against the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is before a court or Review Board to make or review a disposition." then x.p1 else
  if label = "Alternative (a): the person is the accused." then x.p2 else
  if label = "Alternative (b): the person is in charge of the hospital where the accused is detained or is to attend under an assessment order or disposition." then x.p3 else
  if label = "Alternative (c): the person is an Attorney General designated by the court or Review Board under subsection 672.5(3)." then x.p4 else
  if label = "Alternative (d): the person is an interested person designated by the court or Review Board under subsection 672.5(4)." then x.p5 else
  if label = "Alternative (e): the court is to make the disposition and the person is the prosecutor of the charge against the accused." then x.p6 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PARTY.statement =
      "For a court or Review Board proceeding to make or review a disposition, party means the accused, the person in charge of the hospital where the accused is detained or must attend pursuant to an assessment order or a disposition, an Attorney General designated under subsection 672.5(3), an interested person designated under subsection 672.5(4), or, when the court will make the disposition, the prosecutor of the charge against the accused." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PARTY.kind with
    | .definition => x.p1 && CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PARTY.conditions.tail.any (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PARTY.Findings) : Prop :=
  (x.p1 = true) ∧ ((x.p2 = true) ∨ (x.p3 = true) ∨ (x.p4 = true) ∨ (x.p5 = true) ∨ (x.p6 = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PARTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PARTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PARTY, lookup] <;> grind

end CC_672_1_PARTY

namespace CC_672_1_PLACEMENT

structure Findings where
  hasBoardDecision : Bool
  hasDualStatus : Bool
  hasCustodyLocation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PLACEMENT.statement =
      "In Part XX.1, a placement decision is the Review Board's subsection 672.68(2) decision on the place of custody of a dual status offender." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PLACEMENT.kind with
    | .definition => (if (if x.hasBoardDecision then x.hasDualStatus else false) then x.hasCustodyLocation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PLACEMENT.Findings) : Prop :=
  (x.hasBoardDecision = true) ∧ (x.hasDualStatus = true) ∧ (x.hasCustodyLocation = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PLACEMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PLACEMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PLACEMENT] <;> grind

end CC_672_1_PLACEMENT

namespace CC_672_1_PRESCRIBED

structure Findings where
  hasEnglishPrescribedTerm : Bool
  hasRegulation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PRESCRIBED.statement =
      "In the English text of Part XX.1, prescribed means prescribed by regulations made by the Governor in Council under section 672.95. The official XML identifies this definition as English-only." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PRESCRIBED.kind with
    | .definition => (if x.hasEnglishPrescribedTerm then x.hasRegulation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PRESCRIBED.Findings) : Prop :=
  (x.hasEnglishPrescribedTerm = true) ∧ (x.hasRegulation = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PRESCRIBED.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PRESCRIBED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_PRESCRIBED] <;> grind

end CC_672_1_PRESCRIBED

namespace CC_672_1_REVIEW_BOARD

structure Findings where
  hasEstablished : Bool
  hasDesignated : Bool
  hasProvinceUnder672_38 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_REVIEW_BOARD.statement =
      "In Part XX.1, a Review Board is the Review Board established or designated for a province under subsection 672.38(1)." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_REVIEW_BOARD.kind with
    | .definition => (if (if x.hasEstablished then true else x.hasDesignated) then x.hasProvinceUnder672_38 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_REVIEW_BOARD.Findings) : Prop :=
  ((x.hasEstablished = true) ∨ (x.hasDesignated = true)) ∧ (x.hasProvinceUnder672_38 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_REVIEW_BOARD.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_REVIEW_BOARD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_REVIEW_BOARD] <;> grind

end CC_672_1_REVIEW_BOARD

namespace CC_672_1_NCR_VERDICT

structure Findings where
  p1 : Bool -- The accused committed the act or made the omission forming the basis of the charged offence.
  p2 : Bool -- The accused is not criminally responsible on account of mental disorder.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed the act or made the omission forming the basis of the charged offence." then x.p1 else
  if label = "The accused is not criminally responsible on account of mental disorder." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_NCR_VERDICT.statement =
      "In Part XX.1, this verdict finds that the accused committed the act or made the omission forming the basis of the charged offence and is not criminally responsible on account of mental disorder." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_NCR_VERDICT.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_NCR_VERDICT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_NCR_VERDICT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_NCR_VERDICT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_NCR_VERDICT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_NCR_VERDICT, lookup] <;> grind

end CC_672_1_NCR_VERDICT

namespace CC_672_1_AG_REFERENCE

structure Findings where
  p1 : Bool -- The provision is applied in respect of a territory, or the proceedings are commenced at the instance of the Government of Canada and conducted by it or on its behalf.
  p2 : Bool -- The reference appears in subsection 672.5(3) or (5), 672.86(2) or (2.1), 672.88(2) or 672.89(2). The additional reference is paragraph 672.86(1)(b) in English and subsection 672.86(1) in French.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The provision is applied in respect of a territory, or the proceedings are commenced at the instance of the Government of Canada and conducted by it or on its behalf." then x.p1 else
  if label = "The reference appears in subsection 672.5(3) or (5), 672.86(2) or (2.1), 672.88(2) or 672.89(2). The additional reference is paragraph 672.86(1)(b) in English and subsection 672.86(1) in French." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_AG_REFERENCE.statement =
      "In respect of a territory, or proceedings commenced at the instance of the Government of Canada and conducted by it or on its behalf, the listed references to a provincial Attorney General are read as references to the Attorney General of Canada. The common citations are subsections 672.5(3) and (5), 672.86(2) and (2.1), 672.88(2) and 672.89(2). For the remaining consent reference, English names paragraph 672.86(1)(b) and French names subsection 672.86(1) and expressly includes the lawful deputy. The Code's section 2 Attorney General definition remains relevant with its own conditions. Cases turning solely on the difference in wider French designation or deputy wording remain outside this encoding." then
    match CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_AG_REFERENCE.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_AG_REFERENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_AG_REFERENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_AG_REFERENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_AG_REFERENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderDefinitions.rule_CC_672_1_AG_REFERENCE, lookup] <;> grind

end CC_672_1_AG_REFERENCE

end CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning

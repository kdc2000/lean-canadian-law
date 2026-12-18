import CaLaw.Rules.AlternativeMeasuresA

/-! cc-alternative-measures-a. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.AlternativeMeasuresAMeaning
open CaLaw.Rules

namespace CC_715_44_ALTMEAS

structure Findings where
  hasAdult : Bool
  hasAllegedOffence : Bool
  hasJudicialProcess : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_ALTMEAS.statement =
      "Alternative measures are measures other than judicial proceedings under this Act applicable in respect of a person aged 18 or older alleged to have committed an offence." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_ALTMEAS.kind with
    | .definition => (if (if x.hasAdult then x.hasAllegedOffence else false) then (!x.hasJudicialProcess) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_ALTMEAS.Findings) : Prop :=
  (x.hasAdult = true) ∧ (x.hasAllegedOffence = true) ∧ ¬ (x.hasJudicialProcess = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_ALTMEAS.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_ALTMEAS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_ALTMEAS] <;> grind

end CC_715_44_ALTMEAS

namespace CC_715_44_RJ

structure Findings where
  hasOffenceHarm : Bool
  hasRepairIndividualOrRelationship : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_RJ.statement =
      "Restorative justice, in respect of the criminal justice system, is an approach to justice seeking to repair harm caused by an offence to individuals and their relationships." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_RJ.kind with
    | .definition => (if x.hasOffenceHarm then x.hasRepairIndividualOrRelationship else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJ.Findings) : Prop :=
  (x.hasOffenceHarm = true) ∧ (x.hasRepairIndividualOrRelationship = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJ.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJ.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_RJ] <;> grind

end CC_715_44_RJ

namespace CC_715_44_RJP

structure Findings where
  hasEligibleParticipant : Bool
  hasDirect : Bool
  hasIndirect : Bool
  hasSeeksRepair : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_RJP.statement =
      "A restorative justice process provides an opportunity for a person alleged to have committed an offence, an offender, a victim or community members, as the case may be, to communicate directly or indirectly about causes, circumstances and impacts of an offence or alleged offence to seek a resolution repairing the harm caused." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_RJP.kind with
    | .definition => (if (if x.hasEligibleParticipant then (if x.hasDirect then true else x.hasIndirect) else false) then x.hasSeeksRepair else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJP.Findings) : Prop :=
  (x.hasEligibleParticipant = true) ∧ ((x.hasDirect = true) ∨ (x.hasIndirect = true)) ∧ (x.hasSeeksRepair = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJP.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_44_RJP] <;> grind

end CC_715_44_RJP

namespace CC_715_45_1

structure Findings where
  hasRespectForLaw : Bool
  hasJustPeacefulSafeSociety : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_45_1.statement =
      "The Part's purpose is to contribute to respect for law and maintain a just, peaceful and safe society through accountability for the offence, responsibility and acknowledgement of harm to the victim and community, repair, rehabilitation, reintegration and prevention of further harm and criminal-system involvement." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_45_1.kind with
    | .definition => (if x.hasRespectForLaw then x.hasJustPeacefulSafeSociety else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_45_1.Findings) : Prop :=
  (x.hasRespectForLaw = true) ∧ (x.hasJustPeacefulSafeSociety = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_45_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_45_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_45_1] <;> grind

end CC_715_45_1

namespace CC_715_46_1

structure Findings where
  hasResourcePriority : Bool
  hasPublicSafetyRisk : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_46_1.statement =
      "The Part's principles concern prioritizing public-safety-risk offences for judicial resources; timely intervention addressing underlying circumstances; victims' and society's interests; and the personal circumstances and characteristics of the person alleged to have committed the offence or the offender and of the victim, as the case may be, with particular attention to the needs of Aboriginal and Black persons." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_46_1.kind with
    | .definition => (if x.hasResourcePriority then x.hasPublicSafetyRisk else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_46_1.Findings) : Prop :=
  (x.hasResourcePriority = true) ∧ (x.hasPublicSafetyRisk = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_46_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_46_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_46_1] <;> grind

end CC_715_46_1

namespace CC_715_47_1

structure Findings where
  p1 : Bool -- It is appropriate in the circumstances and does not pose a risk to the safety of the public

def lookup (x : Findings) (label : String) : Bool :=
  if label = "It is appropriate in the circumstances and does not pose a risk to the safety of the public" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_1.statement =
      "When appropriate in the circumstances and without risk to public safety, a police officer must, instead of proceeding with the laying of an information, consider taking no further action, issuing a warning, or, with the person's consent, referring them to a program or to an agency or another service provider in the community that may assist them or, if authorized, to an alternative measure. In performing that consideration, the officer takes into account the interests of the victim, society and the person alleged to have committed the offence and has regard to the purpose and principles in sections 715.45 and 715.46." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_1.kind with
    | .duty => CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_1, lookup] <;> grind

end CC_715_47_1

namespace CC_715_47_2

structure Findings where
  hasPoliceOmission : Bool
  hasInvalidityClaimOnly : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_2.statement =
      "Failure by a police officer to consider subsection (1) options does not invalidate a subsequent charge for the offence." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_2.kind with
    | .saving => (if x.hasPoliceOmission then x.hasInvalidityClaimOnly else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_2.Findings) : Prop :=
  (x.hasPoliceOmission = true) ∧ (x.hasInvalidityClaimOnly = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_47_2] <;> grind

end CC_715_47_2

namespace CC_715_48_1

structure Findings where
  p1 : Bool -- It is appropriate in the circumstances and does not pose a risk to the safety of the public

def lookup (x : Findings) (label : String) : Bool :=
  if label = "It is appropriate in the circumstances and does not pose a risk to the safety of the public" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_1.statement =
      "When appropriate in the circumstances and without risk to public safety, before commencing or continuing judicial proceedings, a prosecutor must consider issuing a warning or, with the person's consent, referring them to a program or to an agency or another service provider in the community that may assist them or to an alternative measure. In performing that consideration, the prosecutor takes into account the interests of the victim, society and the person alleged to have committed the offence and has regard to the purpose and principles in sections 715.45 and 715.46." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_1.kind with
    | .duty => CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_1, lookup] <;> grind

end CC_715_48_1

namespace CC_715_48_2

structure Findings where
  hasProsecutorOmission : Bool
  hasInvalidityClaimOnly : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_2.statement =
      "Failure by a prosecutor to consider subsection (1) options does not invalidate proceedings for the offence." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_2.kind with
    | .saving => (if x.hasProsecutorOmission then x.hasInvalidityClaimOnly else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_2.Findings) : Prop :=
  (x.hasProsecutorOmission = true) ∧ (x.hasInvalidityClaimOnly = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_48_2] <;> grind

end CC_715_48_2

namespace CC_715_49_1

structure Findings where
  p1 : Bool -- The measure is part of a program authorized by the Attorney General or delegate, or by a person or class designated by a provincial lieutenant governor in council
  p2 : Bool -- The decision-maker is satisfied it is appropriate having regard to the person's needs and victim and society interests
  p3 : Bool -- The informed person fully and freely consents
  p4 : Bool -- The person was advised before consenting of the right to counsel
  p5 : Bool -- The person accepts responsibility for the act or omission
  p6 : Bool -- The Attorney General or agent is of the opinion there is sufficient evidence to prosecute
  p7 : Bool -- The prosecution is not barred at law

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The measure is part of a program authorized by the Attorney General or delegate, or by a person or class designated by a provincial lieutenant governor in council" then x.p1 else
  if label = "The decision-maker is satisfied it is appropriate having regard to the person's needs and victim and society interests" then x.p2 else
  if label = "The informed person fully and freely consents" then x.p3 else
  if label = "The person was advised before consenting of the right to counsel" then x.p4 else
  if label = "The person accepts responsibility for the act or omission" then x.p5 else
  if label = "The Attorney General or agent is of the opinion there is sufficient evidence to prosecute" then x.p6 else
  if label = "The prosecution is not barred at law" then x.p7 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_49_1.statement =
      "Alternative measures may be used only if all statutory program, appropriateness, consent, advice, responsibility, evidentiary and prosecution-bar conditions are met." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_49_1.kind with
    | .applicationGate => CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_49_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_49_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true) ∧ (x.p7 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_49_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_49_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_49_1, lookup] <;> grind

end CC_715_49_1

namespace CC_715_5_1

structure Findings where
  hasDeniesInvolvement : Bool
  hasWantsCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_5_1.statement =
      "Alternative measures must not be used for a person who denies participation or involvement in the commission of the offence, or wishes to have any charge dealt with by a court." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_5_1.kind with
    | .prohibition => (if x.hasDeniesInvolvement then true else x.hasWantsCourt)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_5_1.Findings) : Prop :=
  ((x.hasDeniesInvolvement = true) ∨ (x.hasWantsCourt = true))

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_5_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_5_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_5_1] <;> grind

end CC_715_5_1

namespace CC_715_51_1

structure Findings where
  p1 : Bool -- The admission, confession or statement recognizes responsibility for a given act or omission
  p2 : Bool -- The admission, confession or statement was made as a condition of dealing with the person by alternative measures

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The admission, confession or statement recognizes responsibility for a given act or omission" then x.p1 else
  if label = "The admission, confession or statement was made as a condition of dealing with the person by alternative measures" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_51_1.statement =
      "A qualifying admission, confession or statement made as a condition of alternative measures is inadmissible against the person in civil or criminal proceedings." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_51_1.kind with
    | .prohibition => CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_51_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_51_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_51_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_51_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_51_1, lookup] <;> grind

end CC_715_51_1

namespace CC_715_52_1

structure Findings where
  hasMeasuresUsed : Bool
  hasProposedProceedings : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_1.statement =
      "The use of alternative measures in respect of a person alleged to have committed an offence is not a bar to proceedings against that person under this Act." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_1.kind with
    | .saving => (if x.hasMeasuresUsed then x.hasProposedProceedings else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_1.Findings) : Prop :=
  (x.hasMeasuresUsed = true) ∧ (x.hasProposedProceedings = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_1] <;> grind

end CC_715_52_1

namespace CC_715_52_2

structure Findings where
  p1 : Bool -- A charge is laid against the person alleged to have committed the offence in respect of that offence
  p2 : Bool -- The court is satisfied on a balance of probabilities of total compliance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A charge is laid against the person alleged to have committed the offence in respect of that offence" then x.p1 else
  if label = "The court is satisfied on a balance of probabilities of total compliance" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_2.statement =
      "If a charge is laid against the person in respect of the offence and the court is satisfied on a balance of probabilities that the person totally complied with alternative-measure terms and conditions, the court must dismiss the charge." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_2.kind with
    | .duty => CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_2, lookup] <;> grind

end CC_715_52_2

namespace CC_715_52_3

structure Findings where
  p1 : Bool -- A charge is laid against the person alleged to have committed the offence in respect of that offence
  p2 : Bool -- The court is satisfied on a balance of probabilities that the person partially complied with the terms and conditions of the alternative measures
  p3 : Bool -- The court is of the opinion that prosecution would be unfair having regard to the circumstances and the person's compliance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A charge is laid against the person alleged to have committed the offence in respect of that offence" then x.p1 else
  if label = "The court is satisfied on a balance of probabilities that the person partially complied with the terms and conditions of the alternative measures" then x.p2 else
  if label = "The court is of the opinion that prosecution would be unfair having regard to the circumstances and the person's compliance" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_3.statement =
      "If a charge is laid against the person in respect of the offence and the court is satisfied on a balance of probabilities that the person partially complied with the terms and conditions of the alternative measures, the court may dismiss the charge if prosecution would be unfair having regard to the circumstances and the person's compliance." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_3.kind with
    | .power => CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_3.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_3, lookup] <;> grind

end CC_715_52_3

namespace CC_715_52_4

structure Findings where
  hasInformationLaid : Bool
  hasIndependentBar : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_4.statement =
      "Subject to subsection (1), this Part does not prevent any person from laying an information, obtaining the issue or confirmation of any process, or proceeding with prosecution of an offence according to law." then
    match CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_4.kind with
    | .saving => (if x.hasInformationLaid then (!x.hasIndependentBar) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_4.Findings) : Prop :=
  (x.hasInformationLaid = true) ∧ ¬ (x.hasIndependentBar = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_4.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresA.rule_CC_715_52_4] <;> grind

end CC_715_52_4

end CaLaw.Semantics.AlternativeMeasuresAMeaning

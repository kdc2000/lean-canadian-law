import CaLaw.Rules.AlternativeMeasuresB

/-! cc-alternative-measures-b. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.AlternativeMeasuresBMeaning
open CaLaw.Rules

namespace CC_715_44_ALTMEAS

structure Findings where
  hasAdult : Bool
  hasAllegedOffence : Bool
  hasJudicialProcess : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_ALTMEAS.statement =
      "The following definition applies in this Part: alternative measures means measures other than judicial proceedings under this Act that are applicable in respect of a person who is 18 years of age or older and is alleged to have committed an offence." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_ALTMEAS.kind with
    | .definition => (if (if x.hasAdult then x.hasAllegedOffence else false) then (!x.hasJudicialProcess) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_ALTMEAS.Findings) : Prop :=
  (x.hasAdult = true) ∧ (x.hasAllegedOffence = true) ∧ ¬ (x.hasJudicialProcess = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_ALTMEAS.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_ALTMEAS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_ALTMEAS] <;> grind

end CC_715_44_ALTMEAS

namespace CC_715_44_RJ

structure Findings where
  hasOffenceHarm : Bool
  hasRepairIndividualOrRelationship : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_RJ.statement =
      "The following definition applies in this Part: restorative justice, in respect of the criminal justice system, means an approach to justice that seeks to repair the harm caused by an offence to individuals and their relationships." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_RJ.kind with
    | .definition => (if x.hasOffenceHarm then x.hasRepairIndividualOrRelationship else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJ.Findings) : Prop :=
  (x.hasOffenceHarm = true) ∧ (x.hasRepairIndividualOrRelationship = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJ.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJ.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_RJ] <;> grind

end CC_715_44_RJ

namespace CC_715_44_RJP

structure Findings where
  hasEligibleParticipant : Bool
  hasDirect : Bool
  hasIndirect : Bool
  hasSeeksRepair : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_RJP.statement =
      "The following definition applies in this Part: restorative justice process means a process that provides an opportunity for a person alleged to have committed an offence, an offender, a victim or members of a community, as the case may be, to communicate, directly or indirectly, about the causes, circumstances and impacts of an offence or alleged offence in order to seek a resolution to repair the harm caused." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_RJP.kind with
    | .definition => (if (if x.hasEligibleParticipant then (if x.hasDirect then true else x.hasIndirect) else false) then x.hasSeeksRepair else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJP.Findings) : Prop :=
  (x.hasEligibleParticipant = true) ∧ ((x.hasDirect = true) ∨ (x.hasIndirect = true)) ∧ (x.hasSeeksRepair = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJP.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_44_RJP] <;> grind

end CC_715_44_RJP

namespace CC_715_53_1

structure Findings where
  hasRestorativeProcess : Bool
  hasAdditionalPrinciples : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_53_1.statement =
      "The following additional principles apply to the use of restorative justice processes: they prioritize acknowledgement and acceptance by the person alleged to have committed an offence or the offender of responsibility for harm caused to victims and communities and repair of that harm; they are voluntary, require participants' full and free consent, and permit withdrawal at any time; they consider participant safety and security and seek to prevent further harm; they are based on courtesy, compassion and respect, including respect for every participant's dignity; they foster meaningful participation by those affected, including victims, persons alleged to have committed an offence and offenders and their communities; they enable open and honest communication and an active role for participants in deciding how to address needs as they perceive them; and they provide opportunities for understanding, healing and change and contribute to victims' restoration and recovery and to the rehabilitation and reintegration of persons alleged to have committed an offence or offenders." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_53_1.kind with
    | .definition => (if x.hasRestorativeProcess then x.hasAdditionalPrinciples else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_53_1.Findings) : Prop :=
  (x.hasRestorativeProcess = true) ∧ (x.hasAdditionalPrinciples = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_53_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_53_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_53_1] <;> grind

end CC_715_53_1

namespace CC_715_54_1

structure Findings where
  hasCriminalJusticeStage : Bool
  hasRestorativeProcess : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_1.statement =
      "A restorative justice process may be used at any stage of a criminal justice process, including as an alternative measure." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_1.kind with
    | .permission => (if x.hasCriminalJusticeStage then x.hasRestorativeProcess else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_1.Findings) : Prop :=
  (x.hasCriminalJusticeStage = true) ∧ (x.hasRestorativeProcess = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_1] <;> grind

end CC_715_54_1

namespace CC_715_54_2

structure Findings where
  hasMediation : Bool
  hasDialogue : Bool
  hasRestorativePurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_2.statement =
      "A restorative justice process may take various forms, including mediation or dialogue between the victim and the person alleged to have committed an offence or the offender, a restorative conference, or a sentencing circle." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_2.kind with
    | .permission => (if (if x.hasMediation then true else x.hasDialogue) then x.hasRestorativePurpose else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_2.Findings) : Prop :=
  ((x.hasMediation = true) ∨ (x.hasDialogue = true)) ∧ (x.hasRestorativePurpose = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_2] <;> grind

end CC_715_54_2

namespace CC_715_54_3

structure Findings where
  hasRestorativeProcess : Bool
  hasAsAlternativeMeasure : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_3.statement =
      "For greater certainty, sections 715.49 to 715.52 apply when a restorative justice process is used as an alternative measure under this Part." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_3.kind with
    | .definition => (if x.hasRestorativeProcess then x.hasAsAlternativeMeasure else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_3.Findings) : Prop :=
  (x.hasRestorativeProcess = true) ∧ (x.hasAsAlternativeMeasure = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_3.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_54_3] <;> grind

end CC_715_54_3

namespace CC_715_55_1

structure Findings where
  p1 : Bool -- The conference is convened on request or on the convenor's own initiative
  p2 : Bool -- A prosecutor, the person alleged to have committed the offence or the offender, and any other person who could assist with the objectives in subsection 715.55(2) participate in the conference

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conference is convened on request or on the convenor's own initiative" then x.p1 else
  if label = "A prosecutor, the person alleged to have committed the offence or the offender, and any other person who could assist with the objectives in subsection 715.55(2) participate in the conference" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_1.statement =
      "A judge, justice or person authorized under the rules and practices referred to in subsection 715.55(3) may, on request or on their own initiative, convene or cause a conference to be convened in which a prosecutor, the person alleged to have committed the offence or the offender, and any other person who could assist with the objectives in subsection 715.55(2) participate." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_1.kind with
    | .power => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_1, lookup] <;> grind

end CC_715_55_1

namespace CC_715_55_2

structure Findings where
  hasConference : Bool
  hasFacilitationObjective : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_2.statement =
      "A conference has the objective, among other things, of facilitating the use of alternative measures or restorative justice processes for the person and, where appropriate, making recommendations about resolution options, treatment plans, counselling, and health and social services." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_2.kind with
    | .definition => (if x.hasConference then x.hasFacilitationObjective else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_2.Findings) : Prop :=
  (x.hasConference = true) ∧ (x.hasFacilitationObjective = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_2] <;> grind

end CC_715_55_2

namespace CC_715_55_3

structure Findings where
  p1 : Bool -- The conference is not convened or caused to be convened by a judge or justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conference is not convened or caused to be convened by a judge or justice" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_3.statement =
      "The Attorney General or designated minister may establish rules and practices for convening and conducting conferences, except conferences convened or caused to be convened by a judge or justice." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_3.kind with
    | .power => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_3.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_3, lookup] <;> grind

end CC_715_55_3

namespace CC_715_55_4

structure Findings where
  p1 : Bool -- Rules and practices have been established under subsection 715.55(3) in the province or territory
  p2 : Bool -- The conference is one to which those rules and practices apply

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Rules and practices have been established under subsection 715.55(3) in the province or territory" then x.p1 else
  if label = "The conference is one to which those rules and practices apply" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_4.statement =
      "In a province or territory where rules and practices are established under subsection 715.55(3), a conference to which those rules and practices apply must be convened and conducted in accordance with them." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_4.kind with
    | .duty => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_4.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_55_4, lookup] <;> grind

end CC_715_55_4

namespace CC_715_56_1

structure Findings where
  p1 : Bool -- The person has been issued a warning or a referral under section 715.47 or 715.48
  p2 : Bool -- The application gate applies regardless of the degree of the person's compliance with the alternative-measures terms and conditions

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person has been issued a warning or a referral under section 715.47 or 715.48" then x.p1 else
  if label = "The application gate applies regardless of the degree of the person's compliance with the alternative-measures terms and conditions" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_56_1.statement =
      "Sections 715.57 to 715.6 apply only to a person issued a warning or referral under section 715.47 or 715.48, regardless of the person's compliance with the alternative-measures terms and conditions." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_56_1.kind with
    | .applicationGate => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_56_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_56_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_56_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_56_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_56_1, lookup] <;> grind

end CC_715_56_1

namespace CC_715_57_1

structure Findings where
  p1 : Bool -- The police officer issues a warning or makes a referral under section 715.47

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The police officer issues a warning or makes a referral under section 715.47" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_57_1.statement =
      "The police officer must keep a record of the warning or referral made under section 715.47, including the identity of the person warned or referred." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_57_1.kind with
    | .duty => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_57_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_57_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_57_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_57_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_57_1, lookup] <;> grind

end CC_715_57_1

namespace CC_715_58_1

structure Findings where
  p1 : Bool -- The police force is responsible for the investigation of the offence or participates in the investigation

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The police force is responsible for the investigation of the offence or participates in the investigation" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_1.statement =
      "A police force responsible for, or participating in, an offence investigation may keep a record relating to an offence alleged to have been committed by a person, including original or copied fingerprints or photographs of that person." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_1.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_1, lookup] <;> grind

end CC_715_58_1

namespace CC_715_58_2

structure Findings where
  p1 : Bool -- The information is contained in a record kept under section 715.58
  p2 : Bool -- Disclosure is necessary in conducting an offence investigation

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is contained in a record kept under section 715.58" then x.p1 else
  if label = "Disclosure is necessary in conducting an offence investigation" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_2.statement =
      "A peace officer may disclose to any person information in a record kept under section 715.58 that is necessary to disclose in conducting an offence investigation." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_2.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_2, lookup] <;> grind

end CC_715_58_2

namespace CC_715_58_3

structure Findings where
  p1 : Bool -- The disclosure is to an insurance company to investigate a claim arising out of an offence committed or alleged to have been committed by the person to whom the record relates

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The disclosure is to an insurance company to investigate a claim arising out of an offence committed or alleged to have been committed by the person to whom the record relates" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_3.statement =
      "A peace officer may disclose to an insurance company information in a record kept under section 715.58 to investigate a claim arising out of an offence committed or alleged to have been committed by the person to whom the record relates." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_3.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_3.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_58_3, lookup] <;> grind

end CC_715_58_3

namespace CC_715_59_1

structure Findings where
  p1 : Bool -- The information was obtained by the department or agency for one of the three purposes listed in subsection 715.59(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information was obtained by the department or agency for one of the three purposes listed in subsection 715.59(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_1.statement =
      "A department or agency of a government in Canada may keep records containing information it obtained for an investigation of an offence alleged to have been committed by a person, for proceedings against a person under this Act, or as a result of alternative measures used to deal with a person." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_1.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_1.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_1, lookup] <;> grind

end CC_715_59_1

namespace CC_715_59_2

structure Findings where
  p1 : Bool -- The information was obtained as a result of alternative measures used to deal with a person alleged to have committed an offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information was obtained as a result of alternative measures used to deal with a person alleged to have committed an offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_2.statement =
      "A person or organization may keep records containing information obtained as a result of alternative measures used to deal with a person alleged to have committed an offence." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_2.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_59_2, lookup] <;> grind

end CC_715_59_2

namespace CC_715_6_1_A

structure Findings where
  p1 : Bool -- The information is in a record kept under sections 715.57 to 715.59
  p2 : Bool -- The purpose relates to proceedings concerning an offence committed or alleged to have been committed by the person to whom the record relates

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is in a record kept under sections 715.57 to 715.59" then x.p1 else
  if label = "The purpose relates to proceedings concerning an offence committed or alleged to have been committed by the person to whom the record relates" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_A.statement =
      "Information in a record kept under sections 715.57 to 715.59 may be made available to any judge or court for a purpose relating to proceedings concerning offences committed or alleged to have been committed by the person to whom the record relates." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_A.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_A, lookup] <;> grind

end CC_715_6_1_A

namespace CC_715_6_1_B

structure Findings where
  p1 : Bool -- The information is in a record kept under sections 715.57 to 715.59
  p2 : Bool -- The information is made available for either of the investigation purposes in subparagraph 715.6(1)(b)(i) or any purpose related to administration of the case to which the record relates under subparagraph 715.6(1)(b)(ii)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is in a record kept under sections 715.57 to 715.59" then x.p1 else
  if label = "The information is made available for either of the investigation purposes in subparagraph 715.6(1)(b)(i) or any purpose related to administration of the case to which the record relates under subparagraph 715.6(1)(b)(ii)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_B.statement =
      "Information in a record kept under sections 715.57 to 715.59 may be made available to a peace officer for (i) investigating an offence the person is suspected on reasonable grounds of having committed, or an offence in respect of which the person has been arrested or charged; or (ii) any purpose related to administration of the case to which the record relates." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_B.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_B, lookup] <;> grind

end CC_715_6_1_B

namespace CC_715_6_1_C

structure Findings where
  p1 : Bool -- The recipient is engaged in administering alternative measures in respect of the person or preparing a report in respect of that person as required under this Act

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The recipient is engaged in administering alternative measures in respect of the person or preparing a report in respect of that person as required under this Act" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_C.statement =
      "Information in a record kept under sections 715.57 to 715.59 may be made available to a member of a department or agency of a government in Canada, or its agent, engaged in administering alternative measures in respect of the person or preparing a report in respect of that person as required under this Act." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_C.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_C, lookup] <;> grind

end CC_715_6_1_C

namespace CC_715_6_1_D

structure Findings where
  p1 : Bool -- A judge of a court deems the person or class to have a valid interest in the record
  p2 : Bool -- Disclosure is limited to the extent directed by the judge
  p3 : Bool -- The judge is satisfied disclosure is desirable in the public interest for research or statistical purposes or in the interest of the proper administration of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge of a court deems the person or class to have a valid interest in the record" then x.p1 else
  if label = "Disclosure is limited to the extent directed by the judge" then x.p2 else
  if label = "The judge is satisfied disclosure is desirable in the public interest for research or statistical purposes or in the interest of the proper administration of justice" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_D.statement =
      "Information in a record kept under sections 715.57 to 715.59 may be made available to any other person, or any person within a class of persons, deemed by a judge of a court to have a valid interest, to the extent directed by the judge, if disclosure is desirable in the public interest for research or statistical purposes or in the interest of the proper administration of justice." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_D.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_D.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_1_D, lookup] <;> grind

end CC_715_6_1_D

namespace CC_715_6_2

structure Findings where
  p1 : Bool -- The information does not include the identity of the person to whom the record relates
  p2 : Bool -- The recipient is engaged in assessing and monitoring the use of alternative measures
  p3 : Bool -- The recipient is engaged in assessing the effectiveness of alternative measures

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information does not include the identity of the person to whom the record relates" then x.p1 else
  if label = "The recipient is engaged in assessing and monitoring the use of alternative measures" then x.p2 else
  if label = "The recipient is engaged in assessing the effectiveness of alternative measures" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_2.statement =
      "Information in a record, other than the identity of the person to whom it relates, may be made available to a member of a department or agency of a government in Canada, or its agent, engaged in assessing and monitoring the use of alternative measures and assessing their effectiveness, including for research or statistical purposes." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_2.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_2, lookup] <;> grind

end CC_715_6_2

namespace CC_715_6_3_P

structure Findings where
  p1 : Bool -- A record is made available for inspection to the person under subparagraph 715.6(1)(d)(i)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A record is made available for inspection to the person under subparagraph 715.6(1)(d)(i)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_P.statement =
      "A person to whom a record is made available for inspection under subparagraph 715.6(1)(d)(i) may subsequently disclose information in the record." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_P.kind with
    | .permission => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_P.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_P.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_P.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_P.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_P, lookup] <;> grind

end CC_715_6_3_P

namespace CC_715_6_3_X

structure Findings where
  p1 : Bool -- The proposed disclosure is in a form that would reasonably be expected to identify the person to whom the record relates

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proposed disclosure is in a form that would reasonably be expected to identify the person to whom the record relates" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_X.statement =
      "That person may not subsequently disclose the information in a form that would reasonably be expected to identify the person to whom it relates." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_X.kind with
    | .prohibition => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_X.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_X.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_X.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_X.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_3_X, lookup] <;> grind

end CC_715_6_3_X

namespace CC_715_6_4

structure Findings where
  hasEligibleForRecord : Bool
  hasInformationFromRecord : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_4.statement =
      "A person to whom a record may be made available under section 715.6 may be given information contained in it and a copy of any part of it." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_4.kind with
    | .permission => (if x.hasEligibleForRecord then x.hasInformationFromRecord else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_4.Findings) : Prop :=
  (x.hasEligibleForRecord = true) ∧ (x.hasInformationFromRecord = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_4.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_4] <;> grind

end CC_715_6_4

namespace CC_715_6_5

structure Findings where
  p1 : Bool -- The evidence is offered to prove prior offending behaviour in proceedings before a court concerning the individual

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is offered to prove prior offending behaviour in proceedings before a court concerning the individual" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_5.statement =
      "Evidence that an individual received a warning or referral, that a police officer took no further action about an offence, or of the offence itself is inadmissible to prove the individual's prior offending behaviour in court proceedings concerning that individual." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_5.kind with
    | .prohibition => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_5.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_5, lookup] <;> grind

end CC_715_6_5

namespace CC_715_6_6

structure Findings where
  p1 : Bool -- More than two years have elapsed after the end of the period during which the alternative measure was applied

def lookup (x : Findings) (label : String) : Bool :=
  if label = "More than two years have elapsed after the end of the period during which the alternative measure was applied" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_6.statement =
      "A record kept under sections 715.57 to 715.59 may not be introduced into evidence more than two years after the end of the period during which the alternative measure was applied, except for the purposes set out in paragraph 721(3)(c)." then
    match CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_6.kind with
    | .prohibition => CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_6.Findings) :
    reference x ↔ CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AlternativeMeasuresB.rule_CC_715_6_6, lookup] <;> grind

end CC_715_6_6

end CaLaw.Semantics.AlternativeMeasuresBMeaning

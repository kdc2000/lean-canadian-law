import CaLaw.Rules.PartiesDefences

/-! Scoped correspondence for cc-parties-defences. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.PartiesDefencesGates
open CaLaw.Rules

namespace CC_2_ORG

structure Findings where
  listedBody : Bool
  association : Bool
  commonPurpose : Bool
  operationalStructure : Bool
  publicHoldingOut : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_2_ORG.statement =
      "In the Criminal Code, “organization” means (a) a public body, body corporate, society, company, firm, partnership, trade union or municipality, or (b) an association of persons that is created for a common purpose, has an operational structure, and holds itself out to the public as an association of persons." then
    match CaLaw.Rules.PartiesDefences.rule_CC_2_ORG.kind with
    | .definition => (x.association && x.commonPurpose && x.operationalStructure && x.publicHoldingOut) || x.listedBody
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_ORG.Findings) : Prop :=
  (x.listedBody = true) ∨ ((x.association = true) ∧ (x.commonPurpose = true) ∧ (x.operationalStructure = true) ∧ (x.publicHoldingOut = true))

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_ORG.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_2_ORG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_2_ORG] <;> grind

end CC_2_ORG

namespace CC_2_REP

structure Findings where
  director : Bool
  partner : Bool
  employee : Bool
  member : Bool
  agent : Bool
  contractor : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_2_REP.statement =
      "In the Criminal Code, “representative”, in respect of an organization, means a director, partner, employee, member, agent or contractor of the organization." then
    match CaLaw.Rules.PartiesDefences.rule_CC_2_REP.kind with
    | .definition => x.contractor || x.agent || x.member || x.employee || x.partner || x.director
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_REP.Findings) : Prop :=
  (x.director = true) ∨ (x.partner = true) ∨ (x.employee = true) ∨ (x.member = true) ∨ (x.agent = true) ∨ (x.contractor = true)

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_REP.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_2_REP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_2_REP] <;> grind

end CC_2_REP

namespace CC_2_SO

structure Findings where
  representative : Bool
  policyRole : Bool
  managesImportantAspect : Bool
  listedCorporateOfficer : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_2_SO.statement =
      "In the Criminal Code, “senior officer” means a representative who plays an important role in the establishment of an organization's policies or is responsible for managing an important aspect of the organization's activities and, in the case of a body corporate, includes a director, its chief executive officer and its chief financial officer." then
    match CaLaw.Rules.PartiesDefences.rule_CC_2_SO.kind with
    | .definition => (x.policyRole || x.managesImportantAspect || x.listedCorporateOfficer) && x.representative
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_SO.Findings) : Prop :=
  (x.representative = true) ∧ ((x.policyRole = true) ∨ (x.managesImportantAspect = true) ∨ (x.listedCorporateOfficer = true))

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_SO.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_2_SO.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_2_SO] <;> grind

end CC_2_SO

namespace CC_2_WPN

structure Findings where
  firearm : Bool
  used : Bool
  designed : Bool
  intended : Bool
  deathOrInjury : Bool
  threatOrIntimidation : Bool
  specifiedSectionRestraint : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_2_WPN.statement =
      "In the Criminal Code, “weapon” means any thing used, designed to be used or intended for use in causing death or injury to any person, or for the purpose of threatening or intimidating any person, and, without restricting the generality of the foregoing, includes a firearm; for the purposes of sections 88, 267 and 272 it also includes any thing used, designed to be used or intended for use in binding or tying up a person against their will. External gap: 'firearm' (s. 2) is not encoded in this slice." then
    match CaLaw.Rules.PartiesDefences.rule_CC_2_WPN.kind with
    | .definition => (x.deathOrInjury && (x.used || x.designed || x.intended)) || (x.threatOrIntimidation && (x.used || x.designed || x.intended)) || x.firearm || x.specifiedSectionRestraint
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_WPN.Findings) : Prop :=
  (x.firearm = true) ∨ (((x.used = true) ∨ (x.designed = true) ∨ (x.intended = true)) ∧ ((x.deathOrInjury = true) ∨ (x.threatOrIntimidation = true))) ∨ (x.specifiedSectionRestraint = true)

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_2_WPN.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_2_WPN.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_2_WPN] <;> grind

end CC_2_WPN

namespace CC_22_1_NEGL

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .offenceRequiresProofOfNegligence = true) ∧ (x.facts.contains .representativePartyWithinAuthority = true) ∧ (x.facts.contains .seniorOfficerMarkedlyDepartsStandardOfCare = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_22_1_NEGL x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_22_1_NEGL, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_22_1_NEGL

namespace CC_22_2_FAULT

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .offenceRequiresProofOfFaultOtherThanNegligence = true) ∧ (x.facts.contains .intentAtLeastInPartToBenefitOrganization = true) ∧ ((x.facts.contains .seniorOfficerPartyWithinAuthority = true) ∨ (x.facts.contains .seniorOfficerDirectsWorkOfRepresentatives = true) ∨ (x.facts.contains .seniorOfficerFailsToStopRepresentative = true))

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_22_2_FAULT x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_22_2_FAULT, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_22_2_FAULT

namespace CC_23_1

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .knowsOtherHasBeenPartyToOffence = true) ∧ (x.facts.contains .receivesComfortsOrAssistsToEnableEscape = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_23_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_23_1, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_23_1

namespace CC_23_1_FGC

structure Findings where
  coveredPartyConduct : Bool
  principalConvictable : Bool

/-- Interpret the definition in 23.1 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_23_1_FGC.statement =
      "For greater certainty, sections 21 to 23 (parties to offences, counselling, and accessory after the fact, encoded in pilot-cc and in this slice) apply in respect of an accused even though the person whom the accused aids or abets, counsels or procures, or receives, comforts or assists cannot be convicted of the offence. A scope provision, carried as a definition under docs/rule-shape.md. The non-conviction fact is carried in the notwithstanding edge, not as a condition: the sections apply generally, and the fact does not defeat them." then
    match CaLaw.Rules.PartiesDefences.rule_CC_23_1_FGC.kind with
    | .definition => x.coveredPartyConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_23_1_FGC.Findings) : Prop :=
  (x.coveredPartyConduct = true) ∧ ((x.principalConvictable = true) ∨ ¬ (x.principalConvictable = true))

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_23_1_FGC.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_23_1_FGC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_23_1_FGC] <;> grind

end CC_23_1_FGC

namespace CC_24_1

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .intentToCommitOffence = true) ∧ (x.facts.contains .actOrOmissionToCarryOutIntention = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_24_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_24_1, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_24_1

namespace CC_24_2

structure Findings where
  intentToCommit : Bool
  proximityQuestion : Bool

/-- Interpret the definition in 24(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_24_2.statement =
      "The question whether an act or omission by a person who has an intent to commit an offence is or is not mere preparation to commit the offence, and too remote to constitute an attempt to commit the offence, is a question of law." then
    match CaLaw.Rules.PartiesDefences.rule_CC_24_2.kind with
    | .definition => x.proximityQuestion && x.intentToCommit
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_24_2.Findings) : Prop :=
  (x.intentToCommit = true) ∧ (x.proximityQuestion = true)

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_24_2.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_24_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_24_2] <;> grind

end CC_24_2

namespace CC_33_1_1

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .offenceWithin33_1_3 = true) ∧ (x.facts.contains .lacksGeneralIntentOrVoluntarinessByExtremeIntoxication = true) ∧ (x.facts.contains .allOtherElementsOfOffencePresent = true) ∧ (x.facts.contains .markedDepartureBeforeExtremeIntoxication = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_33_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_33_1_1, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_33_1_1

namespace CC_33_1_2

structure Findings where
  assessingMarkedDeparture : Bool
  consumptionRiskInquiry : Bool

/-- Interpret the duty in 33.1(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_33_1_2.statement =
      "In determining whether the person departed markedly from the standard of care, the court must consider the objective foreseeability of the risk that the consumption of the intoxicating substances could cause extreme intoxication and lead the person to harm another person, and must also consider all relevant circumstances, including anything that the person did to avoid the risk." then
    match CaLaw.Rules.PartiesDefences.rule_CC_33_1_2.kind with
    | .duty => x.consumptionRiskInquiry && x.assessingMarkedDeparture
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_33_1_2.Findings) : Prop :=
  (x.assessingMarkedDeparture = true) ∧ (x.consumptionRiskInquiry = true)

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_33_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_33_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_33_1_2] <;> grind

end CC_33_1_2

namespace CC_33_1_3

structure Findings where
  federalOffence : Bool
  assaultElement : Bool
  interferenceElement : Bool
  threatElement : Bool

/-- Interpret the definition in 33.1(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_33_1_3.statement =
      "Section 33.1 applies in respect of an offence under the Criminal Code or any other Act of Parliament that includes as an element an assault or any other interference or threat of interference by a person with the bodily integrity of another person. This is a scope provision, carried as a definition under docs/rule-shape.md." then
    match CaLaw.Rules.PartiesDefences.rule_CC_33_1_3.kind with
    | .definition => (x.assaultElement || x.interferenceElement || x.threatElement) && x.federalOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_33_1_3.Findings) : Prop :=
  (x.federalOffence = true) ∧ ((x.assaultElement = true) ∨ (x.interferenceElement = true) ∨ (x.threatElement = true))

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_33_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_33_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_33_1_3] <;> grind

end CC_33_1_3

namespace CC_33_1_4

structure Findings where
  intoxication : Bool
  unawareOfConduct : Bool
  cannotControlConduct : Bool

/-- Interpret the definition in 33.1(4) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_33_1_4.statement =
      "In section 33.1, “extreme intoxication” means intoxication that renders a person unaware of, or incapable of consciously controlling, their behaviour." then
    match CaLaw.Rules.PartiesDefences.rule_CC_33_1_4.kind with
    | .definition => (x.intoxication && x.unawareOfConduct) || (x.intoxication && x.cannotControlConduct)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_33_1_4.Findings) : Prop :=
  (x.intoxication = true) ∧ ((x.unawareOfConduct = true) ∨ (x.cannotControlConduct = true))

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_33_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_33_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_33_1_4] <;> grind

end CC_33_1_4

namespace CC_34_2

structure Findings where
  assessingDefensiveReasonableness : Bool
  relevantCircumstance : Bool

/-- Interpret the duty in 34(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.PartiesDefences.rule_CC_34_2.statement =
      "In determining whether an act committed is reasonable in the circumstances for the s. 34(1) defence (encoded in pilot-cc, CC-34-1), the court shall consider the relevant circumstances of the person, the other parties and the act, including, but not limited to: the nature of the force or threat; the extent to which the use of force was imminent and whether there were other means available to respond to the potential use of force; the person's role in the incident; whether any party to the incident used or threatened to use a weapon; the size, age, gender and physical capabilities of the parties to the incident; the nature, duration and history of any relationship between the parties to the incident, including any prior use or threat of force and the nature of that force or threat; any history of interaction or communication between the parties to the incident; the nature and proportionality of the person's response to the use or threat of force; and whether the act committed was in response to a use or threat of force that the person knew was lawful. The factor list is the provision's whole content; how the factors weigh is case law and is not encoded." then
    match CaLaw.Rules.PartiesDefences.rule_CC_34_2.kind with
    | .duty => x.relevantCircumstance && x.assessingDefensiveReasonableness
    | _ => false
  else false

def reference (x : CaLaw.Semantics.PartiesDefencesGates.CC_34_2.Findings) : Prop :=
  (x.assessingDefensiveReasonableness = true) ∧ (x.relevantCircumstance = true)

theorem correct (x : CaLaw.Semantics.PartiesDefencesGates.CC_34_2.Findings) :
    reference x ↔ CaLaw.Semantics.PartiesDefencesGates.CC_34_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.PartiesDefences.rule_CC_34_2] <;> grind

end CC_34_2

namespace CC_35_1

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .beliefOnReasonableGroundsPeaceablePossession = true) ∧ (x.facts.contains .beliefOnReasonableGroundsOtherEnteringTakingOrDamaging = true) ∧ (x.facts.contains .actForPurposeOfPreventingOrRetaking = true) ∧ (x.facts.contains .actReasonableInCircumstances = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_35_1, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_35_1

namespace CC_35_2

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .possessorHasNoClaimOfRight = true) ∧ (x.facts.contains .otherEntitledToPossessionByLaw = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_35_2, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_35_2

namespace CC_35_3

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .otherActingUnderLawInAdministrationOrEnforcement = true) ∧ ¬ (x.facts.contains .beliefOnReasonableGroundsOtherActingUnlawfully = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_35_3, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_35_3

namespace CC_43

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .forceUsedByWayOfCorrection = true) ∧ (x.facts.contains .forceTowardPupilOrChildUnderCare = true) ∧ (x.facts.contains .forceDoesNotExceedReasonable = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_43 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_43, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_43

namespace CC_45

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .operationForBenefitOfPerson = true) ∧ (x.facts.contains .operationWithReasonableCareAndSkill = true) ∧ (x.facts.contains .reasonableToPerformOperation = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_45 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_45, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_45

namespace CC_46_4

def reference (x : CaLaw.Rules.CcPdCase) : Prop :=
  (x.facts.contains .treasonToConspire = true)

theorem correct (x : CaLaw.Rules.CcPdCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_46_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcPdCond, CaLaw.Rules.PartiesDefences.rule_CC_46_4, evalCcPdCond, ccPdFactHolds] <;> grind

end CC_46_4

end CaLaw.Semantics.PartiesDefencesGates

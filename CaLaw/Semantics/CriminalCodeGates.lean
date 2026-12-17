import Rules.CriminalCode

/-! Scoped correspondence for pilot-cc. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.CriminalCodeGates
open CaLaw.Rules

def evaluate (r : Rule) (x : CriminalCase) : Bool :=
  match r.criminalCond with
  | some condition => evalCriminalCond x condition
  | none => false

namespace CC_2_MD

structure Findings where
  codeContext : Bool
  diseaseOfMind : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_2_MD.statement =
      "In the Criminal Code, “mental disorder” means a disease of the mind." then
    match rule_CC_2_MD.kind with
    | .definition => x.diseaseOfMind && x.codeContext
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_2_MD.Findings) : Prop :=
  (x.codeContext = true) ∧ (x.diseaseOfMind = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_2_MD.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_2_MD.evaluate x = true := by
  simp [reference, evaluate, rule_CC_2_MD] <;> grind

end CC_2_MD

namespace CC_2_MV

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.drawnByNonMuscularPower = true) ∧ ¬ (x.actusReus.isRailwayEquipment = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_2_MV x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_2_MV, evalCriminalCond, criminalFactHolds] <;> grind

end CC_2_MV

namespace CC_2_IND

structure Findings where
  information : Bool
  countInInformation : Bool
  pleading : Bool
  record : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_2_IND.statement =
      "In the Criminal Code, “indictment” includes an information or a count in one, a plea, replication or other pleading, and any record." then
    match rule_CC_2_IND.kind with
    | .definition => x.record || x.pleading || x.information || x.countInInformation
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_2_IND.Findings) : Prop :=
  (x.information = true) ∨ (x.countInInformation = true) ∨ (x.pleading = true) ∨ (x.record = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_2_IND.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_2_IND.evaluate x = true := by
  simp [reference, evaluate, rule_CC_2_IND] <;> grind

end CC_2_IND

namespace CC_8_1

structure Findings where
  inCanada : Bool
  territory : Bool
  inconsistentOrganicAct : Bool

/-- Interpret the definition in 8(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_8_1.statement =
      "The provisions of the Criminal Code apply throughout Canada, except in Yukon, the Northwest Territories and Nunavut to the extent that they are inconsistent with that territory's organic Act." then
    match rule_CC_8_1.kind with
    | .definition => (x.inCanada && !x.territory) || (x.inCanada && !x.inconsistentOrganicAct)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_8_1.Findings) : Prop :=
  (x.inCanada = true) ∧ ¬ ((x.territory = true) ∧ (x.inconsistentOrganicAct = true))

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_8_1.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_8_1.evaluate x = true := by
  simp [reference, evaluate, rule_CC_8_1] <;> grind

end CC_8_1

namespace CC_8_2

structure Findings where
  englishCriminalLawInProvinceBeforeApril1955 : Bool
  affectedByFederalLaw : Bool

/-- Interpret the definition in 8(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_8_2.statement =
      "The criminal law of England that was in force in a province immediately before April 1, 1955 continues in force in the province, except as altered, varied, modified or affected by the Criminal Code or any other Act of Parliament." then
    match rule_CC_8_2.kind with
    | .definition => !x.affectedByFederalLaw && x.englishCriminalLawInProvinceBeforeApril1955
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_8_2.Findings) : Prop :=
  (x.englishCriminalLawInProvinceBeforeApril1955 = true) ∧ ¬ (x.affectedByFederalLaw = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_8_2.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_8_2.evaluate x = true := by
  simp [reference, evaluate, rule_CC_8_2] <;> grind

end CC_8_2

namespace CC_8_3

structure Findings where
  federalProceeding : Bool
  justification : Bool
  excuse : Bool
  defence : Bool
  altered : Bool
  inconsistent : Bool

/-- Interpret the permission in 8(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_8_3.statement =
      "Every rule and principle of the common law that renders a circumstance a justification or excuse for an act, or a defence to a charge, continues in force for proceedings for an offence under the Criminal Code or any other Act of Parliament, except in so far as the rule is altered by, or is inconsistent with, such an Act." then
    match rule_CC_8_3.kind with
    | .permission => !(x.altered || x.inconsistent) && (x.justification || x.excuse || x.defence) && x.federalProceeding
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_8_3.Findings) : Prop :=
  (x.federalProceeding = true) ∧ ((x.justification = true) ∨ (x.excuse = true) ∨ (x.defence = true)) ∧ ¬ (x.altered = true) ∧ ¬ (x.inconsistent = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_8_3.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_8_3.evaluate x = true := by
  simp [reference, evaluate, rule_CC_8_3] <;> grind

end CC_8_3

namespace CC_9

structure Findings where
  conviction : Bool
  discharge730 : Bool
  commonLaw : Bool
  listedUKLaw : Bool
  preUnionLaw : Bool
  savedContemptPower : Bool

/-- Interpret the prohibition in 9 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_9.statement =
      "No person may be convicted of, or discharged under s. 730 for, an offence at common law, an offence under an Act of the Parliament of England, of Great Britain, or of the United Kingdom of Great Britain and Ireland, or an offence under a law in force in a province, territory or place before it became a province of Canada; this holds notwithstanding anything in the Criminal Code or any other Act. The section also provides that it does not affect the power, jurisdiction or authority to impose punishment for contempt of court as it stood immediately before April 1, 1955." then
    match rule_CC_9.kind with
    | .prohibition => !x.savedContemptPower && (x.commonLaw || x.listedUKLaw || x.preUnionLaw) && (x.conviction || x.discharge730)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_9.Findings) : Prop :=
  ((x.conviction = true) ∨ (x.discharge730 = true)) ∧ ((x.commonLaw = true) ∨ (x.listedUKLaw = true) ∨ (x.preUnionLaw = true)) ∧ ¬ (x.savedContemptPower = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_9.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_9.evaluate x = true := by
  simp [reference, evaluate, rule_CC_9] <;> grind

end CC_9

namespace CC_21_1

structure Findings where
  commits : Bool
  purposeAids : Bool
  abets : Bool

/-- Interpret the definition in 21(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_21_1.statement =
      "A person is a party to an offence if the person actually commits it, does or omits anything in order to aid another person to commit it, or abets another person in committing it." then
    match rule_CC_21_1.kind with
    | .definition => x.abets || x.purposeAids || x.commits
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_21_1.Findings) : Prop :=
  (x.commits = true) ∨ (x.purposeAids = true) ∨ (x.abets = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_21_1.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_21_1.evaluate x = true := by
  simp [reference, evaluate, rule_CC_21_1] <;> grind

end CC_21_1

namespace CC_21_2

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.mensRea.commonUnlawfulIntention = true) ∧ (x.actusReus.offenceCommittedInCommonPurpose = true) ∧ (x.mensRea.knewOrOughtToKnowProbableConsequence = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_21_2 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_21_2, evalCriminalCond, criminalFactHolds] <;> grind

end CC_21_2

namespace CC_22_1

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.counselledOtherToBeParty = true) ∧ (x.actusReus.personCounselledIsParty = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_22_1 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_22_1, evalCriminalCond, criminalFactHolds] <;> grind

end CC_22_1

namespace CC_22_3

structure Findings where
  procures : Bool
  solicits : Bool
  incites : Bool

/-- Interpret the definition in 22(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_22_3.statement =
      "For the purposes of the Criminal Code, “counsel” includes procure, solicit or incite." then
    match rule_CC_22_3.kind with
    | .definition => x.solicits || x.incites || x.procures
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_22_3.Findings) : Prop :=
  (x.procures = true) ∨ (x.solicits = true) ∨ (x.incites = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_22_3.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_22_3.evaluate x = true := by
  simp [reference, evaluate, rule_CC_22_3] <;> grind

end CC_22_3

namespace CC_25_1

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.accused.requiredOrAuthorizedByLaw = true) ∧ (x.mensRea.actsOnReasonableGrounds = true) ∧ (x.actusReus.forceNoMoreThanNecessary = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_1 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_25_1, evalCriminalCond, criminalFactHolds] <;> grind

end CC_25_1

namespace CC_25_3

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.forceIntendedOrLikelyDeathOrGBH = true) ∧ ¬ (x.mensRea.believesForceNecessaryForPreservation = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_3 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_25_3, evalCriminalCond, criminalFactHolds] <;> grind

end CC_25_3

namespace CC_25_4

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  ((x.accused.isPeaceOfficer = true) ∨ (x.accused.isLawfullyAssistingPeaceOfficer = true)) ∧ (x.actusReus.proceedingLawfullyToArrest = true) ∧ (x.actusReus.offenceArrestableWithoutWarrant = true) ∧ (x.actusReus.personTakesFlightToAvoidArrest = true) ∧ (x.mensRea.believesForceNecessaryFromImminentOrFutureGBH = true) ∧ (x.actusReus.lessViolentMeansUnavailable = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_4 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_25_4, evalCriminalCond, criminalFactHolds] <;> grind

end CC_25_4

namespace CC_25_5

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.accused.isPeaceOfficer = true) ∧ (x.actusReus.inmateEscapingPenitentiary = true) ∧ (x.mensRea.believesInmatePosesDeathOrGBHThreat = true) ∧ (x.actusReus.lessViolentMeansUnavailable = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_5 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_25_5, evalCriminalCond, criminalFactHolds] <;> grind

end CC_25_5

namespace CC_34_1

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.mensRea.believesForceUsedOrThreatened = true) ∧ (x.mensRea.purposeToDefendOrProtect = true) ∧ (x.actusReus.actReasonableInCircumstances = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_34_1 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_34_1, evalCriminalCond, criminalFactHolds] <;> grind

end CC_34_1

namespace CC_34_3

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.otherPersonLawEnforcementAct = true) ∧ ¬ (x.mensRea.believesOtherActingUnlawfully = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_34_3 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_34_3, evalCriminalCond, criminalFactHolds] <;> grind

end CC_34_3

namespace CC_46_1

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.doneInCanada = true) ∧ (x.actusReus.highTreasonAct = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_1 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_46_1, evalCriminalCond, criminalFactHolds] <;> grind

end CC_46_1

namespace CC_46_2

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.doneInCanada = true) ∧ (x.actusReus.treasonAct = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_2 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_46_2, evalCriminalCond, criminalFactHolds] <;> grind

end CC_46_2

namespace CC_46_3

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  ((x.accused.isCanadianCitizen = true) ∨ (x.accused.owesAllegianceToCrown = true)) ∧ ((x.actusReus.highTreasonAct = true) ∨ (x.actusReus.treasonAct = true))

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_3 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_46_3, evalCriminalCond, criminalFactHolds] <;> grind

end CC_46_3

namespace CC_47_1

structure Findings where
  highTreasonConviction : Bool
  proposedLifeSentence : Bool

/-- Interpret the penalty in 47(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_47_1.statement =
      "Every one who commits high treason is guilty of an indictable offence and shall be sentenced to imprisonment for life." then
    match rule_CC_47_1.kind with
    | .penalty => x.proposedLifeSentence && x.highTreasonConviction
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_47_1.Findings) : Prop :=
  (x.highTreasonConviction = true) ∧ (x.proposedLifeSentence = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_47_1.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_47_1.evaluate x = true := by
  simp [reference, evaluate, rule_CC_47_1] <;> grind

end CC_47_1

namespace CC_47_3

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.singleWitnessOnly = true) ∧ ¬ (x.actusReus.corroboratedInMaterialParticular = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_47_3 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_47_3, evalCriminalCond, criminalFactHolds] <;> grind

end CC_47_3

namespace CC_235_1

structure Findings where
  firstDegreeMurder : Bool
  secondDegreeMurder : Bool
  proposedLifeSentence : Bool

/-- Interpret the penalty in 235(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_235_1.statement =
      "Every one who commits first degree murder or second degree murder is guilty of an indictable offence and shall be sentenced to imprisonment for life." then
    match rule_CC_235_1.kind with
    | .penalty => (x.firstDegreeMurder && x.proposedLifeSentence) || (x.secondDegreeMurder && x.proposedLifeSentence)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_235_1.Findings) : Prop :=
  ((x.firstDegreeMurder = true) ∨ (x.secondDegreeMurder = true)) ∧ (x.proposedLifeSentence = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_235_1.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_235_1.evaluate x = true := by
  simp [reference, evaluate, rule_CC_235_1] <;> grind

end CC_235_1

namespace CC_264_1

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  ((x.mensRea.intentToHarass = true) ∨ (x.mensRea.knowsWouldHarass = true) ∨ (x.mensRea.recklessAsToHarassment = true)) ∧ ¬ (x.accused.hasLawfulAuthority = true) ∧ (x.actusReus.prohibitedHarassmentConduct = true) ∧ (x.actusReus.conductReasonablyExpectedToCauseSafetyBelief = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_264_1 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_264_1, evalCriminalCond, criminalFactHolds] <;> grind

end CC_264_1

namespace CC_264_3

structure Findings where
  harassment : Bool
  summaryRoute : Bool
  indictment : Bool
  withinTenYearMaximum : Bool

/-- Interpret the penalty in 264(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_264_3.statement =
      "Every person who commits criminal harassment is guilty of an indictable offence and liable to imprisonment for not more than 10 years, or guilty of an offence punishable on summary conviction." then
    match rule_CC_264_3.kind with
    | .penalty => (x.harassment && x.summaryRoute) || (x.harassment && x.indictment && x.withinTenYearMaximum)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_264_3.Findings) : Prop :=
  (x.harassment = true) ∧ ((x.summaryRoute = true) ∨ ((x.indictment = true) ∧ (x.withinTenYearMaximum = true)))

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_264_3.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_264_3.evaluate x = true := by
  simp [reference, evaluate, rule_CC_264_3] <;> grind

end CC_264_3

namespace CC_264_6

structure Findings where
  section264Inquiry : Bool
  psychologicalSafety : Bool

/-- Interpret the definition in 264(6) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_264_6.statement =
      "For the purposes of s. 264, and for greater certainty, a person's safety includes their psychological safety." then
    match rule_CC_264_6.kind with
    | .definition => x.psychologicalSafety && x.section264Inquiry
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_264_6.Findings) : Prop :=
  (x.section264Inquiry = true) ∧ (x.psychologicalSafety = true)

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_264_6.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_264_6.evaluate x = true := by
  simp [reference, evaluate, rule_CC_264_6] <;> grind

end CC_264_6

namespace CC_380_1

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.byFraudulentMeans = true) ∧ (x.actusReus.defraudsOfCoveredSubjectMatter = true)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_380_1, evalCriminalCond, criminalFactHolds] <;> grind

end CC_380_1

namespace CC_380_1A

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.isTestamentaryInstrument = true) ∨ (5000 < x.actusReus.subjectMatterValueDollars)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1A x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_380_1A, evalCriminalCond, criminalFactHolds] <;> grind

end CC_380_1A

namespace CC_380_1B

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.subjectMatterValueDollars ≤ 5000)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1B x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_380_1B, evalCriminalCond] <;> grind

end CC_380_1B

namespace CC_380_11

def reference (x : CaLaw.Rules.CriminalCase) : Prop :=
  (x.actusReus.prosecutedOnIndictment = true) ∧ (1000000 < x.actusReus.totalSubjectMatterValueDollars)

theorem correct (x : CaLaw.Rules.CriminalCase) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_11 x = true := by
  simp [reference, CaLaw.Semantics.CriminalCodeGates.evaluate, rule_CC_380_11, evalCriminalCond, criminalFactHolds] <;> grind

end CC_380_11

namespace CC_718

structure Findings where
  justSanction : Bool
  denounce : Bool
  deter : Bool
  separateWhenNecessary : Bool
  rehabilitate : Bool
  repair : Bool
  responsibility : Bool

/-- Interpret the definition in 718 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CC_718.statement =
      "The fundamental purpose of sentencing is to protect society and to contribute, along with crime prevention initiatives, to respect for the law and the maintenance of a just, peaceful and safe society by imposing just sanctions that have one or more of the objectives listed in paragraphs (a) to (f) (denunciation, deterrence, separation, rehabilitation, reparation, and promoting responsibility). This is a principle statement carried as a definition of the purpose; the pilot report records the strain on the typology." then
    match rule_CC_718.kind with
    | .definition => (x.denounce || x.deter || x.separateWhenNecessary || x.rehabilitate || x.repair || x.responsibility) && x.justSanction
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CriminalCodeGates.CC_718.Findings) : Prop :=
  (x.justSanction = true) ∧ ((x.denounce = true) ∨ (x.deter = true) ∨ (x.separateWhenNecessary = true) ∨ (x.rehabilitate = true) ∨ (x.repair = true) ∨ (x.responsibility = true))

theorem correct (x : CaLaw.Semantics.CriminalCodeGates.CC_718.Findings) :
    reference x ↔ CaLaw.Semantics.CriminalCodeGates.CC_718.evaluate x = true := by
  simp [reference, evaluate, rule_CC_718] <;> grind

end CC_718

example : evaluate rule_CC_380_1A { actusReus := { subjectMatterValueDollars := 5000 } } = false := by decide
example : evaluate rule_CC_380_1A { actusReus := { subjectMatterValueDollars := 5001 } } = true := by decide
example : evaluate rule_CC_380_1A { actusReus := { isTestamentaryInstrument := true } } = true := by decide

end CaLaw.Semantics.CriminalCodeGates

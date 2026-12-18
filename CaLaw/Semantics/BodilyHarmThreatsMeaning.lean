import CaLaw.Rules.BodilyHarmThreats

/-! cc-bodily-harm-threats. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.BodilyHarmThreatsMeaning
open CaLaw.Rules

namespace CC_244_1

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .dischargesFirearmAtPerson = true) ∧ ((x.facts .intendsToWoundMaimOrDisfigure = true) ∨ (x.facts .intendsToEndangerLife = true) ∨ (x.facts .intendsToPreventArrestOrDetention = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1, evalCcBhtCond] <;> grind

end CC_244_1

namespace CC_244_2_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .commitsOffenceUnderS244_1 = true) ∧ ((x.facts .restrictedOrProhibitedFirearmUsed = true) ∨ (x.facts .committedForCriminalOrganization = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_a, evalCcBhtCond] <;> grind

end CC_244_2_a

namespace CC_244_2_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .commitsOffenceUnderS244_1 = true) ∧ ¬ (x.facts .restrictedOrProhibitedFirearmUsed = true) ∧ ¬ (x.facts .committedForCriminalOrganization = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_b, evalCcBhtCond] <;> grind

end CC_244_2_b

namespace CC_244_3

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  ((x.facts .earlierConvictionS244 = true) ∨ (x.facts .earlierConvictionS85_1Or2 = true) ∨ (x.facts .earlierConvictionS244_2 = true) ∨ (x.facts .earlierConvictionListedParaC = true) ∧ (x.facts .firearmUsedInEarlierParaCOffence = true)) ∧ ((x.yearsElapsedNonCustody < 10))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_3, evalCcBhtCond] <;> grind

end CC_244_3

namespace CC_244_4

structure Findings where
  hasPriorConvictionInquiry : Bool
  hasConvictionSequenceMet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.BodilyHarmThreats.rule_CC_244_4.statement =
      "For s. 244(3), the only question is the sequence of convictions; no consideration is given to the sequence in which the offences were committed or to whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.BodilyHarmThreats.rule_CC_244_4.kind with
    | .definition => (if x.hasPriorConvictionInquiry then x.hasConvictionSequenceMet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_4.Findings) : Prop :=
  (x.hasPriorConvictionInquiry = true) ∧ (x.hasConvictionSequenceMet = true)

theorem correct (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_4.Findings) :
    reference x ↔ CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_4] <;> grind

end CC_244_4

namespace CC_244_1_AIRGUN

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .dischargesAirOrCompressedGasGunAtPerson = true) ∧ ((x.facts .intendsToWoundMaimOrDisfigure = true) ∨ (x.facts .intendsToEndangerLife = true) ∨ (x.facts .intendsToPreventArrestOrDetention = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1_AIRGUN x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1_AIRGUN, evalCcBhtCond] <;> grind

end CC_244_1_AIRGUN

namespace CC_244_2_1_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intentionallyDischargesFirearm = true) ∧ (x.facts .dischargeIsIntoOrAtPlace = true) ∧ ((x.facts .knowsAnotherPersonPresentInPlace = true) ∨ (x.facts .recklessWhetherAnotherPersonPresentInPlace = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_a, evalCcBhtCond] <;> grind

end CC_244_2_1_a

namespace CC_244_2_1_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intentionallyDischargesFirearm = true) ∧ (x.facts .recklessAsToLifeOrSafetyOfAnotherPerson = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_b, evalCcBhtCond] <;> grind

end CC_244_2_1_b

namespace CC_244_2_2

structure Findings where
  hasBuildingOrPart : Bool
  hasStructureOrPart : Bool
  hasMotorVehicle : Bool
  hasVessel : Bool
  hasAircraft : Bool
  hasRailVehicle : Bool
  hasContainer : Bool
  hasTrailer : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_2.statement =
      "For s. 244.2(1)(a), place means any building or structure, or part of one, or any motor vehicle, vessel, aircraft, railway vehicle, container or trailer. Motor vehicle (s. 2) is relied on by reference. Gaps: building, structure, vessel, aircraft, railway vehicle, container and trailer (no definition that applies here). The French uses « matériel ferroviaire », the French form of the s. 2 term railway equipment, where the English uses the undefined railway vehicle; the rule follows the English." then
    match CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_2.kind with
    | .definition => (if (if (if (if (if (if (if x.hasBuildingOrPart then true else x.hasStructureOrPart) then true else x.hasMotorVehicle) then true else x.hasVessel) then true else x.hasAircraft) then true else x.hasRailVehicle) then true else x.hasContainer) then true else x.hasTrailer)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_2.Findings) : Prop :=
  ((x.hasBuildingOrPart = true) ∨ (x.hasStructureOrPart = true) ∨ (x.hasMotorVehicle = true) ∨ (x.hasVessel = true) ∨ (x.hasAircraft = true) ∨ (x.hasRailVehicle = true) ∨ (x.hasContainer = true) ∨ (x.hasTrailer = true))

theorem correct (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_2] <;> grind

end CC_244_2_2

namespace CC_244_2_3_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .commitsOffenceUnderS244_2_1 = true) ∧ ((x.facts .restrictedOrProhibitedFirearmUsed = true) ∨ (x.facts .committedForCriminalOrganization = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_a, evalCcBhtCond] <;> grind

end CC_244_2_3_a

namespace CC_244_2_3_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .commitsOffenceUnderS244_2_1 = true) ∧ ¬ (x.facts .restrictedOrProhibitedFirearmUsed = true) ∧ ¬ (x.facts .committedForCriminalOrganization = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_b, evalCcBhtCond] <;> grind

end CC_244_2_3_b

namespace CC_244_2_4

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  ((x.facts .earlierConvictionS244 = true) ∨ (x.facts .earlierConvictionS85_1Or2 = true) ∨ (x.facts .earlierConvictionS244_2 = true) ∨ (x.facts .earlierConvictionListedParaC = true) ∧ (x.facts .firearmUsedInEarlierParaCOffence = true)) ∧ ((x.yearsElapsedNonCustody < 10))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_4, evalCcBhtCond] <;> grind

end CC_244_2_4

namespace CC_244_2_5

structure Findings where
  hasPredicateConvictionInquiry : Bool
  hasConvictionSequenceMet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_5.statement =
      "For s. 244.2(4), the only question is the sequence of convictions; no consideration is given to the sequence in which the offences were committed or to whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_5.kind with
    | .definition => (if x.hasPredicateConvictionInquiry then x.hasConvictionSequenceMet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_5.Findings) : Prop :=
  (x.hasPredicateConvictionInquiry = true) ∧ (x.hasConvictionSequenceMet = true)

theorem correct (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_5.Findings) :
    reference x ↔ CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_5] <;> grind

end CC_244_2_5

namespace CC_245_1_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .administersOrCausesTakenPoisonOrNoxiousThing = true) ∧ (x.facts .intendsToEndangerLifeOrCauseBodilyHarm = true) ∧ ¬ ((x.facts .isMedicalOrNursePractitioner = true) ∧ (x.facts .providesMaidInAccordanceWithS241_2 = true)) ∧ ¬ ((x.facts .aidsPractitionerToProvideMaid = true) ∧ (x.facts .maidProvidedInAccordanceWithS241_2 = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_a, evalCcBhtCond] <;> grind

end CC_245_1_a

namespace CC_245_1_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .administersOrCausesTakenPoisonOrNoxiousThing = true) ∧ (x.facts .intendsToAggrieveOrAnnoy = true) ∧ ¬ ((x.facts .isMedicalOrNursePractitioner = true) ∧ (x.facts .providesMaidInAccordanceWithS241_2 = true)) ∧ ¬ ((x.facts .aidsPractitionerToProvideMaid = true) ∧ (x.facts .maidProvidedInAccordanceWithS241_2 = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_b, evalCcBhtCond] <;> grind

end CC_245_1_b

namespace CC_245_2_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .isMedicalOrNursePractitioner = true) ∧ (x.facts .providesMaidInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_a, evalCcBhtCond] <;> grind

end CC_245_2_a

namespace CC_245_2_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .aidsPractitionerToProvideMaid = true) ∧ (x.facts .maidProvidedInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_b, evalCcBhtCond] <;> grind

end CC_245_2_b

namespace CC_245_3

structure Findings where
  hasSection245_2 : Bool
  hasMaidUnder241_1 : Bool
  hasMedicalPractitionerUnder241_1 : Bool
  hasNursePractitionerUnder241_1 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.BodilyHarmThreats.rule_CC_245_3.statement =
      "In s. 245(2), medical assistance in dying, medical practitioner and nurse practitioner have the same meanings as in s. 241.1 (cc-maid-suicide-organs, relied on by reference)." then
    match CaLaw.Rules.BodilyHarmThreats.rule_CC_245_3.kind with
    | .definition => (if x.hasSection245_2 then (if (if x.hasMaidUnder241_1 then true else x.hasMedicalPractitionerUnder241_1) then true else x.hasNursePractitionerUnder241_1) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_245_3.Findings) : Prop :=
  (x.hasSection245_2 = true) ∧ ((x.hasMaidUnder241_1 = true) ∨ (x.hasMedicalPractitionerUnder241_1 = true) ∨ (x.hasNursePractitionerUnder241_1 = true))

theorem correct (x : CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_245_3.Findings) :
    reference x ↔ CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_245_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.BodilyHarmThreats.rule_CC_245_3] <;> grind

end CC_245_3

namespace CC_246_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToEnableOrAssistIndictableOffence = true) ∧ ((x.facts .attemptsToChokeSuffocateOrStrangle = true) ∨ (x.facts .attemptsByChokingMeansToRenderInsensibleOrIncapable = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_246_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_246_a, evalCcBhtCond] <;> grind

end CC_246_a

namespace CC_246_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToEnableOrAssistIndictableOffence = true) ∧ (x.facts .administersOrAttemptsStupefyingOrOverpoweringDrug = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_246_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_246_b, evalCcBhtCond] <;> grind

end CC_246_b

namespace CC_247_1_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToCauseDeathOrBodilyHarmByTrap = true) ∧ (x.facts .setsOrPlacesLikelyHarmfulTrap = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_a, evalCcBhtCond] <;> grind

end CC_247_1_a

namespace CC_247_1_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToCauseDeathOrBodilyHarmByTrap = true) ∧ (x.facts .occupiesOrPossessesPlace = true) ∧ (x.facts .knowinglyPermitsLikelyHarmfulTrapToRemain = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_b, evalCcBhtCond] <;> grind

end CC_247_1_b

namespace CC_247_2

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToCauseDeathOrBodilyHarmByTrap = true) ∧ ((x.facts .setsOrPlacesLikelyHarmfulTrap = true) ∨ (x.facts .occupiesOrPossessesPlace = true) ∧ (x.facts .knowinglyPermitsLikelyHarmfulTrapToRemain = true)) ∧ (x.facts .trapCausesBodilyHarm = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_247_2, evalCcBhtCond] <;> grind

end CC_247_2

namespace CC_247_3

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToCauseDeathOrBodilyHarmByTrap = true) ∧ ((x.facts .setsOrPlacesLikelyHarmfulTrap = true) ∨ (x.facts .occupiesOrPossessesPlace = true) ∧ (x.facts .knowinglyPermitsLikelyHarmfulTrapToRemain = true)) ∧ (x.facts .placeKeptForAnotherIndictableOffence = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_247_3, evalCcBhtCond] <;> grind

end CC_247_3

namespace CC_247_4

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToCauseDeathOrBodilyHarmByTrap = true) ∧ ((x.facts .setsOrPlacesLikelyHarmfulTrap = true) ∨ (x.facts .occupiesOrPossessesPlace = true) ∧ (x.facts .knowinglyPermitsLikelyHarmfulTrapToRemain = true)) ∧ (x.facts .placeKeptForAnotherIndictableOffence = true) ∧ (x.facts .trapCausesBodilyHarm = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_247_4, evalCcBhtCond] <;> grind

end CC_247_4

namespace CC_247_5

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToCauseDeathOrBodilyHarmByTrap = true) ∧ ((x.facts .setsOrPlacesLikelyHarmfulTrap = true) ∨ (x.facts .occupiesOrPossessesPlace = true) ∧ (x.facts .knowinglyPermitsLikelyHarmfulTrapToRemain = true)) ∧ (x.facts .trapCausesDeath = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_247_5, evalCcBhtCond] <;> grind

end CC_247_5

namespace CC_248

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .intendsToEndangerSafetyOfAnyPerson = true) ∧ (x.facts .placesOrDoesAnythingToTransportationProperty = true) ∧ (x.facts .transportationActLikelyToCauseDeathOrBodilyHarm = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_248 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_248, evalCcBhtCond] <;> grind

end CC_248

namespace CC_262_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .preventsImpedesOrAttemptsToPreventImpedeOther = true) ∧ (x.facts .otherAttemptingToSaveOwnLife = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_262_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_262_a, evalCcBhtCond] <;> grind

end CC_262_a

namespace CC_262_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .preventsImpedesOrAttemptsToPreventImpedeOther = true) ∧ (x.facts .otherAttemptingToSaveAnotherPersonsLife = true) ∧ ¬ (x.facts .hasReasonableCause = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_262_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_262_b, evalCcBhtCond] <;> grind

end CC_262_b

namespace CC_263_1

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .makesOrCausesOpeningInIce = true) ∧ (x.facts .iceOpenToOrFrequentedByPublic = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1, evalCcBhtCond] <;> grind

end CC_263_1

namespace CC_263_2

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .leavesExcavationOnLand = true) ∧ (x.facts .ownsOrHasChargeOrSupervisionOfLand = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_2, evalCcBhtCond] <;> grind

end CC_263_2

namespace CC_263_3_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .failsToPerformS263Duty = true) ∧ (x.facts .deathResultsFromFailure = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_a, evalCcBhtCond] <;> grind

end CC_263_3_a

namespace CC_263_3_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .failsToPerformS263Duty = true) ∧ (x.facts .bodilyHarmResultsFromFailure = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_b, evalCcBhtCond] <;> grind

end CC_263_3_b

namespace CC_263_3_c

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .failsToPerformS263Duty = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_c, evalCcBhtCond] <;> grind

end CC_263_3_c

namespace CC_263_1_1

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .commitsIncludedOffence = true) ∧ (x.facts .violenceUsedThreatenedOrAttemptedAgainstIntimatePartner = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_1, evalCcBhtCond] <;> grind

end CC_263_1_1

namespace CC_263_1_2_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .proceedingsTakenUnderS263_1_1 = true) ∧ (x.facts .includedOffenceSummaryOnly = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_a, evalCcBhtCond] <;> grind

end CC_263_1_2_a

namespace CC_263_1_2_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .proceedingsTakenUnderS263_1_1 = true) ∧ (x.facts .includedOffenceIndictableOnly = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_b, evalCcBhtCond] <;> grind

end CC_263_1_2_b

namespace CC_263_1_3_a

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .foundGuiltyIndictableUnderS263_1_1 = true) ∧ ¬ (x.facts .includedMaxIsLife = true) ∧ ((x.includedMaxImprisonmentYears ≥ 2)) ∧ ((x.includedMaxImprisonmentYears < 5))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_a, evalCcBhtCond] <;> grind

end CC_263_1_3_a

namespace CC_263_1_3_b

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .foundGuiltyIndictableUnderS263_1_1 = true) ∧ ¬ (x.facts .includedMaxIsLife = true) ∧ ((x.includedMaxImprisonmentYears ≥ 5)) ∧ ((x.includedMaxImprisonmentYears < 10))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_b, evalCcBhtCond] <;> grind

end CC_263_1_3_b

namespace CC_263_1_3_c

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .foundGuiltyIndictableUnderS263_1_1 = true) ∧ ¬ (x.facts .includedMaxIsLife = true) ∧ ((x.includedMaxImprisonmentYears ≥ 10)) ∧ ((x.includedMaxImprisonmentYears < 14))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_c, evalCcBhtCond] <;> grind

end CC_263_1_3_c

namespace CC_263_1_3_d

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .foundGuiltyIndictableUnderS263_1_1 = true) ∧ (((x.includedMaxImprisonmentYears ≥ 14)) ∨ (x.facts .includedMaxIsLife = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_d x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_d, evalCcBhtCond] <;> grind

end CC_263_1_3_d

namespace CC_263_1_4

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .offenceUnderS263_1_1 = true) ∧ (x.facts .provisionApplicableToIncludedOffence = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_4, evalCcBhtCond] <;> grind

end CC_263_1_4

namespace CC_264_2

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .repeatedlyFollowsFromPlaceToPlace = true) ∨ (x.facts .monitorsLocationMovementsActionsOrSocialInteractions = true) ∨ (x.facts .repeatedlyCommunicatesDirectlyOrIndirectly = true) ∨ (x.facts .besetsOrWatchesDwellingOrPlace = true) ∨ (x.facts .engagesInThreateningConductTowardPersonOrAnimal = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_264_2, evalCcBhtCond] <;> grind

end CC_264_2

namespace CC_264_4

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .convictedOfS264Offence = true) ∧ ((x.facts .contravenedS161Order = true) ∨ (x.facts .contravenedS810Recognizance = true) ∨ (x.facts .contravenedSimilarOrderRecognizanceOrUndertaking = true))

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_264_4, evalCcBhtCond] <;> grind

end CC_264_4

namespace CC_264_5

def reference (x : CaLaw.Rules.CcBhtCase) : Prop :=
  (x.facts .courtSatisfiedOfS264_4AggravatingFactor = true) ∧ (x.facts .courtDecidesNotToGiveEffectForSentencing = true)

theorem correct (x : CaLaw.Rules.CcBhtCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcBhtCond, CaLaw.Rules.BodilyHarmThreats.rule_CC_264_5, evalCcBhtCond] <;> grind

end CC_264_5

end CaLaw.Semantics.BodilyHarmThreatsMeaning

import CaLaw.Rules.KidnappingTraffickingAbduction

/-! cc-kidnapping-trafficking-abduction. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.KidnappingTraffickingAbductionMeaning
open CaLaw.Rules

namespace CC_279_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .kidnapsPerson = true) ∧ ((x.facts.contains .intentToConfineOrImprisonAgainstWill = true) ∨ (x.facts.contains .intentToUnlawfullySendOrTransportOutOfCanadaAgainstWill = true) ∨ (x.facts.contains .intentToHoldForRansomOrServiceAgainstWill = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1, evalCcKtaCond] <;> grind

end CC_279_1

namespace CC_279_1_1_a

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .committedS279_1Kidnapping = true) ∧ ((x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∨ (x.facts.contains .anyFirearmUsed = true) ∧ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a, evalCcKtaCond] <;> grind

end CC_279_1_1_a

namespace CC_279_1_1_a_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .committedS279_1Kidnapping = true) ∧ (x.facts.contains .anyFirearmUsed = true) ∧ ¬ (x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∧ ¬ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_1, evalCcKtaCond] <;> grind

end CC_279_1_1_a_1

namespace CC_279_1_1_a_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .committedS279_1Kidnapping = true) ∧ ((x.victimAgeYears < 16)) ∧ ¬ (x.facts.contains .offenderIsParentGuardianOrLawfulCaregiverForS279 = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_2, evalCcKtaCond] <;> grind

end CC_279_1_1_a_2

namespace CC_279_1_1_b

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .committedS279_1Kidnapping = true) ∧ ¬ (x.facts.contains .anyFirearmUsed = true) ∧ ¬ (x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∧ ¬ ((x.victimAgeYears < 16))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_b, evalCcKtaCond] <;> grind

end CC_279_1_1_b

namespace CC_279_1_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  ((x.facts.contains .earlierConvictionUnderS279_1 = true) ∨ (x.facts.contains .earlierConvictionUnderS85_1_2_Or_S244_Or_S244_2 = true) ∨ (x.facts.contains .earlierConvictionUnderS220_236_239_272_273_279pt1_344_Or_346 = true) ∧ (x.facts.contains .firearmUsedInEarlierPredicateOffence = true)) ∧ ((x.yearsElapsedNonCustody < 10))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2, evalCcKtaCond] <;> grind

end CC_279_1_2

namespace CC_279_1_21

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .courtImposingSentenceUnderS279_1_1_a_2 = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_21 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_21, evalCcKtaCond] <;> grind

end CC_279_1_21

namespace CC_279_1_3

structure Findings where
  hasRepeatOffenceInquiry : Bool
  hasConvictionSequenceMet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_3.statement =
      "For s. 279(1.2), the only question is the sequence of convictions; no consideration is given to the sequence in which the offences were committed or to whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_3.kind with
    | .definition => (if x.hasRepeatOffenceInquiry then x.hasConvictionSequenceMet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_3.Findings) : Prop :=
  (x.hasRepeatOffenceInquiry = true) ∧ (x.hasConvictionSequenceMet = true)

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_3] <;> grind

end CC_279_1_3

namespace CC_279_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .confinesImprisonsOrForciblySeizesAnotherPerson = true) ∧ ¬ (x.facts.contains .actsWithLawfulAuthority = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_2, evalCcKtaCond] <;> grind

end CC_279_2

namespace CC_279_01_1_a

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements = true) ∧ (x.facts.contains .actsForPurposeOfExploitingOrFacilitatingExploitation = true) ∧ ((x.facts.contains .kidnapsVictimDuringOffence = true) ∨ (x.facts.contains .commitsAggravatedAssaultAgainstVictimDuringOffence = true) ∨ (x.facts.contains .commitsAggravatedSexualAssaultAgainstVictimDuringOffence = true) ∨ (x.facts.contains .causesDeathToVictimDuringOffence = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_a, evalCcKtaCond] <;> grind

end CC_279_01_1_a

namespace CC_279_01_1_b

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements = true) ∧ (x.facts.contains .actsForPurposeOfExploitingOrFacilitatingExploitation = true) ∧ ¬ (x.facts.contains .kidnapsVictimDuringOffence = true) ∧ ¬ (x.facts.contains .commitsAggravatedAssaultAgainstVictimDuringOffence = true) ∧ ¬ (x.facts.contains .commitsAggravatedSexualAssaultAgainstVictimDuringOffence = true) ∧ ¬ (x.facts.contains .causesDeathToVictimDuringOffence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_b, evalCcKtaCond] <;> grind

end CC_279_01_1_b

namespace CC_279_01_2

structure Findings where
  hasTraffickingCharge : Bool
  hasPurportedConsent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_2.statement =
      "No consent to the activity that forms the subject-matter of a charge under s. 279.01(1) is valid. Gap: consent (case law)." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_2.kind with
    | .definition => (if x.hasTraffickingCharge then x.hasPurportedConsent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_01_2.Findings) : Prop :=
  (x.hasTraffickingCharge = true) ∧ (x.hasPurportedConsent = true)

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_01_2.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_01_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_2] <;> grind

end CC_279_01_2

namespace CC_279_01_3

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .evidenceNonExploitedPersonLivesWithOrHabituallyInCompanyOfExploitedPerson = true) ∧ ¬ (x.facts.contains .evidenceToTheContraryPresent = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_3, evalCcKtaCond] <;> grind

end CC_279_01_3

namespace CC_279_011_1_a

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements = true) ∧ (x.facts.contains .actsForPurposeOfExploitingOrFacilitatingExploitation = true) ∧ ((x.victimAgeYears < 18)) ∧ ((x.facts.contains .kidnapsVictimDuringOffence = true) ∨ (x.facts.contains .commitsAggravatedAssaultAgainstVictimDuringOffence = true) ∨ (x.facts.contains .commitsAggravatedSexualAssaultAgainstVictimDuringOffence = true) ∨ (x.facts.contains .causesDeathToVictimDuringOffence = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_a, evalCcKtaCond] <;> grind

end CC_279_011_1_a

namespace CC_279_011_1_b

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements = true) ∧ (x.facts.contains .actsForPurposeOfExploitingOrFacilitatingExploitation = true) ∧ ((x.victimAgeYears < 18)) ∧ ¬ (x.facts.contains .kidnapsVictimDuringOffence = true) ∧ ¬ (x.facts.contains .commitsAggravatedAssaultAgainstVictimDuringOffence = true) ∧ ¬ (x.facts.contains .commitsAggravatedSexualAssaultAgainstVictimDuringOffence = true) ∧ ¬ (x.facts.contains .causesDeathToVictimDuringOffence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_b, evalCcKtaCond] <;> grind

end CC_279_011_1_b

namespace CC_279_011_2

structure Findings where
  hasMinorTraffickingCharge : Bool
  hasPurportedConsent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_2.statement =
      "No consent to the activity that forms the subject-matter of a charge under s. 279.011(1) is valid. Gap: consent (case law)." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_2.kind with
    | .definition => (if x.hasMinorTraffickingCharge then x.hasPurportedConsent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_011_2.Findings) : Prop :=
  (x.hasMinorTraffickingCharge = true) ∧ (x.hasPurportedConsent = true)

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_011_2.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_011_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_2] <;> grind

end CC_279_011_2

namespace CC_279_02_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .receivesFinancialOrOtherMaterialBenefit = true) ∧ (x.facts.contains .knowsBenefitDerivedFromS279_01_1Offence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_1, evalCcKtaCond] <;> grind

end CC_279_02_1

namespace CC_279_02_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .receivesFinancialOrOtherMaterialBenefit = true) ∧ (x.facts.contains .knowsBenefitDerivedFromS279_011_1Offence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_2, evalCcKtaCond] <;> grind

end CC_279_02_2

namespace CC_279_03_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .concealsRemovesWithholdsOrDestroysAnotherPersonsTravelOrIdentityDocument = true) ∧ (x.facts.contains .actsForPurposeOfCommittingOrFacilitatingS279_01_1Offence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_1, evalCcKtaCond] <;> grind

end CC_279_03_1

namespace CC_279_03_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .concealsRemovesWithholdsOrDestroysAnotherPersonsTravelOrIdentityDocument = true) ∧ (x.facts.contains .actsForPurposeOfCommittingOrFacilitatingS279_011_1Offence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_2, evalCcKtaCond] <;> grind

end CC_279_03_2

namespace CC_279_04_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .causesOtherPersonToProvideOrOfferLabourOrService = true) ∧ (x.facts.contains .conductCouldReasonablyCauseBeliefSafetyOfPersonOrKnownPersonThreatened = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_1, evalCcKtaCond] <;> grind

end CC_279_04_1

namespace CC_279_04_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .courtDeterminingWhetherAccusedExploitsComplainantUnderS279_04_1 = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_2, evalCcKtaCond] <;> grind

end CC_279_04_2

namespace CC_279_04_3

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .causesOtherPersonToHaveOrganOrTissueRemoved = true) ∧ ((x.facts.contains .byDeception = true) ∨ (x.facts.contains .byUseOrThreatOfForceOrOtherCoercion = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_3, evalCcKtaCond] <;> grind

end CC_279_04_3

namespace CC_279_04_4

structure Findings where
  hasExploitationInquiry : Bool
  hasPsychologicalSafety : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_4.statement =
      "For s. 279.04, and for greater certainty, a person's safety includes their psychological safety." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_4.kind with
    | .definition => (if x.hasExploitationInquiry then x.hasPsychologicalSafety else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_04_4.Findings) : Prop :=
  (x.hasExploitationInquiry = true) ∧ (x.hasPsychologicalSafety = true)

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_04_4.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_04_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_4] <;> grind

end CC_279_04_4

namespace CC_279_1_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .confinesImprisonsForciblySeizesOrDetainsAnotherPerson = true) ∧ ((x.facts.contains .threatensDeathOrBodilyHarmToHostage = true) ∨ (x.facts.contains .threatensContinuedConfinementImprisonmentOrDetentionOfHostage = true)) ∧ (x.facts.contains .intentToInduceThirdPartyGroupStateOrIntlOrgActOrOmissionAsReleaseCondition = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1, evalCcKtaCond] <;> grind

end CC_279_1_1

namespace CC_279_1_2_a

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .takesPersonHostage = true) ∧ ((x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∨ (x.facts.contains .anyFirearmUsed = true) ∧ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a, evalCcKtaCond] <;> grind

end CC_279_1_2_a

namespace CC_279_1_2_a_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .takesPersonHostage = true) ∧ (x.facts.contains .anyFirearmUsed = true) ∧ ¬ (x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∧ ¬ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a_1, evalCcKtaCond] <;> grind

end CC_279_1_2_a_1

namespace CC_279_1_2_b

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .takesPersonHostage = true) ∧ ¬ (x.facts.contains .anyFirearmUsed = true) ∧ ¬ (x.facts.contains .restrictedOrProhibitedFirearmUsed = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_b, evalCcKtaCond] <;> grind

end CC_279_1_2_b

namespace CC_279_1_2_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  ((x.facts.contains .earlierConvictionUnderS279pt1 = true) ∨ (x.facts.contains .earlierConvictionUnderS85_1_2_Or_S244_Or_S244_2 = true) ∨ (x.facts.contains .earlierConvictionUnderS220_236_239_272_273_279_1_344_Or_346 = true) ∧ (x.facts.contains .firearmUsedInEarlierPredicateOffence = true)) ∧ ((x.yearsElapsedNonCustody < 10))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_1, evalCcKtaCond] <;> grind

end CC_279_1_2_1

namespace CC_279_1_2_2

structure Findings where
  hasHostageRepeatInquiry : Bool
  hasConvictionSequenceMet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_2.statement =
      "For s. 279.1(2.1), the only question is the sequence of convictions; no consideration is given to the sequence in which the offences were committed or to whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_2.kind with
    | .definition => (if x.hasHostageRepeatInquiry then x.hasConvictionSequenceMet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_2_2.Findings) : Prop :=
  (x.hasHostageRepeatInquiry = true) ∧ (x.hasConvictionSequenceMet = true)

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_2] <;> grind

end CC_279_1_2_2

namespace CC_280_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  ((x.victimAgeYears < 16)) ∧ (x.facts.contains .takesOrCausesTakenOutOfPossessionOfParentGuardianOrCaregiver = true) ∧ (x.facts.contains .takingIsAgainstWillOfParentGuardianOrCaregiver = true) ∧ ¬ (x.facts.contains .actsWithLawfulAuthority = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_1, evalCcKtaCond] <;> grind

end CC_280_1

namespace CC_280_2

structure Findings where
  hasLegalCustodyOrControl : Bool
  hasFactualCustodyOrControl : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_2.statement =
      "In ss. 280 to 283, guardian includes any person who has in law or in fact the custody or control of another person. The definition is inclusive." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_2.kind with
    | .definition => (if x.hasLegalCustodyOrControl then true else x.hasFactualCustodyOrControl)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_280_2.Findings) : Prop :=
  ((x.hasLegalCustodyOrControl = true) ∨ (x.hasFactualCustodyOrControl = true))

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_280_2.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_280_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_2] <;> grind

end CC_280_2

namespace CC_281

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  ¬ (x.facts.contains .offenderIsParentGuardianOrLawfulCaregiverS281To283 = true) ∧ ((x.victimAgeYears < 14)) ∧ (x.facts.contains .unlawfullyTakesEnticesConcealsDetainsReceivesOrHarboursChild = true) ∧ (x.facts.contains .intentToDepriveParentGuardianOrCaregiverOfPossession = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_281 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_281, evalCcKtaCond] <;> grind

end CC_281

namespace CC_282_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .offenderIsParentGuardianOrLawfulCaregiverS281To283 = true) ∧ ((x.victimAgeYears < 14)) ∧ (x.facts.contains .takesEnticesConcealsDetainsReceivesOrHarboursChild = true) ∧ (x.facts.contains .contravenesCanadianCustodyOrParentingOrder = true) ∧ (x.facts.contains .intentToDepriveParentGuardianOrCaregiverOfPossession = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_1, evalCcKtaCond] <;> grind

end CC_282_1

namespace CC_282_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .countChargesS282_1Offence = true) ∧ (x.facts.contains .s282_1NotProvenOnlyBecauseAccusedDidNotBelieveValidOrder = true) ∧ (x.facts.contains .evidenceProvesS283Offence = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_2, evalCcKtaCond] <;> grind

end CC_282_2

namespace CC_283_1

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .offenderIsParentGuardianOrLawfulCaregiverS281To283 = true) ∧ ((x.victimAgeYears < 14)) ∧ (x.facts.contains .takesEnticesConcealsDetainsReceivesOrHarboursChild = true) ∧ (x.facts.contains .intentToDepriveParentGuardianOrCaregiverOfPossession = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_1, evalCcKtaCond] <;> grind

end CC_283_1

namespace CC_283_2

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  (x.facts.contains .proceedingsToBeCommencedUnderS283_1 = true) ∧ ¬ (x.facts.contains .attorneyGeneralOrInstructedCounselConsented = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_2, evalCcKtaCond] <;> grind

end CC_283_2

namespace CC_284

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  ((x.facts.contains .chargedUnderS281 = true) ∨ (x.facts.contains .chargedUnderS282 = true) ∨ (x.facts.contains .chargedUnderS283 = true)) ∧ (x.facts.contains .accusedEstablishesConsentOfParentGuardianOrLawfulCaregiver = true)

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_284 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_284, evalCcKtaCond] <;> grind

end CC_284

namespace CC_285

def reference (x : CaLaw.Rules.CcKtaCase) : Prop :=
  ((x.facts.contains .chargedUnderS280 = true) ∨ (x.facts.contains .chargedUnderS281 = true) ∨ (x.facts.contains .chargedUnderS282 = true) ∨ (x.facts.contains .chargedUnderS283 = true)) ∧ ((x.facts.contains .courtSatisfiedNecessaryToProtectYoungPersonFromImminentHarm = true) ∨ (x.facts.contains .accusedEscapingFromDangerOfImminentHarm = true))

theorem correct (x : CaLaw.Rules.CcKtaCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_285 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcKtaCond, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_285, evalCcKtaCond] <;> grind

end CC_285

namespace CC_286

structure Findings where
  hasProceedings280To283 : Bool
  hasYouthConsented : Bool
  hasYouthSuggested : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_286.statement =
      "In proceedings in respect of an offence under ss. 280 to 283, it is not a defence to any charge that a young person consented to or suggested any conduct of the accused. Gap: young person (not defined for this Part)." then
    match CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_286.kind with
    | .definition => (if x.hasProceedings280To283 then (if x.hasYouthConsented then true else x.hasYouthSuggested) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_286.Findings) : Prop :=
  (x.hasProceedings280To283 = true) ∧ ((x.hasYouthConsented = true) ∨ (x.hasYouthSuggested = true))

theorem correct (x : CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_286.Findings) :
    reference x ↔ CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_286.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_286] <;> grind

end CC_286

end CaLaw.Semantics.KidnappingTraffickingAbductionMeaning

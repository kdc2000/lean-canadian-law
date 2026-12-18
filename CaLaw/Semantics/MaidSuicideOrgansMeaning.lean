import CaLaw.Rules.MaidSuicideOrgans

/-! cc-maid-suicide-organs. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.MaidSuicideOrgansMeaning
open CaLaw.Rules

namespace CC_240_1_1_a

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .obtainsOrganForTransplantIntoSelfOrOther = true) ∧ ((x.facts.contains .knowsNeitherDonorNorAuthorizedGaveInformedConsent = true) ∨ (x.facts.contains .recklessAsToInformedConsent = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_a, evalCcMaidCond] <;> grind

end CC_240_1_1_a

namespace CC_240_1_1_b

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .carriesOutParticipatesOrFacilitatesOrganRemoval = true) ∧ ((x.facts.contains .knowsNeitherDonorNorAuthorizedGaveInformedConsent = true) ∨ (x.facts.contains .recklessAsToInformedConsent = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_b, evalCcMaidCond] <;> grind

end CC_240_1_1_b

namespace CC_240_1_1_c

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .doesAnythingInConnectionWithOrganRemoval = true) ∧ (x.facts.contains .actsOnBehalfAtDirectionOrInAssociationWithRemover = true) ∧ ((x.facts.contains .knowsNeitherDonorNorAuthorizedGaveInformedConsent = true) ∨ (x.facts.contains .recklessAsToInformedConsent = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_c, evalCcMaidCond] <;> grind

end CC_240_1_1_c

namespace CC_240_1_2

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .obtainsParticipatesOrFacilitatesObtainingOrganFromOther = true) ∧ (x.facts.contains .purposeIsTransplantIntoSelfOrOther = true) ∧ ((x.facts.contains .knowsOrganObtainedForConsideration = true) ∨ (x.facts.contains .recklessAsToConsideration = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_2, evalCcMaidCond] <;> grind

end CC_240_1_2

namespace CC_240_1_3

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .committedOffence240_1_1 = true) ∨ (x.facts.contains .committedOffence240_1_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_3, evalCcMaidCond] <;> grind

end CC_240_1_3

namespace CC_241_1_a

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .counselsPersonToDieBySuicide = true) ∨ (x.facts.contains .abetsPersonInDyingBySuicide = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_a, evalCcMaidCond] <;> grind

end CC_241_1_a

namespace CC_241_1_b

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .aidsPersonToDieBySuicide = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_b, evalCcMaidCond] <;> grind

end CC_241_1_b

namespace CC_241_2

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .practitionerProvidesMaidToPerson = true) ∧ (x.facts.contains .maidProvidedInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2, evalCcMaidCond] <;> grind

end CC_241_2

namespace CC_241_3

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .doesAnythingToAidPractitionerProvideMaid = true) ∧ (x.facts.contains .maidProvidedInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3, evalCcMaidCond] <;> grind

end CC_241_3

namespace CC_241_4

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .pharmacistDispensesSubstanceToNonPractitioner = true) ∧ (x.facts.contains .dispensedFurtherToPractitionerMaidPrescription = true) ∧ (x.facts.contains .maidProvidedInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4, evalCcMaidCond] <;> grind

end CC_241_4

namespace CC_241_5

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .actsAtOtherPersonsExplicitRequest = true) ∧ (x.facts.contains .purposeIsAidSelfAdministerPrescribedMaidSubstance = true) ∧ (x.facts.contains .maidProvidedInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5, evalCcMaidCond] <;> grind

end CC_241_5

namespace CC_241_5_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .healthCareProfessionalProvidesLawfulMaidInfo = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5_1, evalCcMaidCond] <;> grind

end CC_241_5_1

namespace CC_241_6

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .invokesExemptionInS241_2_To_5 = true) ∧ (x.facts.contains .hasReasonableButMistakenBeliefAboutExemptionFact = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_6, evalCcMaidCond] <;> grind

end CC_241_6

namespace CC_241_7_MAID

structure Findings where
  hasSection241 : Bool
  hasMaidWithin241_1 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_MAID.statement =
      "In s. 241, 'medical assistance in dying' has the same meaning as in s. 241.1." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_MAID.kind with
    | .definition => (if x.hasSection241 then x.hasMaidWithin241_1 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MAID.Findings) : Prop :=
  (x.hasSection241 = true) ∧ (x.hasMaidWithin241_1 = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MAID.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MAID.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_MAID] <;> grind

end CC_241_7_MAID

namespace CC_241_7_MP

structure Findings where
  hasSection241 : Bool
  hasMedicalPractitionerWithin241_1 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_MP.statement =
      "In s. 241, 'medical practitioner' has the same meaning as in s. 241.1." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_MP.kind with
    | .definition => (if x.hasSection241 then x.hasMedicalPractitionerWithin241_1 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MP.Findings) : Prop :=
  (x.hasSection241 = true) ∧ (x.hasMedicalPractitionerWithin241_1 = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MP.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_MP] <;> grind

end CC_241_7_MP

namespace CC_241_7_NP

structure Findings where
  hasSection241 : Bool
  hasNursePractitionerWithin241_1 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_NP.statement =
      "In s. 241, 'nurse practitioner' has the same meaning as in s. 241.1." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_NP.kind with
    | .definition => (if x.hasSection241 then x.hasNursePractitionerWithin241_1 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_NP.Findings) : Prop :=
  (x.hasSection241 = true) ∧ (x.hasNursePractitionerWithin241_1 = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_NP.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_NP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_NP] <;> grind

end CC_241_7_NP

namespace CC_241_7_PHARM

structure Findings where
  hasSection241 : Bool
  hasPharmacistWithin241_1 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_PHARM.statement =
      "In s. 241, 'pharmacist' has the same meaning as in s. 241.1." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_PHARM.kind with
    | .definition => (if x.hasSection241 then x.hasPharmacistWithin241_1 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_PHARM.Findings) : Prop :=
  (x.hasSection241 = true) ∧ (x.hasPharmacistWithin241_1 = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_PHARM.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_PHARM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_7_PHARM] <;> grind

end CC_241_7_PHARM

namespace CC_241_1_MAID

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .practitionerAdministersLethalSubstanceAtRequest = true) ∨ (x.facts.contains .practitionerPrescribesOrProvidesSubstanceForSelfAdminAtRequest = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MAID x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MAID, evalCcMaidCond] <;> grind

end CC_241_1_MAID

namespace CC_241_1_MP

structure Findings where
  hasEntitledUnderProvincialLaw : Bool
  hasPractiseMedicine : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MP.statement =
      "In ss. 241.1 to 241.4, 'medical practitioner' means a person entitled to practise medicine under the laws of a province. Gap: the provincial licensing laws." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MP.kind with
    | .definition => (if x.hasEntitledUnderProvincialLaw then x.hasPractiseMedicine else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_MP.Findings) : Prop :=
  (x.hasEntitledUnderProvincialLaw = true) ∧ (x.hasPractiseMedicine = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_MP.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_MP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MP] <;> grind

end CC_241_1_MP

namespace CC_241_1_NP

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .isRegisteredNurse = true) ∧ (x.facts.contains .entitledUnderProvincialLawAsNpOrEquivalent = true) ∧ (x.facts.contains .entitledToAutonomouslyDiagnoseTestPrescribeAndTreat = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_NP x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_NP, evalCcMaidCond] <;> grind

end CC_241_1_NP

namespace CC_241_1_PHARM

structure Findings where
  hasEntitledUnderProvincialLaw : Bool
  hasPractisePharmacy : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_PHARM.statement =
      "In ss. 241.1 to 241.4, 'pharmacist' means a person entitled to practise pharmacy under the laws of a province. Gap: the provincial licensing laws." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_PHARM.kind with
    | .definition => (if x.hasEntitledUnderProvincialLaw then x.hasPractisePharmacy else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_PHARM.Findings) : Prop :=
  (x.hasEntitledUnderProvincialLaw = true) ∧ (x.hasPractisePharmacy = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_PHARM.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_PHARM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_PHARM] <;> grind

end CC_241_1_PHARM

namespace CC_241_2_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .eligibleForCanadianGovFundedHealthServicesOrWaitingPeriod = true) ∧ ((x.ageYears ≥ 18)) ∧ (x.facts.contains .capableOfHealthDecisions = true) ∧ (x.facts.contains .hasGrievousAndIrremediableMedicalCondition = true) ∧ (x.facts.contains .madeVoluntaryRequestFreeOfExternalPressure = true) ∧ (x.facts.contains .givesInformedConsentAfterSufferingReliefAndPalliativeInfo = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_1, evalCcMaidCond] <;> grind

end CC_241_2_1

namespace CC_241_2_2

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .hasSeriousAndIncurableIllnessDiseaseOrDisability = true) ∧ ¬ (x.facts.contains .conditionIsMentalIllnessOnly = true) ∧ (x.facts.contains .inAdvancedStateOfIrreversibleDeclineInCapability = true) ∧ (x.facts.contains .causesEnduringIntolerableUnrelievableSuffering = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2, evalCcMaidCond] <;> grind

end CC_241_2_2

namespace CC_241_2_2_1

structure Findings where
  hasParagraphTwoA : Bool
  hasMentalIllness : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2_1.statement =
      "For the purposes of s. 241.2(2)(a), a mental illness is not considered to be an illness, disease or disability. Gap: mental illness (no statutory definition)." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2_1.kind with
    | .definition => (if x.hasParagraphTwoA then x.hasMentalIllness else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_2_1.Findings) : Prop :=
  (x.hasParagraphTwoA = true) ∧ (x.hasMentalIllness = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2_1] <;> grind

end CC_241_2_2_1

namespace CC_241_2_3_a

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_a, evalCcMaidCond] <;> grind

end CC_241_2_3_a

namespace CC_241_2_3_b

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ ((x.facts.contains .requestInWritingSignedDatedByRequester = true) ∨ (x.facts.contains .requestInWritingSignedDatedByProxyUnderS241_2_4 = true)) ∧ (x.facts.contains .requestSignedDatedAfterInformedOfGimcByPractitioner = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_b, evalCcMaidCond] <;> grind

end CC_241_2_3_b

namespace CC_241_2_3_c

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_c, evalCcMaidCond] <;> grind

end CC_241_2_3_c

namespace CC_241_2_3_d

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_d x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_d, evalCcMaidCond] <;> grind

end CC_241_2_3_d

namespace CC_241_2_3_e

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_e x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_e, evalCcMaidCond] <;> grind

end CC_241_2_3_e

namespace CC_241_2_3_f

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_f x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_f, evalCcMaidCond] <;> grind

end CC_241_2_3_f

namespace CC_241_2_3_g

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ (x.facts.contains .personHasDifficultyCommunicating = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_g x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_g, evalCcMaidCond] <;> grind

end CC_241_2_3_g

namespace CC_241_2_3_h

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ ¬ (x.facts.contains .finalConsentWaiverS241_2_3_2Applies = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_h x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_h, evalCcMaidCond] <;> grind

end CC_241_2_3_h

namespace CC_241_2_3_1_a

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_a, evalCcMaidCond] <;> grind

end CC_241_2_3_1_a

namespace CC_241_2_3_1_b

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ ((x.facts.contains .requestInWritingSignedDatedByRequester = true) ∨ (x.facts.contains .requestInWritingSignedDatedByProxyUnderS241_2_4 = true)) ∧ (x.facts.contains .requestSignedDatedAfterInformedOfGimcByPractitioner = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_b, evalCcMaidCond] <;> grind

end CC_241_2_3_1_b

namespace CC_241_2_3_1_c

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_c, evalCcMaidCond] <;> grind

end CC_241_2_3_1_c

namespace CC_241_2_3_1_d

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_d x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_d, evalCcMaidCond] <;> grind

end CC_241_2_3_1_d

namespace CC_241_2_3_1_e

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e, evalCcMaidCond] <;> grind

end CC_241_2_3_1_e

namespace CC_241_2_3_1_e_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ ¬ (x.facts.contains .providingPractitionerHasConditionExpertise = true) ∧ ¬ (x.facts.contains .secondPractitionerHasConditionExpertise = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e_1, evalCcMaidCond] <;> grind

end CC_241_2_3_1_e_1

namespace CC_241_2_3_1_f

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_f x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_f, evalCcMaidCond] <;> grind

end CC_241_2_3_1_f

namespace CC_241_2_3_1_g

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_g x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_g, evalCcMaidCond] <;> grind

end CC_241_2_3_1_g

namespace CC_241_2_3_1_h

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_h x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_h, evalCcMaidCond] <;> grind

end CC_241_2_3_1_h

namespace CC_241_2_3_1_i

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ (((x.clearDaysSinceFirstAssessment ≥ 90)) ∨ (x.facts.contains .assessmentsCompleted = true) ∧ (x.facts.contains .bothPractitionersOpineCapacityLossImminent = true) ∧ (x.facts.contains .firstPractitionerConsidersShorterPeriodAppropriate = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_i x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_i, evalCcMaidCond] <;> grind

end CC_241_2_3_1_i

namespace CC_241_2_3_1_j

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true) ∧ (x.facts.contains .personHasDifficultyCommunicating = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_j x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_j, evalCcMaidCond] <;> grind

end CC_241_2_3_1_j

namespace CC_241_2_3_1_k

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .beforeProvidingMaid = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_k x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_k, evalCcMaidCond] <;> grind

end CC_241_2_3_1_k

namespace CC_241_2_3_2

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .naturalDeathReasonablyForeseeable = true) ∧ (x.facts.contains .metS241_2_1AndOtherS241_2_3SafeguardsBeforeCapacityLoss = true) ∧ (x.facts.contains .enteredWrittenArrangementForAdminOnSpecifiedDay = true) ∧ (x.facts.contains .informedOfRiskOfLosingCapacityBeforeSpecifiedDay = true) ∧ (x.facts.contains .consentedInWrittenArrangementToAdminIfCapacityLost = true) ∧ (x.facts.contains .hasLostCapacityToConsentToMaid = true) ∧ ¬ ((x.facts.contains .demonstratesRefusalOrResistanceByWordsSoundsOrGestures = true) ∧ ¬ (x.facts.contains .wordsSoundsGesturesInvoluntaryResponseToContact = true)) ∧ (x.facts.contains .substanceAdministeredPerArrangementTerms = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_2, evalCcMaidCond] <;> grind

end CC_241_2_3_2

namespace CC_241_2_3_3

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .wordsSoundsGesturesInvoluntaryResponseToContact = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_3, evalCcMaidCond] <;> grind

end CC_241_2_3_3

namespace CC_241_2_3_4

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .demonstratesRefusalOrResistanceByWordsSoundsOrGestures = true) ∧ ¬ (x.facts.contains .wordsSoundsGesturesInvoluntaryResponseToContact = true) ∧ (x.facts.contains .maidProvidedOnBasisOfAdvanceConsentS241_2_3_2_a_iv = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_4, evalCcMaidCond] <;> grind

end CC_241_2_3_4

namespace CC_241_2_3_5

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .lostCapacityAfterSelfAdministeringS241_2Substance = true) ∧ (x.facts.contains .enteredWrittenArrangementForPresenceAndSecondSubstance = true) ∧ (x.facts.contains .selfAdministeredFirstSubstanceAndDidNotDieWithinPeriod = true) ∧ (x.facts.contains .secondSubstanceAdministeredPerArrangementTerms = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_5, evalCcMaidCond] <;> grind

end CC_241_2_3_5

namespace CC_241_2_4

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .requesterUnableToSignAndDateRequest = true) ∧ ((x.ageYears ≥ 18)) ∧ (x.facts.contains .understandsNatureOfMaidRequest = true) ∧ ¬ (x.facts.contains .knowsOrBelievesBeneficiaryOrMaterialBenefitFromDeath = true) ∧ (x.facts.contains .signsAndDatesInPresenceOnBehalfAndExpressDirection = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_4, evalCcMaidCond] <;> grind

end CC_241_2_4

namespace CC_241_2_5

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ((x.ageYears ≥ 18)) ∧ (x.facts.contains .understandsNatureOfMaidRequest = true) ∧ ¬ (x.facts.contains .knowsOrBelievesBeneficiaryOrMaterialBenefitFromDeath = true) ∧ ¬ (x.facts.contains .ownsOrOperatesRequesterCareOrResidenceFacility = true) ∧ ¬ (x.facts.contains .directlyInvolvedInProvidingHealthCareToRequester = true) ∧ ¬ (x.facts.contains .directlyProvidesPersonalCareToRequester = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5, evalCcMaidCond] <;> grind

end CC_241_2_5

namespace CC_241_2_5_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ((x.ageYears ≥ 18)) ∧ (x.facts.contains .understandsNatureOfMaidRequest = true) ∧ ¬ (x.facts.contains .knowsOrBelievesBeneficiaryOrMaterialBenefitFromDeath = true) ∧ ¬ (x.facts.contains .ownsOrOperatesRequesterCareOrResidenceFacility = true) ∧ (x.facts.contains .providesHealthOrPersonalCareAsPrimaryOccupation = true) ∧ (x.facts.contains .paidToProvideCareToRequester = true) ∧ ¬ (x.facts.contains .isProvidingMaidPractitioner = true) ∧ ¬ (x.facts.contains .isSecondOpinionPractitioner = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5_1, evalCcMaidCond] <;> grind

end CC_241_2_5_1

namespace CC_241_2_6

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ¬ (x.facts.contains .practitionerIsMentorOrSupervisorOfOther = true) ∧ ¬ (x.facts.contains .practitionerKnowsOrBelievesNonStandardBenefitFromDeath = true) ∧ ¬ (x.facts.contains .practitionerConnectedAffectingObjectivity = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_6, evalCcMaidCond] <;> grind

end CC_241_2_6

namespace CC_241_2_7

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .practitionerProvidesMaidToPerson = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_7 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_7, evalCcMaidCond] <;> grind

end CC_241_2_7

namespace CC_241_2_8

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .practitionerPrescribesOrObtainsSubstanceForMaid = true) ∧ (x.facts.contains .beforeAnyPharmacistDispensesSubstance = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_8 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_8, evalCcMaidCond] <;> grind

end CC_241_2_8

namespace CC_241_2_9

structure Findings where
  hasParticipationOrProvision : Bool
  hasAllegedCompulsionSolelyBySection : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_9.statement =
      "For greater certainty, nothing in s. 241.2 compels an individual to provide or assist in providing medical assistance in dying." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_9.kind with
    | .exemption => (if x.hasParticipationOrProvision then x.hasAllegedCompulsionSolelyBySection else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_9.Findings) : Prop :=
  (x.hasParticipationOrProvision = true) ∧ (x.hasAllegedCompulsionSolelyBySection = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_9.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_9] <;> grind

end CC_241_2_9

namespace CC_241_3_SAFE

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .practitionerProvidesMaidToPerson = true) ∧ ((x.facts.contains .knowinglyFailsNonWaivableSafeguardOrS241_2_8 = true) ∨ (x.facts.contains .knowinglyFailsS241_2_3_h = true) ∧ ¬ (x.facts.contains .finalConsentWaiverS241_2_3_2Applies = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3_SAFE x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3_SAFE, evalCcMaidCond] <;> grind

end CC_241_3_SAFE

namespace CC_241_31_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ((x.facts.contains .practitionerCarriesOutS241_2_1Assessment = true) ∨ (x.facts.contains .practitionerReceivesWrittenMaidRequest = true)) ∧ ¬ (x.facts.contains .exemptedUnderS241_31_3Regulations = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1, evalCcMaidCond] <;> grind

end CC_241_31_1

namespace CC_241_31_1_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .responsibleForPreliminaryS241_2_1Assessments = true) ∧ ¬ (x.facts.contains .exemptedUnderS241_31_3Regulations = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1_1, evalCcMaidCond] <;> grind

end CC_241_31_1_1

namespace CC_241_31_2

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  ((x.facts.contains .pharmacistDispensesSubstanceInConnectionWithMaid = true) ∨ (x.facts.contains .pharmacyTechnicianDispensesSubstanceToAidPractitionerMaid = true)) ∧ ¬ (x.facts.contains .exemptedUnderS241_31_3Regulations = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_2, evalCcMaidCond] <;> grind

end CC_241_31_2

namespace CC_241_31_3

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .ministerConsidersRegulationsNecessary = true) ∧ (x.facts.contains .regsCoverMonitoringProvisionAndCollection = true) ∧ (x.facts.contains .regsCoverUseAnalysisAndInterpretation = true) ∧ (x.facts.contains .regsCoverProtectionPublicationAndDisclosure = true) ∧ (x.facts.contains .regsCoverDisposal = true) ∧ (x.facts.contains .regsCoverClassExemptionsFromS241_31_1_To_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3, evalCcMaidCond] <;> grind

end CC_241_31_3

namespace CC_241_31_3_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .ministerConsultedProvincialHealthRepresentatives = true) ∧ (x.facts.contains .guidelinesConcernDeathCertificatesWhereMaidProvided = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3_1, evalCcMaidCond] <;> grind

end CC_241_31_3_1

namespace CC_241_31_4

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .practitionerKnowinglyFailsS241_31_1 = true) ∨ (x.facts.contains .preliminaryAssessorKnowinglyFailsS241_31_1_1 = true) ∨ (x.facts.contains .pharmacistOrTechKnowinglyFailsS241_31_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_4, evalCcMaidCond] <;> grind

end CC_241_31_4

namespace CC_241_31_5

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .knowinglyContravenesS241_31_3Regulations = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_5, evalCcMaidCond] <;> grind

end CC_241_31_5

namespace CC_241_31_6

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .ministerPerformingS241_31_3FunctionsOrDuties = true) ∧ (x.facts.contains .consultationWithDisabilitiesMinisterAppropriate = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_6, evalCcMaidCond] <;> grind

end CC_241_31_6

namespace CC_241_4_1

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .commitsForgeryInRelationToMaidRequest = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_1, evalCcMaidCond] <;> grind

end CC_241_4_1

namespace CC_241_4_2

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .destroysDocumentRelatingToMaidRequest = true) ∧ ((x.facts.contains .intendsInterfereWithAccessToMaid = true) ∨ (x.facts.contains .intendsInterfereWithLawfulAssessment = true) ∨ (x.facts.contains .intendsInterfereWithInvokingMaidExemption = true) ∨ (x.facts.contains .intendsInterfereWithS241_31InfoProvision = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_2, evalCcMaidCond] <;> grind

end CC_241_4_2

namespace CC_241_4_3

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .committedOffence241_4_1 = true) ∨ (x.facts.contains .committedOffence241_4_2 = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_3, evalCcMaidCond] <;> grind

end CC_241_4_3

namespace CC_241_4_4

structure Findings where
  hasSubsection241_4_2 : Bool
  hasDocumentUnder321 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_4.statement =
      "In s. 241.4(2), 'document' has the same meaning as in s. 321 (outside this block; relied on by reference)." then
    match CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_4.kind with
    | .definition => (if x.hasSubsection241_4_2 then x.hasDocumentUnder321 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_4_4.Findings) : Prop :=
  (x.hasSubsection241_4_2 = true) ∧ (x.hasDocumentUnder321 = true)

theorem correct (x : CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_4_4.Findings) :
    reference x ↔ CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_4_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_4] <;> grind

end CC_241_4_4

namespace CC_242

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .isFemalePregnantAndAboutToBeDelivered = true) ∧ (x.facts.contains .failsToProvideReasonableDeliveryAssistance = true) ∧ ((x.facts.contains .intendsChildShallNotLive = true) ∨ (x.facts.contains .intendsToConcealBirthOfChild = true)) ∧ ((x.facts.contains .childPermanentlyInjuredAsResultOfFailure = true) ∨ (x.facts.contains .childDiesNearBirthAsResultOfFailure = true))

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_242 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_242, evalCcMaidCond] <;> grind

end CC_242

namespace CC_243

def reference (x : CaLaw.Rules.CcMaidCase) : Prop :=
  (x.facts.contains .disposesOfDeadBodyOfChild = true) ∧ (x.facts.contains .intendsToConcealMotherDeliveredOfChild = true)

theorem correct (x : CaLaw.Rules.CcMaidCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_243 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMaidCond, CaLaw.Rules.MaidSuicideOrgans.rule_CC_243, evalCcMaidCond] <;> grind

end CC_243

end CaLaw.Semantics.MaidSuicideOrgansMeaning

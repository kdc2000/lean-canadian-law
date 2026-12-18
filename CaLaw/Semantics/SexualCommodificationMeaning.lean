import CaLaw.Rules.SexualCommodification

/-! cc-sexual-commodification. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SexualCommodificationMeaning
open CaLaw.Rules

namespace CC_286_1_1

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .obtainsSexualServicesForConsideration = true) ∨ (x.facts.contains .communicatesToObtainSexualServicesForConsideration = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_1, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_1

namespace CC_286_1_1_a_i

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .prosecutedByIndictment = true) ∧ (x.facts.contains .inPublicPlaceOrOpenToPublicView = true) ∧ (x.facts.contains .placeIsOrNextToProtectedPlace = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_i x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_i, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_1_a_i

namespace CC_286_1_1_a_ii

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .prosecutedByIndictment = true) ∧ ¬ (x.facts.contains .caseUnder286_1_1_a_i = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_ii x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_ii, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_1_a_ii

namespace CC_286_1_1_b_i

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .prosecutedBySummaryConviction = true) ∧ (x.facts.contains .caseUnder286_1_1_a_i = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_i x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_i, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_1_b_i

namespace CC_286_1_1_b_ii

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .prosecutedBySummaryConviction = true) ∧ ¬ (x.facts.contains .caseUnder286_1_1_a_i = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_ii x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_ii, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_1_b_ii

namespace CC_286_1_2

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  ((x.facts.contains .obtainsSexualServicesForConsideration = true) ∨ (x.facts.contains .communicatesToObtainSexualServicesForConsideration = true)) ∧ (x.providerAge < 18)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_2, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_2

namespace CC_286_1_3

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .earlierConviction286_1_2 = true) ∨ (x.facts.contains .earlierConvictionFormer212_4 = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_1_3, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_1_3

namespace CC_286_1_4

structure Findings where
  hasRepeatOffenceInquiry : Bool
  hasConvictionSequenceMet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualCommodification.rule_CC_286_1_4.statement =
      "For s. 286.1, in deciding whether a convicted person has committed a subsequent offence, the only question is the sequence of convictions; no consideration is given to the sequence in which the offences were committed, whether any offence occurred before or after any conviction, or whether the offences were prosecuted by indictment or summary conviction." then
    match CaLaw.Rules.SexualCommodification.rule_CC_286_1_4.kind with
    | .definition => (if x.hasRepeatOffenceInquiry then x.hasConvictionSequenceMet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_4.Findings) : Prop :=
  (x.hasRepeatOffenceInquiry = true) ∧ (x.hasConvictionSequenceMet = true)

theorem correct (x : CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualCommodification.rule_CC_286_1_4] <;> grind

end CC_286_1_4

namespace CC_286_1_5

structure Findings where
  hasSection286_1 : Bool
  hasPlaceUnder197 : Bool
  hasPublicPlaceUnder197 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualCommodification.rule_CC_286_1_5.statement =
      "For s. 286.1, 'place' and 'public place' have the same meaning as in s. 197(1). External gap: the s. 197(1) definitions (outside this block)." then
    match CaLaw.Rules.SexualCommodification.rule_CC_286_1_5.kind with
    | .definition => (if x.hasSection286_1 then (if x.hasPlaceUnder197 then true else x.hasPublicPlaceUnder197) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_5.Findings) : Prop :=
  (x.hasSection286_1 = true) ∧ ((x.hasPlaceUnder197 = true) ∨ (x.hasPublicPlaceUnder197 = true))

theorem correct (x : CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualCommodification.rule_CC_286_1_5] <;> grind

end CC_286_1_5

namespace CC_286_2_1

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .receivesMaterialBenefit = true) ∧ (x.facts.contains .knowsBenefitDerivedFrom286_1_1 = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_1, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_1

namespace CC_286_2_2

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .receivesMaterialBenefit = true) ∧ (x.facts.contains .knowsBenefitDerivedFrom286_1_2 = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_2, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_2

namespace CC_286_2_3

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .evidenceLivesWithOrHabituallyInCompanyOfProvider = true) ∧ ¬ (x.facts.contains .evidenceToTheContrary = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_3, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_3

namespace CC_286_2_4_a

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .benefitInLegitimateLivingArrangement = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_a, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_4_a

namespace CC_286_2_4_b

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .benefitFromLegalOrMoralObligation = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_b, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_4_b

namespace CC_286_2_4_c

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .benefitForServiceOrGoodOfferedToGeneralPublicOnSameTerms = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_c, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_4_c

namespace CC_286_2_4_d

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .benefitForServiceOrGoodNotOfferedToGeneralPublic = true) ∧ ¬ (x.facts.contains .counselledOrEncouragedProvider = true) ∧ (x.facts.contains .benefitProportionateToValue = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_d x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_d, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_4_d

namespace CC_286_2_5

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .commitsOffence286_2_1Or2 = true) ∧ ((x.facts.contains .usedOrThreatenedViolenceIntimidationCoercion = true) ∨ (x.facts.contains .abusedPositionOfTrustPowerAuthority = true) ∨ (x.facts.contains .providedIntoxicatingSubstanceToAidProvider = true) ∨ (x.facts.contains .engagedInConduct286_3Offence = true) ∨ (x.facts.contains .benefitInCommercialEnterprise = true))

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_5, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_5

namespace CC_286_2_6

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .convictedOf286_2Offence = true) ∧ (x.facts.contains .benefitInCommercialEnterprise = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_2_6, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_2_6

namespace CC_286_3_1

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .procuresPersonToOfferSexualServices = true) ∨ (x.facts.contains .facilitates286_1_1ByRecruitingHoldingOrControl = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_3_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_3_1, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_3_1

namespace CC_286_3_2

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  ((x.facts.contains .procuresPersonToOfferSexualServices = true) ∨ (x.facts.contains .facilitates286_1_2ByRecruitingHoldingOrControl = true)) ∧ (x.providerAge < 18)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_3_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_3_2, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_3_2

namespace CC_286_4

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .knowinglyAdvertisesSexualServicesOffer = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_4, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_4

namespace CC_286_5_1_a

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .benefitDerivedFromOwnSexualServices = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_a, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_5_1_a

namespace CC_286_5_1_b

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .advertisementRelatesToOwnSexualServices = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_b, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_5_1_b

namespace CC_286_5_2

def reference (x : CaLaw.Rules.CcScCase) : Prop :=
  (x.facts.contains .prosecutedAsPartyNotPrincipal = true) ∧ (x.facts.contains .offenceRelatesToOwnSexualServices = true)

theorem correct (x : CaLaw.Rules.CcScCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcScCond, CaLaw.Rules.SexualCommodification.rule_CC_286_5_2, evalCcScCond, ccScFactHolds] <;> grind

end CC_286_5_2

end CaLaw.Semantics.SexualCommodificationMeaning

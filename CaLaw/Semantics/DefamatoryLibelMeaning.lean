import CaLaw.Rules.DefamatoryLibel

/-! cc-defamatory-libel. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.DefamatoryLibelMeaning
open CaLaw.Rules

namespace CC_297

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .isPaperMagazineOrPeriodical = true) ∧ ((x.publicationIntervalDays ≤ 31)) ∧ ((x.facts .containsPublicNewsIntelligenceEventsOrRemarks = true) ∧ (x.facts .printedForSale = true) ∧ (x.facts .publishedPeriodicallyOrInParts = true) ∨ (x.facts .printedToBeDispersedAndMadePublic = true) ∧ (x.facts .containsAdvertisementsExclusivelyOrPrincipally = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_297 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_297, evalCcDlCond] <;> grind

end CC_297

namespace CC_298_1

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .matterPublished = true) ∧ ¬ (x.facts .hasLawfulJustificationOrExcuse = true) ∧ ((x.facts .likelyToInjureReputationByHatredContemptOrRidicule = true) ∨ (x.facts .designedToInsultSubject = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_298_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_298_1, evalCcDlCond] <;> grind

end CC_298_1

namespace CC_298_2

structure Findings where
  hasDirectExpression : Bool
  hasInsinuation : Bool
  hasIrony : Bool
  hasLegibleWords : Bool
  hasSignifyingObject : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DefamatoryLibel.rule_CC_298_2.statement =
      "A defamatory libel may be expressed directly or by insinuation or irony, (a) in words legibly marked on any substance, or (b) by any object signifying a defamatory libel otherwise than by words." then
    match CaLaw.Rules.DefamatoryLibel.rule_CC_298_2.kind with
    | .definition => (if (if (if x.hasDirectExpression then true else x.hasInsinuation) then true else x.hasIrony) then (if x.hasLegibleWords then true else x.hasSignifyingObject) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DefamatoryLibelMeaning.CC_298_2.Findings) : Prop :=
  ((x.hasDirectExpression = true) ∨ (x.hasInsinuation = true) ∨ (x.hasIrony = true)) ∧ ((x.hasLegibleWords = true) ∨ (x.hasSignifyingObject = true))

theorem correct (x : CaLaw.Semantics.DefamatoryLibelMeaning.CC_298_2.Findings) :
    reference x ↔ CaLaw.Semantics.DefamatoryLibelMeaning.CC_298_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DefamatoryLibel.rule_CC_298_2] <;> grind

end CC_298_2

namespace CC_299

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .exhibitsLibelInPublic = true) ∨ (x.facts .causesLibelToBeReadOrSeen = true) ∨ (x.facts .showsOrDeliversOrCausesShownOrDelivered = true) ∧ (x.facts .intendsReadOrSeenByOtherThanDefamed = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_299 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_299, evalCcDlCond] <;> grind

end CC_299

namespace CC_300

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesDefamatoryLibel = true) ∧ (x.facts .knowsLibelIsFalse = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_300 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_300, evalCcDlCond] <;> grind

end CC_300

namespace CC_301

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesDefamatoryLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_301 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_301, evalCcDlCond] <;> grind

end CC_301

namespace CC_302_1

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  ((x.facts .publishesDefamatoryLibel = true) ∨ (x.facts .threatensToPublishDefamatoryLibel = true) ∨ (x.facts .offersToAbstainFromPublishingDefamatoryLibel = true) ∨ (x.facts .offersToPreventPublicationOfDefamatoryLibel = true)) ∧ ((x.facts .intendsToExtortMoney = true) ∨ (x.facts .intendsToInduceAppointmentOrOfficeOfProfitOrTrust = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_302_1, evalCcDlCond] <;> grind

end CC_302_1

namespace CC_302_2

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  ((x.facts .personRefusedMoneyExtortion = true) ∨ (x.facts .personRefusedAppointmentOrOffice = true)) ∧ (x.facts .actsAsResultOfRefusal = true) ∧ ((x.facts .publishesDefamatoryLibel = true) ∨ (x.facts .threatensToPublishDefamatoryLibel = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_302_2, evalCcDlCond] <;> grind

end CC_302_2

namespace CC_302_3

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  ((x.facts .publishesDefamatoryLibel = true) ∨ (x.facts .threatensToPublishDefamatoryLibel = true) ∨ (x.facts .offersToAbstainFromPublishingDefamatoryLibel = true) ∨ (x.facts .offersToPreventPublicationOfDefamatoryLibel = true)) ∧ ((x.facts .intendsToExtortMoney = true) ∨ (x.facts .intendsToInduceAppointmentOrOfficeOfProfitOrTrust = true)) ∨ ((x.facts .personRefusedMoneyExtortion = true) ∨ (x.facts .personRefusedAppointmentOrOffice = true)) ∧ (x.facts .actsAsResultOfRefusal = true) ∧ ((x.facts .publishesDefamatoryLibel = true) ∨ (x.facts .threatensToPublishDefamatoryLibel = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_302_3, evalCcDlCond] <;> grind

end CC_302_3

namespace CC_303_1

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .isNewspaperProprietor = true) ∧ (x.facts .defamatoryMatterInsertedAndPublishedInNewspaper = true) ∧ ¬ ((x.facts .proprietorProvesInsertedWithoutKnowledge = true) ∧ (x.facts .proprietorProvesInsertedWithoutNegligence = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_303_1, evalCcDlCond] <;> grind

end CC_303_1

namespace CC_303_2

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .proprietorGivesGeneralAuthorityToManageNewspaper = true) ∧ (x.facts .authorizedManagerInsertsDefamatoryMatter = true) ∧ ¬ (x.facts .provedProprietorIntendedAuthorityToIncludeDefamatoryMatter = true) ∧ ¬ (x.facts .provedProprietorContinuedAuthorityAfterKnowingInsertion = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_303_2, evalCcDlCond] <;> grind

end CC_303_2

namespace CC_303_3

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .sellsNumberOrPartOfNewspaperContainingLibel = true) ∧ ¬ (x.facts .knowsNumberOrPartContainsDefamatoryMatter = true) ∧ ¬ (x.facts .knowsDefamatoryMatterHabituallyContainedInNewspaper = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_303_3, evalCcDlCond] <;> grind

end CC_303_3

namespace CC_304_1

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .sellsNonNewspaperItemContainingDefamatoryMatter = true) ∧ ¬ (x.facts .knowsAtTimeOfSaleItemContainsDefamatoryMatter = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_304_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_304_1, evalCcDlCond] <;> grind

end CC_304_1

namespace CC_304_2

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .servantInCourseOfEmploymentSellsNonNewspaperItem = true) ∧ ¬ (x.facts .provedEmployerAuthorizedSaleKnowingDefamatoryMatterContained = true) ∧ ¬ ((x.facts .itemIsPeriodical = true) ∧ (x.facts .provedEmployerAuthorizedSaleKnowingHabituallyContained = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_304_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_304_2, evalCcDlCond] <;> grind

end CC_304_2

namespace CC_305_a

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesInJudicialCourtProceeding = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_305_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_305_a, evalCcDlCond] <;> grind

end CC_305_a

namespace CC_305_b

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesInInquiry = true) ∧ ((x.facts .inquiryUnderAuthorityOfAct = true) ∨ (x.facts .inquiryByOrderOfHerMajesty = true) ∨ (x.facts .inquiryUnderPublicOrProvincialDepartment = true)) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_305_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_305_b, evalCcDlCond] <;> grind

end CC_305_b

namespace CC_306_a

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesPetitionMatterToLegislature = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_306_a, evalCcDlCond] <;> grind

end CC_306_a

namespace CC_306_b

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesPaperByOrderOrAuthorityOfLegislature = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_306_b, evalCcDlCond] <;> grind

end CC_306_b

namespace CC_306_c

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesExtractOrAbstractOfS306Paper = true) ∧ (x.facts .publishesInGoodFaith = true) ∧ ¬ (x.facts .hasIllWillToPersonDefamed = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_306_c, evalCcDlCond] <;> grind

end CC_306_c

namespace CC_307_1

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesInGoodFaith = true) ∧ ((x.facts .forInformationOfPublic = true) ∧ (x.facts .fairReportOfParliamentaryOrPublicCourtProceedings = true) ∨ (x.facts .fairCommentOnParliamentaryOrPublicCourtProceedings = true)) ∧ ¬ ((x.facts .publishesReportOfParliamentaryMarriageOrDivorceEvidence = true) ∧ (¬ (x.facts .hasAuthorityOrLeaveOfHouse = true) ∨ (x.facts .contraryToRuleOrderOrPracticeOfHouse = true))) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_307_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_307_1, evalCcDlCond] <;> grind

end CC_307_1

namespace CC_307_2

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesReportOfParliamentaryMarriageOrDivorceEvidence = true) ∧ (¬ (x.facts .hasAuthorityOrLeaveOfHouse = true) ∨ (x.facts .contraryToRuleOrderOrPracticeOfHouse = true))

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_307_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_307_2, evalCcDlCond] <;> grind

end CC_307_2

namespace CC_308

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesInGoodFaith = true) ∧ (x.facts .publishedInNewspaper = true) ∧ (x.facts .fairAndAccurateReportOfPublicMeeting = true) ∧ (x.facts .meetingLawfullyConvenedForLawfulPurpose = true) ∧ (x.facts .meetingOpenToPublic = true) ∧ (x.facts .publicationForPublicBenefit = true) ∧ ¬ (x.facts .refusedConspicuousReasonableExplanationOrContradiction = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_308 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_308, evalCcDlCond] <;> grind

end CC_308

namespace CC_309

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesDefamatoryMatter = true) ∧ (x.facts .believesMatterIsTrue = true) ∧ (x.facts .beliefOfTruthOnReasonableGrounds = true) ∧ (x.facts .relevantToPublicInterestDiscussionForPublicBenefit = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_309 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_309, evalCcDlCond] <;> grind

end CC_309

namespace CC_310_a

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesFairCommentsOnPublicConductOfPublicAffairsPerson = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_310_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_310_a, evalCcDlCond] <;> grind

end CC_310_a

namespace CC_310_b

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesFairCommentsOnPublishedWorkExhibitionOrPublicCommunication = true) ∧ (x.facts .commentsConfinedToCriticismOfIt = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_310_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_310_b, evalCcDlCond] <;> grind

end CC_310_b

namespace CC_311

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .provesPublicationMannerForPublicBenefitAtTime = true) ∧ (x.facts .provesMatterItselfWasTrue = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_311 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_311, evalCcDlCond] <;> grind

end CC_311

namespace CC_312

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  ((x.facts .publishesOnInvitationOrChallengeOfSubject = true) ∨ (x.facts .publishesAsNecessaryToRefuteSubjectsDefamation = true)) ∧ (x.facts .believesMatterIsTrue = true) ∧ (x.facts .relevantToInvitationChallengeOrRefutation = true) ∧ ¬ (x.facts .exceedsWhatIsReasonablySufficientInCircumstances = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_312 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_312, evalCcDlCond] <;> grind

end CC_312

namespace CC_313

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesInAnswerToInquiries = true) ∧ ((x.facts .inquirerHasInterestInKnowingTruth = true) ∨ (x.facts .publisherBelievesOnReasonableGroundsInquirerHasInterest = true)) ∧ (x.facts .publishesInGoodFaith = true) ∧ (x.facts .forPurposeOfGivingInfoInAnswerToInquiries = true) ∧ (x.facts .believesMatterIsTrue = true) ∧ (x.facts .relevantToInquiries = true) ∧ ¬ (x.facts .exceedsWhatIsReasonablySufficientInCircumstances = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_313 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_313, evalCcDlCond] <;> grind

end CC_313

namespace CC_314

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesToAnotherForPurposeOfGivingInfo = true) ∧ ((x.facts .recipientHasInterestInKnowingTruth = true) ∨ (x.facts .publisherBelievesOnReasonableGroundsRecipientHasInterest = true)) ∧ (x.facts .giversConductReasonableInCircumstances = true) ∧ (x.facts .relevantToSubjectMatter = true) ∧ ((x.facts .matterIsTrue = true) ∨ ¬ (x.facts .hasIllWillToPersonDefamed = true) ∧ (x.facts .believesMatterIsTrue = true) ∧ (x.facts .beliefOfTruthOnReasonableGrounds = true)) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_314 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_314, evalCcDlCond] <;> grind

end CC_314

namespace CC_315

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .publishesInGoodFaith = true) ∧ (x.facts .forPurposeOfSeekingRedressForWrongOrGrievance = true) ∧ ((x.facts .recipientHasRightOrObligationToRedress = true) ∨ (x.facts .publisherBelievesOnReasonableGroundsRecipientHasRightOrObligation = true)) ∧ (x.facts .believesMatterIsTrue = true) ∧ (x.facts .relevantToRedressSought = true) ∧ ¬ (x.facts .exceedsWhatIsReasonablySufficientInCircumstances = true) ∧ (x.facts .noOtherGroundForLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_315 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_315, evalCcDlCond] <;> grind

end CC_315

namespace CC_316_1

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .accusedAllegedToHavePublishedDefamatoryLibel = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_316_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_316_1, evalCcDlCond] <;> grind

end CC_316_1

namespace CC_316_2

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .accusedAllegedToHavePublishedDefamatoryLibel = true) ∧ (x.facts .courtSatisfiedMatterInLegislaturePaper = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_316_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_316_2, evalCcDlCond] <;> grind

end CC_316_2

namespace CC_316_3

structure Findings where
  hasAuthorisedSpeakerOrClerk : Bool
  hasCertifiedLegislativePublication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DefamatoryLibel.rule_CC_316_3.statement =
      "For s. 316, a certificate under the hand of the Speaker or clerk of the Senate or House of Commons or the legislature of a province, to the effect that the matter alleged to be defamatory was contained in a paper published by order or under the authority of that body, is conclusive evidence of that fact. Carried as a definition: an evidentiary rule for s. 316." then
    match CaLaw.Rules.DefamatoryLibel.rule_CC_316_3.kind with
    | .definition => (if x.hasAuthorisedSpeakerOrClerk then x.hasCertifiedLegislativePublication else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DefamatoryLibelMeaning.CC_316_3.Findings) : Prop :=
  (x.hasAuthorisedSpeakerOrClerk = true) ∧ (x.hasCertifiedLegislativePublication = true)

theorem correct (x : CaLaw.Semantics.DefamatoryLibelMeaning.CC_316_3.Findings) :
    reference x ↔ CaLaw.Semantics.DefamatoryLibelMeaning.CC_316_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DefamatoryLibel.rule_CC_316_3] <;> grind

end CC_316_3

namespace CC_317_JURY

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .trialOfIndictmentForPublishingDefamatoryLibel = true) ∧ (x.facts .pleaOfNotGuiltyPleaded = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_317_JURY x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_317_JURY, evalCcDlCond] <;> grind

end CC_317_JURY

namespace CC_317_JUDGE

def reference (x : CaLaw.Rules.CcDlCase) : Prop :=
  (x.facts .trialOfIndictmentForPublishingDefamatoryLibel = true) ∧ (x.facts .pleaOfNotGuiltyPleaded = true)

theorem correct (x : CaLaw.Rules.CcDlCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_317_JUDGE x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDlCond, CaLaw.Rules.DefamatoryLibel.rule_CC_317_JUDGE, evalCcDlCond] <;> grind

end CC_317_JUDGE

end CaLaw.Semantics.DefamatoryLibelMeaning

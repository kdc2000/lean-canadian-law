import CaLaw.Semantics.OasConditions

/-!
# CaLaw.Semantics.OasFindings: Old Age Security rules on supplied findings

References and correspondence theorems for thirteen rules of the
oas-pension-eligibility-amount block whose typed condition is a
conjunction of supplied findings: Old Age Security Act ss. 2.1(1),
3(1)(a), 3(5), 4(2), 4.1, 5(2), 5(4) to (8) and 5.1 (snapshot
855cdfc; see the interp-oas-* files in semantic/interpretations).

Each theorem states that the findings the pinned text names are
exactly the findings the generated rule requires, no more and no
fewer. That is the whole of what is proved for these rules. Whether a
finding is true of a real person is not formalized.

The last section covers the two adjustment-quarter definitions of
s. 2, whose typed condition is that the payment quarter is one of the
four listed.
-/
namespace CaLaw.Semantics.OasFindings

open CaLaw.Rules CaLaw.Rules.OasPensionEligibilityAmount
open CaLaw.Semantics.OasConditions (found)

/-! ## Section 2.1(1): amount of a full monthly pension -/

/-- Reference only: the amount is calculated in accordance with
    section 7 and has not been increased under subsection 7.1(1) or (2). -/
def fullAmountReference (c : OasPensionCase) : Prop :=
  found c .fullPensionCalculatedUnderSection7 ∧
    found c .fullAmountExcludesS7_1DeferralIncrease

theorem fullAmount_iff (c : OasPensionCase) :
    fullAmountReference c ↔ evalRuleOasPensionCond rule_OASP_2_1_1 c = true := by
  simp [fullAmountReference, found, evalRuleOasPensionCond, rule_OASP_2_1_1,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 3(1)(a): pensioners on July 1, 1977 -/

/-- Reference only, paragraph (a): the person was a pensioner on
    July 1, 1977. -/
def pensioner1977Reference (c : OasPensionCase) : Prop :=
  found c .wasPensionerOn19770701

theorem pensioner1977_iff (c : OasPensionCase) :
    pensioner1977Reference c ↔ evalRuleOasPensionCond rule_OASP_3_1A c = true := by
  simp [pensioner1977Reference, found, evalRuleOasPensionCond, rule_OASP_3_1A,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 3(5): later residence -/

/-- Reference only: the application for a partial pension has been
    approved and the increase rests on residence after that approval. -/
def laterResidenceReference (c : OasPensionCase) : Prop :=
  found c .partialPensionApplicationApproved ∧
    found c .increaseBasedOnPostApprovalResidence

theorem laterResidence_iff (c : OasPensionCase) :
    laterResidenceReference c ↔ evalRuleOasPensionCond rule_OASP_3_5 c = true := by
  simp [laterResidenceReference, found, evalRuleOasPensionCond, rule_OASP_3_5,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 4(2): regulations on legal residence -/

/-- Reference only, subsection (2): regulations are made for the
    purposes of subsection (1). -/
def legalResidenceRegulationsReference (c : OasPensionCase) : Prop :=
  found c .regulationsMadeForS4_1Purposes

theorem legalResidenceRegulations_iff (c : OasPensionCase) :
    legalResidenceRegulationsReference c ↔
      evalRuleOasPensionCond rule_OASP_4_2 c = true := by
  simp [legalResidenceRegulationsReference, found, evalRuleOasPensionCond, rule_OASP_4_2,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 4.1: presumption -/

/-- Reference only: the Minister intends to waive the application
    under subsection 5(4), the information available includes the
    prescribed information, and there is no evidence to the contrary. -/
def presumptionReference (c : OasPensionCase) : Prop :=
  found c .ministerIntendsToWaiveApplicationUnderS5_4 ∧
    found c .availableInfoIncludesPrescribedInfo ∧ found c .noEvidenceToTheContrary

theorem presumption_iff (c : OasPensionCase) :
    presumptionReference c ↔ evalRuleOasPensionCond rule_OASP_4_d1 c = true := by
  simp [presumptionReference, found, evalRuleOasPensionCond, rule_OASP_4_d1,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

/-! ## Section 5(2): deemed application -/

/-- Reference only: an allowance ceases to be payable to the person
    because the person reached 65. -/
def deemedApplicationReference (c : OasPensionCase) : Prop :=
  found c .allowanceCeasedPayableUnderPartIII ∧ found c .cessationByReasonOfAttaining65

theorem deemedApplication_iff (c : OasPensionCase) :
    deemedApplicationReference c ↔ evalRuleOasPensionCond rule_OASP_5_2 c = true := by
  simp [deemedApplicationReference, found, evalRuleOasPensionCond, rule_OASP_5_2,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 5(4) to (8): waiver of application -/

/-- Reference only, subsection (4): the waiver is made on the day the
    person attains 65, and on that day the Minister is satisfied that
    the person is qualified. -/
def waiverReference (c : OasPensionCase) : Prop :=
  found c .waiverExercisedOnDayAttains65 ∧
    found c .ministerSatisfiedOnDayAttains65OfQualification

theorem waiver_iff (c : OasPensionCase) :
    waiverReference c ↔ evalRuleOasPensionCond rule_OASP_5_4 c = true := by
  simp [waiverReference, found, evalRuleOasPensionCond, rule_OASP_5_4,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (5): the Minister intends to waive the
    requirement for an application in respect of the person. -/
def noticeOfIntentReference (c : OasPensionCase) : Prop :=
  found c .ministerIntendsToWaiveApplicationUnderS5_4

theorem noticeOfIntent_iff (c : OasPensionCase) :
    noticeOfIntentReference c ↔ evalRuleOasPensionCond rule_OASP_5_5 c = true := by
  simp [noticeOfIntentReference, found, evalRuleOasPensionCond, rule_OASP_5_5,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (6): it is before the day the person
    attains 65 and the information the Minister provided has
    inaccuracies. -/
def inaccuraciesReference (c : OasPensionCase) : Prop :=
  found c .beforeDayAttains65 ∧ found c .inaccuraciesInMinisterInfoUnderS5_5

theorem inaccuracies_iff (c : OasPensionCase) :
    inaccuraciesReference c ↔ evalRuleOasPensionCond rule_OASP_5_6 c = true := by
  simp [inaccuraciesReference, found, evalRuleOasPensionCond, rule_OASP_5_6,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (7): it is before the day the person
    attains 65 and the person notifies the Minister in writing of the
    decision to decline. -/
def decliningWaiverReference (c : OasPensionCase) : Prop :=
  found c .beforeDayAttains65 ∧ found c .personDeclinesWaiverInWriting

theorem decliningWaiver_iff (c : OasPensionCase) :
    decliningWaiverReference c ↔ evalRuleOasPensionCond rule_OASP_5_7 c = true := by
  simp [decliningWaiverReference, found, evalRuleOasPensionCond, rule_OASP_5_7,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (8): it is before the day the person
    attains 65. -/
def cancellationOfWaiverReference (c : OasPensionCase) : Prop :=
  found c .beforeDayAttains65

theorem cancellationOfWaiver_iff (c : OasPensionCase) :
    cancellationOfWaiverReference c ↔ evalRuleOasPensionCond rule_OASP_5_8 c = true := by
  simp [cancellationOfWaiverReference, found, evalRuleOasPensionCond, rule_OASP_5_8,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 5.1: withdrawal of application -/

/-- Reference only, subsection (1): written notice of withdrawal is
    given to the Minister before payment of the pension commences. -/
def withdrawalReference (c : OasPensionCase) : Prop :=
  found c .writtenWithdrawalNoticeGivenToMinister ∧ found c .beforePensionPaymentCommences

theorem withdrawal_iff (c : OasPensionCase) :
    withdrawalReference c ↔ evalRuleOasPensionCond rule_OASP_5_1_1 c = true := by
  simp [withdrawalReference, found, evalRuleOasPensionCond, rule_OASP_5_1_1,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (2): the application was withdrawn
    under subsection (1), the use is after that time, and the use is
    to determine the applicant's eligibility for a pension. -/
def withdrawnApplicationReference (c : OasPensionCase) : Prop :=
  found c .applicationWithdrawnUnderS5_1_1 ∧ found c .proposedUseAfterWithdrawal ∧
    found c .useIsEligibilityDetermination

theorem withdrawnApplication_iff (c : OasPensionCase) :
    withdrawnApplicationReference c ↔ evalRuleOasPensionCond rule_OASP_5_1_2 c = true := by
  simp [withdrawnApplicationReference, found, evalRuleOasPensionCond, rule_OASP_5_1_2,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

/-! ## Section 2: first and second adjustment quarters

The two generated rules carry the four three-month periods as prose.
Their typed condition is only that the payment quarter is one of the
four the definitions list, and that is all that is proved here. -/

/-- Reference only: the payment quarter commences on the first day of
    April, July, October or January, the four cases each definition
    lists. -/
def quarterCommencesOnListedDay (c : OasPensionCase) : Prop :=
  c.paymentQuarter = .april ∨ c.paymentQuarter = .july ∨
    c.paymentQuarter = .october ∨ c.paymentQuarter = .january

theorem firstAdjustmentQuarter_iff (c : OasPensionCase) :
    quarterCommencesOnListedDay c ↔
      evalRuleOasPensionCond rule_OASP_2_FIRST_ADJ_Q c = true := by
  cases h : c.paymentQuarter <;>
    simp [quarterCommencesOnListedDay, evalRuleOasPensionCond, rule_OASP_2_FIRST_ADJ_Q,
      evalOasPensionCond, h]

theorem secondAdjustmentQuarter_iff (c : OasPensionCase) :
    quarterCommencesOnListedDay c ↔
      evalRuleOasPensionCond rule_OASP_2_SECOND_ADJ_Q c = true := by
  cases h : c.paymentQuarter <;>
    simp [quarterCommencesOnListedDay, evalRuleOasPensionCond, rule_OASP_2_SECOND_ADJ_Q,
      evalOasPensionCond, h]

example : evalRuleOasPensionCond rule_OASP_2_FIRST_ADJ_Q { paymentQuarter := .july } = true := by
  decide
example : evalRuleOasPensionCond rule_OASP_2_SECOND_ADJ_Q { } = false := by decide

end CaLaw.Semantics.OasFindings

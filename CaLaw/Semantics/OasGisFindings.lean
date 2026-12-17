import CaLaw.Semantics.OasGisConditions

/-!
# CaLaw.Semantics.OasGisFindings: Guaranteed Income Supplement rules on supplied findings

References and correspondence theorems for rules of the oas-gis block
whose typed condition is a single supplied finding or a conjunction
of supplied findings: Old Age Security Act s. 2 (income), ss. 11(1),
(3.2) and (4), 12(4), 12.1(5), 14(1.01) to (6), 15(1.1), (2.1) to
(2.3), (3.1) and (3.3), 17, 18.1 and 18.2 (snapshot 855cdfc; see the
interp-oas-gis-* files in semantic/interpretations).

The last section covers three section 2 definitions (first and second
adjustment quarter, payment period) whose typed condition is only a
gate on the quarter or month supplied.

Each theorem states that the findings the pinned text names are
exactly the findings the generated rule requires, no more and no
fewer. That is the whole of what is proved for these rules. Whether a
finding is true of a real person is not formalized.
-/

set_option linter.unusedSimpArgs false

namespace CaLaw.Semantics.OasGisFindings

open CaLaw.Rules CaLaw.Rules.OasGis
open CaLaw.Semantics.OasGisConditions (found)

/-! ## Section 2: income -/

/-- Reference only, s. 2, definition of income: the amount is the person's
    income for the calendar year computed in accordance with the Income
    Tax Act with the adjustments the definition lists. -/
def incomeReference (c : OasGisCase) : Prop :=
  found c .computedUnderItaWithS2Adjustments

theorem income_iff (c : OasGisCase) :
    incomeReference c ↔ evalRuleOasGisCond rule_OAS_2_INCOME c = true := by
  simp only [incomeReference, found, evalRuleOasGisCond, rule_OAS_2_INCOME, evalOasGisCond,
    oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    bne_iff_ne]
  all_goals grind

/-! ## Section 11: the supplement, notice of intent and waiver -/

/-- Reference only, s. 11(1): the recipient is a pensioner and the month
    is a month in a payment period. -/
def supplementPayableReference (c : OasGisCase) : Prop :=
  found c .recipientIsPensioner ∧ found c .monthInPaymentPeriod

theorem supplementPayable_iff (c : OasGisCase) :
    supplementPayableReference c ↔ evalRuleOasGisCond rule_OAS_11_1 c = true := by
  simp only [supplementPayableReference, found, evalRuleOasGisCond, rule_OAS_11_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(3.2): the Minister intends to waive the
    requirement for an application in respect of the person under
    subsection (3.1). -/
def noticeOfIntentReference (c : OasGisCase) : Prop :=
  found c .ministerIntendsToWaiveUnderS11_3_1

theorem noticeOfIntent_iff (c : OasGisCase) :
    noticeOfIntentReference c ↔ evalRuleOasGisCond rule_OAS_11_3_2 c = true := by
  simp only [noticeOfIntentReference, found, evalRuleOasGisCond, rule_OAS_11_3_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(4): an application for payment of a supplement
    has been made in respect of a payment period before the payment period
    in question. -/
def waiverOnEarlierApplicationReference (c : OasGisCase) : Prop :=
  found c .supplementAppMadeForEarlierPaymentPeriod

theorem waiverOnEarlierApplication_iff (c : OasGisCase) :
    waiverOnEarlierApplicationReference c ↔ evalRuleOasGisCond rule_OAS_11_4 c = true := by
  simp only [waiverOnEarlierApplicationReference, found, evalRuleOasGisCond, rule_OAS_11_4,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Sections 12(4) and 12.1(5): a fall in the Consumer Price Index -/

/-- Reference only, s. 12(4): in relation to the payment quarter, the
    Consumer Price Index for the first adjustment quarter is lower than
    the Consumer Price Index for the second adjustment quarter. -/
def noSupplementAdjustmentReference (c : OasGisCase) : Prop :=
  found c .cpiFirstAdjustmentQuarterLowerThanSecond

theorem noSupplementAdjustment_iff (c : OasGisCase) :
    noSupplementAdjustmentReference c ↔ evalRuleOasGisCond rule_OAS_12_4 c = true := by
  simp only [noSupplementAdjustmentReference, found, evalRuleOasGisCond, rule_OAS_12_4,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 12.1(5): in relation to the payment quarter, the
    Consumer Price Index for the first adjustment quarter is lower than
    the Consumer Price Index for the second adjustment quarter. -/
def noAmountAdjustmentReference (c : OasGisCase) : Prop :=
  found c .cpiFirstAdjustmentQuarterLowerThanSecond

theorem noAmountAdjustment_iff (c : OasGisCase) :
    noAmountAdjustmentReference c ↔ evalRuleOasGisCond rule_OAS_12_1_5 c = true := by
  simp only [noAmountAdjustmentReference, found, evalRuleOasGisCond, rule_OAS_12_1_5,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 14: statements of income -/

/-- Reference only, s. 14(1.01): the income information has been made
    available to the Minister under the Act. -/
def statementWaiverReference (c : OasGisCase) : Prop :=
  found c .incomeInfoMadeAvailableUnderAct

theorem statementWaiver_iff (c : OasGisCase) :
    statementWaiverReference c ↔ evalRuleOasGisCond rule_OAS_14_1_01 c = true := by
  simp only [statementWaiverReference, found, evalRuleOasGisCond, rule_OAS_14_1_01,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(1.1): the requirement for an application for
    payment of a supplement has been waived under subsection 11(3.1) or
    (4). -/
def estimateOfIncomeReference (c : OasGisCase) : Prop :=
  found c .appWaivedUnderS11_3_1OrS11_4

theorem estimateOfIncome_iff (c : OasGisCase) :
    estimateOfIncomeReference c ↔ evalRuleOasGisCond rule_OAS_14_1_1 c = true := by
  simp only [estimateOfIncomeReference, found, evalRuleOasGisCond, rule_OAS_14_1_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(1.2): the person's income for a base calendar
    year has been estimated under subsection (1.1). -/
def statementAfterEstimateReference (c : OasGisCase) : Prop :=
  found c .incomeEstimatedUnderS14_1_1

theorem statementAfterEstimate_iff (c : OasGisCase) :
    statementAfterEstimateReference c ↔ evalRuleOasGisCond rule_OAS_14_1_2 c = true := by
  simp only [statementAfterEstimateReference, found, evalRuleOasGisCond, rule_OAS_14_1_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(2): the person ceased in the current payment
    period to hold an office or employment or to carry on a business, the
    statement is filed not later than the end of the second payment period
    after it, and the statement is filed in addition to the statement of
    income required by subsection (1), or the statement described in
    paragraph 15(2)(a). -/
def retirementStatementReference (c : OasGisCase) : Prop :=
  found c .ceasedEmploymentOrBusinessInCurrentPeriod ∧
    found c .filedWithinTwoPaymentPeriodsAfterCurrent ∧
    found c .filedInAdditionToS14_1OrS15_2_aStatement

theorem retirementStatement_iff (c : OasGisCase) :
    retirementStatementReference c ↔ evalRuleOasGisCond rule_OAS_14_2 c = true := by
  simp only [retirementStatementReference, found, evalRuleOasGisCond, rule_OAS_14_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(3): the person ceased, in the last month of a
    calendar year that ends in the current payment period, to hold an
    office or employment or to carry on a business, the statement is filed
    not later than the end of the second payment period after it, and the
    statement is filed in addition to the statement of income required by
    subsection (1), or the statement described in paragraph 15(2)(a). -/
def lastMonthRetirementStatementReference (c : OasGisCase) : Prop :=
  found c .ceasedEmploymentOrBusinessInLastMonthOfYearEndingInPeriod ∧
    found c .filedWithinTwoPaymentPeriodsAfterCurrent ∧
    found c .filedInAdditionToS14_1OrS15_2_aStatement

theorem lastMonthRetirementStatement_iff (c : OasGisCase) :
    lastMonthRetirementStatementReference c ↔ evalRuleOasGisCond rule_OAS_14_3 c = true := by
  simp only [lastMonthRetirementStatementReference, found, evalRuleOasGisCond, rule_OAS_14_3,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(4): the person suffered in the current payment
    period a loss of income due to termination of or reduction in pension
    income, the statement is filed not later than the end of the second
    payment period after it, and the statement is filed in addition to the
    statement of income required by subsection (1), or the statement
    described in paragraph 15(2)(a). -/
def pensionLossStatementReference (c : OasGisCase) : Prop :=
  found c .sufferedPensionIncomeLossInCurrentPeriod ∧
    found c .filedWithinTwoPaymentPeriodsAfterCurrent ∧
    found c .filedInAdditionToS14_1OrS15_2_aStatement

theorem pensionLossStatement_iff (c : OasGisCase) :
    pensionLossStatementReference c ↔ evalRuleOasGisCond rule_OAS_14_4 c = true := by
  simp only [pensionLossStatementReference, found, evalRuleOasGisCond, rule_OAS_14_4,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(5): the person ceased to hold an office or
    employment or to carry on a business in the last calendar year ending
    before the payment period, or in a month before the payment period and
    after that year; the statement is filed not later than the end of the
    payment period immediately after the current one; and the statement is
    filed in addition to the statement of income required by subsection
    (1), or the statement described in paragraph 15(2)(a). -/
def earlierRetirementStatementReference (c : OasGisCase) : Prop :=
  found c .ceasedInPriorYearOrBetweenYearAndPeriod ∧
    found c .filedWithinOnePaymentPeriodAfterCurrent ∧
    found c .filedInAdditionToS14_1OrS15_2_aStatement

theorem earlierRetirementStatement_iff (c : OasGisCase) :
    earlierRetirementStatementReference c ↔ evalRuleOasGisCond rule_OAS_14_5 c = true := by
  simp only [earlierRetirementStatementReference, found, evalRuleOasGisCond, rule_OAS_14_5,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 14(6): the person suffered a loss of income due to
    termination of or reduction in pension income in the last calendar
    year ending before the payment period, or in a month before the
    payment period and after that year; the statement is filed not later
    than the end of the payment period immediately after the current one;
    and the statement is filed in addition to the statement of income
    required by subsection (1), or the statement described in paragraph
    15(2)(a). -/
def earlierPensionLossStatementReference (c : OasGisCase) : Prop :=
  found c .sufferedPensionLossInPriorYearOrBetweenYearAndPeriod ∧
    found c .filedWithinOnePaymentPeriodAfterCurrent ∧
    found c .filedInAdditionToS14_1OrS15_2_aStatement

theorem earlierPensionLossStatement_iff (c : OasGisCase) :
    earlierPensionLossStatementReference c ↔ evalRuleOasGisCond rule_OAS_14_6 c = true := by
  simp only [earlierPensionLossStatementReference, found, evalRuleOasGisCond, rule_OAS_14_6,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 15: spouses and common-law partners -/

/-- Reference only, s. 15(1.1): the application requirement has been
    waived under subsection 11(4), the person had no spouse or common-law
    partner immediately before the last payment period for which a
    supplement was paid or, if none was paid, applied for, and the person
    has one immediately before the current payment period. -/
def changeOfStatusNoticeReference (c : OasGisCase) : Prop :=
  found c .requirementWaivedUnderS11_4 ∧ found c .noSpouseBeforeLastPaidOrAppliedPeriod ∧
    found c .hasSpouseBeforeCurrentPeriod

theorem changeOfStatusNotice_iff (c : OasGisCase) :
    changeOfStatusNoticeReference c ↔ evalRuleOasGisCond rule_OAS_15_1_1 c = true := by
  simp only [changeOfStatusNoticeReference, found, evalRuleOasGisCond, rule_OAS_15_1_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(2.1): the information described in subsection
    (1) has been submitted to the Minister in a joint application referred
    to in subsection 19(4). -/
def jointApplicationWaiverReference (c : OasGisCase) : Prop :=
  found c .s15_1InfoSubmittedInJointS19_4App

theorem jointApplicationWaiver_iff (c : OasGisCase) :
    jointApplicationWaiverReference c ↔ evalRuleOasGisCond rule_OAS_15_2_1 c = true := by
  simp only [jointApplicationWaiverReference, found, evalRuleOasGisCond, rule_OAS_15_2_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(2.2): the information has been made available to
    the Minister under the Act. -/
def partnerStatementWaiverReference (c : OasGisCase) : Prop :=
  found c .spousalIncomeInfoMadeAvailableUnderAct

theorem partnerStatementWaiver_iff (c : OasGisCase) :
    partnerStatementWaiverReference c ↔ evalRuleOasGisCond rule_OAS_15_2_2 c = true := by
  simp only [partnerStatementWaiverReference, found, evalRuleOasGisCond, rule_OAS_15_2_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(2.3): the Minister intends to waive the
    requirement for an application in respect of the person under
    subsection 11(3.1), and the person has a spouse or common-law partner. -/
def partnerNoticeOfIntentReference (c : OasGisCase) : Prop :=
  found c .ministerIntendsToWaiveUnderS11_3_1 ∧ found c .hasSpouseOrCommonLawPartner

theorem partnerNoticeOfIntent_iff (c : OasGisCase) :
    partnerNoticeOfIntentReference c ↔ evalRuleOasGisCond rule_OAS_15_2_3 c = true := by
  simp only [partnerNoticeOfIntentReference, found, evalRuleOasGisCond, rule_OAS_15_2_3,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(3.1), second branch: the cancellation of the
    direction made under subsection (3) comes after any investigation of
    the circumstances that the Minister considers necessary. -/
def cancelDirectionReference (c : OasGisCase) : Prop :=
  found c .afterMinisterInvestigation

theorem cancelDirection_iff (c : OasGisCase) :
    cancelDirectionReference c ↔ evalRuleOasGisCond rule_OAS_15_3_1B c = true := by
  simp only [cancelDirectionReference, found, evalRuleOasGisCond, rule_OAS_15_3_1B,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(3.3), second branch: the cancellation of the
    direction made under subsection (3.2) comes after any investigation of
    the circumstances that the Minister considers necessary. -/
def cancelIncarcerationDirectionReference (c : OasGisCase) : Prop :=
  found c .afterMinisterInvestigation

theorem cancelIncarcerationDirection_iff (c : OasGisCase) :
    cancelIncarcerationDirectionReference c ↔ evalRuleOasGisCond rule_OAS_15_3_3B c = true := by
  simp only [cancelIncarcerationDirectionReference, found, evalRuleOasGisCond,
    rule_OAS_15_3_3B, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Sections 17 to 18.2: payment, cessation and cancellation -/

/-- Reference only, s. 17: payment of the supplement is approved after the
    end of the month for which the first payment of the supplement may be
    made. -/
def lateApprovalReference (c : OasGisCase) : Prop :=
  found c .approvedAfterFirstPayableMonthEnd

theorem lateApproval_iff (c : OasGisCase) :
    lateApprovalReference c ↔ evalRuleOasGisCond rule_OAS_17 c = true := by
  simp only [lateApprovalReference, found, evalRuleOasGisCond, rule_OAS_17, evalOasGisCond,
    oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    bne_iff_ne]
  all_goals grind

/-- Reference only, s. 18.1: a pensioner has made a request to the
    Minister in writing that the supplement cease to be payable, and the
    Minister has approved the request. -/
def cessationOnRequestReference (c : OasGisCase) : Prop :=
  found c .pensionerRequestedSupplementCessationInWriting ∧
    found c .ministerApprovedCessationRequest

theorem cessationOnRequest_iff (c : OasGisCase) :
    cessationOnRequestReference c ↔ evalRuleOasGisCond rule_OAS_18_1 c = true := by
  simp only [cessationOnRequestReference, found, evalRuleOasGisCond, rule_OAS_18_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 18.2(1): the request for cancellation is made in
    the prescribed manner and within the prescribed time after payment of
    the supplement has commenced. -/
def cancellationRequestReference (c : OasGisCase) : Prop :=
  found c .cancellationInPrescribedManner ∧
    found c .cancellationWithinPrescribedTimeAfterCommencement

theorem cancellationRequest_iff (c : OasGisCase) :
    cancellationRequestReference c ↔ evalRuleOasGisCond rule_OAS_18_2_1 c = true := by
  simp only [cancellationRequestReference, found, evalRuleOasGisCond, rule_OAS_18_2_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 18.2(2): the request is granted and the amount of
    any supplement and related allowance is repaid within the prescribed
    time. -/
def cancellationEffectReference (c : OasGisCase) : Prop :=
  found c .cancellationRequestGranted ∧
    found c .supplementAndAllowanceRepaidWithinPrescribedTime

theorem cancellationEffect_iff (c : OasGisCase) :
    cancellationEffectReference c ↔ evalRuleOasGisCond rule_OAS_18_2_2 c = true := by
  simp only [cancellationEffectReference, found, evalRuleOasGisCond, rule_OAS_18_2_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 2: adjustment quarters and payment period

The generated rules carry the three-month periods of the two
adjustment-quarter definitions as prose. Their typed condition is only
that the payment quarter is one of the four the definitions list, and
that is all that is proved for them here. -/

/-- Reference only: the payment quarter commences on the first day of
    April, July, October or January, the four cases each definition
    lists. -/
def quarterCommencesOnListedDay (c : OasGisCase) : Prop :=
  c.paymentQuarter = .april ∨ c.paymentQuarter = .july ∨
    c.paymentQuarter = .october ∨ c.paymentQuarter = .january

theorem firstAdjustmentQuarter_iff (c : OasGisCase) :
    quarterCommencesOnListedDay c ↔ evalRuleOasGisCond rule_OAS_2_FIRST_ADJ_Q c = true := by
  cases h : c.paymentQuarter <;>
    simp [quarterCommencesOnListedDay, evalRuleOasGisCond, rule_OAS_2_FIRST_ADJ_Q,
      evalOasGisCond, h]

theorem secondAdjustmentQuarter_iff (c : OasGisCase) :
    quarterCommencesOnListedDay c ↔ evalRuleOasGisCond rule_OAS_2_SECOND_ADJ_Q c = true := by
  cases h : c.paymentQuarter <;>
    simp [quarterCommencesOnListedDay, evalRuleOasGisCond, rule_OAS_2_SECOND_ADJ_Q,
      evalOasGisCond, h]

example : evalRuleOasGisCond rule_OAS_2_FIRST_ADJ_Q { paymentQuarter := .july } = true := by
  decide
example : evalRuleOasGisCond rule_OAS_2_SECOND_ADJ_Q { } = false := by decide

/-- Section 2, payment period, paragraph (a): the month is before
    April 1998. A value below 190001 means no month was supplied. -/
def inFiscalYearPeriod (c : OasGisCase) : Prop :=
  190001 ≤ c.yyyymm ∧ c.yyyymm < 199804

/-- Section 2, payment period, paragraph (b): the month is in the
    period that begins on April 1, 1998 and ends on June 30, 1999. -/
def inTransitionPeriod (c : OasGisCase) : Prop :=
  199804 ≤ c.yyyymm ∧ c.yyyymm ≤ 199906

/-- Section 2, payment period, paragraph (c): the month is after
    June 1999. -/
def inJulyToJunePeriod (c : OasGisCase) : Prop :=
  199907 ≤ c.yyyymm

/-- Reference only, s. 2, definition of payment period: one of paragraphs
    (a) to (c) of the definition assigns a payment period to the month:
    the month is before April 1998, or in the period from April 1998 to
    June 1999, or after June 1999. -/
def paymentPeriodReference (c : OasGisCase) : Prop :=
  inFiscalYearPeriod c ∨ inTransitionPeriod c ∨ inJulyToJunePeriod c

theorem paymentPeriod_iff (c : OasGisCase) :
    paymentPeriodReference c ↔ evalRuleOasGisCond rule_OAS_2_PAYMENT_PERIOD c = true := by
  simp only [paymentPeriodReference, inFiscalYearPeriod, inTransitionPeriod,
    inJulyToJunePeriod, found, evalRuleOasGisCond, rule_OAS_2_PAYMENT_PERIOD, evalOasGisCond,
    oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    bne_iff_ne]
  all_goals grind

/-- No month falls under two paragraphs of the definition. -/
theorem paymentPeriod_paragraphs_exclusive (c : OasGisCase) :
    ¬ (inFiscalYearPeriod c ∧ inTransitionPeriod c) ∧
      ¬ (inFiscalYearPeriod c ∧ inJulyToJunePeriod c) ∧
      ¬ (inTransitionPeriod c ∧ inJulyToJunePeriod c) := by
  simp only [inFiscalYearPeriod, inTransitionPeriod, inJulyToJunePeriod]
  omega

end CaLaw.Semantics.OasGisFindings

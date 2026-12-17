import CaLaw.Rules.OasGis

/-!
# CaLaw.Semantics.OasGisConditions: Guaranteed Income Supplement condition rules

References and correspondence theorems for twenty-nine rules of the
oas-gis block whose typed condition has numbers or logical structure
of its own: Old Age Security Act s. 2 (common-law partner, specially
qualified individual), s. 2.1, s. 11(2) to (8), s. 12.1(3), s. 14(7),
s. 15(2) to (9) and s. 16(2) (snapshot 855cdfc; see the
interp-oas-gis-* files in semantic/interpretations).

Each reference is a proposition written from the pinned text over the
same case record the generated evaluator reads. Each theorem states
that the reference holds exactly when the evaluator of the generated
rule returns true.

Scope: the logical shape of each provision over supplied findings,
months and counts. Whether a finding is true of a real person, and
how the supplied months and counts are established, are not
formalized here. No amount of supplement is computed in this module.

Where the generated rule tests a date as "after month M", the
reference names the first month that qualifies. Where the text lists
things that have not happened, the reference lists them one by one
even where the generated rule negates a disjunction.
-/

set_option linter.unusedSimpArgs false

namespace CaLaw.Semantics.OasGisConditions

open CaLaw.Rules CaLaw.Rules.OasGis

/-! ## Shared terms -/

/-- A finding is supplied for the case. -/
def found (c : OasGisCase) (f : OasGisFact) : Prop :=
  c.facts.contains f = true

instance (c : OasGisCase) (f : OasGisFact) : Decidable (found c f) := by
  unfold found; infer_instance

/-- One year, counted in months. -/
def oneYearInMonths : Nat := 12

/-- Section 2: the person has resided in Canada after attaining
    eighteen for an aggregate period of ten or more years. -/
def tenOrMoreYears (c : OasGisCase) : Prop :=
  10 ≤ c.canadaResYearsAfter18

/-- Section 2, paragraphs (a) and (b) of the definition of specially
    qualified individual: a pension or allowance was payable to the
    person for March 1996 or an earlier month, or for January 2001 or
    an earlier month where, before March 7, 1996, the person was
    residing in Canada as a citizen or permanent resident. -/
def exceptedByEarlierBenefit (c : OasGisCase) : Prop :=
  found c .pensionOrAllowancePayableByMarch1996 ∨
    (found c .pensionOrAllowancePayableByJan2001 ∧
      found c .residedInCanadaAsCitizenOrPrBefore19960307)

/-- Section 11(2): an application has been made by the pensioner and
    payment has been approved under Part II. -/
def applicationRequirementMet (c : OasGisCase) : Prop :=
  found c .pensionerAppliedForSupplement ∧ found c .supplementApprovedUnderPartII

/-- "Before the day on which the person attains 65 years of age", over
    an age in completed years. An age of 0 means none was supplied. -/
def beforeAttaining65 (c : OasGisCase) : Prop :=
  1 ≤ c.ageYears ∧ c.ageYears < 65

/-- Section 11(5) and (6): the notice comes "not later than fifteen
    days before" the month, that is, fifteen days or more ahead. -/
def noticeInTime (c : OasGisCase) : Prop :=
  15 ≤ c.daysNoticeBeforeMonth

/-- Section 11(7)(a): the month is more than eleven months before the
    month of receipt, deeming or waiver of the application. -/
def tooEarly (c : OasGisCase) : Prop :=
  11 < c.monthsBeforeAppOrWaiver

/-- Section 11(7)(b): no pension may be paid to the pensioner for the
    month. -/
def noPensionForMonth (c : OasGisCase) : Prop :=
  ¬ found c .pensionPayableForMonth

/-- Section 11(7)(c): the pensioner is absent from Canada throughout
    the month, having remained outside Canada before it for six
    consecutive months, exclusive of the month of departure. -/
def absentAfterSixMonths (c : OasGisCase) : Prop :=
  found c .absentFromCanadaThroughoutMonth ∧ 6 ≤ c.consecutiveAbsenceMonthsPrior

/-- Section 11(7)(d): the pensioner is not resident in Canada
    throughout the month, having ceased to reside in Canada six months
    before its beginning. -/
def nonResidentAfterSixMonths (c : OasGisCase) : Prop :=
  found c .notResidentInCanadaThroughoutMonth ∧ 6 ≤ c.monthsSinceCeasedResidence

/-- Section 11(7)(e): during the month an undertaking by a sponsor is
    in effect under the Immigration and Refugee Protection Act. -/
def sponsored (c : OasGisCase) : Prop :=
  found c .irpaSponsorUndertakingInEffect

/-- Section 15(2), paragraphs (a) to (c): the spouse or common-law
    partner has filed a statement of income, or an application for a
    supplement has been received from them, or their income has been
    estimated under subsection 14(1.1). -/
def spouseParticulars (c : OasGisCase) : Prop :=
  found c .spouseFiledIncomeStatement ∨ found c .spouseAppliedForSupplement ∨
    found c .spouseIncomeEstimatedUnderS14_1_1

/-- Section 15(3)(a): no application or statement has been filed by or
    received from the spouse or common-law partner, and no estimate of
    their income has been made under subsection 14(1.1). -/
def noSpouseParticulars (c : OasGisCase) : Prop :=
  ¬ found c .spouseFiledIncomeStatement ∧ ¬ found c .spouseAppliedForSupplement ∧
    ¬ found c .spouseIncomeEstimatedUnderS14_1_1

/-- Paragraph 15(3)(a) is the denial of the three steps of 15(2). -/
theorem noSpouseParticulars_iff (c : OasGisCase) :
    noSpouseParticulars c ↔ ¬ spouseParticulars c := by
  simp only [noSpouseParticulars, spouseParticulars]
  grind

/-- The payment period "commences after June 30, 1999": its first
    month, written YYYYMM, is July 1999 or later. -/
def periodAfterJune1999 (c : OasGisCase) : Prop :=
  199907 ≤ c.paymentPeriodStartYyyymm

/-- The payment period "ends before July 1, 1999": its last month,
    written YYYYMM, is June 1999 or earlier. A value below 190001
    means no month was supplied. -/
def periodEndsBeforeJuly1999 (c : OasGisCase) : Prop :=
  190001 ≤ c.paymentPeriodEndYyyymm ∧ c.paymentPeriodEndYyyymm ≤ 199906

/-! ## Section 2: common-law partner and specially qualified individual -/

/-- Reference only, s. 2, definition of common-law partner: the person is
    cohabiting with the individual in a conjugal relationship at the
    relevant time, and has so cohabited for a continuous period of at
    least one year, counted as twelve months. -/
def commonLawPartnerReference (c : OasGisCase) : Prop :=
  found c .cohabitingInConjugalRelationship ∧ oneYearInMonths ≤ c.cohabitationMonths

theorem commonLawPartner_iff (c : OasGisCase) :
    commonLawPartnerReference c ↔ evalRuleOasGisCond rule_OAS_2_COMMON_LAW_PARTNER c = true := by
  simp only [commonLawPartnerReference, oneYearInMonths, found, evalRuleOasGisCond,
    rule_OAS_2_COMMON_LAW_PARTNER, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true,
    Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 2, definition of specially qualified individual:
    the person has not resided in Canada after attaining eighteen for an
    aggregate period of ten or more years, and is not a person excepted by
    paragraph (a) or (b) of the definition. -/
def speciallyQualifiedReference (c : OasGisCase) : Prop :=
  ¬ tenOrMoreYears c ∧ ¬ exceptedByEarlierBenefit c

theorem speciallyQualified_iff (c : OasGisCase) :
    speciallyQualifiedReference c ↔ evalRuleOasGisCond rule_OAS_2_SQI c = true := by
  simp only [speciallyQualifiedReference, tenOrMoreYears, exceptedByEarlierBenefit, found,
    evalRuleOasGisCond, rule_OAS_2_SQI, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true,
    Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 2.1: amounts not increased by deferral -/

/-- Reference only, s. 2.1(1): the amount is calculated in accordance with
    section 7 and has not been increased under subsection 7.1(1) or (2). -/
def fullMonthlyPensionReference (c : OasGisCase) : Prop :=
  found c .calculatedUnderS7 ∧ ¬ found c .increasedUnderS7_1Deferral

theorem fullMonthlyPension_iff (c : OasGisCase) :
    fullMonthlyPensionReference c ↔ evalRuleOasGisCond rule_OAS_2_1_1 c = true := by
  simp only [fullMonthlyPensionReference, found, evalRuleOasGisCond, rule_OAS_2_1_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 2.1(2): the pensioner's monthly pension, or the
    pension, has not been increased under subsection 7.1(1) or (2). -/
def monthlyPensionReference (c : OasGisCase) : Prop :=
  ¬ found c .increasedUnderS7_1Deferral

theorem monthlyPension_iff (c : OasGisCase) :
    monthlyPensionReference c ↔ evalRuleOasGisCond rule_OAS_2_1_2 c = true := by
  simp only [monthlyPensionReference, found, evalRuleOasGisCond, rule_OAS_2_1_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 11: application, waiver and limitations -/

/-- Reference only, s. 11(2): the bar on payment applies: it is not the
    case that the pensioner has applied and payment has been approved
    under Part II. -/
def applicationRequiredReference (c : OasGisCase) : Prop :=
  ¬ applicationRequirementMet c

theorem applicationRequired_iff (c : OasGisCase) :
    applicationRequiredReference c ↔ evalRuleOasGisCond rule_OAS_11_2 c = true := by
  simp only [applicationRequiredReference, applicationRequirementMet, found,
    evalRuleOasGisCond, rule_OAS_11_2, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true,
    Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- The bar applies exactly when the application or the approval is
    missing. -/
theorem applicationRequired_missing (c : OasGisCase) :
    applicationRequiredReference c ↔
      (¬ found c .pensionerAppliedForSupplement ∨
        ¬ found c .supplementApprovedUnderPartII) := by
  simp only [applicationRequiredReference, applicationRequirementMet]
  grind

/-- Reference only, s. 11(3): an allowance ceased to be payable to the
    person by reason of the person having reached sixty-five, and the
    person has reached that age. -/
def deemedApplicationReference (c : OasGisCase) : Prop :=
  found c .allowanceCeasedDueToAge65 ∧ 65 ≤ c.ageYears

theorem deemedApplication_iff (c : OasGisCase) :
    deemedApplicationReference c ↔ evalRuleOasGisCond rule_OAS_11_3 c = true := by
  simp only [deemedApplicationReference, found, evalRuleOasGisCond, rule_OAS_11_3,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(3.1): the person has attained sixty-five, and on
    the day of attaining it the Minister was satisfied, on information
    available under the Act, that the person is qualified under section 11
    for payment of a supplement. -/
def waiverAtSixtyFiveReference (c : OasGisCase) : Prop :=
  65 ≤ c.ageYears ∧ found c .ministerSatisfiedQualifiedUnderS11AtAge65

theorem waiverAtSixtyFive_iff (c : OasGisCase) :
    waiverAtSixtyFiveReference c ↔ evalRuleOasGisCond rule_OAS_11_3_1 c = true := by
  simp only [waiverAtSixtyFiveReference, found, evalRuleOasGisCond, rule_OAS_11_3_1,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(3.3): the time is before the day the person
    attains sixty-five, and the information provided under subsection
    (3.2) contains inaccuracies. -/
def correctionReference (c : OasGisCase) : Prop :=
  beforeAttaining65 c ∧ found c .inaccuraciesInS11_3_2Info

theorem correction_iff (c : OasGisCase) :
    correctionReference c ↔ evalRuleOasGisCond rule_OAS_11_3_3 c = true := by
  simp only [correctionReference, beforeAttaining65, found, evalRuleOasGisCond,
    rule_OAS_11_3_3, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(3.4): the time is before the day the person
    attains sixty-five, and the person notifies the Minister in writing of
    the decision to decline the waiver. -/
def decliningWaiverReference (c : OasGisCase) : Prop :=
  beforeAttaining65 c ∧ found c .notifiedMinisterInWritingOfDecline

theorem decliningWaiver_iff (c : OasGisCase) :
    decliningWaiverReference c ↔ evalRuleOasGisCond rule_OAS_11_3_4 c = true := by
  simp only [decliningWaiverReference, beforeAttaining65, found, evalRuleOasGisCond,
    rule_OAS_11_3_4, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(3.5): the time is before the day the person
    attains sixty-five, and the Minister notifies the person in writing
    that an application is required. -/
def cancellationOfWaiverReference (c : OasGisCase) : Prop :=
  beforeAttaining65 c ∧ found c .ministerNotifiesInWritingOfAppRequirement

theorem cancellationOfWaiver_iff (c : OasGisCase) :
    cancellationOfWaiverReference c ↔ evalRuleOasGisCond rule_OAS_11_3_5 c = true := by
  simp only [cancellationOfWaiverReference, beforeAttaining65, found, evalRuleOasGisCond,
    rule_OAS_11_3_5, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(5): the requirement for an application was
    waived under subsection (4), an application is required for a
    subsequent month or months in the payment period, and the written
    notice comes not later than fifteen days before the first of them. -/
def subsequentApplicationNoticeReference (c : OasGisCase) : Prop :=
  found c .requirementWaivedUnderS11_4 ∧ found c .appRequiredForSubsequentMonthsInPeriod ∧
    noticeInTime c

theorem subsequentApplicationNotice_iff (c : OasGisCase) :
    subsequentApplicationNoticeReference c ↔ evalRuleOasGisCond rule_OAS_11_5 c = true := by
  simp only [subsequentApplicationNoticeReference, noticeInTime, found, evalRuleOasGisCond,
    rule_OAS_11_5, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(6): the notice that an application is required
    comes not later than fifteen days before the month, or the first of
    the months, in question. -/
def cancellationNoticeReference (c : OasGisCase) : Prop :=
  noticeInTime c

theorem cancellationNotice_iff (c : OasGisCase) :
    cancellationNoticeReference c ↔ evalRuleOasGisCond rule_OAS_11_6 c = true := by
  simp only [cancellationNoticeReference, noticeInTime, found, evalRuleOasGisCond,
    rule_OAS_11_6, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 11(7): no supplement may be paid for the month: at
    least one of paragraphs (a) to (e) describes it. -/
def noSupplementReference (c : OasGisCase) : Prop :=
  tooEarly c ∨ noPensionForMonth c ∨ absentAfterSixMonths c ∨ nonResidentAfterSixMonths c ∨
    sponsored c

theorem noSupplement_iff (c : OasGisCase) :
    noSupplementReference c ↔ evalRuleOasGisCond rule_OAS_11_7 c = true := by
  simp only [noSupplementReference, tooEarly, noPensionForMonth, absentAfterSixMonths,
    nonResidentAfterSixMonths, sponsored, found, evalRuleOasGisCond, rule_OAS_11_7,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Each paragraph alone bars payment. -/
theorem noSupplement_of_sponsored (c : OasGisCase) (h : sponsored c) :
    evalRuleOasGisCond rule_OAS_11_7 c = true :=
  (noSupplement_iff c).mp (Or.inr (Or.inr (Or.inr (Or.inr h))))

/-- A month that none of the paragraphs describes is not barred: the
    application came in time, a pension is payable, and the pensioner
    was absent for only five months. -/
example : evalRuleOasGisCond rule_OAS_11_7
    { monthsBeforeAppOrWaiver := 11, consecutiveAbsenceMonthsPrior := 5,
      facts := [.pensionPayableForMonth, .absentFromCanadaThroughoutMonth] } = false := by decide

/-- Recorded limit of the generated rule: it reports the sponsorship
    bar of paragraph (e) even when a subsection (8) finding is
    supplied beside it. Subsection (8) is a separate rule, and the
    two are not joined. -/
example : evalRuleOasGisCond rule_OAS_11_7
    { facts := [.pensionPayableForMonth, .irpaSponsorUndertakingInEffect,
        .qualifiedBeforeS11_8_aInForce] } = true := by decide

/-- Reference only, s. 11(8): paragraph (7)(e) does not apply: the person
    was qualified to receive a pension or an allowance immediately before
    paragraph (8)(a) came into force, or an event provided by the
    regulations has occurred. -/
def sponsorshipExceptionReference (c : OasGisCase) : Prop :=
  found c .qualifiedBeforeS11_8_aInForce ∨ found c .prescribedEventUnderRegsOccurred

theorem sponsorshipException_iff (c : OasGisCase) :
    sponsorshipExceptionReference c ↔ evalRuleOasGisCond rule_OAS_11_8 c = true := by
  simp only [sponsorshipExceptionReference, found, evalRuleOasGisCond, rule_OAS_11_8,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 12.1(3): quarters to which indexation applies -/

/-- Reference only, s. 12.1(3): the payment quarter begins after September
    30, 2011, that is, its first month is October 2011 or later. -/
def indexationQuarterReference (c : OasGisCase) : Prop :=
  201110 ≤ c.paymentQuarterStartYyyymm

theorem indexationQuarter_iff (c : OasGisCase) :
    indexationQuarterReference c ↔ evalRuleOasGisCond rule_OAS_12_1_3 c = true := by
  simp only [indexationQuarterReference, found, evalRuleOasGisCond, rule_OAS_12_1_3,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

example : evalRuleOasGisCond rule_OAS_12_1_3 { paymentQuarterStartYyyymm := 201110 } = true := by
  decide
example : evalRuleOasGisCond rule_OAS_12_1_3 { paymentQuarterStartYyyymm := 201107 } = false := by
  decide

/-! ## Section 14(7): months before an estimate takes effect -/

/-- Reference only, s. 14(7): a statement of estimated income was filed
    under subsection (2), (3) or (4), and the month is before the month
    following the month of cessation shown in it, or before the month of
    loss shown in it. -/
def estimatePaymentBarReference (c : OasGisCase) : Prop :=
  found c .estimatedIncomeStatementFiledUnderS14_2To4 ∧
    (found c .monthBeforeMonthFollowingCessationMonth ∨ found c .monthBeforePensionLossMonth)

theorem estimatePaymentBar_iff (c : OasGisCase) :
    estimatePaymentBarReference c ↔ evalRuleOasGisCond rule_OAS_14_7 c = true := by
  simp only [estimatePaymentBarReference, found, evalRuleOasGisCond, rule_OAS_14_7,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 15: spouses and common-law partners -/

/-- Reference only, s. 15(2): the applicant has or had a spouse or common-
    law partner during the payment period or the month before it, and none
    of paragraphs (a) to (c) has yet happened. -/
def applicationOnHoldReference (c : OasGisCase) : Prop :=
  found c .hasOrHadSpouseInPeriodOrPriorMonth ∧ ¬ spouseParticulars c

theorem applicationOnHold_iff (c : OasGisCase) :
    applicationOnHoldReference c ↔ evalRuleOasGisCond rule_OAS_15_2 c = true := by
  simp only [applicationOnHoldReference, spouseParticulars, found, evalRuleOasGisCond,
    rule_OAS_15_2, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(2.4): the time is before the day the person
    attains sixty-five, and the information provided to the spouse or
    common-law partner under subsection (2.3) contains inaccuracies. -/
def spouseCorrectionReference (c : OasGisCase) : Prop :=
  beforeAttaining65 c ∧ found c .inaccuraciesInS15_2_3Info

theorem spouseCorrection_iff (c : OasGisCase) :
    spouseCorrectionReference c ↔ evalRuleOasGisCond rule_OAS_15_2_4 c = true := by
  simp only [spouseCorrectionReference, beforeAttaining65, found, evalRuleOasGisCond,
    rule_OAS_15_2_4, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(3): an application for a supplement has been
    made for the payment period, and paragraph (a) or (b) describes the
    case. -/
def directionReference (c : OasGisCase) : Prop :=
  found c .supplementAppMadeForPeriod ∧
    (noSpouseParticulars c ∨ found c .ministerSatisfiedInvoluntarilyLivingApartAtAppTime)

theorem direction_iff (c : OasGisCase) :
    directionReference c ↔ evalRuleOasGisCond rule_OAS_15_3 c = true := by
  simp only [directionReference, noSpouseParticulars, found, evalRuleOasGisCond,
    rule_OAS_15_3, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- An application that subsection (2) holds back is one for which the
    direction of paragraph (3)(a) is open, once the application has
    been made. -/
theorem direction_of_onHold (c : OasGisCase) (happ : found c .supplementAppMadeForPeriod)
    (h : applicationOnHoldReference c) : directionReference c :=
  ⟨happ, Or.inl ((noSpouseParticulars_iff c).mpr h.2)⟩

/-- Reference only, s. 15(3.2): the Minister is satisfied that at some
    time during the preceding month the applicant was the spouse or
    common-law partner of an incarcerated person described in subsection
    5(3), and the month is not the month in which that person is released. -/
def incarceratedSpouseDirectionReference (c : OasGisCase) : Prop :=
  found c .spouseIncarceratedS5_3DuringPrecedingMonth ∧ ¬ found c .monthOfSpouseRelease

theorem incarceratedSpouseDirection_iff (c : OasGisCase) :
    incarceratedSpouseDirectionReference c ↔ evalRuleOasGisCond rule_OAS_15_3_2 c = true := by
  simp only [incarceratedSpouseDirectionReference, found, evalRuleOasGisCond, rule_OAS_15_3_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(4.1): the payment period commences after June
    30, 1999, and the person has been separated from the spouse for a
    continuous period of at least three months, exclusive of the month of
    separation. -/
def separationDirectionReference (c : OasGisCase) : Prop :=
  periodAfterJune1999 c ∧ 3 ≤ c.separationMonths

theorem separationDirection_iff (c : OasGisCase) :
    separationDirectionReference c ↔ evalRuleOasGisCond rule_OAS_15_4_1 c = true := by
  simp only [separationDirectionReference, periodAfterJune1999, found, evalRuleOasGisCond,
    rule_OAS_15_4_1, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Two counted months of separation are not enough, and three are. -/
example : evalRuleOasGisCond rule_OAS_15_4_1
    { paymentPeriodStartYyyymm := 199907, separationMonths := 2 } = false := by decide
example : evalRuleOasGisCond rule_OAS_15_4_1
    { paymentPeriodStartYyyymm := 199907, separationMonths := 3 } = true := by decide

/-- Reference only, s. 15(4.2): the payment period commences after June
    30, 1999, the person ceased in it to have a common-law partner
    otherwise than by death, and the month is after the third month
    following the month of cessation. -/
def partnerLostReference (c : OasGisCase) : Prop :=
  periodAfterJune1999 c ∧ found c .ceasedCommonLawPartnerNotByDeath ∧ 3 < c.separationMonths

theorem partnerLost_iff (c : OasGisCase) :
    partnerLostReference c ↔ evalRuleOasGisCond rule_OAS_15_4_2 c = true := by
  simp only [partnerLostReference, periodAfterJune1999, found, evalRuleOasGisCond,
    rule_OAS_15_4_2, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(5): the payment period ends before July 1, 1999,
    a direction was made under subsection (3), and afterwards a statement
    or application described in subsection (2) came from the spouse or
    common-law partner. -/
def reviewBeforeJuly1999Reference (c : OasGisCase) : Prop :=
  periodEndsBeforeJuly1999 c ∧ found c .priorS15_3DirectionMade ∧
    found c .subsequentS15_2SpousalStatementOrApp

theorem reviewBeforeJuly1999_iff (c : OasGisCase) :
    reviewBeforeJuly1999Reference c ↔ evalRuleOasGisCond rule_OAS_15_5 c = true := by
  simp only [reviewBeforeJuly1999Reference, periodEndsBeforeJuly1999, found,
    evalRuleOasGisCond, rule_OAS_15_5, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true,
    Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(5.1): the payment period commences after June
    30, 1999, a direction was made under subsection (3) based on paragraph
    (3)(a), a statement or application described in subsection (2) then
    came from the spouse or common-law partner, and there is no other
    reason for a direction under subsection (3). -/
def reviewAfterJune1999Reference (c : OasGisCase) : Prop :=
  periodAfterJune1999 c ∧ found c .priorS15_3_aDirectionMade ∧
    found c .subsequentS15_2SpousalStatementOrApp ∧ ¬ found c .otherS15_3DirectionReasonExists

theorem reviewAfterJune1999_iff (c : OasGisCase) :
    reviewAfterJune1999Reference c ↔ evalRuleOasGisCond rule_OAS_15_5_1 c = true := by
  simp only [reviewAfterJune1999Reference, periodAfterJune1999, found, evalRuleOasGisCond,
    rule_OAS_15_5_1, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(6.1): the payment period commences after June
    30, 1999, the applicant is a person described in paragraph (a), (b) or
    (c), and the month is after the month in which the person began to
    have a spouse or common-law partner. -/
def partnerGainedReference (c : OasGisCase) : Prop :=
  periodAfterJune1999 c ∧
    (found c .acquiredSpouseDuringMonth ∨ found c .ceasedToMeetS15_3_bConditions ∨
      found c .ceasedToBeSeparatedUnderS15_4_1) ∧
    found c .monthAfterTriggerMonth

theorem partnerGained_iff (c : OasGisCase) :
    partnerGainedReference c ↔ evalRuleOasGisCond rule_OAS_15_6_1 c = true := by
  simp only [partnerGainedReference, periodAfterJune1999, found, evalRuleOasGisCond,
    rule_OAS_15_6_1, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(7.1): the payment period commences after June
    30, 1999, the person ceased in it to have a spouse, and the month is
    after the month of cessation. -/
def spouseLostReference (c : OasGisCase) : Prop :=
  periodAfterJune1999 c ∧ found c .ceasedToHaveSpouseInPeriod ∧
    found c .monthAfterCessationMonth

theorem spouseLost_iff (c : OasGisCase) :
    spouseLostReference c ↔ evalRuleOasGisCond rule_OAS_15_7_1 c = true := by
  simp only [spouseLostReference, periodAfterJune1999, found, evalRuleOasGisCond,
    rule_OAS_15_7_1, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(7.2): the payment period commences after June
    30, 1999, the person ceased in it to have a common-law partner by
    reason of the partner's death, and the month is after the month of
    death. -/
def partnerDiedReference (c : OasGisCase) : Prop :=
  periodAfterJune1999 c ∧ found c .ceasedCommonLawPartnerByDeathInPeriod ∧
    found c .monthAfterDeathMonth

theorem partnerDied_iff (c : OasGisCase) :
    partnerDiedReference c ↔ evalRuleOasGisCond rule_OAS_15_7_2 c = true := by
  simp only [partnerDiedReference, periodAfterJune1999, found, evalRuleOasGisCond,
    rule_OAS_15_7_2, evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-- Reference only, s. 15(9): the applicant separates from a spouse or
    common-law partner, or ceases to have one, or had one at the beginning
    of a month without having had one at the beginning of the previous
    month. -/
def notificationOfChangeReference (c : OasGisCase) : Prop :=
  found c .separatedFromSpouseOrPartner ∨ found c .ceasedToHaveSpouseOrPartner ∨
    found c .hadSpouseAtMonthStartWithoutPriorMonthSpouse

theorem notificationOfChange_iff (c : OasGisCase) :
    notificationOfChangeReference c ↔ evalRuleOasGisCond rule_OAS_15_9 c = true := by
  simp only [notificationOfChangeReference, found, evalRuleOasGisCond, rule_OAS_15_9,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

/-! ## Section 16(2): notifying the applicant -/

/-- Reference only, s. 16(2): the applicant requests particulars of the
    basis on which the amount of the supplement was fixed, or the Minister
    determines that no supplement may be paid. -/
def notificationOfApplicantReference (c : OasGisCase) : Prop :=
  found c .applicantRequestsBasisParticulars ∨ found c .ministerDeterminesNoSupplementPayable

theorem notificationOfApplicant_iff (c : OasGisCase) :
    notificationOfApplicantReference c ↔ evalRuleOasGisCond rule_OAS_16_2 c = true := by
  simp only [notificationOfApplicantReference, found, evalRuleOasGisCond, rule_OAS_16_2,
    evalOasGisCond, oasGisFactHolds, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, bne_iff_ne]
  all_goals grind

end CaLaw.Semantics.OasGisConditions

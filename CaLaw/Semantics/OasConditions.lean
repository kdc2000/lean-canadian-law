import CaLaw.Rules
import CaLaw.Rules.OasPensionEligibilityAmount

/-!
# CaLaw.Semantics.OasConditions: Old Age Security condition rules

References and correspondence theorems for twelve rules of the
oas-pension-eligibility-amount block whose typed condition has
numbers or logical structure of its own: Old Age Security Act s. 2
(payment period), ss. 3(1)(b), 3(1)(c), 3(2), 3(4), 4(1), 5(1), 5(3),
6, 7(4) and 7.1(4) (snapshot 855cdfc; see the interp-oas-* files in
semantic/interpretations).

Each reference is a proposition written from the pinned text over the
same case record the generated evaluator reads. Each theorem states
that the reference holds exactly when the evaluator of the generated
rule returns true.

Scope: the logical shape of each provision over supplied findings and
supplied numbers. Whether a finding is true of a real person, and how
the supplied ages, periods and dates are established, are not
formalized here. Where the text says "or, if not," the reference keeps
that wording and the theorem shows it agrees with the plain
alternative the generated rule uses.

Number conventions the evaluator carries and the references repeat:
a month is YYYYMM and a day is YYYYMMDD, and a value below 190001 or
19000101 means the month or day was not supplied.
-/
namespace CaLaw.Semantics.OasConditions

open CaLaw.Rules CaLaw.Rules.OasPensionEligibilityAmount

/-- The finding is among those supplied for the case. -/
def found (c : OasPensionCase) (f : OasPensionFact) : Prop :=
  c.facts.contains f = true

instance (c : OasPensionCase) (f : OasPensionFact) : Decidable (found c f) := by
  unfold found; infer_instance

/-! ## Section 2: payment period -/

/-- Reference only, paragraph (a) of the definition: the month is
    before April 1998. The month is supplied. -/
def monthInFiscalYearPeriod (c : OasPensionCase) : Prop :=
  190001 ≤ c.yyyymm ∧ c.yyyymm < 199804

/-- Reference only, paragraph (b): the period that begins on April 1,
    1998 and ends on June 30, 1999 includes the month. -/
def monthInTransitionalPeriod (c : OasPensionCase) : Prop :=
  199804 ≤ c.yyyymm ∧ c.yyyymm ≤ 199906

/-- Reference only, paragraph (c): the month is after June 30, 1999. -/
def monthInJulyToJunePeriod (c : OasPensionCase) : Prop :=
  199907 ≤ c.yyyymm

/-- Reference only: one of the three paragraphs gives the month a
    payment period. -/
def paymentPeriodReference (c : OasPensionCase) : Prop :=
  monthInFiscalYearPeriod c ∨ monthInTransitionalPeriod c ∨ monthInJulyToJunePeriod c

theorem paymentPeriod_iff (c : OasPensionCase) :
    paymentPeriodReference c ↔
      evalRuleOasPensionCond rule_OASP_2_PAYMENT_PERIOD c = true := by
  simp only [paymentPeriodReference, monthInFiscalYearPeriod, monthInTransitionalPeriod,
    monthInJulyToJunePeriod, evalRuleOasPensionCond, rule_OASP_2_PAYMENT_PERIOD,
    evalOasPensionCond, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- No month falls under two paragraphs of the definition. -/
theorem paymentPeriod_paragraphs_exclusive (c : OasPensionCase) :
    ¬ (monthInFiscalYearPeriod c ∧ monthInTransitionalPeriod c) ∧
    ¬ (monthInFiscalYearPeriod c ∧ monthInJulyToJunePeriod c) ∧
    ¬ (monthInTransitionalPeriod c ∧ monthInJulyToJunePeriod c) := by
  simp only [monthInFiscalYearPeriod, monthInTransitionalPeriod, monthInJulyToJunePeriod]
  omega

/-- Every supplied month falls under a paragraph. -/
theorem paymentPeriod_covers (c : OasPensionCase) (h : 190001 ≤ c.yyyymm) :
    paymentPeriodReference c := by
  simp only [paymentPeriodReference, monthInFiscalYearPeriod, monthInTransitionalPeriod,
    monthInJulyToJunePeriod]
  omega

example : evalRuleOasPensionCond rule_OASP_2_PAYMENT_PERIOD { yyyymm := 199803 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_2_PAYMENT_PERIOD { yyyymm := 199906 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_2_PAYMENT_PERIOD { yyyymm := 199907 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_2_PAYMENT_PERIOD { } = false := by decide

/-! ## Section 3(1): full monthly pension -/

/-- Reference only, subparagraph (b)(i): on July 1, 1977 the person
    was not a pensioner, had attained 25, and resided in Canada "or,
    if that person did not reside in Canada," had resided there after
    18 or held a valid immigration visa. -/
def status1977 (c : OasPensionCase) : Prop :=
  ¬ found c .wasPensionerOn19770701 ∧ 25 ≤ c.ageYearsOn19770701 ∧
    (found c .residedInCanadaOn19770701 ∨
      (¬ found c .residedInCanadaOn19770701 ∧
        (found c .residedInCanadaAfter18Before19770701 ∨
          found c .heldValidImmigrationVisaOn19770701)))

/-- Reference only, subparagraph (b)(iii): ten years of residence
    immediately before approval "or, if that person has not so
    resided," presence before those ten years of at least three times
    the absences during them, together with one year of residence
    immediately before approval. -/
def residenceBeforeApproval (c : OasPensionCase) : Prop :=
  found c .residedInCanada10YearsPrecedingApproval ∨
    (¬ found c .residedInCanada10YearsPrecedingApproval ∧
      3 * c.absenceYearsDuringFinal10 ≤ c.presenceYearsBeforeFinal10 ∧
      found c .residedInCanada1YearPrecedingApproval)

/-- Reference only, paragraph (b): all three subparagraphs. -/
def cohort1977Reference (c : OasPensionCase) : Prop :=
  status1977 c ∧ 65 ≤ c.ageYears ∧ residenceBeforeApproval c

theorem cohort1977_iff (c : OasPensionCase) :
    cohort1977Reference c ↔ evalRuleOasPensionCond rule_OASP_3_1B c = true := by
  simp only [cohort1977Reference, status1977, residenceBeforeApproval, found,
    evalRuleOasPensionCond, rule_OASP_3_1B, evalOasPensionCond, oasPensionFactHolds,
    Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq]
  cases c.facts.contains OasPensionFact.wasPensionerOn19770701 <;>
  cases c.facts.contains OasPensionFact.residedInCanadaOn19770701 <;>
  cases c.facts.contains OasPensionFact.residedInCanadaAfter18Before19770701 <;>
  cases c.facts.contains OasPensionFact.heldValidImmigrationVisaOn19770701 <;>
  cases c.facts.contains OasPensionFact.residedInCanada10YearsPrecedingApproval <;>
  cases c.facts.contains OasPensionFact.residedInCanada1YearPrecedingApproval <;>
  simp [and_assoc]

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_1B
    { ageYearsOn19770701 := 25, ageYears := 65,
      facts := [heldValidImmigrationVisaOn19770701, residedInCanada10YearsPrecedingApproval] }
    = true := by decide

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_1B
    { ageYearsOn19770701 := 30, ageYears := 70, presenceYearsBeforeFinal10 := 6,
      absenceYearsDuringFinal10 := 2,
      facts := [residedInCanadaOn19770701, residedInCanada1YearPrecedingApproval] }
    = true := by decide

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_1B
    { ageYearsOn19770701 := 30, ageYears := 70, presenceYearsBeforeFinal10 := 5,
      absenceYearsDuringFinal10 := 2,
      facts := [residedInCanadaOn19770701, residedInCanada1YearPrecedingApproval] }
    = false := by decide

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_1B
    { ageYearsOn19770701 := 24, ageYears := 70,
      facts := [residedInCanadaOn19770701, residedInCanada10YearsPrecedingApproval] }
    = false := by decide

/-- Reference only, paragraph (c): not a pensioner on July 1, 1977,
    has attained 65, and has resided in Canada after 18 and before
    approval for at least forty years in all. -/
def fortyYearsReference (c : OasPensionCase) : Prop :=
  ¬ found c .wasPensionerOn19770701 ∧ 65 ≤ c.ageYears ∧ 40 ≤ c.canadaResYearsAfter18

theorem fortyYears_iff (c : OasPensionCase) :
    fortyYearsReference c ↔ evalRuleOasPensionCond rule_OASP_3_1C c = true := by
  simp [fortyYearsReference, found, evalRuleOasPensionCond, rule_OASP_3_1C,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

example : evalRuleOasPensionCond rule_OASP_3_1C { ageYears := 65, canadaResYearsAfter18 := 40 }
    = true := by decide
example : evalRuleOasPensionCond rule_OASP_3_1C { ageYears := 65, canadaResYearsAfter18 := 39 }
    = false := by decide
example : evalRuleOasPensionCond rule_OASP_3_1C { ageYears := 64, canadaResYearsAfter18 := 40 }
    = false := by decide

/-! ## Section 3(2): partial monthly pension -/

/-- Reference only: not eligible for a full pension under subsection
    (1), has attained 65, has resided in Canada after 18 and before
    approval for at least ten but less than forty years in all, and,
    where that period is less than twenty years, was resident in
    Canada on the day before approval. -/
def partialPensionReference (c : OasPensionCase) : Prop :=
  ¬ found c .eligibleForFullPensionUnderS3_1 ∧ 65 ≤ c.ageYears ∧
    (10 ≤ c.canadaResYearsAfter18 ∧ c.canadaResYearsAfter18 < 40) ∧
    (c.canadaResYearsAfter18 < 20 → found c .residentInCanadaOnDayPrecedingApproval)

theorem partialPension_iff (c : OasPensionCase) :
    partialPensionReference c ↔ evalRuleOasPensionCond rule_OASP_3_2 c = true := by
  simp only [partialPensionReference, found, evalRuleOasPensionCond, rule_OASP_3_2,
    evalOasPensionCond, oasPensionFactHolds, Bool.or_eq_true, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_true_eq]
  cases c.facts.contains OasPensionFact.eligibleForFullPensionUnderS3_1 <;>
  cases c.facts.contains OasPensionFact.residentInCanadaOnDayPrecedingApproval <;>
  simp <;> omega

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_2
    { ageYears := 65, canadaResYearsAfter18 := 10,
      facts := [residentInCanadaOnDayPrecedingApproval] } = true := by decide
example : evalRuleOasPensionCond rule_OASP_3_2 { ageYears := 65, canadaResYearsAfter18 := 19 }
    = false := by decide
example : evalRuleOasPensionCond rule_OASP_3_2 { ageYears := 65, canadaResYearsAfter18 := 20 }
    = true := by decide
example : evalRuleOasPensionCond rule_OASP_3_2 { ageYears := 65, canadaResYearsAfter18 := 40 }
    = false := by decide
example : evalRuleOasPensionCond rule_OASP_3_2 { ageYears := 65, canadaResYearsAfter18 := 9 }
    = false := by decide

/-! ## Section 3(4): rounding of the aggregate period -/

/-- Reference only: the partial pension is being calculated under
    subsection (3) and the aggregate period, in months, is not a
    multiple of a year. -/
def roundingReference (c : OasPensionCase) : Prop :=
  found c .calculatingPartialPensionUnderS3_3 ∧ ¬ 12 ∣ c.canadaResAggregateMonths

theorem rounding_iff (c : OasPensionCase) :
    roundingReference c ↔ evalRuleOasPensionCond rule_OASP_3_4 c = true := by
  simp [roundingReference, found, evalRuleOasPensionCond, rule_OASP_3_4,
    evalOasPensionCond, oasPensionFactHolds, Nat.dvd_iff_mod_eq_zero]

/-- The lower multiple of a year: whole years in the aggregate. When
    the rule applies, rounding strictly lowers the period, by less
    than a year. -/
theorem rounding_lowers (c : OasPensionCase) (h : roundingReference c) :
    12 * (c.canadaResAggregateMonths / 12) < c.canadaResAggregateMonths ∧
      c.canadaResAggregateMonths < 12 * (c.canadaResAggregateMonths / 12) + 12 := by
  have h2 := h.2
  rw [Nat.dvd_iff_mod_eq_zero] at h2
  omega

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_4
    { canadaResAggregateMonths := 245, facts := [calculatingPartialPensionUnderS3_3] }
    = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_3_4
    { canadaResAggregateMonths := 240, facts := [calculatingPartialPensionUnderS3_3] }
    = false := by decide

/-! ## Section 4: citizenship or legal residence -/

/-- Reference only, paragraph (a): on the day before approval the
    person "is a Canadian citizen or, if not, is legally resident in
    Canada". -/
def statusBeforeApproval (c : OasPensionCase) : Prop :=
  found c .citizenOnDayPrecedingApproval ∨
    (¬ found c .citizenOnDayPrecedingApproval ∧
      found c .legallyResidentInCanadaOnDayPrecedingApproval)

/-- Reference only, paragraph (b): the same status on the day before
    the person ceased to reside in Canada. -/
def statusBeforeCeasingResidence (c : OasPensionCase) : Prop :=
  found c .citizenOnDayPrecedingCeasingResidence ∨
    (¬ found c .citizenOnDayPrecedingCeasingResidence ∧
      found c .legallyResidentInCanadaOnDayPrecedingCeasingResidence)

/-- Reference only: the requirement applies to the person, who was
    not a pensioner on July 1, 1977, and the person meets paragraph
    (a) or (b). -/
def legalStatusReference (c : OasPensionCase) : Prop :=
  ¬ found c .wasPensionerOn19770701 ∧
    (statusBeforeApproval c ∨ statusBeforeCeasingResidence c)

theorem legalStatus_iff (c : OasPensionCase) :
    legalStatusReference c ↔ evalRuleOasPensionCond rule_OASP_4_1 c = true := by
  simp only [legalStatusReference, statusBeforeApproval, statusBeforeCeasingResidence, found,
    evalRuleOasPensionCond, rule_OASP_4_1, evalOasPensionCond, oasPensionFactHolds,
    Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true']
  cases c.facts.contains OasPensionFact.wasPensionerOn19770701 <;>
  cases c.facts.contains OasPensionFact.citizenOnDayPrecedingApproval <;>
  cases c.facts.contains OasPensionFact.legallyResidentInCanadaOnDayPrecedingApproval <;>
  cases c.facts.contains OasPensionFact.citizenOnDayPrecedingCeasingResidence <;>
  cases c.facts.contains OasPensionFact.legallyResidentInCanadaOnDayPrecedingCeasingResidence <;>
  simp

/-- A person who was a pensioner on July 1, 1977 is outside the
    requirement. For that person the evaluator returns false, which
    does not mean the person is ineligible. -/
theorem legalStatus_pensioner1977_outside (c : OasPensionCase)
    (h : found c .wasPensionerOn19770701) :
    evalRuleOasPensionCond rule_OASP_4_1 c = false := by
  have h' : c.facts.contains OasPensionFact.wasPensionerOn19770701 = true := h
  simp only [evalRuleOasPensionCond, rule_OASP_4_1, evalOasPensionCond, oasPensionFactHolds, h']
  rfl

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_4_1
    { facts := [legallyResidentInCanadaOnDayPrecedingCeasingResidence] } = true := by decide
example : evalRuleOasPensionCond rule_OASP_4_1 { } = false := by decide

/-! ## Section 5(1): application and approval -/

/-- Reference only: the three things the first branch of subsection
    (1) requires before a pension may be paid. -/
def paymentPrerequisites (c : OasPensionCase) : Prop :=
  found c .qualifiedUnderS3_1OrS3_2 ∧ found c .applicationMadeOrDeemedOrWaived ∧
    found c .applicationApproved

/-- Reference only: "No pension may be paid ... unless" all three
    are met, so the bar holds when they are not all met. -/
def noPaymentReference (c : OasPensionCase) : Prop :=
  ¬ paymentPrerequisites c

theorem noPayment_iff (c : OasPensionCase) :
    noPaymentReference c ↔ evalRuleOasPensionCond rule_OASP_5_1A c = true := by
  simp only [noPaymentReference, paymentPrerequisites, found, evalRuleOasPensionCond,
    rule_OASP_5_1A, evalOasPensionCond, oasPensionFactHolds, Bool.or_eq_true,
    Bool.not_eq_true']
  cases c.facts.contains OasPensionFact.qualifiedUnderS3_1OrS3_2 <;>
  cases c.facts.contains OasPensionFact.applicationMadeOrDeemedOrWaived <;>
  cases c.facts.contains OasPensionFact.applicationApproved <;>
  simp

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_1A
    { facts := [qualifiedUnderS3_1OrS3_2, applicationMadeOrDeemedOrWaived, applicationApproved] }
    = false := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_1A
    { facts := [qualifiedUnderS3_1OrS3_2, applicationMadeOrDeemedOrWaived] } = true := by decide

/-- Reference only, second branch of subsection (1): the period is
    before the day the application is approved and nothing in the Act
    provides otherwise. The period day is supplied. -/
def priorPeriodReference (c : OasPensionCase) : Prop :=
  (19000101 ≤ c.periodYyyymmdd ∧ c.periodYyyymmdd < c.approvalYyyymmdd) ∧
    ¬ found c .statutoryExceptionAuthorizesPriorPayment

theorem priorPeriod_iff (c : OasPensionCase) :
    priorPeriodReference c ↔ evalRuleOasPensionCond rule_OASP_5_1B c = true := by
  simp [priorPeriodReference, found, evalRuleOasPensionCond, rule_OASP_5_1B,
    evalOasPensionCond, oasPensionFactHolds]

example : evalRuleOasPensionCond rule_OASP_5_1B
    { periodYyyymmdd := 20240131, approvalYyyymmdd := 20240201 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_5_1B
    { periodYyyymmdd := 20240201, approvalYyyymmdd := 20240201 } = false := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_1B
    { periodYyyymmdd := 20240131, approvalYyyymmdd := 20240201,
      facts := [statutoryExceptionAuthorizesPriorPayment] } = false := by decide

/-! ## Section 5(3): incarcerated persons -/

/-- Reference only, paragraph (a): a sentence of imprisonment to be
    served in a penitentiary by virtue of an Act of Parliament. -/
def penitentiarySentence (c : OasPensionCase) : Prop :=
  found c .federalPenitentiarySentence

/-- Reference only, paragraph (b): a sentence that exceeds 90 days,
    to be served in a prison in a province whose government has
    entered into the section 41 agreement. -/
def prisonSentenceUnderAgreement (c : OasPensionCase) : Prop :=
  90 < c.prisonSentenceDays ∧ found c .provincialAgreementUnderDesdaS41

/-- Reference only: the month of the period of incarceration is after
    the first, and the person is subject to a sentence under paragraph
    (a) or (b). -/
def incarcerationReference (c : OasPensionCase) : Prop :=
  1 < c.incarcerationPeriodMonth ∧
    (penitentiarySentence c ∨ prisonSentenceUnderAgreement c)

theorem incarceration_iff (c : OasPensionCase) :
    incarcerationReference c ↔ evalRuleOasPensionCond rule_OASP_5_3 c = true := by
  simp only [incarcerationReference, penitentiarySentence, prisonSentenceUnderAgreement, found,
    evalRuleOasPensionCond, rule_OASP_5_3, evalOasPensionCond, oasPensionFactHolds,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  cases c.facts.contains OasPensionFact.federalPenitentiarySentence <;>
  cases c.facts.contains OasPensionFact.provincialAgreementUnderDesdaS41 <;>
  simp <;> omega

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_3
    { incarcerationPeriodMonth := 2, facts := [federalPenitentiarySentence] } = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_3
    { incarcerationPeriodMonth := 1, facts := [federalPenitentiarySentence] } = false := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_3
    { incarcerationPeriodMonth := 3, prisonSentenceDays := 90,
      facts := [provincialAgreementUnderDesdaS41] } = false := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_5_3
    { incarcerationPeriodMonth := 3, prisonSentenceDays := 91,
      facts := [provincialAgreementUnderDesdaS41] } = true := by decide
example : evalRuleOasPensionCond rule_OASP_5_3
    { incarcerationPeriodMonth := 3, prisonSentenceDays := 91 } = false := by decide

/-! ## Section 6: census information -/

/-- Reference only: the request is made to ascertain the age of a
    pensioner or applicant, the census was taken more than thirty
    years before the date of the request, and the conditions in the
    regulations are met. -/
def censusReference (c : OasPensionCase) : Prop :=
  found c .requestToAscertainAgeOfPensionerOrApplicant ∧ 30 < c.yearsSinceCensus ∧
    found c .oasRegulationConditionsSatisfied

theorem census_iff (c : OasPensionCase) :
    censusReference c ↔ evalRuleOasPensionCond rule_OASP_6 c = true := by
  simp [censusReference, found, evalRuleOasPensionCond, rule_OASP_6,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_6
    { yearsSinceCensus := 31,
      facts := [requestToAscertainAgeOfPensionerOrApplicant, oasRegulationConditionsSatisfied] }
    = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASP_6
    { yearsSinceCensus := 30,
      facts := [requestToAscertainAgeOfPensionerOrApplicant, oasRegulationConditionsSatisfied] }
    = false := by decide

/-! ## Section 7(4): effect of a reduction in the Consumer Price Index -/

/-- Reference only, the opening words and paragraph (a): for this
    payment quarter the index for the first adjustment quarter is
    lower than the index for the second. The first index is supplied. -/
def indexDropsThisQuarter (c : OasPensionCase) : Prop :=
  0 < c.cpiFirstAdjQuarterMilli ∧ c.cpiFirstAdjQuarterMilli < c.cpiSecondAdjQuarterMilli

/-- Reference only, paragraph (b): an earlier payment quarter had a
    drop, and the index for this quarter's first adjustment quarter is
    not higher than the index for the second adjustment quarter of
    that earlier quarter. -/
def earlierDropNotRecovered (c : OasPensionCase) : Prop :=
  0 < c.cpiDropQuarterSecondAdjQuarterMilli ∧
    ¬ c.cpiDropQuarterSecondAdjQuarterMilli < c.cpiFirstAdjQuarterMilli

/-- Reference only: no adjustment under subsection (2) is made for
    the payment quarter. -/
def noAdjustmentReference (c : OasPensionCase) : Prop :=
  indexDropsThisQuarter c ∨ earlierDropNotRecovered c

theorem noAdjustment_iff (c : OasPensionCase) :
    noAdjustmentReference c ↔ evalRuleOasPensionCond rule_OASP_7_4 c = true := by
  simp only [noAdjustmentReference, indexDropsThisQuarter, earlierDropNotRecovered,
    evalRuleOasPensionCond, rule_OASP_7_4, evalOasPensionCond, Bool.or_eq_true,
    Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff, decide_eq_true_eq,
    decide_eq_false_iff_not]
  omega

/-- In the quarter that recovers from an earlier drop, paragraph (b)
    deems the earlier second adjustment quarter to be this quarter's
    second adjustment quarter. With the second index supplied on that
    footing, the evaluator lets the adjustment resume. -/
theorem noAdjustment_recovery (c : OasPensionCase)
    (hrec : c.cpiDropQuarterSecondAdjQuarterMilli < c.cpiFirstAdjQuarterMilli)
    (hdeemed : c.cpiSecondAdjQuarterMilli = c.cpiDropQuarterSecondAdjQuarterMilli) :
    evalRuleOasPensionCond rule_OASP_7_4 c = false := by
  have h : ¬ noAdjustmentReference c := by
    simp only [noAdjustmentReference, indexDropsThisQuarter, earlierDropNotRecovered]
    omega
  cases hv : evalRuleOasPensionCond rule_OASP_7_4 c
  · rfl
  · exact absurd ((noAdjustment_iff c).mpr hv) h

example : evalRuleOasPensionCond rule_OASP_7_4
    { cpiFirstAdjQuarterMilli := 150000, cpiSecondAdjQuarterMilli := 151000 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_7_4
    { cpiFirstAdjQuarterMilli := 151000, cpiSecondAdjQuarterMilli := 150000 } = false := by decide
example : evalRuleOasPensionCond rule_OASP_7_4
    { cpiFirstAdjQuarterMilli := 150500, cpiSecondAdjQuarterMilli := 150000,
      cpiDropQuarterSecondAdjQuarterMilli := 151000 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_7_4
    { cpiFirstAdjQuarterMilli := 151500, cpiSecondAdjQuarterMilli := 151000,
      cpiDropQuarterSecondAdjQuarterMilli := 151000 } = false := by decide
/-- The second index must be supplied on the deemed footing. With the
    ordinary second adjustment quarter left in a recovery quarter, the
    evaluator can still report no adjustment. -/
example : evalRuleOasPensionCond rule_OASP_7_4
    { cpiFirstAdjQuarterMilli := 151500, cpiSecondAdjQuarterMilli := 152000,
      cpiDropQuarterSecondAdjQuarterMilli := 151000 } = true := by decide

/-! ## Section 7.1(4): months that do not count for the deferral increase -/

/-- Reference only: the month is before July 2013, or after the month
    in which the person attains 70, or one in which the pension would
    not be paid or would be suspended if the person were a pensioner.
    The month and the month of attaining 70 are supplied. -/
def deferralLimitReference (c : OasPensionCase) : Prop :=
  (190001 ≤ c.yyyymm ∧ c.yyyymm < 201307) ∨
    (190001 ≤ c.attained70Yyyymm ∧ c.attained70Yyyymm < c.yyyymm) ∨
    found c .monthWouldBeUnpaidOrSuspendedIfPensioner

theorem deferralLimit_iff (c : OasPensionCase) :
    deferralLimitReference c ↔ evalRuleOasPensionCond rule_OASP_7_1_4 c = true := by
  simp [deferralLimitReference, found, evalRuleOasPensionCond, rule_OASP_7_1_4,
    evalOasPensionCond, oasPensionFactHolds, or_assoc]

example : evalRuleOasPensionCond rule_OASP_7_1_4 { yyyymm := 201306 } = true := by decide
example : evalRuleOasPensionCond rule_OASP_7_1_4 { yyyymm := 201307 } = false := by decide
example : evalRuleOasPensionCond rule_OASP_7_1_4
    { yyyymm := 202406, attained70Yyyymm := 202406 } = false := by decide
example : evalRuleOasPensionCond rule_OASP_7_1_4
    { yyyymm := 202407, attained70Yyyymm := 202406 } = true := by decide

end CaLaw.Semantics.OasConditions

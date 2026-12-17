import CaLaw.Rules.OasPensionPayment

/-!
# CaLaw.Semantics.OasPaymentConditions: Old Age Security payment rules

References and correspondence theorems for seven rules of the
oas-pension-payment block whose typed condition has numbers or
logical structure of its own: Old Age Security Act ss. 8(1) (earlier
effective date), 8(2), 9(1), 9(2), 9(3), 9(4) and 9.1(4) (snapshot
855cdfc; see the interp-oas-* files in semantic/interpretations).

Each reference is a proposition written from the pinned text over the
same case record the generated evaluator reads. Each theorem states
that the reference holds exactly when the evaluator of the generated
rule returns true.

Scope: the logical shape of each provision over supplied findings,
days and counts of months. Whether a finding is true of a real
person, and how the supplied days and counts are established, are not
formalized here.

Where the text says "the later of" two days or months, the reference
does not take a maximum. It says what "later of" means: not before
either one. For s. 9.1(4), where a month is fixed and not only
bounded, it adds that the month is one of the two.

Number conventions the evaluator carries and the references repeat:
a month is YYYYMM and a day is YYYYMMDD, and a value below 190001 or
19000101 means the month or day was not supplied.
-/
namespace CaLaw.Semantics.OasPaymentConditions

open CaLaw.Rules CaLaw.Rules.OasPensionPayment

/-- A finding is supplied for the case. -/
def found (c : OasPensionCase) (f : OasPensionFact) : Prop :=
  c.facts.contains f = true

instance (c : OasPensionCase) (f : OasPensionFact) : Decidable (found c f) := by
  unfold found; infer_instance

/-! ## Section 8(1): earlier effective date of approval -/

/-- Reference only, second branch of subsection (1): the application
    is approved after the last day of the month in which it was
    received, the earlier date is one prescribed by regulation, and
    that date is not prior to the day the application was received.
    The day of receipt is supplied. -/
def earlierEffectiveDateReference (c : OasPensionCase) : Prop :=
  found c .applicationApprovedAfterLastDayOfReceiptMonth ∧
    found c .earlierEffectiveDatePrescribedByRegulation ∧
    19000101 ≤ c.applicationReceivedYyyymmdd ∧
    ¬ c.effectiveDateYyyymmdd < c.applicationReceivedYyyymmdd

theorem earlierEffectiveDate_iff (c : OasPensionCase) :
    earlierEffectiveDateReference c ↔
      evalRuleOasPensionCond rule_OASPAY_8_1B c = true := by
  simp only [earlierEffectiveDateReference, found, evalRuleOasPensionCond, rule_OASPAY_8_1B,
    evalOasPensionCond, oasPensionFactHolds, Bool.and_eq_true, decide_eq_true_eq]
  cases c.facts.contains OasPensionFact.applicationApprovedAfterLastDayOfReceiptMonth <;>
  cases c.facts.contains OasPensionFact.earlierEffectiveDatePrescribedByRegulation <;>
  simp <;> omega

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_8_1B
    { applicationReceivedYyyymmdd := 20240310, effectiveDateYyyymmdd := 20240310,
      facts := [applicationApprovedAfterLastDayOfReceiptMonth,
        earlierEffectiveDatePrescribedByRegulation] } = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_8_1B
    { applicationReceivedYyyymmdd := 20240310, effectiveDateYyyymmdd := 20240309,
      facts := [applicationApprovedAfterLastDayOfReceiptMonth,
        earlierEffectiveDatePrescribedByRegulation] } = false := by decide

/-! ## Section 8(2): approval effective before receipt -/

/-- Reference only: the limit on the earlier day, as the French states
    it and as "not before the later of" means. The day is not before
    the day one year before receipt, and not before the day the
    applicant attained 65. Both of those days are supplied. -/
def notBeforeEitherFloor (c : OasPensionCase) : Prop :=
  19000101 ≤ c.oneYearBeforeReceiptYyyymmdd ∧ 19000101 ≤ c.attained65Yyyymmdd ∧
    ¬ c.effectiveDateYyyymmdd < c.oneYearBeforeReceiptYyyymmdd ∧
    ¬ c.effectiveDateYyyymmdd < c.attained65Yyyymmdd

/-- Reference only: a person who has applied attained 65 before the
    day the application was received, the earlier day is one
    prescribed by regulation, and it respects both limits. -/
def retroactiveApprovalReference (c : OasPensionCase) : Prop :=
  found c .hasAppliedToReceivePension ∧ found c .attained65BeforeApplicationReceived ∧
    found c .earlierEffectiveDatePrescribedByRegulation ∧ notBeforeEitherFloor c

theorem retroactiveApproval_iff (c : OasPensionCase) :
    retroactiveApprovalReference c ↔ evalRuleOasPensionCond rule_OASPAY_8_2 c = true := by
  simp only [retroactiveApprovalReference, notBeforeEitherFloor, found, evalRuleOasPensionCond,
    rule_OASPAY_8_2, evalOasPensionCond, oasPensionFactHolds, Bool.and_eq_true,
    decide_eq_true_eq]
  cases c.facts.contains OasPensionFact.hasAppliedToReceivePension <;>
  cases c.facts.contains OasPensionFact.attained65BeforeApplicationReceived <;>
  cases c.facts.contains OasPensionFact.earlierEffectiveDatePrescribedByRegulation <;>
  simp <;> omega

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_8_2
    { oneYearBeforeReceiptYyyymmdd := 20230310, attained65Yyyymmdd := 20230615,
      effectiveDateYyyymmdd := 20230615,
      facts := [hasAppliedToReceivePension, attained65BeforeApplicationReceived,
        earlierEffectiveDatePrescribedByRegulation] } = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_8_2
    { oneYearBeforeReceiptYyyymmdd := 20230310, attained65Yyyymmdd := 20230615,
      effectiveDateYyyymmdd := 20230614,
      facts := [hasAppliedToReceivePension, attained65BeforeApplicationReceived,
        earlierEffectiveDatePrescribedByRegulation] } = false := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_8_2
    { oneYearBeforeReceiptYyyymmdd := 20230310, attained65Yyyymmdd := 20220101,
      effectiveDateYyyymmdd := 20230309,
      facts := [hasAppliedToReceivePension, attained65BeforeApplicationReceived,
        earlierEffectiveDatePrescribedByRegulation] } = false := by decide

/-! ## Section 9(1) and (2): absence from Canada -/

/-- Reference only, the circumstances of subsection (1): the pensioner
    left Canada, has remained outside Canada after becoming a
    pensioner for six consecutive months, not counting the month of
    leaving, and continues to be absent after those six months. -/
def absenceCircumstances (c : OasPensionCase) : Prop :=
  found c .pensionerLeftCanada ∧ 6 ≤ c.monthsOutsideCanadaAfterPensioner ∧
    found c .pensionerContinuesAbsentFromCanada

theorem absenceSuspension_iff (c : OasPensionCase) :
    absenceCircumstances c ↔ evalRuleOasPensionCond rule_OASPAY_9_1A c = true := by
  simp [absenceCircumstances, found, evalRuleOasPensionCond, rule_OASPAY_9_1A,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

/-- Reference only, subsection (2): "In the circumstances described in
    subsection (1)", the pensioner establishes twenty years of
    residence after eighteen at the time of leaving Canada. -/
def twentyYearsAbsenceReference (c : OasPensionCase) : Prop :=
  absenceCircumstances c ∧ found c .establishesResided20YearsAfter18WhenLeftCanada

theorem twentyYearsAbsence_iff (c : OasPensionCase) :
    twentyYearsAbsenceReference c ↔ evalRuleOasPensionCond rule_OASPAY_9_2 c = true := by
  simp [twentyYearsAbsenceReference, absenceCircumstances, found, evalRuleOasPensionCond,
    rule_OASPAY_9_2, evalOasPensionCond, oasPensionFactHolds, and_assoc]

/-- The exception of subsection (2) can apply only where the
    suspension of subsection (1) would. -/
theorem twentyYearsAbsence_within_suspension (c : OasPensionCase)
    (h : evalRuleOasPensionCond rule_OASPAY_9_2 c = true) :
    evalRuleOasPensionCond rule_OASPAY_9_1A c = true :=
  (absenceSuspension_iff c).mp ((twentyYearsAbsence_iff c).mpr h).1

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_1A
    { monthsOutsideCanadaAfterPensioner := 6,
      facts := [pensionerLeftCanada, pensionerContinuesAbsentFromCanada] } = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_1A
    { monthsOutsideCanadaAfterPensioner := 5,
      facts := [pensionerLeftCanada, pensionerContinuesAbsentFromCanada] } = false := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_2
    { monthsOutsideCanadaAfterPensioner := 6,
      facts := [pensionerLeftCanada, pensionerContinuesAbsentFromCanada,
        establishesResided20YearsAfter18WhenLeftCanada] } = true := by decide

/-! ## Section 9(3) and (4): ceasing to reside in Canada -/

/-- Reference only, the circumstances of subsection (3): the pensioner
    ceases to reside in Canada and six months have passed after the
    end of the month in which that happened. -/
def nonResidenceCircumstances (c : OasPensionCase) : Prop :=
  found c .pensionerCeasesToResideInCanada ∧ 6 ≤ c.monthsSinceCeasedResidence

theorem nonResidenceSuspension_iff (c : OasPensionCase) :
    nonResidenceCircumstances c ↔ evalRuleOasPensionCond rule_OASPAY_9_3A c = true := by
  simp [nonResidenceCircumstances, found, evalRuleOasPensionCond, rule_OASPAY_9_3A,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (4): "In the circumstances described in
    subsection (3)", the pensioner establishes twenty years of
    residence after eighteen at the time of ceasing to reside in
    Canada. -/
def twentyYearsNonResidenceReference (c : OasPensionCase) : Prop :=
  nonResidenceCircumstances c ∧ found c .establishesResided20YearsAfter18WhenCeasedResidence

theorem twentyYearsNonResidence_iff (c : OasPensionCase) :
    twentyYearsNonResidenceReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_4 c = true := by
  simp [twentyYearsNonResidenceReference, nonResidenceCircumstances, found,
    evalRuleOasPensionCond, rule_OASPAY_9_4, evalOasPensionCond, oasPensionFactHolds,
    and_assoc]

/-- The exception of subsection (4) can apply only where the
    suspension of subsection (3) would. -/
theorem twentyYearsNonResidence_within_suspension (c : OasPensionCase)
    (h : evalRuleOasPensionCond rule_OASPAY_9_4 c = true) :
    evalRuleOasPensionCond rule_OASPAY_9_3A c = true :=
  (nonResidenceSuspension_iff c).mp ((twentyYearsNonResidence_iff c).mpr h).1

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_3A
    { monthsSinceCeasedResidence := 6, facts := [pensionerCeasesToResideInCanada] }
    = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_3A
    { monthsSinceCeasedResidence := 5, facts := [pensionerCeasesToResideInCanada] }
    = false := by decide

/-! ## Section 9.1(4): when reinstatement is effective -/

/-- Reference only, "whichever is later": the month payment commences
    is one of the two months and is not before either. Both months
    are supplied. -/
def commencesInLaterMonth (c : OasPensionCase) : Prop :=
  190001 ≤ c.monthAfterReceiptYyyymm ∧ 190001 ≤ c.monthChosenByPensionerYyyymm ∧
    (c.paymentCommencementYyyymm = c.monthAfterReceiptYyyymm ∨
      c.paymentCommencementYyyymm = c.monthChosenByPensionerYyyymm) ∧
    ¬ c.paymentCommencementYyyymm < c.monthAfterReceiptYyyymm ∧
    ¬ c.paymentCommencementYyyymm < c.monthChosenByPensionerYyyymm

/-- Reference only: the Minister has received a request under
    subsection (3), and payment commences in the later of the month
    following receipt and the month the pensioner chose. -/
def reinstatementReference (c : OasPensionCase) : Prop :=
  found c .ministerReceivedRequestUnderS9_1_3 ∧ commencesInLaterMonth c

theorem reinstatement_iff (c : OasPensionCase) :
    reinstatementReference c ↔ evalRuleOasPensionCond rule_OASPAY_9_1_4 c = true := by
  simp only [reinstatementReference, commencesInLaterMonth, found, evalRuleOasPensionCond,
    rule_OASPAY_9_1_4, evalOasPensionCond, oasPensionFactHolds, Bool.and_eq_true,
    decide_eq_true_eq, beq_iff_eq]
  cases c.facts.contains OasPensionFact.ministerReceivedRequestUnderS9_1_3 <;>
  simp <;> omega

open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_1_4
    { monthAfterReceiptYyyymm := 202405, monthChosenByPensionerYyyymm := 202409,
      paymentCommencementYyyymm := 202409, facts := [ministerReceivedRequestUnderS9_1_3] }
    = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_1_4
    { monthAfterReceiptYyyymm := 202405, monthChosenByPensionerYyyymm := 202403,
      paymentCommencementYyyymm := 202405, facts := [ministerReceivedRequestUnderS9_1_3] }
    = true := by decide
open OasPensionFact in
example : evalRuleOasPensionCond rule_OASPAY_9_1_4
    { monthAfterReceiptYyyymm := 202405, monthChosenByPensionerYyyymm := 202403,
      paymentCommencementYyyymm := 202403, facts := [ministerReceivedRequestUnderS9_1_3] }
    = false := by decide

end CaLaw.Semantics.OasPaymentConditions

import CaLaw.Rules.OasPensionEligibilityAmount

/-! Scoped correspondence for oas-pension-eligibility-amount. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.OasPensionEligibilityAmountGates
open CaLaw.Rules

namespace OASP_2_ALLOWANCE

structure Findings where
  allowance : Bool
  authorisedUnderPartIII : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_ALLOWANCE.statement =
      "“allowance” means the allowance authorized to be paid under Part III. Part III itself (ss. 19–26, block oas-allowance) is not encoded in this block." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_ALLOWANCE.kind with
    | .definition => x.authorisedUnderPartIII && x.allowance
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_ALLOWANCE.Findings) : Prop :=
  (x.allowance = true) ∧ (x.authorisedUnderPartIII = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_ALLOWANCE.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_ALLOWANCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_ALLOWANCE] <;> grind

end OASP_2_ALLOWANCE

namespace OASP_2_APPLICANT

structure Findings where
  applied : Bool
  deemedApplied : Bool
  applicationWaived : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_APPLICANT.statement =
      "“applicant” means a person who has applied, or is deemed to have applied, for a benefit, or with respect to whom an application for a benefit has been waived. Bilingual note (R. v. Daoust): EN refers to a person who 'is deemed to have applied', whereas FR ('dont la demande de prestation est réputée reçue') refers to a person whose application is deemed received; both capture persons covered by statutory application-deeming provisions such as ss. 5(2) and 26.1." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_APPLICANT.kind with
    | .definition => x.applicationWaived || x.applied || x.deemedApplied
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICANT.Findings) : Prop :=
  (x.applied = true) ∨ (x.deemedApplied = true) ∨ (x.applicationWaived = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICANT.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICANT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_APPLICANT] <;> grind

end OASP_2_APPLICANT

namespace OASP_2_APPLICATION

structure Findings where
  applicationMade : Bool
  forBenefit : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_APPLICATION.statement =
      "“application” means an application for a benefit. Bilingual note: English-only defined term ('Version anglaise seulement'); the French text expresses 'demande de pension' or 'demande de prestation' in context without a separate s. 2 entry." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_APPLICATION.kind with
    | .definition => x.forBenefit && x.applicationMade
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICATION.Findings) : Prop :=
  (x.applicationMade = true) ∧ (x.forBenefit = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICATION.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_APPLICATION] <;> grind

end OASP_2_APPLICATION

namespace OASP_2_BENEFIT

structure Findings where
  pension : Bool
  supplement : Bool
  allowance : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_BENEFIT.statement =
      "“benefit” means a pension, supplement or allowance." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_BENEFIT.kind with
    | .definition => x.allowance || x.supplement || x.pension
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_BENEFIT.Findings) : Prop :=
  (x.pension = true) ∨ (x.supplement = true) ∨ (x.allowance = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_BENEFIT.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_BENEFIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_BENEFIT] <;> grind

end OASP_2_BENEFIT

namespace OASP_2_CPI

structure Findings where
  adjustmentQuarter : Bool
  monthlyCanadaIndices : Bool
  publishedByStatisticsCanada : Bool
  usesQuarterAverage : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_CPI.statement =
      "“Consumer Price Index”, with respect to any adjustment quarter, means the average for that adjustment quarter of the Consumer Price Index for Canada, as published by Statistics Canada under the authority of the Statistics Act, for each month in that adjustment quarter. The Statistics Act publication machinery and s. 34(b) averaging/rounding regulations are outside this block." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_CPI.kind with
    | .definition => x.usesQuarterAverage && x.publishedByStatisticsCanada && x.monthlyCanadaIndices && x.adjustmentQuarter
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_CPI.Findings) : Prop :=
  (x.adjustmentQuarter = true) ∧ (x.monthlyCanadaIndices = true) ∧ (x.publishedByStatisticsCanada = true) ∧ (x.usesQuarterAverage = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_CPI.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_CPI.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_CPI] <;> grind

end OASP_2_CPI

namespace OASP_2_FIRST_ADJ_Q

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.paymentQuarter ≠ .unspecified)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_FIRST_ADJ_Q x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_FIRST_ADJ_Q, evalOasPensionCond] <;> grind

end OASP_2_FIRST_ADJ_Q

namespace OASP_2_MINISTER

structure Findings where
  ministerOfEmploymentAndSocialDevelopment : Bool
  actContext : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_MINISTER.statement =
      "“Minister” means the Minister of Employment and Social Development." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_MINISTER.kind with
    | .definition => x.actContext && x.ministerOfEmploymentAndSocialDevelopment
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_MINISTER.Findings) : Prop :=
  (x.ministerOfEmploymentAndSocialDevelopment = true) ∧ (x.actContext = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_MINISTER.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_MINISTER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_MINISTER] <;> grind

end OASP_2_MINISTER

namespace OASP_2_PAYMENT_PERIOD

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (190001 ≤ x.yyyymm ∧ x.yyyymm < 199804) ∨ (199804 ≤ x.yyyymm ∧ x.yyyymm < 199907) ∨ (199906 < x.yyyymm)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_PERIOD x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_PERIOD, evalOasPensionCond] <;> grind

end OASP_2_PAYMENT_PERIOD

namespace OASP_2_PAYMENT_QUARTER

structure Findings where
  threeMonths : Bool
  firstDay : Bool
  january : Bool
  april : Bool
  july : Bool
  october : Bool
  inPaymentPeriod : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_QUARTER.statement =
      "“payment quarter” means a period of three months commencing on April 1, July 1, October 1, or January 1 in a payment period." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_QUARTER.kind with
    | .definition => x.inPaymentPeriod && (x.january || x.april || x.july || x.october) && x.threeMonths && x.firstDay
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PAYMENT_QUARTER.Findings) : Prop :=
  (x.threeMonths = true) ∧ (x.firstDay = true) ∧ ((x.january = true) ∨ (x.april = true) ∨ (x.july = true) ∨ (x.october = true)) ∧ (x.inPaymentPeriod = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PAYMENT_QUARTER.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PAYMENT_QUARTER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_QUARTER] <;> grind

end OASP_2_PAYMENT_QUARTER

namespace OASP_2_PENSION

structure Findings where
  monthlyPension : Bool
  authorisedUnderPartI : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PENSION.statement =
      "“pension” means a monthly pension authorized to be paid under Part I. Part I comprises ss. 3–9.3: ss. 3–7.1 are encoded in this block (oas-pension-eligibility-amount), while ss. 8–9.3 (commencement, suspension, cessation, resumption, cancellation) belong to sibling sub-block oas-pension-payment (not encoded here)." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PENSION.kind with
    | .definition => x.authorisedUnderPartI && x.monthlyPension
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSION.Findings) : Prop :=
  (x.monthlyPension = true) ∧ (x.authorisedUnderPartI = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSION.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PENSION] <;> grind

end OASP_2_PENSION

namespace OASP_2_PENSIONER

structure Findings where
  pensionApplicationApproved : Bool
  paymentStarted : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PENSIONER.statement =
      "“pensioner” means a person whose application for a pension has been approved." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PENSIONER.kind with
    | .definition => x.pensionApplicationApproved
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSIONER.Findings) : Prop :=
  (x.pensionApplicationApproved = true) ∧ ((x.paymentStarted = true) ∨ ¬ (x.paymentStarted = true))

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSIONER.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSIONER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PENSIONER] <;> grind

end OASP_2_PENSIONER

namespace OASP_2_PRESCRIBED

structure Findings where
  prescribedByRegulation : Bool
  actContext : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PRESCRIBED.statement =
      "“prescribed” means prescribed by the regulations. Bilingual note: English-only defined term ('Version anglaise seulement'); the French text expresses 'prévus par règlement' or 'réglementaires' directly. The Old Age Security Regulations (C.R.C., c. 1246) are outside this block." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PRESCRIBED.kind with
    | .definition => x.actContext && x.prescribedByRegulation
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PRESCRIBED.Findings) : Prop :=
  (x.prescribedByRegulation = true) ∧ (x.actContext = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PRESCRIBED.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PRESCRIBED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PRESCRIBED] <;> grind

end OASP_2_PRESCRIBED

namespace OASP_2_SECOND_ADJ_Q

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.paymentQuarter ≠ .unspecified)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SECOND_ADJ_Q x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SECOND_ADJ_Q, evalOasPensionCond] <;> grind

end OASP_2_SECOND_ADJ_Q

namespace OASP_2_SUPPLEMENT

structure Findings where
  monthlyGuaranteedIncomeSupplement : Bool
  authorisedUnderPartII : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SUPPLEMENT.statement =
      "“supplement” means a monthly guaranteed income supplement authorized to be paid under Part II. Part II itself (ss. 10–18.2, block oas-gis) is not encoded in this block." then
    match CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SUPPLEMENT.kind with
    | .definition => x.authorisedUnderPartII && x.monthlyGuaranteedIncomeSupplement
    | _ => false
  else false

def reference (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_SUPPLEMENT.Findings) : Prop :=
  (x.monthlyGuaranteedIncomeSupplement = true) ∧ (x.authorisedUnderPartII = true)

theorem correct (x : CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_SUPPLEMENT.Findings) :
    reference x ↔ CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_SUPPLEMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SUPPLEMENT] <;> grind

end OASP_2_SUPPLEMENT

namespace OASP_2_1_1

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .fullPensionCalculatedUnderSection7 = true) ∧ (x.facts.contains .fullAmountExcludesS7_1DeferralIncrease = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_1_1, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_2_1_1

namespace OASP_3_1A

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .wasPensionerOn19770701 = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1A x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1A, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_3_1A

namespace OASP_3_1B

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  ¬ (x.facts.contains .wasPensionerOn19770701 = true) ∧ (25 ≤ x.ageYearsOn19770701) ∧ ((x.facts.contains .residedInCanadaOn19770701 = true) ∨ (x.facts.contains .residedInCanadaAfter18Before19770701 = true) ∨ (x.facts.contains .heldValidImmigrationVisaOn19770701 = true)) ∧ (65 ≤ x.ageYears) ∧ ((x.facts.contains .residedInCanada10YearsPrecedingApproval = true) ∨ ((3 * x.absenceYearsDuringFinal10 ≤ x.presenceYearsBeforeFinal10) ∧ (x.facts.contains .residedInCanada1YearPrecedingApproval = true)))

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1B x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1B, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_3_1B

namespace OASP_3_1C

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  ¬ (x.facts.contains .wasPensionerOn19770701 = true) ∧ (65 ≤ x.ageYears) ∧ (40 ≤ x.canadaResYearsAfter18)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1C x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1C, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_3_1C

namespace OASP_3_2

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  ¬ (x.facts.contains .eligibleForFullPensionUnderS3_1 = true) ∧ (65 ≤ x.ageYears) ∧ (10 ≤ x.canadaResYearsAfter18) ∧ (x.canadaResYearsAfter18 < 40) ∧ ((20 ≤ x.canadaResYearsAfter18) ∨ (x.facts.contains .residentInCanadaOnDayPrecedingApproval = true))

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_2, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_3_2

namespace OASP_3_4

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .calculatingPartialPensionUnderS3_3 = true) ∧ (x.canadaResAggregateMonths % 12 ≠ 0)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_4, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_3_4

namespace OASP_3_5

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .partialPensionApplicationApproved = true) ∧ (x.facts.contains .increaseBasedOnPostApprovalResidence = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_5, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_3_5

namespace OASP_4_1

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  ¬ (x.facts.contains .wasPensionerOn19770701 = true) ∧ ((x.facts.contains .citizenOnDayPrecedingApproval = true) ∨ (x.facts.contains .legallyResidentInCanadaOnDayPrecedingApproval = true) ∨ (x.facts.contains .citizenOnDayPrecedingCeasingResidence = true) ∨ (x.facts.contains .legallyResidentInCanadaOnDayPrecedingCeasingResidence = true))

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_1, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_4_1

namespace OASP_4_2

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .regulationsMadeForS4_1Purposes = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_2, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_4_2

namespace OASP_4_d1

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .ministerIntendsToWaiveApplicationUnderS5_4 = true) ∧ (x.facts.contains .availableInfoIncludesPrescribedInfo = true) ∧ (x.facts.contains .noEvidenceToTheContrary = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_d1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_d1, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_4_d1

namespace OASP_5_1A

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  ¬ (x.facts.contains .qualifiedUnderS3_1OrS3_2 = true) ∨ ¬ (x.facts.contains .applicationMadeOrDeemedOrWaived = true) ∨ ¬ (x.facts.contains .applicationApproved = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1A x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1A, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_1A

namespace OASP_5_1B

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (19000101 ≤ x.periodYyyymmdd ∧ x.periodYyyymmdd < x.approvalYyyymmdd) ∧ ¬ (x.facts.contains .statutoryExceptionAuthorizesPriorPayment = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1B x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1B, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_1B

namespace OASP_5_2

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .allowanceCeasedPayableUnderPartIII = true) ∧ (x.facts.contains .cessationByReasonOfAttaining65 = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_2, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_2

namespace OASP_5_3

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (2 ≤ x.incarcerationPeriodMonth) ∧ ((x.facts.contains .federalPenitentiarySentence = true) ∨ ((90 < x.prisonSentenceDays) ∧ (x.facts.contains .provincialAgreementUnderDesdaS41 = true)))

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_3, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_3

namespace OASP_5_4

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .waiverExercisedOnDayAttains65 = true) ∧ (x.facts.contains .ministerSatisfiedOnDayAttains65OfQualification = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_4, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_4

namespace OASP_5_5

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .ministerIntendsToWaiveApplicationUnderS5_4 = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_5, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_5

namespace OASP_5_6

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .beforeDayAttains65 = true) ∧ (x.facts.contains .inaccuraciesInMinisterInfoUnderS5_5 = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_6, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_6

namespace OASP_5_7

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .beforeDayAttains65 = true) ∧ (x.facts.contains .personDeclinesWaiverInWriting = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_7 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_7, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_7

namespace OASP_5_8

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .beforeDayAttains65 = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_8 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_8, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_8

namespace OASP_5_1_1

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .writtenWithdrawalNoticeGivenToMinister = true) ∧ (x.facts.contains .beforePensionPaymentCommences = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_1, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_1_1

namespace OASP_5_1_2

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .applicationWithdrawnUnderS5_1_1 = true) ∧ (x.facts.contains .proposedUseAfterWithdrawal = true) ∧ (x.facts.contains .useIsEligibilityDetermination = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_2, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_5_1_2

namespace OASP_6

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (x.facts.contains .requestToAscertainAgeOfPensionerOrApplicant = true) ∧ (30 < x.yearsSinceCensus) ∧ (x.facts.contains .oasRegulationConditionsSatisfied = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_6, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_6

namespace OASP_7_4

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  ((0 < x.cpiFirstAdjQuarterMilli) ∧ (x.cpiFirstAdjQuarterMilli < x.cpiSecondAdjQuarterMilli)) ∨ ((0 < x.cpiDropQuarterSecondAdjQuarterMilli) ∧ ¬ ((0 < x.cpiDropQuarterSecondAdjQuarterMilli) ∧ (x.cpiDropQuarterSecondAdjQuarterMilli < x.cpiFirstAdjQuarterMilli)))

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_4, evalOasPensionCond] <;> grind

end OASP_7_4

namespace OASP_7_1_4

def reference (x : CaLaw.Rules.OasPensionCase) : Prop :=
  (190001 ≤ x.yyyymm ∧ x.yyyymm < 201307) ∨ (190001 ≤ x.attained70Yyyymm ∧ x.attained70Yyyymm < x.yyyymm) ∨ (x.facts.contains .monthWouldBeUnpaidOrSuspendedIfPensioner = true)

theorem correct (x : CaLaw.Rules.OasPensionCase) :
    reference x ↔ CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_1_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleOasPensionCond, CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_1_4, evalOasPensionCond, oasPensionFactHolds] <;> grind

end OASP_7_1_4

open CaLaw.Rules.OasPensionEligibilityAmount in
example : evalRuleOasPensionCond rule_OASP_3_2
    { ageYears := 65, canadaResYearsAfter18 := 19 } = false := by decide
open CaLaw.Rules.OasPensionEligibilityAmount in
example : evalRuleOasPensionCond rule_OASP_3_2
    { ageYears := 65, canadaResYearsAfter18 := 20 } = true := by decide
open CaLaw.Rules.OasPensionEligibilityAmount in
example : evalRuleOasPensionCond rule_OASP_3_2
    { ageYears := 65, canadaResYearsAfter18 := 40 } = false := by decide

end CaLaw.Semantics.OasPensionEligibilityAmountGates

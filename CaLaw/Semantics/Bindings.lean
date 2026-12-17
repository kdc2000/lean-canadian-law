import CaLaw.Semantics.Adapters

/-! Typed entry points for Semantica v2. Each heterogeneous input is a single
record so Lean can check the entire application. The evaluation side calls
the existing evaluator. The opposite side uses its independent reference.
The original correspondence proofs remain available at their full scope. -/

namespace CaLaw.Semantics.Bindings
open CaLaw.Rules CaLaw.Rules.CanadaWorkersBenefit

abbrev ExactAmount := {a : Amount // 0 < a.den}

def ledgerValid (r : RemainingAdvances) : Prop :=
  0 < r.current.den ∧ ∀ a ∈ r.later, 0 < a.den

def totalsValid (t : CwbIncomeTotals) : Prop :=
  0 < t.workingIncome.den ∧ 0 < t.adjustedNetIncome.den

def findingsResult (f : CausalFindings) :=
  evalRuleHomicideCond HomicideCausation.rule_CC_222_1 (caseFromFindings f)

theorem findingsResult_iff (f : CausalFindings) :
    causalReference f ↔ findingsResult f = true := findings_iff f

def outcomeMatches (q : SectionCase × Outcome) := sectionOutcome q.1 = q.2

theorem outcomeMatches_iff (q : SectionCase × Outcome) :
    outcomeReference q.1 = q.2 ↔ outcomeMatches q := outcome_iff q

def changesMatch (q : SectionCase × (Bool × Bool)) := changedFindings q.1 = q.2

theorem changesMatch_iff (q : SectionCase × (Bool × Bool)) :
    changedReference q.1 = q.2 ↔ changesMatch q := changed_iff q

namespace Single

structure Input where
  wi : ExactAmount
  ani : ExactAmount

def evaluate (x : Input) :=
  benefit2Single x.wi.val x.ani.val

def reference (x : Input) :=
  cwbSingleReference x.wi.val x.ani.val

theorem correct (x : Input) : evaluate x = reference x := benefit2Single_eq_reference x.wi.val x.ani.val

end Single

namespace Floor

structure Input where
  indexed : ExactAmount
  previous : ExactAmount

def evaluate (x : Input) :=
  OasPensionEligibilityAmount.fullPensionRatchet x.indexed.val x.previous.val

def reference (x : Input) :=
  oasFloorReference x.indexed.val x.previous.val

theorem correct (x : Input) : evaluate x = reference x := fullPensionRatchet_eq_reference x.indexed.val x.previous.val

end Floor

namespace Family

structure Input where
  wi : ExactAmount
  wiS : ExactAmount
  ani : ExactAmount
  aniS : ExactAmount

def evaluate (x : Input) :=
  benefit2Family x.wi.val x.wiS.val x.ani.val x.aniS.val

def reference (x : Input) :=
  cwbFamilyReference x.wi.val x.wiS.val x.ani.val x.aniS.val

theorem correct (x : Input) : evaluate x = reference x := benefit2Family_eq_reference x.wi.val x.wiS.val x.ani.val x.aniS.val

end Family

namespace Pension

structure Input where
  previous : ExactAmount
  ratio : ExactAmount

def evaluate (x : Input) :=
  pensionStages x.previous.val x.ratio.val

def reference (x : Input) :=
  pensionReference x.previous.val x.ratio.val

theorem correct (x : Input) : evaluate x = reference x := pensionStages_eq_reference x.previous.val x.ratio.val

end Pension

namespace PartialPension

structure Input where
  years : Nat
  full : ExactAmount

def evaluate (x : Input) :=
  OasPensionEligibilityAmount.partialMonthlyPension (Amount.ofInt x.years) x.full.val

def reference (x : Input) :=
  partialPensionReference x.years x.full.val

theorem correct (x : Input) : evaluate x = reference x := partialMonthlyPension_eq_reference x.years x.full.val

end PartialPension

namespace SingleSupplement

structure Input where
  wi : ExactAmount
  ani : ExactAmount
  t : Taxpayer

def evaluate (x : Input) :=
  (supp3Single x.wi.val x.ani.val,
   condHolds rule_CWB_122_7_3a x.t)

def reference (x : Input) :=
  (cwbSuppSingleReference x.wi.val x.ani.val,
   (cwbEligibleReference x.t && (x.t.filesReturn && (x.t.mayDeductDisabilityAmount && (!x.t.hasEligibleSpouse && !x.t.hasEligibleDependant)))))

theorem correct (x : Input) : evaluate x = reference x := by
  obtain ⟨amount, guard⟩ := supp3Single_branch_and_amount x.wi.val x.ani.val x.t
  exact Prod.ext amount guard

end SingleSupplement

namespace FamilySupplement

structure Input where
  wi : ExactAmount
  wiS : ExactAmount
  ani : ExactAmount
  aniS : ExactAmount
  t : Taxpayer

def evaluate (x : Input) :=
  (supp3Family x.wi.val x.wiS.val x.ani.val x.aniS.val,
   condHolds rule_CWB_122_7_3b x.t)

def reference (x : Input) :=
  (cwbSuppFamilyReference x.wi.val x.ani.val x.aniS.val,
   (cwbEligibleReference x.t && (x.t.filesReturn && (x.t.mayDeductDisabilityAmount && ((x.t.hasEligibleSpouse && !x.t.spouseMayDeductDisabilityAmount) || x.t.hasEligibleDependant)))))

theorem correct (x : Input) : evaluate x = reference x := by
  obtain ⟨amount, guard⟩ := supp3Family_branch_and_amount x.wi.val x.wiS.val x.ani.val x.aniS.val x.t
  exact Prod.ext amount guard

end FamilySupplement

namespace SpouseSupplement

structure Input where
  wi : ExactAmount
  wiS : ExactAmount
  ani : ExactAmount
  aniS : ExactAmount
  t : Taxpayer

def evaluate (x : Input) :=
  (supp3SpouseDTC x.wi.val x.wiS.val x.ani.val x.aniS.val,
   condHolds rule_CWB_122_7_3c x.t)

def reference (x : Input) :=
  (cwbSuppSpouseReference x.wi.val x.ani.val x.aniS.val,
   (cwbEligibleReference x.t && (x.t.filesReturn && (x.t.mayDeductDisabilityAmount && (x.t.hasEligibleSpouse && x.t.spouseMayDeductDisabilityAmount)))))

theorem correct (x : Input) : evaluate x = reference x := by
  obtain ⟨amount, guard⟩ := supp3SpouseDTC_branch_and_amount x.wi.val x.wiS.val x.ani.val x.aniS.val x.t
  exact Prod.ext amount guard

end SpouseSupplement

namespace ClaimantIncome

structure Input where
  ani : ExactAmount
  wi : ExactAmount

def evaluate (x : Input) :=
  deemedAniClaimant x.ani.val x.wi.val

def reference (x : Input) :=
  cwbSecondaryEarnerReference x.ani.val x.wi.val

theorem correct (x : Input) : evaluate x = reference x := deemedAniClaimant_eq_reference x.ani.val x.wi.val

end ClaimantIncome

namespace SpouseIncome

structure Input where
  aniS : ExactAmount
  wiS : ExactAmount

def evaluate (x : Input) :=
  deemedAniSpouse x.aniS.val x.wiS.val

def reference (x : Input) :=
  cwbSecondaryEarnerReference x.aniS.val x.wiS.val

theorem correct (x : Input) : evaluate x = reference x := deemedAniSpouse_eq_reference x.aniS.val x.wiS.val

end SpouseIncome

namespace Monthly

structure Input where
  prev : ExactAmount

def evaluate (x : Input) :=
  advanceMonthly x.prev.val

def reference (x : Input) :=
  cwbAdvanceReference x.prev.val

theorem correct (x : Input) : evaluate x = reference x := advanceMonthly_eq_reference x.prev.val

end Monthly

namespace Small

structure Input where
  current : ExactAmount
  laterExpectedSmall : Bool

def evaluate (x : Input) :=
  smallAdvanceApplies x.current.val x.laterExpectedSmall

def reference (x : Input) :=
  CwbAdvances.smallAdvanceAppliesReference x.current.val x.laterExpectedSmall

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.smallAdvance_eq x.current.val x.laterExpectedSmall

end Small

namespace Consolidation

structure Input where
  remaining : RemainingAdvances
  ledger : ledgerValid remaining

def evaluate (x : Input) :=
  consolidatedAdvance x.remaining

def reference (x : Input) :=
  CwbAdvances.consolidatedAdvanceReference x.remaining

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.consolidatedAdvance_eq x.remaining

end Consolidation

namespace Payment

structure Input where
  applies : Bool
  remaining : RemainingAdvances
  ledger : ledgerValid remaining

def evaluate (x : Input) :=
  applyAdvanceConsolidation x.applies x.remaining

def reference (x : Input) :=
  CwbAdvances.applyAdvanceConsolidationReference x.applies x.remaining

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.advancePaymentView_eq x.applies x.remaining

end Payment

namespace Notice

structure Input where
  individualWouldReceive : Bool
  partnerWouldReceive : Bool
  event : AdvanceNoticeEvent
  month : AdvanceMonth

def evaluate (x : Input) :=
  advanceNotice x.individualWouldReceive x.partnerWouldReceive x.event x.month

def reference (x : Input) :=
  CwbAdvances.noticeReference x.individualWouldReceive x.partnerWouldReceive x.event x.month

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.advanceNotice_eq x.individualWouldReceive x.partnerWouldReceive x.event x.month

end Notice

namespace Recompute

structure Input where
  hadEligibleSpouse : Bool
  spouseDisqualified : Bool
  priorTotal : Bool → ExactAmount

def evaluate (x : Input) :=
  advanceWithSpouseRule x.hadEligibleSpouse x.spouseDisqualified (fun flag => (x.priorTotal flag).val)

def reference (x : Input) :=
  CwbAdvances.advanceWithSpouseRuleReference x.hadEligibleSpouse x.spouseDisqualified (fun flag => (x.priorTotal flag).val)

theorem correct (x : Input) : evaluate x = reference x := CwbAdvances.advanceWithSpouseRule_eq x.hadEligibleSpouse x.spouseDisqualified (fun flag => (x.priorTotal flag).val)

end Recompute

namespace BaseAgreement

structure Input where
  pair : Option (Nat × Nat)
  choice : Nat
  designation : Option Nat
  distinct : ∀ p ∈ pair, p.1 ≠ p.2

def evaluate (x : Input) :=
  baseBenefitClaimant x.pair (some x.choice) x.designation

def reference (x : Input) :=
  CwbCoordination.baseAgreementReference x.pair x.choice

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.baseAgreement_eq x.pair x.choice x.designation

end BaseAgreement

namespace BaseDesignation

structure Input where
  pair : Option (Nat × Nat)
  designee : Option Nat
  distinct : ∀ p ∈ pair, p.1 ≠ p.2

def evaluate (x : Input) :=
  baseBenefitClaimant x.pair none x.designee

def reference (x : Input) :=
  CwbCoordination.baseDesignationReference x.pair x.designee

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.baseDesignation_eq x.pair x.designee

end BaseDesignation

namespace DependantAgreement

structure Input where
  candidates : List Nat
  choice : Nat
  designation : Option Nat

def evaluate (x : Input) :=
  dependantClaimant x.candidates (some x.choice) x.designation

def reference (x : Input) :=
  CwbCoordination.dependantAgreementReference x.candidates x.choice

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.dependantAgreement_eq x.candidates x.choice x.designation

end DependantAgreement

namespace DependantDesignation

structure Input where
  candidates : List Nat
  designee : Option Nat

def evaluate (x : Input) :=
  dependantClaimant x.candidates none x.designee

def reference (x : Input) :=
  CwbCoordination.dependantDesignationReference x.candidates x.designee

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.dependantDesignation_eq x.candidates x.designee

end DependantDesignation

namespace BankruptcyYear

structure Input where
  ordinary : TaxYear
  bankruptcy : Option Nat
  withinSubsection11 : Bool

def evaluate (x : Input) :=
  bankruptcyReferenceYear x.ordinary x.bankruptcy x.withinSubsection11

def reference (x : Input) :=
  CwbCoordination.bankruptcyYearReference x.ordinary x.bankruptcy x.withinSubsection11

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.bankruptcyYear_eq x.ordinary x.bankruptcy x.withinSubsection11

end BankruptcyYear

namespace BankruptcyTotals

structure Input where
  yearEnd : CwbIncomeTotals
  january : Option CwbIncomeTotals
  validEnd : totalsValid yearEnd
  validJanuary : ∀ t ∈ january, totalsValid t

def evaluate (x : Input) :=
  bankruptcyIncomeTotals x.yearEnd x.january

def reference (x : Input) :=
  CwbCoordination.bankruptcyIncomeReference x.yearEnd x.january

theorem correct (x : Input) : evaluate x = reference x := CwbCoordination.bankruptcyIncome_eq x.yearEnd x.january

end BankruptcyTotals

namespace Residence

structure Input where
  death : CwbDeathDate
  place : Option Nat

def evaluate (x : Input) :=
  deemedResidenceAfterDeath x.death x.place

def reference (x : Input) :=
  CwbFilingAndDeath.residenceReference x.death x.place

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.residence_eq x.death x.place

end Residence

namespace Age

structure Input where
  death : CwbDeathDate
  birthYear : Nat
  chronology : birthYear ≤ death.year

def evaluate (x : Input) :=
  deemedAgeAfterDeath x.death x.birthYear

def reference (x : Input) :=
  CwbFilingAndDeath.ageReference x.death x.birthYear

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.age_eq x.death x.birthYear

end Age

namespace Partner

structure Input where
  death : CwbDeathDate
  cohabitedBeforeDeath : Bool
  survivorHasOtherPartner : Bool

def evaluate (x : Input) :=
  deemedPartnerAfterDeath x.death x.cohabitedBeforeDeath x.survivorHasOtherPartner

def reference (x : Input) :=
  CwbFilingAndDeath.partnerReference x.death x.cohabitedBeforeDeath x.survivorHasOtherPartner

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.partner_eq x.death x.cohabitedBeforeDeath x.survivorHasOtherPartner

end Partner

namespace Filing

structure Input where
  death : CwbDeathDate
  filed : Bool

def evaluate (x : Input) :=
  representativeFilingAttributed x.death x.filed

def reference (x : Input) :=
  CwbFilingAndDeath.filingAttributionReference x.death x.filed

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.filingAttribution_eq x.death x.filed

end Filing

namespace ReturnKind

structure Input where
  kind : CwbReturnKind
  required : Bool
  wouldBeRequiredIfTaxPayable : Bool

def evaluate (x : Input) :=
  countsAsCwbReturn x.kind x.required x.wouldBeRequiredIfTaxPayable

def reference (x : Input) :=
  CwbFilingAndDeath.returnReference x.kind x.required x.wouldBeRequiredIfTaxPayable

theorem correct (x : Input) : evaluate x = reference x := CwbFilingAndDeath.return_eq x.kind x.required x.wouldBeRequiredIfTaxPayable

end ReturnKind

namespace WorkingIncome

structure Input where
  items : List CwbEarning

def evaluate (x : Input) :=
  cwbWorkingIncome x.items

def reference (x : Input) :=
  CwbIncome.workingIncomeReference x.items

theorem correct (x : Input) : evaluate x = reference x := CwbIncome.workingIncome_eq x.items

end WorkingIncome

namespace AdjustedNetIncome

structure Input where
  income : List CwbIncomeEntry → Amount
  entries : List CwbIncomeEntry

def evaluate (x : Input) :=
  cwbAdjustedNetIncome x.income x.entries

def reference (x : Input) :=
  CwbIncome.adjustedNetIncomeReference x.income x.entries

theorem correct (x : Input) : evaluate x = reference x := CwbIncome.adjustedNetIncome_eq x.income x.entries

end AdjustedNetIncome

namespace OptionalAmounts

structure Input where
  elected : Bool
  individual : CwbIncomeBases
  spouse : Option CwbIncomeBases

def evaluate (x : Input) :=
  cwbOptionalAmounts x.elected x.individual x.spouse

def reference (x : Input) :=
  CwbIncome.optionalAmountsReference x.elected x.individual x.spouse

theorem correct (x : Input) : evaluate x = reference x := CwbIncome.optionalAmounts_eq x.elected x.individual x.spouse

end OptionalAmounts

namespace ProvincialAgreement

structure Input where
  statutory : CwbDeemedAmounts
  eligibleIndividual : Bool
  provinceAtYearEnd : Option Nat
  agreements : List CwbProvincialAgreement

def evaluate (x : Input) :=
  cwbAmountsUnderAgreements x.statutory x.eligibleIndividual x.provinceAtYearEnd x.agreements

def reference (x : Input) :=
  CwbIncome.agreementReference x.statutory x.eligibleIndividual x.provinceAtYearEnd x.agreements

theorem correct (x : Input) : evaluate x = reference x := CwbIncome.agreement_eq x.statutory x.eligibleIndividual x.provinceAtYearEnd x.agreements

end ProvincialAgreement

namespace Institution1186

structure Input where
  facts : CwbInstitutionFindings

def evaluate (x : Input) :=
  designatedInstitutionParagraphs x.facts

def reference (x : Input) :=
  CwbStudents.institutionReference x.facts

theorem correct (x : Input) : evaluate x = reference x := CwbStudents.institution_eq x.facts

end Institution1186

namespace DesignatedInstitution

structure Input where
  facts : CwbInstitutionFindings

def evaluate (x : Input) :=
  cwbDesignatedInstitution x.facts

def reference (x : Input) :=
  CwbStudents.designatedReference x.facts

theorem correct (x : Input) : evaluate x = reference x := CwbStudents.cwbDesignated_eq x.facts

end DesignatedInstitution

namespace QualifyingStudent

structure Input where
  facts : CwbStudentFindings

def evaluate (x : Input) :=
  qualifyingStudentKind x.facts

def reference (x : Input) :=
  CwbStudents.studentReference x.facts

theorem correct (x : Input) : evaluate x = reference x := CwbStudents.student_eq x.facts

end QualifyingStudent

namespace Ineligible

structure Input where
  reading : CwbEnrolmentReading
  facts : CwbIneligibilityFindings

def evaluate (x : Input) :=
  cwbIneligibleIndividual x.reading x.facts

def reference (x : Input) :=
  CwbStudents.ineligibleReference x.reading x.facts

theorem correct (x : Input) : evaluate x = reference x := CwbStudents.ineligible_eq x.reading x.facts

end Ineligible

end CaLaw.Semantics.Bindings

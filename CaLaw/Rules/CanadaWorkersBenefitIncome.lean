import CaLaw.Rules.CanadaWorkersBenefitCoordination

namespace CaLaw.Rules.CanadaWorkersBenefit

/-- The statutory character of one supplied amount for the working income
definition in subsection 122.7(1). Employment amounts are supplied as
computed without reference to section 8. -/
inductive CwbEarningKind where
  | employment
  | scholarship56_1_n
  | researchGrant56_1_o
  | wageEarnerProtection56_1_r_v
  | business
  | businessAsSpecifiedMember
  | other
  deriving DecidableEq, Repr

structure CwbEarning where
  kind : CwbEarningKind
  amount : Amount
  deriving DecidableEq, Repr

def CwbEarningKind.countsAsWorkingIncome : CwbEarningKind → Bool
  | .employment | .scholarship56_1_n | .researchGrant56_1_o
  | .wageEarnerProtection56_1_r_v | .business => true
  | .businessAsSpecifiedMember | .other => false

/-- One pass over the year's supplied amounts. An amount enters the total
only if its kind is named in paragraph (a), (b) or (c) of the definition. -/
def cwbWorkingIncome (items : List CwbEarning) : Amount :=
  items.foldr
    (fun item total =>
      if item.kind.countsAsWorkingIncome then amountAdd item.amount total else total)
    (d 0)

/-- The statutory character of one entry in the computation of income for
the adjusted net income definition in subsection 122.7(1). -/
inductive CwbIncomeEntryKind where
  | inclusion56_1_q1
  | inclusion56_6
  | section79Gain
  | gain40_3_21
  | deduction20_1_ww
  | deduction60_y
  | deduction60_z
  | otherInclusion
  | otherDeduction
  deriving DecidableEq, Repr

structure CwbIncomeEntry where
  kind : CwbIncomeEntryKind
  amount : Amount
  deriving DecidableEq, Repr

def CwbIncomeEntryKind.disregarded : CwbIncomeEntryKind → Bool
  | .inclusion56_1_q1 | .inclusion56_6 | .section79Gain | .gain40_3_21
  | .deduction20_1_ww | .deduction60_y | .deduction60_z => true
  | .otherInclusion | .otherDeduction => false

/-- The entries left in the computation once paragraphs (b) and (c) of the
definition are applied. -/
def cwbAdjustedNetIncomeBasis (entries : List CwbIncomeEntry) : List CwbIncomeEntry :=
  entries.filter (fun entry => !entry.kind.disregarded)

/-- The definition is counterfactual: the amount that would be the income
if the listed inclusions and deductions were absent. The income computation
is supplied, so no linearity of income in its entries is assumed. -/
def cwbAdjustedNetIncome (income : List CwbIncomeEntry → Amount)
    (entries : List CwbIncomeEntry) : Amount :=
  income (cwbAdjustedNetIncomeBasis entries)

/-- One person's two totals under each way of reading the Act: as enacted,
and without reference to paragraph 81(1)(a) and subsection 81(4). -/
structure CwbIncomeBases where
  ordinary : CwbIncomeTotals
  withoutExemptions : CwbIncomeTotals
  deriving DecidableEq, Repr

def cwbOptionalTotals (elected : Bool) (person : CwbIncomeBases) : CwbIncomeTotals :=
  if elected then person.withoutExemptions else person.ordinary

/-- Subsection (1.1) gives one choice. It governs both definitions, for the
individual and for the eligible spouse where there is one. -/
def cwbOptionalAmounts (elected : Bool) (individual : CwbIncomeBases)
    (spouse : Option CwbIncomeBases) : CwbIncomeTotals × Option CwbIncomeTotals :=
  (cwbOptionalTotals elected individual, spouse.map (cwbOptionalTotals elected))

/-- The base benefit under subsection 122.7(2) and the disability supplement
under subsection 122.7(3). -/
structure CwbDeemedAmounts where
  base : Amount
  supplement : Amount
  deriving DecidableEq, Repr

/-- An agreement under section 122.71 with one province. The replacement
amounts are those the agreement determines for this individual and year.
Provinces carry supplied identifiers, and include the territories. -/
structure CwbProvincialAgreement where
  province : Nat
  replacement : CwbDeemedAmounts
  deriving DecidableEq, Repr

def cwbAgreementAmounts (province : Nat) (agreements : List CwbProvincialAgreement) :
    Option CwbDeemedAmounts :=
  (agreements.find? (fun agreement => agreement.province == province)).map (·.replacement)

/-- Both statutory amounts are replaced together when the eligible
individual resides at year-end in a province that has an agreement. -/
def cwbAmountsUnderAgreements (statutory : CwbDeemedAmounts) (eligibleIndividual : Bool)
    (provinceAtYearEnd : Option Nat) (agreements : List CwbProvincialAgreement) :
    CwbDeemedAmounts :=
  if eligibleIndividual then
    (provinceAtYearEnd.bind (fun province => cwbAgreementAmounts province agreements)).getD
      statutory
  else statutory

end CaLaw.Rules.CanadaWorkersBenefit

import CaLaw.Rules.CanadaWorkersBenefitIncome

namespace CaLaw.Semantics.CwbIncome

open CaLaw.Rules CaLaw.Rules.CanadaWorkersBenefit

/-! ## Working income, subsection 122.7(1) -/

/-- The total of the supplied amounts whose kind meets one statutory description. -/
def paragraphTotal (inParagraph : CwbEarningKind → Prop) [DecidablePred inParagraph]
    (items : List CwbEarning) : Amount :=
  ((items.filter (fun item => decide (inParagraph item.kind))).map (·.amount)).foldr
    amountAdd (d 0)

/-- Paragraph (a) is the employment total. Paragraph (b) takes the three
listed section 56 inclusions. Paragraph (c) is the total of business income
earned otherwise than as a specified member of a partnership. -/
def workingIncomeReference (items : List CwbEarning) : Amount :=
  amountAdd
    (amountAdd (paragraphTotal (fun kind => kind = .employment) items)
      (paragraphTotal
        (fun kind => kind = .scholarship56_1_n ∨ kind = .researchGrant56_1_o ∨
          kind = .wageEarnerProtection56_1_r_v) items))
    (paragraphTotal (fun kind => kind = .business) items)

theorem amountAdd_assoc (a b c : Amount) :
    amountAdd (amountAdd a b) c = amountAdd a (amountAdd b c) := by
  simp only [amountAdd, Amount.mk.injEq, Int.natCast_mul]
  constructor
  · grind
  · exact Nat.mul_assoc _ _ _

theorem amountAdd_comm (a b : Amount) : amountAdd a b = amountAdd b a := by
  simp only [amountAdd, Amount.mk.injEq]
  exact ⟨Int.add_comm _ _, Nat.mul_comm _ _⟩

instance : Std.Associative amountAdd := ⟨amountAdd_assoc⟩
instance : Std.Commutative amountAdd := ⟨amountAdd_comm⟩

theorem amountAdd_zero_left (a : Amount) : amountAdd (d 0) a = a := by
  cases a
  simp [amountAdd, d, Amount.ofInt]

private theorem paragraphTotal_cons (inParagraph : CwbEarningKind → Prop)
    [DecidablePred inParagraph] (item : CwbEarning) (rest : List CwbEarning) :
    paragraphTotal inParagraph (item :: rest) =
      if inParagraph item.kind then amountAdd item.amount (paragraphTotal inParagraph rest)
      else paragraphTotal inParagraph rest := by
  by_cases h : inParagraph item.kind <;> simp [paragraphTotal, h]

theorem workingIncome_eq (items : List CwbEarning) :
    cwbWorkingIncome items = workingIncomeReference items := by
  induction items with
  | nil => simp [cwbWorkingIncome, workingIncomeReference, paragraphTotal, amountAdd_zero_left]
  | cons item rest ih =>
    have step : cwbWorkingIncome (item :: rest) =
        if item.kind.countsAsWorkingIncome then amountAdd item.amount (cwbWorkingIncome rest)
        else cwbWorkingIncome rest := rfl
    rw [step, ih]
    unfold workingIncomeReference
    simp only [paragraphTotal_cons]
    rcases item with ⟨kind, amount⟩
    cases kind <;> simp [CwbEarningKind.countsAsWorkingIncome] <;> ac_rfl

/-! ## Adjusted net income, subsection 122.7(1) -/

/-- Paragraph (b): three separate classes of inclusion are left out. -/
abbrev excludedInclusion (kind : CwbIncomeEntryKind) : Prop :=
  (kind = .inclusion56_1_q1 ∨ kind = .inclusion56_6) ∨ kind = .section79Gain ∨
    kind = .gain40_3_21

/-- Paragraph (c): three deductions are left out. -/
abbrev disallowedDeduction (kind : CwbIncomeEntryKind) : Prop :=
  kind = .deduction20_1_ww ∨ kind = .deduction60_y ∨ kind = .deduction60_z

def adjustedNetIncomeReference (income : List CwbIncomeEntry → Amount)
    (entries : List CwbIncomeEntry) : Amount :=
  income (entries.filter (fun entry =>
    decide (¬ excludedInclusion entry.kind ∧ ¬ disallowedDeduction entry.kind)))

theorem adjustedNetIncome_eq (income : List CwbIncomeEntry → Amount)
    (entries : List CwbIncomeEntry) :
    cwbAdjustedNetIncome income entries = adjustedNetIncomeReference income entries := by
  unfold cwbAdjustedNetIncome cwbAdjustedNetIncomeBasis adjustedNetIncomeReference
  congr 1
  apply List.filter_congr
  intro entry _
  cases entry.kind <;> simp [CwbIncomeEntryKind.disregarded]

/-- With no listed entry present the definition returns ordinary income. -/
theorem adjustedNetIncome_unchanged (income : List CwbIncomeEntry → Amount)
    (entries : List CwbIncomeEntry)
    (clean : ∀ entry ∈ entries, entry.kind.disregarded = false) :
    cwbAdjustedNetIncome income entries = income entries := by
  unfold cwbAdjustedNetIncome cwbAdjustedNetIncomeBasis
  congr 1
  apply List.filter_eq_self.mpr
  intro entry member
  simp [clean entry member]

/-! ## Optional amounts, subsection 122.7(1.1) -/

/-- Either every total is read without paragraph 81(1)(a) and subsection
81(4), or none is. -/
def optionalAmountsReference (elected : Bool) (individual : CwbIncomeBases)
    (spouse : Option CwbIncomeBases) : CwbIncomeTotals × Option CwbIncomeTotals :=
  match elected with
  | true => (individual.withoutExemptions, spouse.map (·.withoutExemptions))
  | false => (individual.ordinary, spouse.map (·.ordinary))

theorem optionalAmounts_eq (elected : Bool) (individual : CwbIncomeBases)
    (spouse : Option CwbIncomeBases) :
    cwbOptionalAmounts elected individual spouse =
      optionalAmountsReference elected individual spouse := by
  cases elected <;> cases spouse <;> rfl

/-! ## Provincial agreements, section 122.71 -/

/-- The first agreement with the individual's year-end province governs.
Both amounts are replaced by that agreement's amounts. -/
def agreementReference (statutory : CwbDeemedAmounts) (eligibleIndividual : Bool)
    (provinceAtYearEnd : Option Nat) : List CwbProvincialAgreement → CwbDeemedAmounts
  | [] => statutory
  | agreement :: rest =>
    if eligibleIndividual = true ∧ provinceAtYearEnd = some agreement.province then
      agreement.replacement
    else agreementReference statutory eligibleIndividual provinceAtYearEnd rest

theorem agreement_eq (statutory : CwbDeemedAmounts) (eligibleIndividual : Bool)
    (provinceAtYearEnd : Option Nat) (agreements : List CwbProvincialAgreement) :
    cwbAmountsUnderAgreements statutory eligibleIndividual provinceAtYearEnd agreements =
      agreementReference statutory eligibleIndividual provinceAtYearEnd agreements := by
  induction agreements with
  | nil =>
    cases eligibleIndividual <;> cases provinceAtYearEnd <;>
      simp [cwbAmountsUnderAgreements, cwbAgreementAmounts, agreementReference]
  | cons agreement rest ih =>
    cases eligibleIndividual with
    | false =>
      simp [cwbAmountsUnderAgreements, agreementReference] at ih ⊢
      exact ih
    | true =>
      cases provinceAtYearEnd with
      | none =>
        simp [cwbAmountsUnderAgreements, agreementReference] at ih ⊢
        exact ih
      | some province =>
        by_cases same : agreement.province = province
        · simp [cwbAmountsUnderAgreements, cwbAgreementAmounts, agreementReference, same]
        · have other : ¬ province = agreement.province := fun h => same h.symm
          simp [cwbAmountsUnderAgreements, cwbAgreementAmounts, agreementReference, same,
            other] at ih ⊢
          exact ih

private def employment (n : Int) : CwbEarning := ⟨.employment, d n⟩

example : cwbWorkingIncome [employment 20000, ⟨.scholarship56_1_n, d 500⟩,
    ⟨.businessAsSpecifiedMember, d 9000⟩, ⟨.business, d 1500⟩, ⟨.other, d 700⟩] =
    d 22000 := by decide
example : cwbWorkingIncome [⟨.wageEarnerProtection56_1_r_v, d 300⟩,
    ⟨.researchGrant56_1_o, d 200⟩] = d 500 := by decide
example : cwbAdjustedNetIncomeBasis [⟨.otherInclusion, d 30000⟩, ⟨.inclusion56_6, d 1200⟩,
    ⟨.deduction60_y, d 100⟩, ⟨.otherDeduction, d 2000⟩, ⟨.section79Gain, d 5000⟩] =
    [⟨.otherInclusion, d 30000⟩, ⟨.otherDeduction, d 2000⟩] := by decide
example : cwbOptionalAmounts true ⟨⟨d 10, d 20⟩, ⟨d 30, d 40⟩⟩ (some ⟨⟨d 1, d 2⟩, ⟨d 3, d 4⟩⟩) =
    (⟨d 30, d 40⟩, some ⟨d 3, d 4⟩) := by decide
example : cwbOptionalAmounts false ⟨⟨d 10, d 20⟩, ⟨d 30, d 40⟩⟩ none = (⟨d 10, d 20⟩, none) := by
  decide
example : cwbAmountsUnderAgreements ⟨d 1395, d 720⟩ true (some 24)
    [⟨48, ⟨d 1, d 2⟩⟩, ⟨24, ⟨d 3000, d 700⟩⟩] = ⟨d 3000, d 700⟩ := by decide
example : cwbAmountsUnderAgreements ⟨d 1395, d 720⟩ true (some 35)
    [⟨24, ⟨d 3000, d 700⟩⟩] = ⟨d 1395, d 720⟩ := by decide
example : cwbAmountsUnderAgreements ⟨d 1395, d 720⟩ false (some 24)
    [⟨24, ⟨d 3000, d 700⟩⟩] = ⟨d 1395, d 720⟩ := by decide
example : cwbAmountsUnderAgreements ⟨d 1395, d 720⟩ true none
    [⟨24, ⟨d 3000, d 700⟩⟩] = ⟨d 1395, d 720⟩ := by decide

end CaLaw.Semantics.CwbIncome

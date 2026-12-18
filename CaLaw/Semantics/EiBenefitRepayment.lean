import CaLaw.Rules.EiBenefitRepayment

/-!
# Employment Insurance Act Part VII, benefit repayment, sections 144 to 152

References written from the bilingual text of Part VII, and their
correspondence with the generated rules of the ei-benefit-repayment block.

Twelve rules carry a typed condition, and the proofs use the generated
evaluator `evalRuleEiBrCond` on the generated record. Section 145(1) also
carries a typed formula, evaluated by the generated `repayment`. Three
further records have no condition of their own. Their evaluators here read
the record's override edges and compose the generated evaluators of the
rules they refer to. The last seven records are prose only. Their readings
match the record's statement and kind and then evaluate declared findings.

Whole-dollar income and earnings, the count of weeks and every case fact
are supplied findings.
-/

set_option maxRecDepth 16384

namespace CaLaw.Semantics.EiBenefitRepayment

open CaLaw.Rules CaLaw.Rules.EiBenefitRepayment

abbrev ExactAmount := {a : Amount // 0 < a.den}

/-- The period a record states in months, when its typed condition holds. -/
def monthsWhenApplies (rule : Rule) (caseFacts : EiBrCase) : Option Amount :=
  match rule.amounts with
  | [(_, months)] => if evalRuleEiBrCond rule caseFacts then some months else none
  | _ => none

/-! ## Section 145(1): the repayment and its income threshold -/

namespace Repayment

/-- `benefits` is the total in paragraph (a). Income and the maximum yearly
    insurable earnings are whole dollars, as the generated case records them. -/
structure Input where
  benefits : ExactAmount
  income : Int
  myie : Nat

def evaluate (x : Input) : Amount × Bool :=
  (repayment x.benefits.val (Amount.ofInt x.income) (Amount.ofInt x.myie),
   evalRuleEiBrCond rule_EIA_145_1
     { income := x.income, maxYearlyInsurableEarnings := x.myie })

/-- 1.25 times the maximum yearly insurable earnings. -/
def threshold (myie : Nat) : Amount :=
  amountMul ⟨125, 100⟩ (Amount.ofInt myie)

/-- Thirty per cent of the lesser of the benefits and the amount by which
    income exceeds the threshold. -/
def amountReference (x : Input) : Amount :=
  amountMul ⟨30, 100⟩
    (amountMin x.benefits.val (amountExcess (Amount.ofInt x.income) (threshold x.myie)))

/-- Income exceeds the threshold when it is not at or below it. -/
def exceedsThreshold (x : Input) : Bool :=
  !amountLe (Amount.ofInt x.income) (threshold x.myie)

def reference (x : Input) : Amount × Bool :=
  (amountReference x, exceedsThreshold x)

theorem amount_eq (x : Input) : (evaluate x).1 = amountReference x := by
  simp [evaluate, amountReference, threshold, repayment, ev, rule_EIA_145_1, evalExpr,
    lookupAmount]

theorem gate_eq (x : Input) : (evaluate x).2 = exceedsThreshold x := by
  simp only [evaluate, exceedsThreshold, threshold, evalRuleEiBrCond, rule_EIA_145_1,
    evalEiBrCond, amountLe, amountMul, Amount.ofInt]
  rw [Bool.eq_iff_iff]
  simp only [decide_eq_true_eq, Bool.not_eq_true', decide_eq_false_iff_not]
  omega

theorem correct (x : Input) : evaluate x = reference x :=
  Prod.ext (amount_eq x) (gate_eq x)

/-- At or below the threshold, the excess of income over it is nil. -/
theorem excess_nil (x : Input) (h : exceedsThreshold x = false) :
    (amountExcess (Amount.ofInt x.income) (threshold x.myie)).num = 0 := by
  simp only [exceedsThreshold, threshold, amountLe, amountMul, Amount.ofInt,
    Bool.not_eq_false', decide_eq_true_eq] at h
  simp only [amountExcess, amountMax, threshold, amountLe, amountSub, amountMul, Amount.ofInt]
  split
  · rename_i hle
    simp only [decide_eq_true_eq] at hle
    dsimp only
    omega
  · rfl

example : amountEq (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 100000, 60000⟩).1 ⟨3000, 1⟩ = true := by decide
example : amountEq (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 80000, 60000⟩).1 ⟨1500, 1⟩ = true := by decide
example : (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 75000, 60000⟩).2 = false := by decide
example : (evaluate ⟨⟨⟨10000, 1⟩, by decide⟩, 75001, 60000⟩).2 = true := by decide

end Repayment

/-! ## Section 145(2): the exception for a claimant with under one week -/

namespace Exception

/-- Less than one whole week of regular benefits is no week. -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.prior10YrRegularBenefitWeeks = 0

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_145_2 caseFacts = true := by
  simp only [reference, evalRuleEiBrCond, rule_EIA_145_2, evalEiBrCond, decide_eq_true_eq]
  omega

example : evalRuleEiBrCond rule_EIA_145_2 { prior10YrRegularBenefitWeeks := 0 } = true := by decide
example : evalRuleEiBrCond rule_EIA_145_2 { prior10YrRegularBenefitWeeks := 1 } = false := by decide

end Exception

/-! ## Section 145(3): weeks beginning before June 30, 1996 -/

namespace ExcludedWeeks

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .regularBenefitsBeforeJune30_1996 = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_145_3 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_145_3, evalEiBrCond]

end ExcludedWeeks

/-! ## Section 145(4): time for repayment -/

namespace RepaymentAfterDeath

/-- The number of months after the day of death within which the repayment
    must be made, when paragraph (a) applies. -/
def monthsAfterDeath (caseFacts : EiBrCase) : Option Amount :=
  monthsWhenApplies rule_EIA_145_4_A caseFacts

def reference (caseFacts : EiBrCase) : Option Amount :=
  if caseFacts.facts.contains .diedAfterOctBeforeMayNextYear then some ⟨6, 1⟩ else none

theorem monthsAfterDeath_eq_reference (caseFacts : EiBrCase) :
    monthsAfterDeath caseFacts = reference caseFacts := by
  simp [monthsAfterDeath, monthsWhenApplies, reference, evalRuleEiBrCond, rule_EIA_145_4_A,
    evalEiBrCond]

def outcomeMatches (q : EiBrCase × Option Amount) : Prop :=
  monthsAfterDeath q.1 = q.2

theorem outcomeMatches_iff (q : EiBrCase × Option Amount) :
    reference q.1 = q.2 ↔ outcomeMatches q := by
  simp [outcomeMatches, monthsAfterDeath_eq_reference]

example : monthsAfterDeath { facts := [.diedAfterOctBeforeMayNextYear] } = some ⟨6, 1⟩ := by decide
example : monthsAfterDeath {} = none := by decide

end RepaymentAfterDeath

namespace RepaymentOtherCase

/-- Paragraph (b) covers every case outside paragraph (a). -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .diedAfterOctBeforeMayNextYear = false

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_145_4_B caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_145_4_B, evalEiBrCond]

end RepaymentOtherCase

/-! ## Section 145(5): repayments leave the count of weeks unchanged -/

namespace Limitation

/-- `weeksPaid` counts weeks of regular benefits paid in the ten years, after
    section 145(3). `weeksRepaid` counts those later repaid under section 145. -/
structure Input where
  weeksPaid : Nat
  weeksRepaid : Nat

/-- The weeks counted for subsection (2). Without the record's edge to that
    subsection, a repaid week would come off the count. -/
def countedWeeks (x : Input) : Nat :=
  if edgeExists rules "EIA-145-5" "145(2)" .forGreaterCertainty then x.weeksPaid
  else x.weeksPaid - x.weeksRepaid

/-- Whether the subsection (2) exception applies on the counted weeks. -/
def exceptionApplies (x : Input) : Bool :=
  evalRuleEiBrCond rule_EIA_145_2 { prior10YrRegularBenefitWeeks := countedWeeks x }

/-- The exception turns on the weeks paid alone. -/
def reference (x : Input) : Prop :=
  x.weeksPaid = 0

theorem correct (x : Input) : reference x ↔ exceptionApplies x = true := by
  simp only [reference, exceptionApplies, countedWeeks, combo_edge_2, if_true,
    evalRuleEiBrCond, rule_EIA_145_2, evalEiBrCond, decide_eq_true_eq]
  omega

/-- Repaying every week paid does not bring the exception back. -/
theorem repaid_week_still_counts (weeks : Nat) (h : 0 < weeks) :
    exceptionApplies ⟨weeks, weeks⟩ = false := by
  cases hx : exceptionApplies ⟨weeks, weeks⟩
  · rfl
  · have := (correct ⟨weeks, weeks⟩).mpr hx
    simp only [reference] at this
    omega

example : exceptionApplies ⟨0, 0⟩ = true := by decide
example : exceptionApplies ⟨3, 3⟩ = false := by decide

end Limitation

/-! ## Section 144, benefit repayment: the amount determined under section 145 -/

namespace Determination

structure Input where
  benefits : ExactAmount
  income : Int
  myie : Nat
  priorWeeks : Nat

def Input.case (x : Input) : EiBrCase :=
  { income := x.income, maxYearlyInsurableEarnings := x.myie,
    prior10YrRegularBenefitWeeks := x.priorWeeks }

def Input.amounts (x : Input) : Repayment.Input :=
  ⟨x.benefits, x.income, x.myie⟩

/-- The benefit repayment for the year, if any. Subsection 145(1) applies on
    its own condition unless the record of subsection 145(2) excepts the
    claimant. -/
def benefitRepayment (x : Input) : Option Amount :=
  match rule_EIA_144_BR.kind with
  | .definition =>
    if evalRuleEiBrCond rule_EIA_145_1 x.case &&
        !(edgeExists rules "EIA-145-2" "145(1)" .exception &&
          evalRuleEiBrCond rule_EIA_145_2 x.case) then
      some (repayment x.benefits.val (Amount.ofInt x.income) (Amount.ofInt x.myie))
    else none
  | _ => none

/-- An amount is determined when income exceeds the threshold and the claimant
    was paid at least one week of regular benefits in the ten years before. -/
def reference (x : Input) : Option Amount :=
  if Repayment.exceedsThreshold x.amounts = true ∧ 1 ≤ x.priorWeeks then
    some (Repayment.amountReference x.amounts)
  else none

theorem correct (x : Input) : benefitRepayment x = reference x := by
  have hgate : evalRuleEiBrCond rule_EIA_145_1 x.case =
      Repayment.exceedsThreshold x.amounts := by
    simpa [evalRuleEiBrCond, rule_EIA_145_1, evalEiBrCond, Input.case, Input.amounts,
      Repayment.evaluate] using Repayment.gate_eq x.amounts
  have hamount : repayment x.benefits.val (Amount.ofInt x.income) (Amount.ofInt x.myie) =
      Repayment.amountReference x.amounts := Repayment.amount_eq x.amounts
  have hexc : evalRuleEiBrCond rule_EIA_145_2 x.case = decide (x.priorWeeks < 1) := by
    simp [evalRuleEiBrCond, rule_EIA_145_2, evalEiBrCond, Input.case]
  have hkind : rule_EIA_144_BR.kind = .definition := rfl
  simp only [benefitRepayment, hkind, reference, combo_edge_1, Bool.true_and, hexc, hgate,
    hamount]
  by_cases hg : Repayment.exceedsThreshold x.amounts = true <;>
    by_cases hw : x.priorWeeks < 1 <;> simp [hg, hw] <;> omega

example : (benefitRepayment ⟨⟨⟨10000, 1⟩, by decide⟩, 100000, 60000, 4⟩).isSome = true := by decide
example : benefitRepayment ⟨⟨⟨10000, 1⟩, by decide⟩, 100000, 60000, 0⟩ = none := by decide
example : benefitRepayment ⟨⟨⟨10000, 1⟩, by decide⟩, 75000, 60000, 4⟩ = none := by decide

end Determination

/-! ## Section 146: who files the return, and when -/

namespace ReturnAfterDeath

/-- Paragraph (a): a repayment is required and the claimant died in the
    stated period. -/
def applies (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .requiredToMakeBenefitRepayment = true ∧
  caseFacts.facts.contains .diedAfterOctBeforeMayNextYear = true

theorem applies_iff (caseFacts : EiBrCase) :
    applies caseFacts ↔ evalRuleEiBrCond rule_EIA_146_A caseFacts = true := by
  simp [applies, evalRuleEiBrCond, rule_EIA_146_A, evalEiBrCond]

/-- The number of months after the day of death within which the legal
    representative must file. -/
def monthsAfterDeath (caseFacts : EiBrCase) : Option Amount :=
  monthsWhenApplies rule_EIA_146_A caseFacts

def reference (caseFacts : EiBrCase) : Option Amount :=
  if caseFacts.facts.contains .requiredToMakeBenefitRepayment &&
      caseFacts.facts.contains .diedAfterOctBeforeMayNextYear then some ⟨6, 1⟩
  else none

theorem monthsAfterDeath_eq_reference (caseFacts : EiBrCase) :
    monthsAfterDeath caseFacts = reference caseFacts := by
  simp [monthsAfterDeath, monthsWhenApplies, reference, evalRuleEiBrCond, rule_EIA_146_A,
    evalEiBrCond]

def outcomeMatches (q : EiBrCase × Option Amount) : Prop :=
  monthsAfterDeath q.1 = q.2

theorem outcomeMatches_iff (q : EiBrCase × Option Amount) :
    reference q.1 = q.2 ↔ outcomeMatches q := by
  simp [outcomeMatches, monthsAfterDeath_eq_reference]

example : monthsAfterDeath
    { facts := [.requiredToMakeBenefitRepayment, .diedAfterOctBeforeMayNextYear] } =
    some ⟨6, 1⟩ := by decide
example : monthsAfterDeath { facts := [.diedAfterOctBeforeMayNextYear] } = none := by decide

end ReturnAfterDeath

namespace ReturnOtherClaimant

/-- Paragraph (b): a repayment is required, paragraph (a) does not apply, and
    a representative files only where the claimant is unable to. -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .requiredToMakeBenefitRepayment = true ∧
  caseFacts.facts.contains .diedAfterOctBeforeMayNextYear = false ∧
  (caseFacts.facts.contains .filerIsAlternativeLegalRep = true →
    caseFacts.facts.contains .claimantUnableToFile = true)

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_146_B caseFacts = true := by
  simp only [reference, evalRuleEiBrCond, rule_EIA_146_B, evalEiBrCond]
  cases caseFacts.facts.contains .requiredToMakeBenefitRepayment <;>
    cases caseFacts.facts.contains .diedAfterOctBeforeMayNextYear <;>
    cases caseFacts.facts.contains .filerIsAlternativeLegalRep <;>
    cases caseFacts.facts.contains .claimantUnableToFile <;> simp

end ReturnOtherClaimant

namespace ReturnOnNotice

/-- Paragraph (c): a repayment is required, no return was filed by the
    claimant or their legal representative, and the Minister required the
    person by written notice to file. -/
def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .requiredToMakeBenefitRepayment = true ∧
  caseFacts.facts.contains .claimantOrRepFiledReturn = false ∧
  caseFacts.facts.contains .ministerRequiredByWrittenNotice = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_146_C caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_146_C, evalEiBrCond]

end ReturnOnNotice

/-! ## Section 147: the estimate in the return -/

namespace Estimate

/-- A person is required by section 146 to file when one of its three
    paragraphs requires it. -/
def reference (caseFacts : EiBrCase) : Prop :=
  ReturnAfterDeath.applies caseFacts ∨ ReturnOtherClaimant.reference caseFacts ∨
    ReturnOnNotice.reference caseFacts

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_147 caseFacts = true := by
  rw [s146_iff_s147]
  simp only [reference, Bool.or_eq_true, ← ReturnAfterDeath.applies_iff,
    ← ReturnOtherClaimant.correct, ← ReturnOnNotice.correct, or_assoc]

end Estimate

/-! ## Section 149: wording of the applied Income Tax Act provisions -/

namespace IncomeTaxWording

/-- Expressions in the applied Income Tax Act provisions. -/
inductive Term where
  | act
  | person
  | taxpayer
  | tax
  | taxes
  | underThisPart
  | paragraph163_2_a
  | other
  deriving DecidableEq

inductive Reading where
  | partVII
  | claimant
  | benefitRepayment
  | underPartVII
  | repaymentPayableUnder145
  | noStatedSubstitution
  deriving DecidableEq

/-- The typed substitution for one deeming edge, keyed by its quoted words. -/
def substitution (words : String) (term : Term) : Option Reading :=
  if words = "“Act” shall be read as “Part VII of the Employment Insurance Act ”" then
    if term = .act then some .partVII else none
  else if words = "“person” and “taxpayer” shall be read as “claimant”" then
    if term = .person ∨ term = .taxpayer then some .claimant else none
  else if words = "“tax” and “taxes” shall be read as “benefit repayment”" then
    if term = .tax ∨ term = .taxes then some .benefitRepayment else none
  else if words = "“under this Part” shall be read as “under Part VII of the Employment Insurance Act ”" then
    if term = .underThisPart then some .underPartVII else none
  else if words = "paragraph 163(2)(a) of the Income Tax Act shall be read as follows" then
    if term = .paragraph163_2_a then some .repaymentPayableUnder145 else none
  else none

/-- Read a term through the record's deeming edges, in order. -/
def readAs (term : Term) : Reading :=
  match rule_EIA_149.kind with
  | .definition =>
    (rule_EIA_149.overrides.findSome? fun edge =>
      if edge.kind = .deeming then substitution edge.words term else none).getD
      .noStatedSubstitution
  | _ => .noStatedSubstitution

/-- Paragraphs (a) to (e) of section 149. -/
def reference : Term → Reading
  | .act => .partVII
  | .person => .claimant
  | .taxpayer => .claimant
  | .tax => .benefitRepayment
  | .taxes => .benefitRepayment
  | .underThisPart => .underPartVII
  | .paragraph163_2_a => .repaymentPayableUnder145
  | .other => .noStatedSubstitution

theorem readAs_eq_reference (term : Term) : readAs term = reference term := by
  cases term <;> decide

/-- Every deeming edge of the record has a typed substitution. -/
theorem every_edge_read :
    (rule_EIA_149.overrides.all fun edge =>
      decide (edge.kind = .deeming) &&
        [Term.act, .person, .taxpayer, .tax, .taxes, .underThisPart, .paragraph163_2_a].any
          fun term => (substitution edge.words term).isSome) = true := by
  decide

def readingMatches (q : Term × Reading) : Prop :=
  readAs q.1 = q.2

theorem readingMatches_iff (q : Term × Reading) :
    reference q.1 = q.2 ↔ readingMatches q := by
  simp [readingMatches, readAs_eq_reference]

end IncomeTaxWording

/-! ## Section 151: communication of information -/

namespace Communication

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .obtainedUnderITA = true ∧
  caseFacts.facts.contains .necessaryForPartVIIAndS43 = true ∧
  caseFacts.facts.contains .recipientIsCommissionOrAuthorized = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_151_1 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_151_1, evalEiBrCond]

end Communication

namespace AuthorizedPerson

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .obtainedUnderS151_1 = true ∧
  caseFacts.facts.contains .personAuthorizedByCommission = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_151_2 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_151_2, evalEiBrCond]

end AuthorizedPerson

/-! ## Section 152: regulations -/

namespace Regulations

def reference (caseFacts : EiBrCase) : Prop :=
  caseFacts.facts.contains .governorInCouncilApprovesRegulations = true

theorem correct (caseFacts : EiBrCase) :
    reference caseFacts ↔ evalRuleEiBrCond rule_EIA_152 caseFacts = true := by
  simp [reference, evalRuleEiBrCond, rule_EIA_152, evalEiBrCond]

end Regulations

/-! ## Prose records: sections 144, 148 and 150

These seven records carry no condition, formula or edge. Each reading below
applies only while the record keeps the statement and kind it was written
for, and then evaluates declared findings. The reading itself needs review
against both language versions. -/

/-- Whether a prose record still has the statement and kind a reading was
    written for. -/
def reads (rule : Rule) (statement : String) (kind : RuleKind) : Bool :=
  rule.statement == statement && rule.kind == kind

/-! ### Section 144, benefits -/

namespace BenefitsDefined

/-- `benefitUnderAct` records that the amount is a benefit under the Act.
    `repaidUnderPartVII` records that it was later repaid under Part VII. -/
structure Findings where
  benefitUnderAct : Bool
  repaidUnderPartVII : Bool

def statement : String :=
  "In Part VII, benefits means benefits under the Employment Insurance Act, read without reference to Part VII (benefits are determined without regard to Part VII, so they are not reduced by any benefit repayment)."

/-- Whether the amount counts as benefits in Part VII. -/
def counts (x : Findings) : Bool :=
  reads rule_EIA_144_BENEFITS statement .definition && x.benefitUnderAct

/-- Benefits are read without reference to Part VII, so a repayment under
    that Part changes nothing. -/
def reference (x : Findings) : Prop :=
  x.benefitUnderAct = true

theorem reads_record : reads rule_EIA_144_BENEFITS statement .definition = true := by decide

theorem correct (x : Findings) : reference x ↔ counts x = true := by
  simp [reference, counts, reads_record]

example : counts ⟨true, true⟩ = true := by decide
example : counts ⟨false, false⟩ = false := by decide

end BenefitsDefined

/-! ### Section 144, income -/

namespace IncomeDefined

/-- Whole-dollar amounts for one person and period. `itaIncome` is income as
    determined under the Income Tax Act. The next four are the amounts
    deducted under paragraphs 60(v.1), (w), (y) and (z). The last three are
    the amounts included for a section 79 gain and under paragraph
    56(1)(q.1) and subsection 56(6). -/
structure Input where
  itaIncome : Int
  deducted60v1 : Int
  deducted60w : Int
  deducted60y : Int
  deducted60z : Int
  includedSection79Gain : Int
  included56_1_q1 : Int
  included56_6 : Int

def statement : String :=
  "In Part VII, a person's income for a period is the amount that would be their income for the period under the Income Tax Act if no amount were (a) deductible under ITA paragraphs 60(v.1), (w), (y) and (z), (b) included in respect of a gain from a disposition of property to which ITA s. 79 applies, or (c) included under ITA paragraph 56(1)(q.1) or subsection 56(6). These are computation assumptions (income is computed as if no such amount were deductible or included), not conditions on when the definition applies. The Income Tax Act computation is a named gap."

/-- Income for Part VII: the listed deductions are added back and the listed
    inclusions are taken out. Nothing is computed if the record has changed. -/
def income (x : Input) : Option Int :=
  if reads rule_EIA_144_INCOME statement .definition then
    some (x.itaIncome
      + [x.deducted60v1, x.deducted60w, x.deducted60y, x.deducted60z].foldl (· + ·) 0
      - [x.includedSection79Gain, x.included56_1_q1, x.included56_6].foldl (· + ·) 0)
  else none

/-- The amount that would be the income if no amount were deductible under
    the four paragraphs and none were included under the three heads. -/
def reference (x : Input) : Option Int :=
  some (x.itaIncome + x.deducted60v1 + x.deducted60w + x.deducted60y + x.deducted60z
    - x.includedSection79Gain - x.included56_1_q1 - x.included56_6)

theorem reads_record : reads rule_EIA_144_INCOME statement .definition = true := by decide

theorem income_eq_reference (x : Input) : income x = reference x := by
  simp only [income, reads_record, if_true, reference, List.foldl, Option.some.injEq]
  omega

def outcomeMatches (q : Input × Option Int) : Prop :=
  income q.1 = q.2

theorem outcomeMatches_iff (q : Input × Option Int) :
    reference q.1 = q.2 ↔ outcomeMatches q := by
  simp [outcomeMatches, income_eq_reference]

example : income ⟨50000, 1000, 0, 0, 500, 2000, 0, 300⟩ = some 49200 := by decide

end IncomeDefined

/-! ### Section 144, Minister -/

inductive Minister where
  | nationalRevenue
  | employmentAndSocialDevelopment
  | other
  deriving DecidableEq

namespace MinisterDefined

structure Findings where
  minister : Minister
  inPartVII : Bool

def statement : String :=
  "In Part VII, the Minister is the Minister of National Revenue (not the Minister of Employment and Social Development who is the Minister elsewhere in the Act)."

/-- Whether the person is the Minister that Part VII refers to. -/
def isMinister (x : Findings) : Bool :=
  reads rule_EIA_144_MINISTER statement .definition && x.inPartVII &&
    decide (x.minister = .nationalRevenue)

def reference (x : Findings) : Prop :=
  x.inPartVII = true ∧ x.minister = .nationalRevenue

theorem reads_record : reads rule_EIA_144_MINISTER statement .definition = true := by decide

theorem correct (x : Findings) : reference x ↔ isMinister x = true := by
  simp [reference, isMinister, reads_record]

example : isMinister ⟨.nationalRevenue, true⟩ = true := by decide
example : isMinister ⟨.employmentAndSocialDevelopment, true⟩ = false := by decide

end MinisterDefined

/-! ### Section 144, person -/

namespace PersonDefined

structure Findings where
  personUnderIta248_1 : Bool
  inPartVII : Bool

def statement : String :=
  "In Part VII, person has the meaning given in s. 248(1) of the Income Tax Act (a named gap)."

/-- Whether the subject is a person within the meaning Part VII adopts. -/
def isPerson (x : Findings) : Bool :=
  reads rule_EIA_144_PERSON statement .definition && x.inPartVII && x.personUnderIta248_1

def reference (x : Findings) : Prop :=
  x.inPartVII = true ∧ x.personUnderIta248_1 = true

theorem reads_record : reads rule_EIA_144_PERSON statement .definition = true := by decide

theorem correct (x : Findings) : reference x ↔ isPerson x = true := by
  simp [reference, isPerson, reads_record]

example : isPerson ⟨true, true⟩ = true := by decide
example : isPerson ⟨false, true⟩ = false := by decide

end PersonDefined

/-! ### Section 144, taxation year -/

namespace TaxationYearDefined

structure Findings where
  taxationYearUnderIta : Bool
  inPartVII : Bool

def statement : String :=
  "In Part VII, a taxation year is a taxation year within the meaning of the Income Tax Act (a named gap; for an individual, the calendar year)."

/-- Whether the period is a taxation year within the meaning Part VII adopts. -/
def isTaxationYear (x : Findings) : Bool :=
  reads rule_EIA_144_TY statement .definition && x.inPartVII && x.taxationYearUnderIta

def reference (x : Findings) : Prop :=
  x.inPartVII = true ∧ x.taxationYearUnderIta = true

theorem reads_record : reads rule_EIA_144_TY statement .definition = true := by decide

theorem correct (x : Findings) : reference x ↔ isTaxationYear x = true := by
  simp [reference, isTaxationYear, reads_record]

example : isTaxationYear ⟨true, true⟩ = true := by decide
example : isTaxationYear ⟨false, true⟩ = false := by decide

end TaxationYearDefined

/-! ### Section 148: the responsible Minister -/

namespace ResponsibleMinister

structure Findings where
  minister : Minister
  provisionOfPartVII : Bool

def statement : String :=
  "The Minister of National Revenue shall administer and enforce Part VII."

/-- Whether the duty to administer and enforce the provision falls on this
    Minister. The record links to the section 144 definition, whose reading
    identifies the Minister. -/
def mustAdminister (x : Findings) : Bool :=
  reads rule_EIA_148 statement .duty && rule_EIA_148.defLinks.contains "EIA-144-MINISTER" &&
    x.provisionOfPartVII && MinisterDefined.isMinister ⟨x.minister, true⟩

def reference (x : Findings) : Prop :=
  x.provisionOfPartVII = true ∧ x.minister = .nationalRevenue

theorem reads_record : reads rule_EIA_148 statement .duty = true := by decide

theorem links_definition : rule_EIA_148.defLinks.contains "EIA-144-MINISTER" = true := by decide

theorem correct (x : Findings) : reference x ↔ mustAdminister x = true := by
  simp only [mustAdminister, reads_record, links_definition, Bool.true_and]
  simp [reference, MinisterDefined.isMinister, MinisterDefined.reads_record]

example : mustAdminister ⟨.nationalRevenue, true⟩ = true := by decide
example : mustAdminister ⟨.employmentAndSocialDevelopment, true⟩ = false := by decide
example : mustAdminister ⟨.nationalRevenue, false⟩ = false := by decide

end ResponsibleMinister

/-! ### Section 150: debts due to Her Majesty -/

namespace CrownDebt

inductive Source where
  | partVII
  | incomeTaxActAsApplied
  | elsewhere
  deriving DecidableEq

inductive Route where
  | federalCourt
  | otherCompetentCourt
  | incomeTaxActManner
  | otherRoute
  deriving DecidableEq

/-- The amount may be a benefit repayment, interest, a penalty or any other
    amount. Its kind does not matter, so it is not an input. -/
structure Findings where
  payableByClaimant : Bool
  source : Source
  route : Route

def statement : String :=
  "All benefit repayments, interest, penalties and other amounts payable by a claimant under Part VII, and under the Income Tax Act provisions as they apply for Part VII, are debts due to Her Majesty, recoverable in the Federal Court or any other court of competent jurisdiction or in any other manner the Income Tax Act provides."

/-- Whether the amount is a debt due to Her Majesty that the proposed route
    can recover. -/
def recoverable (x : Findings) : Bool :=
  reads rule_EIA_150 statement .definition && x.payableByClaimant &&
    [Source.partVII, Source.incomeTaxActAsApplied].contains x.source &&
    [Route.federalCourt, Route.otherCompetentCourt, Route.incomeTaxActManner].contains x.route

def reference (x : Findings) : Prop :=
  x.payableByClaimant = true ∧
    (x.source = .partVII ∨ x.source = .incomeTaxActAsApplied) ∧
    (x.route = .federalCourt ∨ x.route = .otherCompetentCourt ∨
      x.route = .incomeTaxActManner)

theorem reads_record : reads rule_EIA_150 statement .definition = true := by decide

theorem correct (x : Findings) : reference x ↔ recoverable x = true := by
  rcases x with ⟨payable, source, route⟩
  cases source <;> cases route <;> simp [reference, recoverable, reads_record]

example : recoverable ⟨true, .partVII, .federalCourt⟩ = true := by decide
example : recoverable ⟨true, .incomeTaxActAsApplied, .incomeTaxActManner⟩ = true := by decide
example : recoverable ⟨true, .elsewhere, .federalCourt⟩ = false := by decide
example : recoverable ⟨false, .partVII, .federalCourt⟩ = false := by decide

end CrownDebt

end CaLaw.Semantics.EiBenefitRepayment

import CaLaw.Rules.CanadaWorkersBenefit

/-! Scoped correspondence for ita-cwb. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.CanadaWorkersBenefitGates
open CaLaw.Rules

namespace CWB_D_ANI

structure Findings where
  hypotheticalYearIncome : Bool
  listed56Inclusions : Bool
  section79Gain : Bool
  gain40_3_21 : Bool
  listed20Or60Deductions : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_ANI.statement =
      "Adjusted net income of an individual for a taxation year is the amount that would be the individual's income for the year if, in computing that income, no amount were included under paragraph 56(1)(q.1) or subsection 56(6), in respect of any gain from a disposition of property to which section 79 applies, or in respect of a gain described in subsection 40(3.21), and no amount were deductible under paragraph 20(1)(ww) or 60(y) or (z). Paragraph (a) of the definition is repealed." then
    match rule_CWB_D_ANI.kind with
    | .definition => x.hypotheticalYearIncome && !(x.listed56Inclusions || x.section79Gain || x.gain40_3_21 || x.listed20Or60Deductions)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ANI.Findings) : Prop :=
  (x.hypotheticalYearIncome = true) ∧ ¬ (x.listed56Inclusions = true) ∧ ¬ (x.section79Gain = true) ∧ ¬ (x.gain40_3_21 = true) ∧ ¬ (x.listed20Or60Deductions = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ANI.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ANI.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_ANI] <;> grind

end CWB_D_ANI

namespace CWB_D_COHAB

structure Findings where
  section122_7Inquiry : Bool
  spouseOrPartnerUnder122_6 : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_COHAB.statement =
      "Cohabiting spouse or common-law partner of an individual at any time has the meaning assigned by section 122.6." then
    match rule_CWB_D_COHAB.kind with
    | .definition => x.spouseOrPartnerUnder122_6 && x.section122_7Inquiry
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB.Findings) : Prop :=
  (x.section122_7Inquiry = true) ∧ (x.spouseOrPartnerUnder122_6 = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_COHAB] <;> grind

end CWB_D_COHAB

namespace CWB_D_DEI

structure Findings where
  section122_7Inquiry : Bool
  designatedUnder118_6_1 : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_DEI.statement =
      "Designated educational institution has the meaning assigned by subsection 118.6(1)." then
    match rule_CWB_D_DEI.kind with
    | .definition => x.designatedUnder118_6_1 && x.section122_7Inquiry
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI.Findings) : Prop :=
  (x.section122_7Inquiry = true) ∧ (x.designatedUnder118_6_1 = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_DEI] <;> grind

end CWB_D_DEI

namespace CWB_D_EDEP

structure Findings where
  child : Bool
  coresidentYearEnd : Bool
  under19YearEnd : Bool
  eligibleIndividual : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_EDEP.statement =
      "An eligible dependant of an individual for a taxation year is a child of the individual who, at the end of the year, resided with the individual, was under the age of 19 years, and was not an eligible individual." then
    match rule_CWB_D_EDEP.kind with
    | .definition => !(x.eligibleIndividual) && x.child && x.coresidentYearEnd && x.under19YearEnd
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_EDEP.Findings) : Prop :=
  (x.child = true) ∧ (x.coresidentYearEnd = true) ∧ (x.under19YearEnd = true) ∧ ¬ (x.eligibleIndividual = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_EDEP.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_EDEP.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_EDEP] <;> grind

end CWB_D_EDEP

namespace CWB_D_ESPOUSE

structure Findings where
  ineligible : Bool
  residentThroughout : Bool
  cohabitingAtYearEnd : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_ESPOUSE.statement =
      "An eligible spouse of an eligible individual for a taxation year is an individual other than an ineligible individual who was resident in Canada throughout the taxation year and who was, at the end of the taxation year, the cohabiting spouse or common-law partner of the eligible individual." then
    match rule_CWB_D_ESPOUSE.kind with
    | .definition => x.cohabitingAtYearEnd && x.residentThroughout && !x.ineligible
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ESPOUSE.Findings) : Prop :=
  ¬ (x.ineligible = true) ∧ (x.residentThroughout = true) ∧ (x.cohabitingAtYearEnd = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ESPOUSE.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ESPOUSE.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_ESPOUSE] <;> grind

end CWB_D_ESPOUSE

namespace CWB_D_IIND

structure Findings where
  listed149Status : Bool
  fullTimeOver13Weeks : Bool
  eligibleDependant : Bool
  confinedAtLeast90Days : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_IIND.statement =
      "An ineligible individual for a taxation year is an individual who is described in paragraph 149(1)(a) or (b) at any time in the year, or who — except where the individual has an eligible dependant for the year — was enrolled as a full-time student at a designated educational institution for a total of more than 13 weeks in the year, or who was confined to a prison or similar institution for a period of at least 90 days during the year. Any one branch suffices. Bilingual divergence (R. v. Daoust): English paragraph (b) counts cumulative weeks (\"for a total of more than 13 weeks in the taxation year\"), whereas French paragraph b) omits \"total\" and reads \"pendant une période de plus de treize semaines comprise dans l’année\" (contrasting with paragraph (c), which uses \"a period\"/\"une période\" in both languages); provisional encoding follows the English cumulative text pending adjudication." then
    match rule_CWB_D_IIND.kind with
    | .definition => x.confinedAtLeast90Days || x.listed149Status || (x.fullTimeOver13Weeks && !x.eligibleDependant)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_IIND.Findings) : Prop :=
  (x.listed149Status = true) ∨ ((x.fullTimeOver13Weeks = true) ∧ ¬ (x.eligibleDependant = true)) ∨ (x.confinedAtLeast90Days = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_IIND.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_IIND.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_IIND] <;> grind

end CWB_D_IIND

namespace CWB_D_WI

structure Findings where
  employmentWithoutSection8 : Bool
  listed56Amount : Bool
  businessIncome : Bool
  specifiedMember : Bool

/-- Interpret the definition in 122.7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_WI.statement =
      "Working income of an individual for a taxation year is the total of: (a) all amounts each of which would, if this Act were read without reference to section 8, be the individual's income for the year from an office or employment; (b) all amounts included because of paragraph 56(1)(n) or (o) or subparagraph 56(1)(r)(v) in computing the individual's income for a period in the year; and (c) all amounts each of which is the individual's income for the year from a business carried on by the individual otherwise than as a specified member of a partnership." then
    match rule_CWB_D_WI.kind with
    | .definition => (x.businessIncome && !x.specifiedMember) || x.listed56Amount || x.employmentWithoutSection8
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_WI.Findings) : Prop :=
  (x.employmentWithoutSection8 = true) ∨ (x.listed56Amount = true) ∨ ((x.businessIncome = true) ∧ ¬ (x.specifiedMember = true))

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_WI.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_WI.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_WI] <;> grind

end CWB_D_WI

namespace CWB_D_COHAB_1226

structure Findings where
  spouseOrPartner : Bool
  apartDueToBreakdown : Bool
  qualifying90DayInterval : Bool

/-- Interpret the definition in 122.6 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_COHAB_1226.statement =
      "A cohabiting spouse or common-law partner of an individual at any time is the person who at that time is the individual's spouse or common-law partner and is not at that time living separate and apart from the individual; a person is not considered to be living separate and apart from an individual at any time unless they were living separate and apart at that time, because of a breakdown of their marriage or common-law partnership, for a period of at least 90 days that includes that time." then
    match rule_CWB_D_COHAB_1226.kind with
    | .definition => (x.spouseOrPartner && !x.apartDueToBreakdown) || (x.spouseOrPartner && !x.qualifying90DayInterval)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB_1226.Findings) : Prop :=
  (x.spouseOrPartner = true) ∧ ¬ ((x.apartDueToBreakdown = true) ∧ (x.qualifying90DayInterval = true))

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB_1226.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB_1226.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_COHAB_1226] <;> grind

end CWB_D_COHAB_1226

namespace CWB_D_DEI_1186

structure Findings where
  canadian : Bool
  designated : Bool
  certified : Bool
  foreignUniversityDegreeCourseThreeWeeks : Bool
  qualifyingUSCommuterCollege : Bool

/-- Interpret the definition in 118.6(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_DEI_1186.statement =
      "A designated educational institution means: (a) an educational institution in Canada that is (i) a university, college or other educational institution designated by the lieutenant governor in council of a province as a specified educational institution under the Canada Student Loans Act, designated by an appropriate authority under the Canada Student Financial Assistance Act, or designated for the purposes of An Act respecting financial assistance for education expenses, R.S.Q., c. A-13.3, by the Minister of the Province of Quebec responsible for that Act, or (ii) certified by the Minister of Employment and Social Development to be an educational institution providing courses, other than courses designed for university credit, that furnish a person with skills for, or improve a person's skills in, an occupation; (b) a university outside Canada at which the individual referred to in the definition qualifying student in subsection 118.6(1) was enrolled in a course of not less than three consecutive weeks duration leading to a degree; or (c) if that individual resided throughout the year in Canada near the Canada–United States boundary, an educational institution in the United States to which the individual commuted that is a university, college or other educational institution providing courses at a post-secondary school level." then
    match rule_CWB_D_DEI_1186.kind with
    | .definition => x.qualifyingUSCommuterCollege || x.foreignUniversityDegreeCourseThreeWeeks || (x.canadian && x.designated) || (x.canadian && x.certified)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI_1186.Findings) : Prop :=
  ((x.canadian = true) ∧ ((x.designated = true) ∨ (x.certified = true))) ∨ (x.foreignUniversityDegreeCourseThreeWeeks = true) ∨ (x.qualifyingUSCommuterCollege = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI_1186.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI_1186.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_DEI_1186] <;> grind

end CWB_D_DEI_1186

namespace CWB_D_QSTUD_1186

structure Findings where
  qualifyingFullTime : Bool
  specifiedAtLeast12Hours : Bool
  certificateRequested : Bool
  certificateProvided : Bool
  occupationalConditionsMet : Bool
  borderConditionsMet : Bool

/-- Interpret the definition in 118.6(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_QSTUD_1186.statement =
      "A qualifying student for a month in a taxation year is an individual who, in the month, is enrolled in a qualifying educational program as a full-time student at a designated educational institution, or is not described in subparagraph (i) and is enrolled at a designated educational institution in a specified educational program that provides that each student in the program spend not less than 12 hours in the month on courses in the program; who, if requested by the Minister, proves the enrolment by filing with the Minister a certificate in prescribed form issued by the designated educational institution and containing prescribed information; who, in the case of enrolment in a program (other than a program at the post-secondary school level) at an institution described in subparagraph (a)(i) of the definition designated educational institution, or in a program at an institution described in subparagraph (a)(ii) of that definition, has attained the age of 16 years before the end of the year and is enrolled in the program to obtain skills for, or improve the individual's skills in, an occupation; and who, in the case of enrolment at an institution described in paragraph (c) of the definition designated educational institution, is enrolled in a program that is at the post-secondary level." then
    match rule_CWB_D_QSTUD_1186.kind with
    | .definition => x.borderConditionsMet && x.occupationalConditionsMet && !(x.certificateRequested && !x.certificateProvided) && (x.qualifyingFullTime || x.specifiedAtLeast12Hours)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_QSTUD_1186.Findings) : Prop :=
  ((x.qualifyingFullTime = true) ∨ (x.specifiedAtLeast12Hours = true)) ∧ (¬ (x.certificateRequested = true) ∨ (x.certificateProvided = true)) ∧ (x.occupationalConditionsMet = true) ∧ (x.borderConditionsMet = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_QSTUD_1186.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_QSTUD_1186.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_QSTUD_1186] <;> grind

end CWB_D_QSTUD_1186

namespace CWB_D_CHILD_252

structure Findings where
  legalChild : Bool
  whollyDependent : Bool
  custodyNowOrBefore19 : Bool
  partnersChild : Bool
  childsPartner : Bool

/-- Interpret the definition in 252(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_CHILD_252.statement =
      "In this Act, words referring to a child of a taxpayer include: (a) a person of whom the taxpayer is the legal parent; (b) a person who is wholly dependent on the taxpayer for support and of whom the taxpayer has, or immediately before the person attained the age of 19 years had, in law or in fact, the custody and control; (c) a child of the taxpayer's spouse or common-law partner; and (e) a spouse or common-law partner of a child of the taxpayer. Paragraph (d) is repealed." then
    match rule_CWB_D_CHILD_252.kind with
    | .definition => x.childsPartner || x.partnersChild || x.legalChild || (x.whollyDependent && x.custodyNowOrBefore19)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_CHILD_252.Findings) : Prop :=
  (x.legalChild = true) ∨ ((x.whollyDependent = true) ∧ (x.custodyNowOrBefore19 = true)) ∨ (x.partnersChild = true) ∨ (x.childsPartner = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_CHILD_252.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_CHILD_252.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_CHILD_252] <;> grind

end CWB_D_CHILD_252

namespace CWB_D_PARENT_252

structure Findings where
  currentParent : Bool
  formerDependencyParent : Bool
  partnersParent : Bool

/-- Interpret the definition in 252(2)(a) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_D_PARENT_252.statement =
      "In this Act, words referring to a parent of a taxpayer include a person whose child the taxpayer is, whose child the taxpayer had previously been within the meaning of paragraph 252(1)(b), or who is a parent of the taxpayer's spouse or common-law partner." then
    match rule_CWB_D_PARENT_252.kind with
    | .definition => x.partnersParent || x.formerDependencyParent || x.currentParent
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_PARENT_252.Findings) : Prop :=
  (x.currentParent = true) ∨ (x.formerDependencyParent = true) ∨ (x.partnersParent = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_PARENT_252.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_PARENT_252.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_D_PARENT_252] <;> grind

end CWB_D_PARENT_252

namespace CWB_122_7_1_1

structure Findings where
  workingIncomeElection : Bool
  individual : Bool
  applicableSpouse : Bool

/-- Interpret the permission in 122.7(1.1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_122_7_1_1.statement =
      "An individual may determine the total amount for the definition working income for both the individual and the individual's eligible spouse, if applicable, for a taxation year as if the Act were read without reference to paragraph 81(1)(a) and subsection 81(4); if the individual does so, the individual shall determine the total amount for the definition adjusted net income for both the individual and the eligible spouse, if applicable, for the year on the same basis, as if the Act were read without reference to paragraph 81(1)(a) and subsection 81(4). The election is all-or-nothing across both definitions and both spouses." then
    match rule_CWB_122_7_1_1.kind with
    | .permission => (x.workingIncomeElection && x.individual) || (x.workingIncomeElection && x.applicableSpouse)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_1.Findings) : Prop :=
  (x.workingIncomeElection = true) ∧ ((x.individual = true) ∨ (x.applicableSpouse = true))

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_1.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_122_7_1_1] <;> grind

end CWB_122_7_1_1

namespace CWB_122_7_1_2

structure Findings where
  coveredDefinition : Bool
  qualifyingGovernmentSupport : Bool
  soleGround : Bool
  specialAllowance : Bool

/-- Interpret the saving in 122.7(1.2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_122_7_1_2.statement =
      "For the purposes of applying the definitions eligible dependant and eligible individual in subsection 122.7(1) for a taxation year, an individual does not fail to qualify as a parent (within the meaning assigned by section 252) of another individual solely because of the receipt of a social assistance amount payable under a program of the Government of Canada, the government of a province or an Indigenous governing body (as defined in section 2 of the Children's Special Allowances Act) for the benefit of the other individual, unless the amount is a special allowance under the Children's Special Allowances Act in respect of the other individual in the taxation year." then
    match rule_CWB_122_7_1_2.kind with
    | .saving => !x.specialAllowance && x.soleGround && x.qualifyingGovernmentSupport && x.coveredDefinition
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_2.Findings) : Prop :=
  (x.coveredDefinition = true) ∧ (x.qualifyingGovernmentSupport = true) ∧ (x.soleGround = true) ∧ ¬ (x.specialAllowance = true)

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_2.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_122_7_1_2] <;> grind

end CWB_122_7_1_2

namespace CWB_122_71

structure Findings where
  provincialAgreement : Bool
  eligible : Bool
  residentInProvinceYearEnd : Bool
  basicCalculation : Bool
  disabilityCalculation : Bool

/-- Interpret the power in 122.71 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if rule_CWB_122_71.statement =
      "The Minister of Finance may enter into an agreement with the government of a province whereby the amounts determined under subsections 122.7(2) and (3) with respect to an eligible individual resident in the province at the end of the taxation year are, for the purpose of calculating amounts deemed to be paid on account of the tax payable of an individual under those subsections, replaced by amounts determined in accordance with the agreement." then
    match rule_CWB_122_71.kind with
    | .power => (x.basicCalculation || x.disabilityCalculation) && x.provincialAgreement && x.eligible && x.residentInProvinceYearEnd
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_71.Findings) : Prop :=
  (x.provincialAgreement = true) ∧ (x.eligible = true) ∧ (x.residentInProvinceYearEnd = true) ∧ ((x.basicCalculation = true) ∨ (x.disabilityCalculation = true))

theorem correct (x : CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_71.Findings) :
    reference x ↔ CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_71.evaluate x = true := by
  simp [reference, evaluate, rule_CWB_122_71] <;> grind

end CWB_122_71

end CaLaw.Semantics.CanadaWorkersBenefitGates

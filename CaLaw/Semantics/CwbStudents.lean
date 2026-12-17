import CaLaw.Rules.CanadaWorkersBenefitStudents

namespace CaLaw.Semantics.CwbStudents

open CaLaw.Rules CaLaw.Rules.CanadaWorkersBenefit

theorem amountLe_whole (minimum value : Nat) :
    amountLe ⟨minimum, 1⟩ (d value) = decide (minimum ≤ value) := by
  simp [amountLe, d, Amount.ofInt]

theorem amountLe_limit (value limit : Nat) :
    amountLe (d value) ⟨limit, 1⟩ = decide (value ≤ limit) := by
  simp [amountLe, d, Amount.ofInt]

/-! ## Designated educational institution, subsection 118.6(1) -/

/-- Each field restates one part of the definition over the supplied findings. -/
def institutionReference (facts : CwbInstitutionFindings) : CwbDeiParagraphs :=
  { aI := decide (facts.place = .canada ∧
      (facts.designatedCanadaStudentLoans = true ∨
        facts.designatedStudentFinancialAssistance = true ∨ facts.designatedQuebec = true)),
    aII := decide (facts.place = .canada ∧ facts.certifiedForOccupationalSkills = true),
    b := decide (facts.place ≠ .canada ∧ facts.university = true ∧ 3 ≤ facts.courseWeeks ∧
      facts.courseLeadsToDegree = true),
    c := decide (facts.place = .unitedStates ∧
      facts.residedNearBoundaryThroughoutYear = true ∧ facts.commuted = true ∧
      facts.postSecondaryCourses = true) }

theorem institution_eq (facts : CwbInstitutionFindings) :
    designatedInstitutionParagraphs facts = institutionReference facts := by
  unfold designatedInstitutionParagraphs institutionReference
  have weeks : lookupAmount rule_CWB_D_DEI_1186.amounts
      "minimum course duration in paragraph (b)" = ⟨(3 : Nat), 1⟩ := rfl
  simp only [weeks, amountLe_whole]
  cases facts.place <;> simp [Bool.and_assoc, Bool.or_assoc]

/-- An institution is designated when some part of the definition describes it. -/
def designatedReference (facts : CwbInstitutionFindings) : Bool :=
  let described := institutionReference facts
  decide (described.aI = true ∨ described.aII = true ∨ described.b = true ∨
    described.c = true)

theorem designated_eq (facts : CwbInstitutionFindings) :
    designatedInstitution1186 facts = designatedReference facts := by
  unfold designatedInstitution1186 designatedReference CwbDeiParagraphs.any
  rw [institution_eq]
  simp [Bool.or_assoc]

/-- The subsection 122.7(1) definition adopts the subsection 118.6(1) meaning. -/
theorem cwbDesignated_eq (facts : CwbInstitutionFindings) :
    cwbDesignatedInstitution facts = designatedReference facts :=
  designated_eq facts

/-! ## Qualifying student, subsection 118.6(1) -/

/-- Paragraph (b) binds only when the Minister asks for proof. Paragraph (c)
covers a program below the post-secondary level at an institution described
in subparagraph (a)(i), and any program at an institution described in
subparagraph (a)(ii). Paragraph (d) covers enrolment at an institution
described in paragraph (c) of the institution definition. -/
def studentReference (facts : CwbStudentFindings) : Option CwbStudentKind :=
  let described := institutionReference facts.institution
  let designated := designatedReference facts.institution
  if (facts.ministerRequestedProof = true → facts.certificateFiled = true) ∧
      ((described.aI = true ∧ facts.programPostSecondary = false) ∨ described.aII = true →
        16 ≤ facts.ageAttainedBeforeYearEnd ∧ facts.enrolledForOccupationalSkills = true) ∧
      (described.c = true → facts.programPostSecondary = true) then
    if designated = true ∧ facts.fullTimeInQualifyingProgram = true then some .fullTime
    else if designated = true ∧ facts.inSpecifiedProgram = true ∧
        12 ≤ facts.requiredMonthlyHours then some .specifiedProgram
    else none
  else none

theorem student_eq (facts : CwbStudentFindings) :
    qualifyingStudentKind facts = studentReference facts := by
  unfold qualifyingStudentKind studentReference
  have hours : lookupAmount rule_CWB_D_QSTUD_1186.amounts
      "specified educational program monthly hours threshold" = ⟨(12 : Nat), 1⟩ := rfl
  have age : lookupAmount rule_CWB_D_QSTUD_1186.amounts "age threshold in paragraph (c)" =
      ⟨(16 : Nat), 1⟩ := rfl
  have designated : (institutionReference facts.institution).any =
      designatedReference facts.institution := by
    rw [← institution_eq]
    exact designated_eq facts.institution
  simp only [hours, age, amountLe_whole, institution_eq, designated]
  generalize institutionReference facts.institution = described
  generalize designatedReference facts.institution = isDesignated
  rcases described with ⟨aI, aII, b, c⟩
  cases facts.ministerRequestedProof <;> cases facts.certificateFiled <;>
    cases facts.programPostSecondary <;> cases facts.enrolledForOccupationalSkills <;>
    cases aI <;> cases aII <;> cases c <;> simp [and_assoc]

/-! ## Ineligible individual, subsection 122.7(1) -/

/-- Paragraph (b) in each language version, with thirteen weeks as 91 days. -/
def enrolmentReference : CwbEnrolmentReading → List Nat → Prop
  | .totalOfWeeks, periods => 13 * 7 < periods.sum
  | .singlePeriod, periods => ∃ days ∈ periods, 13 * 7 < days

instance (reading : CwbEnrolmentReading) (periods : List Nat) :
    Decidable (enrolmentReference reading periods) := by
  cases reading <;> unfold enrolmentReference <;> infer_instance

def ineligibleReference (reading : CwbEnrolmentReading)
    (facts : CwbIneligibilityFindings) : Bool :=
  decide (facts.describedIn149_1_a_or_b = true ∨
    (facts.hasEligibleDependant = false ∧
      enrolmentReference reading facts.enrolmentPeriodDays) ∨
    ∃ days ∈ facts.confinementPeriodDays, 90 ≤ days)

theorem enrolment_eq (reading : CwbEnrolmentReading) (periods : List Nat) :
    enrolmentExceedsThreshold reading periods = decide (enrolmentReference reading periods) := by
  have limit : amountMul
      (lookupAmount rule_CWB_D_IIND.amounts "full-time student period threshold") (d 7) =
      ⟨(91 : Nat), 1⟩ := rfl
  cases reading
  · have total : periods.foldr (· + ·) 0 = periods.sum := rfl
    simp only [enrolmentExceedsThreshold, enrolmentReference, limit, amountLe_limit, total]
    by_cases over : 13 * 7 < periods.sum <;> simp [over] <;> omega
  · simp only [enrolmentExceedsThreshold, enrolmentReference, limit, amountLe_limit]
    rw [Bool.eq_iff_iff]
    simp [List.any_eq_true, Nat.not_le]

theorem confinement_eq (periods : List Nat) :
    confinedForThreshold periods = decide (∃ days ∈ periods, 90 ≤ days) := by
  have minimum : lookupAmount rule_CWB_D_IIND.amounts "prison confinement threshold" =
      ⟨(90 : Nat), 1⟩ := rfl
  simp only [confinedForThreshold, minimum, amountLe_whole]
  rw [Bool.eq_iff_iff]
  simp [List.any_eq_true]

theorem ineligible_eq (reading : CwbEnrolmentReading) (facts : CwbIneligibilityFindings) :
    cwbIneligibleIndividual reading facts = ineligibleReference reading facts := by
  unfold cwbIneligibleIndividual ineligibleReference
  rw [enrolment_eq, confinement_eq]
  cases facts.describedIn149_1_a_or_b <;> cases facts.hasEligibleDependant <;> simp

private theorem le_sum_of_mem : ∀ (periods : List Nat) (days : Nat),
    days ∈ periods → days ≤ periods.sum
  | [], _, member => by cases member
  | first :: rest, days, member => by
    simp only [List.sum_cons]
    rcases List.mem_cons.mp member with rfl | tail
    · omega
    · have := le_sum_of_mem rest days tail
      omega

/-- A single period over the threshold also puts the total over it. -/
theorem singlePeriod_implies_total (periods : List Nat)
    (single : enrolmentReference .singlePeriod periods) :
    enrolmentReference .totalOfWeeks periods := by
  obtain ⟨days, member, long⟩ := single
  have bound : days ≤ periods.sum := le_sum_of_mem periods days member
  exact Nat.lt_of_lt_of_le long bound

/-- Anyone ineligible on the French reading is ineligible on the English one. -/
theorem singlePeriod_ineligible_implies_total (facts : CwbIneligibilityFindings)
    (ineligible : cwbIneligibleIndividual .singlePeriod facts = true) :
    cwbIneligibleIndividual .totalOfWeeks facts = true := by
  rw [ineligible_eq] at ineligible ⊢
  simp only [ineligibleReference, decide_eq_true_eq] at ineligible ⊢
  rcases ineligible with described | ⟨noDependant, enrolled⟩ | confined
  · exact .inl described
  · exact .inr (.inl ⟨noDependant, singlePeriod_implies_total _ enrolled⟩)
  · exact .inr (.inr confined)

/-- The two readings give the same answer when enrolment is one period. -/
theorem readings_agree_one_period (facts : CwbIneligibilityFindings) (days : Nat)
    (one : facts.enrolmentPeriodDays = [days]) :
    cwbIneligibleIndividual .singlePeriod facts =
      cwbIneligibleIndividual .totalOfWeeks facts := by
  simp [ineligible_eq, ineligibleReference, enrolmentReference, one]

private def college : CwbInstitutionFindings :=
  ⟨.canada, false, true, false, false, false, 0, false, false, false, true⟩
private def tradeSchool : CwbInstitutionFindings :=
  ⟨.canada, false, false, false, true, false, 0, false, false, false, false⟩
private def foreignUniversity (weeks : Nat) : CwbInstitutionFindings :=
  ⟨.elsewhere, false, false, false, false, true, weeks, true, false, false, true⟩
private def borderCollege (commuted : Bool) : CwbInstitutionFindings :=
  ⟨.unitedStates, false, false, false, false, false, 0, false, true, commuted, true⟩

example : designatedInstitutionParagraphs college = ⟨true, false, false, false⟩ := by decide
example : cwbDesignatedInstitution (foreignUniversity 3) = true := by decide
example : cwbDesignatedInstitution (foreignUniversity 2) = false := by decide
example : cwbDesignatedInstitution (borderCollege true) = true := by decide
example : cwbDesignatedInstitution (borderCollege false) = false := by decide
example : qualifyingStudentKind ⟨college, true, false, 0, false, false, true, 15, false⟩ =
    some .fullTime := by decide
example : qualifyingStudentKind ⟨college, false, true, 12, false, false, true, 30, false⟩ =
    some .specifiedProgram := by decide
example : qualifyingStudentKind ⟨college, false, true, 11, false, false, true, 30, false⟩ =
    none := by decide
example : qualifyingStudentKind ⟨college, true, false, 0, true, false, true, 30, false⟩ =
    none := by decide
example : qualifyingStudentKind ⟨college, true, false, 0, false, false, false, 15, true⟩ =
    none := by decide
example : qualifyingStudentKind ⟨tradeSchool, true, false, 0, false, false, true, 16, true⟩ =
    some .fullTime := by decide
example : qualifyingStudentKind ⟨tradeSchool, true, false, 0, false, false, true, 16, false⟩ =
    none := by decide
example : qualifyingStudentKind
    ⟨borderCollege true, true, false, 0, false, false, false, 30, false⟩ = none := by decide

example : cwbIneligibleIndividual .totalOfWeeks ⟨false, false, [50, 42], []⟩ = true := by decide
example : cwbIneligibleIndividual .singlePeriod ⟨false, false, [50, 42], []⟩ = false := by
  decide
example : cwbIneligibleIndividual .totalOfWeeks ⟨false, false, [91], []⟩ = false := by decide
example : cwbIneligibleIndividual .singlePeriod ⟨false, false, [92], []⟩ = true := by decide
example : cwbIneligibleIndividual .totalOfWeeks ⟨false, true, [200], []⟩ = false := by decide
example : cwbIneligibleIndividual .totalOfWeeks ⟨false, true, [], [45, 89]⟩ = false := by
  decide
example : cwbIneligibleIndividual .singlePeriod ⟨false, true, [], [90]⟩ = true := by decide
example : cwbIneligibleIndividual .singlePeriod ⟨true, true, [], []⟩ = true := by decide

end CaLaw.Semantics.CwbStudents

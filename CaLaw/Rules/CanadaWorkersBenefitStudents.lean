import CaLaw.Rules.CanadaWorkersBenefit

namespace CaLaw.Rules.CanadaWorkersBenefit

inductive CwbInstitutionPlace where
  | canada
  | unitedStates
  | elsewhere
  deriving DecidableEq, Repr

/-- Findings about one educational institution and the individual referred
to in the qualifying student definition. The course length is the number of
consecutive weeks of the course in which that individual was enrolled. -/
structure CwbInstitutionFindings where
  place : CwbInstitutionPlace
  designatedCanadaStudentLoans : Bool
  designatedStudentFinancialAssistance : Bool
  designatedQuebec : Bool
  certifiedForOccupationalSkills : Bool
  university : Bool
  courseWeeks : Nat
  courseLeadsToDegree : Bool
  residedNearBoundaryThroughoutYear : Bool
  commuted : Bool
  postSecondaryCourses : Bool
  deriving DecidableEq, Repr

/-- Which parts of the subsection 118.6(1) definition describe the
institution. Later provisions depend on the particular part. -/
structure CwbDeiParagraphs where
  aI : Bool
  aII : Bool
  b : Bool
  c : Bool
  deriving DecidableEq, Repr

def CwbDeiParagraphs.any (paragraphs : CwbDeiParagraphs) : Bool :=
  paragraphs.aI || paragraphs.aII || paragraphs.b || paragraphs.c

def designatedInstitutionParagraphs (facts : CwbInstitutionFindings) : CwbDeiParagraphs :=
  let minimumWeeks :=
    lookupAmount rule_CWB_D_DEI_1186.amounts "minimum course duration in paragraph (b)"
  { aI := facts.place == .canada &&
      (facts.designatedCanadaStudentLoans || facts.designatedStudentFinancialAssistance ||
        facts.designatedQuebec),
    aII := facts.place == .canada && facts.certifiedForOccupationalSkills,
    b := facts.place != .canada && facts.university &&
      amountLe minimumWeeks (d facts.courseWeeks) && facts.courseLeadsToDegree,
    c := facts.place == .unitedStates && facts.residedNearBoundaryThroughoutYear &&
      facts.commuted && facts.postSecondaryCourses }

def designatedInstitution1186 (facts : CwbInstitutionFindings) : Bool :=
  (designatedInstitutionParagraphs facts).any

/-- The CWB definition imports the subsection 118.6(1) meaning unchanged. -/
def cwbDesignatedInstitution (facts : CwbInstitutionFindings) : Bool :=
  designatedInstitution1186 facts

/-- Subparagraph (a)(i) or (a)(ii) of the qualifying student definition. -/
inductive CwbStudentKind where
  | fullTime
  | specifiedProgram
  deriving DecidableEq, Repr

/-- Findings for one individual, one month and one institution. The hours
are those the specified educational program provides that each student spend
on courses in the month. The age is the age attained before the end of the year. -/
structure CwbStudentFindings where
  institution : CwbInstitutionFindings
  fullTimeInQualifyingProgram : Bool
  inSpecifiedProgram : Bool
  requiredMonthlyHours : Nat
  ministerRequestedProof : Bool
  certificateFiled : Bool
  programPostSecondary : Bool
  ageAttainedBeforeYearEnd : Nat
  enrolledForOccupationalSkills : Bool
  deriving DecidableEq, Repr

/-- All four paragraphs must hold. The result records which subparagraph of
paragraph (a) is met. Subparagraph (ii) is reached only outside (i). -/
def qualifyingStudentKind (facts : CwbStudentFindings) : Option CwbStudentKind :=
  let hours := lookupAmount rule_CWB_D_QSTUD_1186.amounts
    "specified educational program monthly hours threshold"
  let age := lookupAmount rule_CWB_D_QSTUD_1186.amounts "age threshold in paragraph (c)"
  let institution := designatedInstitutionParagraphs facts.institution
  let proofOfEnrolment := !facts.ministerRequestedProof || facts.certificateFiled
  let occupationalCase :=
    (institution.aI && !facts.programPostSecondary) || institution.aII
  let occupationalTest := !occupationalCase ||
    (amountLe age (d facts.ageAttainedBeforeYearEnd) && facts.enrolledForOccupationalSkills)
  let commuterTest := !institution.c || facts.programPostSecondary
  if proofOfEnrolment && occupationalTest && commuterTest then
    if institution.any && facts.fullTimeInQualifyingProgram then some .fullTime
    else if institution.any && facts.inSpecifiedProgram &&
        amountLe hours (d facts.requiredMonthlyHours) then some .specifiedProgram
    else none
  else none

/-- Paragraph (b) of the ineligible individual definition differs between
the language versions. English totals the weeks of enrolment in the year.
French requires one period of more than thirteen weeks. -/
inductive CwbEnrolmentReading where
  | totalOfWeeks
  | singlePeriod
  deriving DecidableEq, Repr

/-- Period lengths are whole days within the taxation year, one entry for
each separate period. Enrolment means enrolment as a full-time student at a
designated educational institution. -/
structure CwbIneligibilityFindings where
  describedIn149_1_a_or_b : Bool
  hasEligibleDependant : Bool
  enrolmentPeriodDays : List Nat
  confinementPeriodDays : List Nat
  deriving DecidableEq, Repr

/-- The threshold in weeks comes from the rule record. A week is seven days. -/
def enrolmentExceedsThreshold (reading : CwbEnrolmentReading) (periods : List Nat) : Bool :=
  let weeks := lookupAmount rule_CWB_D_IIND.amounts "full-time student period threshold"
  let limit := amountMul weeks (d 7)
  match reading with
  | .totalOfWeeks => !amountLe (d (periods.foldr (· + ·) 0 : Nat)) limit
  | .singlePeriod => periods.any (fun days => !amountLe (d days) limit)

/-- Paragraph (c) uses one period in both language versions. -/
def confinedForThreshold (periods : List Nat) : Bool :=
  let minimum := lookupAmount rule_CWB_D_IIND.amounts "prison confinement threshold"
  periods.any (fun days => amountLe minimum (d days))

def cwbIneligibleIndividual (reading : CwbEnrolmentReading)
    (facts : CwbIneligibilityFindings) : Bool :=
  facts.describedIn149_1_a_or_b ||
    (!facts.hasEligibleDependant &&
      enrolmentExceedsThreshold reading facts.enrolmentPeriodDays) ||
    confinedForThreshold facts.confinementPeriodDays

end CaLaw.Rules.CanadaWorkersBenefit

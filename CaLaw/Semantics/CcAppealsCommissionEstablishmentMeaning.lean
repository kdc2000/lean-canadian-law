import CaLaw.Rules.CcAppealsCommissionEstablishment

/-! cc-appeals-commission-establishment. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning
open CaLaw.Rules

namespace CC_696_7_APPLICANT

structure Findings where
  p1 : Bool -- There is a miscarriage-of-justice review application made to the Commission.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a miscarriage-of-justice review application made to the Commission." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_APPLICANT.statement =
      "In Part XXI.2, for a miscarriage-of-justice review application made to the Commission, the applicant is the person who is the subject of the finding or verdict in question." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_APPLICANT.kind with
    | .definition => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_APPLICANT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_APPLICANT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_APPLICANT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_APPLICANT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_APPLICANT, lookup] <;> grind

end CC_696_7_APPLICANT

namespace CC_696_7_COMMISSION

structure Findings where
  hasPartXXI_2 : Bool
  hasEstablishedUnder696_71 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_COMMISSION.statement =
      "In Part XXI.2, the Commission is the Miscarriage of Justice Review Commission established under subsection 696.71(1)." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_COMMISSION.kind with
    | .definition => (if x.hasPartXXI_2 then x.hasEstablishedUnder696_71 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_COMMISSION.Findings) : Prop :=
  (x.hasPartXXI_2 = true) ∧ (x.hasEstablishedUnder696_71 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_COMMISSION.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_COMMISSION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_COMMISSION] <;> grind

end CC_696_7_COMMISSION

namespace CC_696_7_MINISTER

structure Findings where
  hasPartXXI_2 : Bool
  hasJusticeMinister : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_MINISTER.statement =
      "In Part XXI.2, Minister means the Minister of Justice." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_MINISTER.kind with
    | .definition => (if x.hasPartXXI_2 then x.hasJusticeMinister else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_MINISTER.Findings) : Prop :=
  (x.hasPartXXI_2 = true) ∧ (x.hasJusticeMinister = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_MINISTER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_MINISTER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_7_MINISTER] <;> grind

end CC_696_7_MINISTER

namespace CC_696_71_1

structure Findings where
  hasStatutoryCommission : Bool
  hasReviewOfMiscarriages : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_1.statement =
      "This subsection establishes the Miscarriage of Justice Review Commission." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_1.kind with
    | .definition => (if x.hasStatutoryCommission then x.hasReviewOfMiscarriages else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_1.Findings) : Prop :=
  (x.hasStatutoryCommission = true) ∧ (x.hasReviewOfMiscarriages = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_1] <;> grind

end CC_696_71_1

namespace CC_696_71_2_COMPOSITION

structure Findings where
  hasChiefPresent : Bool
  hasAtLeastFourOthers : Bool
  hasAtMostEightOthers : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_COMPOSITION.statement =
      "The Commission consists of the Chief Commissioner and four to eight other commissioners." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_COMPOSITION.kind with
    | .definition => (if (if x.hasChiefPresent then x.hasAtLeastFourOthers else false) then x.hasAtMostEightOthers else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_COMPOSITION.Findings) : Prop :=
  (x.hasChiefPresent = true) ∧ (x.hasAtLeastFourOthers = true) ∧ (x.hasAtMostEightOthers = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_COMPOSITION.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_COMPOSITION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_COMPOSITION] <;> grind

end CC_696_71_2_COMPOSITION

namespace CC_696_71_2_APPOINTMENT

structure Findings where
  p1 : Bool -- The Minister recommends the appointment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister recommends the appointment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_APPOINTMENT.statement =
      "The Governor in Council appoints the Chief Commissioner and the other commissioners on the Minister's recommendation, to hold office during good behaviour." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_APPOINTMENT.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_APPOINTMENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_APPOINTMENT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_APPOINTMENT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_APPOINTMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_2_APPOINTMENT, lookup] <;> grind

end CC_696_71_2_APPOINTMENT

namespace CC_696_71_3

structure Findings where
  hasCanadianLocation : Bool
  hasDesignatedByCabinet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_3.statement =
      "The Commission must have its head office in the place in Canada designated by the Governor in Council." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_3.kind with
    | .duty => (if x.hasCanadianLocation then x.hasDesignatedByCabinet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_3.Findings) : Prop :=
  (x.hasCanadianLocation = true) ∧ (x.hasDesignatedByCabinet = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_71_3] <;> grind

end CC_696_71_3

namespace CC_696_72_a

structure Findings where
  p1 : Bool -- Section 3 of S.C. 2024, c. 33 has come into force.
  p2 : Bool -- The application is made under Part XXI.1 on miscarriage-of-justice grounds.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Section 3 of S.C. 2024, c. 33 has come into force." then x.p1 else
  if label = "The application is made under Part XXI.1 on miscarriage-of-justice grounds." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_a.statement =
      "The active Body text gives the Commission a mandate to review applications for miscarriage of justice made under Part XXI.1 after section 3 of S.C. 2024, c. 33 comes into force. That commencement has not occurred at the source pin, so the clause supplies no operative review authority for an application under the old scheme. The separately enacted future replacement of section 696.72 is outside this encoding." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_a.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_a, lookup] <;> grind

end CC_696_72_a

namespace CC_696_72_b

structure Findings where
  hasRecommendation : Bool
  hasSystemicIssue : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_b.statement =
      "The Commission's mandate includes making recommendations to address systemic issues that may lead to miscarriages of justice, to relevant public authorities and bodies. Examples include the Law Commission of Canada, federal-provincial-territorial committees and working groups, federal departments and agencies, and parliamentary committees." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_b.kind with
    | .definition => (if x.hasRecommendation then x.hasSystemicIssue else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_b.Findings) : Prop :=
  (x.hasRecommendation = true) ∧ (x.hasSystemicIssue = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_72_b] <;> grind

end CC_696_72_b

namespace CC_696_73

structure Findings where
  p1 : Bool -- The Minister is making recommendations for commissioner appointments.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister is making recommendations for commissioner appointments." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_73.statement =
      "When recommending commissioner appointments, the Minister must seek to reflect Canadian society's diversity and consider factors such as gender equality and overrepresentation of groups in the criminal justice system, including Indigenous peoples and Black persons." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_73.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_73.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_73.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_73.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_73.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_73, lookup] <;> grind

end CC_696_73

namespace CC_696_74_CHIEF

structure Findings where
  hasChiefCommissioner : Bool
  hasFullTime : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_CHIEF.statement =
      "The Chief Commissioner serves full-time." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_CHIEF.kind with
    | .definition => (if x.hasChiefCommissioner then x.hasFullTime else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_CHIEF.Findings) : Prop :=
  (x.hasChiefCommissioner = true) ∧ (x.hasFullTime = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_CHIEF.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_CHIEF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_CHIEF] <;> grind

end CC_696_74_CHIEF

namespace CC_696_74_OTHER

structure Findings where
  p1 : Bool -- The appointment concerns a commissioner other than the Chief Commissioner.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appointment concerns a commissioner other than the Chief Commissioner." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_OTHER.statement =
      "Commissioners other than the Chief Commissioner may be appointed full-time or part-time." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_OTHER.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_OTHER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_OTHER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_OTHER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_OTHER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_74_OTHER, lookup] <;> grind

end CC_696_74_OTHER

namespace CC_696_75_1

structure Findings where
  p1 : Bool -- The Governor in Council considers the knowledge and experience related to the mandate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Governor in Council considers the knowledge and experience related to the mandate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_1.statement =
      "Commissioners must have knowledge and experience related to the Commission's mandate in the Governor in Council's opinion." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_1.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_1, lookup] <;> grind

end CC_696_75_1

namespace CC_696_75_2

structure Findings where
  p1 : Bool -- Count commissioners who satisfy both the bar-standing and ten-year experience tests at the time of appointment. The Chief Commissioner must be one of them.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Count commissioners who satisfy both the bar-standing and ten-year experience tests at the time of appointment. The Chief Commissioner must be one of them." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_2.statement =
      "At least one third of the commissioners, including the Chief Commissioner, must be members in good standing of a provincial bar and have at least ten years' criminal-law practice experience at appointment." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_2.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_2, lookup] <;> grind

end CC_696_75_2

namespace CC_696_75_3

structure Findings where
  p1 : Bool -- Meeting the minimum share outside the subsection (2) qualified class is possible.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Meeting the minimum share outside the subsection (2) qualified class is possible." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_3.statement =
      "If possible, at least one half of the commissioners must be outside the class of commissioners described in subsection (2)." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_3.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_75_3, lookup] <;> grind

end CC_696_75_3

namespace CC_696_76_1

structure Findings where
  hasChiefCommissioner : Bool
  hasExecutiveManagement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_1.statement =
      "The Chief Commissioner is the Commission's chief executive officer and supervises and directs its work and employees." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_1.kind with
    | .definition => (if x.hasChiefCommissioner then x.hasExecutiveManagement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_1.Findings) : Prop :=
  (x.hasChiefCommissioner = true) ∧ (x.hasExecutiveManagement = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_1] <;> grind

end CC_696_76_1

namespace CC_696_76_2_ACTING

structure Findings where
  p1 : Bool -- The Chief Commissioner is absent or incapacitated, or that office is vacant.
  p2 : Bool -- The other commissioner is a person described in subsection 696.75(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Chief Commissioner is absent or incapacitated, or that office is vacant." then x.p1 else
  if label = "The other commissioner is a person described in subsection 696.75(2)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_ACTING.statement =
      "The Commission may authorize another commissioner described in subsection 696.75(2) to act as Chief Commissioner during the Chief's absence or incapacity or a vacancy in the office. The approval limit in the same subsection applies." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_ACTING.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_ACTING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_ACTING.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_ACTING.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_ACTING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_ACTING, lookup] <;> grind

end CC_696_76_2_ACTING

namespace CC_696_76_2_LIMIT

structure Findings where
  p1 : Bool -- The commissioner was authorized to act as Chief Commissioner under this subsection.
  p2 : Bool -- The acting period would exceed 90 days and the Governor in Council has not approved it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The commissioner was authorized to act as Chief Commissioner under this subsection." then x.p1 else
  if label = "The acting period would exceed 90 days and the Governor in Council has not approved it." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_LIMIT.statement =
      "A commissioner authorized under this subsection may act as Chief Commissioner for more than 90 days only with the Governor in Council's approval." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_LIMIT.kind with
    | .prohibition => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_LIMIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_LIMIT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_LIMIT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_LIMIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_76_2_LIMIT, lookup] <;> grind

end CC_696_76_2_LIMIT

namespace CC_696_77_1

structure Findings where
  p1 : Bool -- A commissioner is appointed and a term of office is fixed.
  p2 : Bool -- The staggering requirement applies to the extent possible and uses calendar years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A commissioner is appointed and a term of office is fixed." then x.p1 else
  if label = "The staggering requirement applies to the extent possible and uses calendar years." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_1.statement =
      "A commissioner is appointed for at most seven years. To the extent possible, terms must be staggered so that at most half of the commissioners' terms end in any calendar year." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_1.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_1, lookup] <;> grind

end CC_696_77_1

namespace CC_696_77_2

structure Findings where
  hasCommissioner : Bool
  hasRepeatAppointment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_2.statement =
      "A commissioner may be reappointed." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_2.kind with
    | .power => (if x.hasCommissioner then x.hasRepeatAppointment else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_2.Findings) : Prop :=
  (x.hasCommissioner = true) ∧ (x.hasRepeatAppointment = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_2] <;> grind

end CC_696_77_2

namespace CC_696_77_3

structure Findings where
  p1 : Bool -- There is cause for removal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is cause for removal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_3.statement =
      "The Governor in Council may remove a commissioner for cause." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_3.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_77_3, lookup] <;> grind

end CC_696_77_3

namespace CC_696_78_1

structure Findings where
  hasCommissioner : Bool
  hasCompensationFixedByCabinet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_1.statement =
      "A commissioner is entitled to receive the remuneration fixed by the Governor in Council. This provision gives no numerical rate." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_1.kind with
    | .permission => (if x.hasCommissioner then x.hasCompensationFixedByCabinet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_1.Findings) : Prop :=
  (x.hasCommissioner = true) ∧ (x.hasCompensationFixedByCabinet = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_1] <;> grind

end CC_696_78_1

namespace CC_696_78_2

structure Findings where
  p1 : Bool -- The commissioner incurred travel or living expenses in the course of their duties and functions.
  p2 : Bool -- The commissioner was absent from their ordinary workplace if full-time, or ordinary residence if part-time.
  p3 : Bool -- Payment is in accordance with Treasury Board directives.
  p4 : Bool -- The English text limits payment to reasonable expenses. The treatment of an expense disputed as unreasonable under the French wording is reserved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The commissioner incurred travel or living expenses in the course of their duties and functions." then x.p1 else
  if label = "The commissioner was absent from their ordinary workplace if full-time, or ordinary residence if part-time." then x.p2 else
  if label = "Payment is in accordance with Treasury Board directives." then x.p3 else
  if label = "The English text limits payment to reasonable expenses. The treatment of an expense disputed as unreasonable under the French wording is reserved." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_2.statement =
      "A commissioner is entitled under Treasury Board directives to payment for travel and living expenses incurred while absent in the course of their duties and functions from their ordinary place of work if full-time, or ordinary residence if part-time. English expressly qualifies the expenses as reasonable. The French expense description lacks that express modifier, and the treatment of an expense disputed as unreasonable remains outside the encoding." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_2.kind with
    | .permission => CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_2, lookup] <;> grind

end CC_696_78_2

namespace CC_696_78_3_COMPENSATION

structure Findings where
  hasCommissioner : Bool
  hasGovernmentEmployeeCompensation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_3_COMPENSATION.statement =
      "A commissioner is deemed an employee for purposes of the Government Employees Compensation Act." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_3_COMPENSATION.kind with
    | .definition => (if x.hasCommissioner then x.hasGovernmentEmployeeCompensation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_COMPENSATION.Findings) : Prop :=
  (x.hasCommissioner = true) ∧ (x.hasGovernmentEmployeeCompensation = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_COMPENSATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_COMPENSATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_3_COMPENSATION] <;> grind

end CC_696_78_3_COMPENSATION

namespace CC_696_78_3_AERONAUTICS

structure Findings where
  hasCommissioner : Bool
  hasAeronauticsPurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_3_AERONAUTICS.statement =
      "A commissioner is deemed employed in the federal public administration for purposes of any regulations made under section 9 of the Aeronautics Act." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_3_AERONAUTICS.kind with
    | .definition => (if x.hasCommissioner then x.hasAeronauticsPurpose else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_AERONAUTICS.Findings) : Prop :=
  (x.hasCommissioner = true) ∧ (x.hasAeronauticsPurpose = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_AERONAUTICS.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_AERONAUTICS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_78_3_AERONAUTICS] <;> grind

end CC_696_78_3_AERONAUTICS

namespace CC_696_79_1

structure Findings where
  hasChiefCommissioner : Bool
  hasCommissionMeeting : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_1.statement =
      "The Chief Commissioner convenes and presides at Commission meetings." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_1.kind with
    | .duty => (if x.hasChiefCommissioner then x.hasCommissionMeeting else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_1.Findings) : Prop :=
  (x.hasChiefCommissioner = true) ∧ (x.hasCommissionMeeting = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_1] <;> grind

end CC_696_79_1

namespace CC_696_79_2

structure Findings where
  hasPresentAtLeastHalf : Bool
  hasHoldingOffice : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_2.statement =
      "One half of the commissioners holding office constitutes a quorum." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_2.kind with
    | .definition => (if x.hasPresentAtLeastHalf then x.hasHoldingOffice else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_2.Findings) : Prop :=
  (x.hasPresentAtLeastHalf = true) ∧ (x.hasHoldingOffice = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_2] <;> grind

end CC_696_79_2

namespace CC_696_79_3

structure Findings where
  hasMeeting : Bool
  hasMajorityOfPresent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_3.statement =
      "A decision of a majority of the commissioners present at the meeting constitutes a Commission decision." then
    match CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_3.kind with
    | .definition => (if x.hasMeeting then x.hasMajorityOfPresent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_3.Findings) : Prop :=
  (x.hasMeeting = true) ∧ (x.hasMajorityOfPresent = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionEstablishment.rule_CC_696_79_3] <;> grind

end CC_696_79_3

end CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning

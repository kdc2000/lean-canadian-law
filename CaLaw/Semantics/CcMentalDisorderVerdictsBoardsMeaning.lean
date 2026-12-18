import CaLaw.Rules.CcMentalDisorderVerdictsBoards

/-! cc-mental-disorder-verdicts-boards. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning
open CaLaw.Rules

namespace CC_672_dot_34

structure Findings where
  p1 : Bool -- The trier of fact finds that the accused committed the act or made the omission forming the basis of the charged offence.
  p2 : Bool -- The trier of fact finds that, at the time of the act or omission, the accused suffered from a mental disorder making them exempt from criminal responsibility by virtue of subsection 16(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The trier of fact finds that the accused committed the act or made the omission forming the basis of the charged offence." then x.p1 else
  if label = "The trier of fact finds that, at the time of the act or omission, the accused suffered from a mental disorder making them exempt from criminal responsibility by virtue of subsection 16(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_34.statement =
      "Render a verdict that the accused committed the act or made the omission forming the basis of the charge but is not criminally responsible on account of mental disorder." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_34.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_34.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_34.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_34.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_34.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_34, lookup] <;> grind

end CC_672_dot_34

namespace CC_672_dot_35

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35.statement =
      "Do not find the accused guilty or convict them of the offence for which the NCR verdict was rendered." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35, lookup] <;> grind

end CC_672_dot_35

namespace CC_672_dot_35_a

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence.
  p2 : Bool -- The subsequent charge relates to the offence for which the verdict was rendered.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence." then x.p1 else
  if label = "The subsequent charge relates to the offence for which the verdict was rendered." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_a.statement =
      "Plead autrefois acquit in response to a subsequent charge relating to that offence." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_a.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_a, lookup] <;> grind

end CC_672_dot_35_a

namespace CC_672_dot_35_b

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence.
  p2 : Bool -- The court is considering an application for judicial interim release or is considering the disposition or sentence for another offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence." then x.p1 else
  if label = "The court is considering an application for judicial interim release or is considering the disposition or sentence for another offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_b.statement =
      "A court may consider the NCR verdict on an application for judicial interim release or in deciding what disposition or sentence to impose for another offence. Both texts place the other-offence words after the disposition or sentence branch. A release application for another offence is within the shared scope. A case that turns on the reach of those words into the release branch is reserved." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_b, lookup] <;> grind

end CC_672_dot_35_b

namespace CC_672_dot_35_c

structure Findings where
  p1 : Bool -- A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence.
  p2 : Bool -- The accused applies for parole or for a Criminal Records Act record suspension in respect of another offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A verdict of not criminally responsible on account of mental disorder was rendered with respect to the offence." then x.p1 else
  if label = "The accused applies for parole or for a Criminal Records Act record suspension in respect of another offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_c.statement =
      "Take the NCR verdict into account when considering the accused’s application for parole or for a record suspension under the Criminal Records Act, in respect of another offence." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_c.kind with
    | .power => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_35_c, lookup] <;> grind

end CC_672_dot_35_c

namespace CC_672_dot_36

structure Findings where
  p1 : Bool -- The federal offence provides for greater punishment by reason of previous convictions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The federal offence provides for greater punishment by reason of previous convictions." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_36.statement =
      "For a federal offence carrying greater punishment by reason of a previous conviction, an NCR verdict does not count as a previous conviction." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_36.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_36.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_36.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_36.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_36.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_36, lookup] <;> grind

end CC_672_dot_36

namespace CC_672_dot_37_1

structure Findings where
  hasEmploymentForm : Bool
  hasDepartment : Bool
  hasCrownCorporation : Bool
  hasOtherFederalEmployer : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_1.statement =
      "For this section, an application for federal employment is an application form relating to employment in a department as defined by section 2 of the Financial Administration Act, employment by a Crown corporation as defined by subsection 83(1) of that Act, enrolment in the Canadian Forces, or employment connected with the operation of a work, undertaking or business within Parliament’s legislative authority." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_1.kind with
    | .definition => (if x.hasEmploymentForm then (if (if x.hasDepartment then true else x.hasCrownCorporation) then true else x.hasOtherFederalEmployer) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_1.Findings) : Prop :=
  (x.hasEmploymentForm = true) ∧ ((x.hasDepartment = true) ∨ (x.hasCrownCorporation = true) ∨ (x.hasOtherFederalEmployer = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_1] <;> grind

end CC_672_dot_37_1

namespace CC_672_dot_37_2

structure Findings where
  p1 : Bool -- The form is an application for federal employment under subsection 672.37(1).
  p2 : Bool -- The applicant was absolutely discharged or is no longer subject to any disposition concerning that offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The form is an application for federal employment under subsection 672.37(1)." then x.p1 else
  if label = "The applicant was absolutely discharged or is no longer subject to any disposition concerning that offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_2.statement =
      "A covered form shall contain no question requiring disclosure of a charge that resulted in an NCR verdict or of the qualifying NCR-related finding or verdict. The English text describes a finding that the applicant committed an offence resulting in an NCR finding or verdict, and French expressly names the NCR verdict or the charge resulting in it. Cases turning on the wording difference are reserved." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_2.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_2, lookup] <;> grind

end CC_672_dot_37_2

namespace CC_672_dot_37_3

structure Findings where
  p1 : Bool -- The federal employment application form contravenes subsection 672.37(2).
  p2 : Bool -- The person uses the form or authorizes its use.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The federal employment application form contravenes subsection 672.37(2)." then x.p1 else
  if label = "The person uses the form or authorizes its use." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_3.statement =
      "Using or authorizing use of a federal employment application form that contravenes subsection 672.37(2) is an offence punishable on summary conviction." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_3.kind with
    | .penalty => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_37_3, lookup] <;> grind

end CC_672_dot_37_3

namespace CC_672_dot_38_1_ESTABLISH

structure Findings where
  hasProvince : Bool
  hasEstablishedOrDesignatedBoard : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_1_ESTABLISH.statement =
      "Establish or designate a Review Board for each province to make or review dispositions concerning accused persons with an NCR verdict or a finding of unfitness to stand trial." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_1_ESTABLISH.kind with
    | .duty => (if x.hasProvince then x.hasEstablishedOrDesignatedBoard else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_ESTABLISH.Findings) : Prop :=
  (x.hasProvince = true) ∧ (x.hasEstablishedOrDesignatedBoard = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_ESTABLISH.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_ESTABLISH.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_1_ESTABLISH] <;> grind

end CC_672_dot_38_1_ESTABLISH

namespace CC_672_dot_38_1_MEMBERS

structure Findings where
  hasBoard : Bool
  hasAtLeastFive : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_1_MEMBERS.statement =
      "The Review Board must comprise at least five members appointed by the province’s lieutenant governor in council." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_1_MEMBERS.kind with
    | .duty => (if x.hasBoard then x.hasAtLeastFive else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_MEMBERS.Findings) : Prop :=
  (x.hasBoard = true) ∧ (x.hasAtLeastFive = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_MEMBERS.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_MEMBERS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_1_MEMBERS] <;> grind

end CC_672_dot_38_1_MEMBERS

namespace CC_672_dot_38_2

structure Findings where
  hasReviewBoard : Bool
  hasCorrespondingProvince : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_2.statement =
      "Treat a Review Board as having been established under the laws of its province." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_2.kind with
    | .definition => (if x.hasReviewBoard then x.hasCorrespondingProvince else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_2.Findings) : Prop :=
  (x.hasReviewBoard = true) ∧ (x.hasCorrespondingProvince = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_2] <;> grind

end CC_672_dot_38_2

namespace CC_672_dot_38_3

structure Findings where
  p1 : Bool -- The case concerns an act or a default or neglect in the exercise of the member’s powers or performance of their duties and functions.
  p2 : Bool -- The act was done in good faith or the default or neglect occurred in good faith.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The case concerns an act or a default or neglect in the exercise of the member’s powers or performance of their duties and functions." then x.p1 else
  if label = "The act was done in good faith or the default or neglect occurred in good faith." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_3.statement =
      "No personal liability attaches to the Board member for an act done in good faith or a default or neglect occurring in good faith within their Board role." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_3.kind with
    | .exemption => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_38_3, lookup] <;> grind

end CC_672_dot_38_3

namespace CC_672_dot_39_PSYCHIATRIST

structure Findings where
  hasMember : Bool
  hasProvinciallyAuthorisedPsychiatrist : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_PSYCHIATRIST.statement =
      "Include at least one member who is authorized under the laws of a province to practise psychiatry." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_PSYCHIATRIST.kind with
    | .duty => (if x.hasMember then x.hasProvinciallyAuthorisedPsychiatrist else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_PSYCHIATRIST.Findings) : Prop :=
  (x.hasMember = true) ∧ (x.hasProvinciallyAuthorisedPsychiatrist = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_PSYCHIATRIST.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_PSYCHIATRIST.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_PSYCHIATRIST] <;> grind

end CC_672_dot_39_PSYCHIATRIST

namespace CC_672_dot_39_OTHER

structure Findings where
  p1 : Bool -- Only one Board member is entitled under the laws of a province to practise psychiatry.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Only one Board member is entitled under the laws of a province to practise psychiatry." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_OTHER.statement =
      "Include at least one other member who has both training and experience in mental health and is entitled under a province’s laws to practise medicine or psychology." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_OTHER.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_OTHER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_OTHER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_OTHER.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_OTHER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_39_OTHER, lookup] <;> grind

end CC_672_dot_39_OTHER

namespace CC_672_dot_4_1

structure Findings where
  hasServingListedJudge : Bool
  hasQualifiedForAppointment : Bool
  hasRetiredListedJudge : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_1.statement =
      "The chairperson must be a serving judge of the Federal Court or a superior, district or county court of a province, a person qualified for appointment to such an office, or a judge retired from such an office." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_1.kind with
    | .duty => (if (if x.hasServingListedJudge then true else x.hasQualifiedForAppointment) then true else x.hasRetiredListedJudge)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_1.Findings) : Prop :=
  ((x.hasServingListedJudge = true) ∨ (x.hasQualifiedForAppointment = true) ∨ (x.hasRetiredListedJudge = true))

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_1] <;> grind

end CC_672_dot_4_1

namespace CC_672_dot_4_2

structure Findings where
  p1 : Bool -- The Board was established before subsection 672.4(1) came into force.
  p2 : Bool -- The chairperson does not have a qualification listed in subsection 672.4(1).
  p3 : Bool -- At least one other Board member meets subsection 672.4(1)’s judicial qualifications or is a member of that province’s bar.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board was established before subsection 672.4(1) came into force." then x.p1 else
  if label = "The chairperson does not have a qualification listed in subsection 672.4(1)." then x.p2 else
  if label = "At least one other Board member meets subsection 672.4(1)’s judicial qualifications or is a member of that province’s bar." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_2.statement =
      "The otherwise unqualified legacy chairperson may continue to act until the expiry of their term. English requires at least one other member with the listed qualification; French says at least one member. Reserve cases in which the chairperson alone meets the provincial bar-membership criterion." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_2.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_4_2, lookup] <;> grind

end CC_672_dot_4_2

namespace CC_672_dot_41_1

structure Findings where
  hasChair : Bool
  hasPsychiatrist : Bool
  hasOtherMember : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_1.statement =
      "A Review Board quorum comprises the chairperson, a member entitled under provincial law to practise psychiatry, and any other member." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_1.kind with
    | .definition => (if (if x.hasChair then x.hasPsychiatrist else false) then x.hasOtherMember else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_1.Findings) : Prop :=
  (x.hasChair = true) ∧ (x.hasPsychiatrist = true) ∧ (x.hasOtherMember = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_1] <;> grind

end CC_672_dot_41_1

namespace CC_672_dot_41_2

structure Findings where
  p1 : Bool -- The Board was established before section 672.41 came into force.
  p2 : Bool -- The chairperson does not have a qualification listed in subsection 672.4(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board was established before section 672.41 came into force." then x.p1 else
  if label = "The chairperson does not have a qualification listed in subsection 672.4(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_2.statement =
      "The legacy Review Board quorum comprises the chairperson, a member entitled under provincial law to practise psychiatry, and a third member who meets subsection 672.4(1)’s judicial qualifications or is a member of that province’s bar." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_2.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_41_2, lookup] <;> grind

end CC_672_dot_41_2

namespace CC_672_dot_42

structure Findings where
  hasPresentAndVoting : Bool
  hasMajority : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_42.statement =
      "A decision of a majority of the members present and voting is the decision of the Review Board." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_42.kind with
    | .definition => (if x.hasPresentAndVoting then x.hasMajority else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_42.Findings) : Prop :=
  (x.hasPresentAndVoting = true) ∧ (x.hasMajority = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_42.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_42.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_42] <;> grind

end CC_672_dot_42

namespace CC_672_dot_43

structure Findings where
  p1 : Bool -- The Board holds a hearing to make or review a disposition concerning the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board holds a hearing to make or review a disposition concerning the accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_43.statement =
      "At a Board hearing to make or review a disposition concerning the accused, the chairperson has the powers conferred by sections 4 and 5 of the Inquiries Act on commissioners appointed under Part I of that Act. The French text refers to a Board hearing generally. Questions turning on that broader hearing wording are reserved." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_43.kind with
    | .power => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_43.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_43.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_43.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_43.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_43, lookup] <;> grind

end CC_672_dot_43

namespace CC_672_dot_44_1

structure Findings where
  p1 : Bool -- The province’s lieutenant governor in council approves the Board rules.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The province’s lieutenant governor in council approves the Board rules." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_1.statement =
      "Make rules of the Board’s practice and procedure subject to the approval of the province’s lieutenant governor in council." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_1, lookup] <;> grind

end CC_672_dot_44_1

namespace CC_672_dot_44_2_APPLICATION

structure Findings where
  p1 : Bool -- The Board made the rules under subsection 672.44(1).
  p2 : Bool -- The proceeding falls within the jurisdiction of the Board that made the rules.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board made the rules under subsection 672.44(1)." then x.p1 else
  if label = "The proceeding falls within the jurisdiction of the Board that made the rules." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_APPLICATION.statement =
      "Apply the Board rules to any proceeding within the Board’s jurisdiction." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_APPLICATION.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_APPLICATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_APPLICATION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_APPLICATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_APPLICATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_APPLICATION, lookup] <;> grind

end CC_672_dot_44_2_APPLICATION

namespace CC_672_dot_44_2_PUBLICATION

structure Findings where
  p1 : Bool -- The Board made the rules under subsection 672.44(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Board made the rules under subsection 672.44(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_PUBLICATION.statement =
      "Publish the Board rules in the Canada Gazette." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_PUBLICATION.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_PUBLICATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_PUBLICATION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_PUBLICATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_PUBLICATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_2_PUBLICATION, lookup] <;> grind

end CC_672_dot_44_2_PUBLICATION

namespace CC_672_dot_44_3_REGULATE

structure Findings where
  hasCabinet : Bool
  hasBoardPracticeOrProcedure : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_REGULATE.statement =
      "Make regulations for Review Board practice and procedure, including to make Board rules uniform." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_REGULATE.kind with
    | .power => (if x.hasCabinet then x.hasBoardPracticeOrProcedure else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_REGULATE.Findings) : Prop :=
  (x.hasCabinet = true) ∧ (x.hasBoardPracticeOrProcedure = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_REGULATE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_REGULATE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_REGULATE] <;> grind

end CC_672_dot_44_3_REGULATE

namespace CC_672_dot_44_3_PRIORITY

structure Findings where
  p1 : Bool -- A regulation made under subsection 672.44(3) and a rule made under subsection (1) apply to the same matter.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A regulation made under subsection 672.44(3) and a rule made under subsection (1) apply to the same matter." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_PRIORITY.statement =
      "A regulation made under subsection 672.44(3) prevails over a rule made by a Board under subsection (1)." then
    match CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_PRIORITY.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_PRIORITY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_PRIORITY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_PRIORITY.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_PRIORITY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderVerdictsBoards.rule_CC_672_dot_44_3_PRIORITY, lookup] <;> grind

end CC_672_dot_44_3_PRIORITY

end CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning

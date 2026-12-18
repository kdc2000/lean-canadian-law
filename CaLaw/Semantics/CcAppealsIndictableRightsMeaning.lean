import CaLaw.Rules.CcAppealsIndictableRights

/-! cc-appeals-indictable-rights. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAppealsIndictableRightsMeaning
open CaLaw.Rules

namespace CC_673_1A

structure Findings where
  hasTrialJurisdiction : Bool
  hasAppealCourtUnderSectionTwo : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1A.statement =
      "In this Part, court of appeal means, for the province or territory where the person was tried by indictment, the court of appeal defined in section 2. The referenced section 2 definition is a named gap." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1A.kind with
    | .definition => (if x.hasTrialJurisdiction then x.hasAppealCourtUnderSectionTwo else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1A.Findings) : Prop :=
  (x.hasTrialJurisdiction = true) ∧ (x.hasAppealCourtUnderSectionTwo = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1A] <;> grind

end CC_673_1A

namespace CC_673_1B

structure Findings where
  hasInformation : Bool
  hasCharge : Bool
  hasSubjectToIndictableTrial : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1B.statement =
      "In this Part, indictment includes an information or charge in respect of which a person was tried for an indictable offence under Part XIX." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1B.kind with
    | .definition => (if (if x.hasInformation then true else x.hasCharge) then x.hasSubjectToIndictableTrial else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1B.Findings) : Prop :=
  ((x.hasInformation = true) ∨ (x.hasCharge = true)) ∧ (x.hasSubjectToIndictableTrial = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1B] <;> grind

end CC_673_1B

namespace CC_673_1C

structure Findings where
  hasAppealRegistrar : Bool
  hasAppealClerk : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1C.statement =
      "In this Part, registrar means the registrar or clerk of the court of appeal." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1C.kind with
    | .definition => (if x.hasAppealRegistrar then true else x.hasAppealClerk)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1C.Findings) : Prop :=
  ((x.hasAppealRegistrar = true) ∨ (x.hasAppealClerk = true))

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1C.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1C] <;> grind

end CC_673_1C

namespace CC_673_1D

structure Findings where
  hasListedDeclaration : Bool
  hasListedOrder : Bool
  hasListedDisposition : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1D.statement =
      "In this Part, sentence includes the specified declaration, orders and dispositions, including listed Criminal Code orders and designated orders under section 16(1) of the Controlled Drugs and Substances Act and section 94(1) of the Cannabis Act. The complete statutory list is in the quotation." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1D.kind with
    | .definition => (if (if x.hasListedDeclaration then true else x.hasListedOrder) then true else x.hasListedDisposition)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1D.Findings) : Prop :=
  ((x.hasListedDeclaration = true) ∨ (x.hasListedOrder = true) ∨ (x.hasListedDisposition = true))

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1D.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1D] <;> grind

end CC_673_1D

namespace CC_673_1E

structure Findings where
  hasTriedAccused : Bool
  hasConvictedAccused : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1E.statement =
      "In this Part, trial court means the court by which an accused was tried and includes a judge or provincial court judge acting under Part XIX." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1E.kind with
    | .definition => (if x.hasTriedAccused then x.hasConvictedAccused else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1E.Findings) : Prop :=
  (x.hasTriedAccused = true) ∧ (x.hasConvictedAccused = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1E.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_673_1E] <;> grind

end CC_673_1E

namespace CC_674

structure Findings where
  hasIndictableAppeal : Bool
  hasAuthorisedRoute : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_674.statement =
      "No appeal proceedings respecting an indictable offence may be taken except those authorized by Part XXI or Part XXVI." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_674.kind with
    | .prohibition => (if x.hasIndictableAppeal then (!x.hasAuthorisedRoute) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_674.Findings) : Prop :=
  (x.hasIndictableAppeal = true) ∧ ¬ (x.hasAuthorisedRoute = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_674.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_674.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_674] <;> grind

end CC_674

namespace CC_675_1A_I

structure Findings where
  hasConviction : Bool
  hasLawAlone : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_I.statement =
      "The person may appeal the conviction on any ground involving a question of law alone." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_I.kind with
    | .permission => (if x.hasConviction then x.hasLawAlone else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_I.Findings) : Prop :=
  (x.hasConviction = true) ∧ (x.hasLawAlone = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_I.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_I] <;> grind

end CC_675_1A_I

namespace CC_675_1A_II

structure Findings where
  p1 : Bool -- The appeal ground involves a question of fact or mixed law and fact; it proceeds with leave of the court of appeal or a judge, or on the trial judge's certificate that it is a proper case for appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appeal ground involves a question of fact or mixed law and fact; it proceeds with leave of the court of appeal or a judge, or on the trial judge's certificate that it is a proper case for appeal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_II.statement =
      "The person may appeal the conviction on a ground involving fact or mixed law and fact with leave of the court of appeal or a judge, or on the trial judge's certificate that the case is a proper case for appeal. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_II.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_II.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_II.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_II.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_II.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_II, lookup] <;> grind

end CC_675_1A_II

namespace CC_675_1A_III

structure Findings where
  p1 : Bool -- The ground is not mentioned in subparagraph (i) or (ii), appears to the court of appeal to be a sufficient ground, and has leave of that court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The ground is not mentioned in subparagraph (i) or (ii), appears to the court of appeal to be a sufficient ground, and has leave of that court." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_III.statement =
      "The person may appeal the conviction on another ground that appears to the court of appeal to be sufficient, with leave of the court of appeal. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_III.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_III.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_III.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_III.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_III.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1A_III, lookup] <;> grind

end CC_675_1A_III

namespace CC_675_1B

structure Findings where
  p1 : Bool -- Leave of the court of appeal or a judge is required unless the sentence is fixed by law.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Leave of the court of appeal or a judge is required unless the sentence is fixed by law." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1B.statement =
      "The person may appeal the sentence with leave of the court of appeal or a judge, unless the sentence is fixed by law. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1B.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1B, lookup] <;> grind

end CC_675_1B

namespace CC_675_1_1

structure Findings where
  p1 : Bool -- Leave of the court of appeal or a judge is required; there has been no appeal with respect to the summary conviction; the summary conviction offence was tried with an indictable offence; and there is an appeal in respect of the indictable offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Leave of the court of appeal or a judge is required; there has been no appeal with respect to the summary conviction; the summary conviction offence was tried with an indictable offence; and there is an appeal in respect of the indictable offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1_1.statement =
      "With leave, a person may appeal a summary conviction or sentence as if it were a conviction in proceedings by indictment where there has been no appeal with respect to the summary conviction, the summary conviction offence was tried with an indictable offence, and there is an appeal in respect of the indictable offence. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1_1.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_1_1, lookup] <;> grind

end CC_675_1_1

namespace CC_675_2

structure Findings where
  p1 : Bool -- The conviction is for second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d); the person is sentenced to life imprisonment without parole eligibility for a specified period exceeding 10 years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conviction is for second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d); the person is sentenced to life imprisonment without parole eligibility for a specified period exceeding 10 years." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2.statement =
      "A person convicted of second degree murder or manslaughter in the circumstances set out in subsection 236(2), and sentenced to life imprisonment without parole eligibility for a specified number of years exceeding 10, may appeal the number of years exceeding 10. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2, lookup] <;> grind

end CC_675_2

namespace CC_675_2_1

structure Findings where
  p1 : Bool -- An order under section 743.6 has been made against the person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order under section 743.6 has been made against the person." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_1.statement =
      "The person may appeal that order to the court of appeal. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_1.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_1, lookup] <;> grind

end CC_675_2_1

namespace CC_675_2_2

structure Findings where
  p1 : Bool -- The person was under 18 at the time of the offence; the conviction is for first or second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d); and the life sentence makes parole ineligibility last until the trial judge's specified period has been served.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was under 18 at the time of the offence; the conviction is for first or second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d); and the life sentence makes parole ineligibility last until the trial judge's specified period has been served." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_2.statement =
      "A person who was under 18 when committing the specified offence, was convicted of first or second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d), and was sentenced to life imprisonment without parole eligibility until serving the period specified by the trial judge may appeal the number of years above the minimum period required in that person's case. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_2.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_2, lookup] <;> grind

end CC_675_2_2

namespace CC_675_2_3

structure Findings where
  p1 : Bool -- An order under subsection 745.51(1) has been made against the person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order under subsection 745.51(1) has been made against the person." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_3.statement =
      "The person may appeal that order to the court of appeal. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_3.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_2_3, lookup] <;> grind

end CC_675_2_3

namespace CC_675_3

structure Findings where
  p1 : Bool -- The verdict is not criminally responsible on account of mental disorder or unfit to stand trial; the ground and conditions are those in subparagraph 675(1)(a)(i), (ii) or (iii).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The verdict is not criminally responsible on account of mental disorder or unfit to stand trial; the ground and conditions are those in subparagraph 675(1)(a)(i), (ii) or (iii)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_3.statement =
      "The person may appeal that verdict on a ground in subparagraph 675(1)(a)(i), (ii) or (iii), subject to the conditions that apply to that ground. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_3.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_3, lookup] <;> grind

end CC_675_3

namespace CC_675_4

structure Findings where
  p1 : Bool -- A judge refused leave under section 675 other than under paragraph (1)(b); the appellant files written notice within seven days after refusal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge refused leave under section 675 other than under paragraph (1)(b); the appellant files written notice within seven days after refusal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_4.statement =
      "Where a judge refuses leave under section 675 other than under paragraph (1)(b), the appellant may file written notice with the court of appeal within seven days after refusal, after which the court of appeal determines the leave application. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_4.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_675_4, lookup] <;> grind

end CC_675_4

namespace CC_676_1A

structure Findings where
  p1 : Bool -- The challenged judgment or verdict is an acquittal or verdict of not criminally responsible on account of mental disorder by a trial court in proceedings by indictment; the ground involves a question of law alone.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The challenged judgment or verdict is an acquittal or verdict of not criminally responsible on account of mental disorder by a trial court in proceedings by indictment; the ground involves a question of law alone." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1A.statement =
      "The Attorney General or instructed counsel may appeal an acquittal or a verdict of not criminally responsible on account of mental disorder by an indictable-proceeding trial court, on a question of law alone. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1A.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1A, lookup] <;> grind

end CC_676_1A

namespace CC_676_1B

structure Findings where
  p1 : Bool -- The order is by a superior court of criminal jurisdiction and quashes an indictment or refuses or fails to exercise jurisdiction on an indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order is by a superior court of criminal jurisdiction and quashes an indictment or refuses or fails to exercise jurisdiction on an indictment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1B.statement =
      "The Attorney General or instructed counsel may appeal an order of a superior court of criminal jurisdiction quashing an indictment or refusing or failing to exercise jurisdiction on an indictment. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1B.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1B, lookup] <;> grind

end CC_676_1B

namespace CC_676_1C

structure Findings where
  p1 : Bool -- The order is made by a trial court and stays proceedings on an indictment or quashes an indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order is made by a trial court and stays proceedings on an indictment or quashes an indictment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1C.statement =
      "The Attorney General or instructed counsel may appeal a trial-court order staying proceedings on or quashing an indictment. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1C.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1C.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1C, lookup] <;> grind

end CC_676_1C

namespace CC_676_1D

structure Findings where
  p1 : Bool -- Leave of the court of appeal or a judge is required; the sentence is not fixed by law.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Leave of the court of appeal or a judge is required; the sentence is not fixed by law." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1D.statement =
      "With leave, the Attorney General or instructed counsel may appeal the sentence in an indictable proceeding unless it is fixed by law. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1D.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1D.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1D, lookup] <;> grind

end CC_676_1D

namespace CC_676_1_1

structure Findings where
  p1 : Bool -- Leave of the court of appeal or a judge is required; there has been no appeal with respect to the summary conviction; the summary conviction offence was tried with an indictable offence; and there is an appeal in respect of the indictable offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Leave of the court of appeal or a judge is required; there has been no appeal with respect to the summary conviction; the summary conviction offence was tried with an indictable offence; and there is an appeal in respect of the indictable offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1_1.statement =
      "With leave, the Attorney General or instructed counsel may appeal a summary-offence acquittal or a sentence imposed for a summary conviction as if the summary-offence proceeding were by indictment, where there has been no appeal with respect to the summary conviction, the summary conviction offence was tried with an indictable offence, and there is an appeal in respect of the indictable offence. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1_1.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1_1, lookup] <;> grind

end CC_676_1_1

namespace CC_676_2

structure Findings where
  hasAcquittedOnCharge : Bool
  hasConvictedOfIncludedOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_2.statement =
      "For section 676, a judgment or verdict of acquittal includes acquittal of a specifically charged offence where the accused was convicted or discharged under section 730 of another offence." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_2.kind with
    | .definition => (if x.hasAcquittedOnCharge then x.hasConvictedOfIncludedOffence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_2.Findings) : Prop :=
  (x.hasAcquittedOnCharge = true) ∧ (x.hasConvictedOfIncludedOffence = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_2] <;> grind

end CC_676_2

namespace CC_676_3

structure Findings where
  p1 : Bool -- The verdict is that an accused is unfit to stand trial; the ground involves a question of law alone.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The verdict is that an accused is unfit to stand trial; the ground involves a question of law alone." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_3.statement =
      "The Attorney General or instructed counsel may appeal a verdict that an accused is unfit to stand trial on a question of law alone. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_3.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_3, lookup] <;> grind

end CC_676_3

namespace CC_676_4

structure Findings where
  p1 : Bool -- The conviction is for second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d); the imposed parole-ineligibility period is less than 25 years.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conviction is for second degree murder or manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d); the imposed parole-ineligibility period is less than 25 years." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_4.statement =
      "For a second-degree murder or specified manslaughter conviction, the Attorney General or instructed counsel may appeal the parole-ineligibility period imposed if it is less than 25 years. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_4.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_4, lookup] <;> grind

end CC_676_4

namespace CC_676_5

structure Findings where
  p1 : Bool -- The court decided not to make an order under section 743.6.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court decided not to make an order under section 743.6." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_5.statement =
      "The Attorney General or instructed counsel may appeal a court decision not to make an order under section 743.6. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_5.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_5, lookup] <;> grind

end CC_676_5

namespace CC_676_6

structure Findings where
  p1 : Bool -- The court decided not to make an order under subsection 745.51(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court decided not to make an order under subsection 745.51(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_6.statement =
      "The Attorney General or instructed counsel may appeal a court decision not to make an order under subsection 745.51(1). Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_6.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_6, lookup] <;> grind

end CC_676_6

namespace CC_676_1

structure Findings where
  p1 : Bool -- The party is ordered to pay costs and obtains leave of the court of appeal or a judge of that court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The party is ordered to pay costs and obtains leave of the court of appeal or a judge of that court." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1.statement =
      "With leave of the court of appeal or a judge of that court, the party may appeal the costs order or amount ordered. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_676_1, lookup] <;> grind

end CC_676_1

namespace CC_677

structure Findings where
  p1 : Bool -- A judge of the court of appeal expresses an opinion dissenting from the court's judgment, in whole or in part.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge of the court of appeal expresses an opinion dissenting from the court's judgment, in whole or in part." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_677.statement =
      "If a judge of the court of appeal dissents from the court's judgment, the judgment must specify any legal grounds on which the dissent is based, in whole or part. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_677.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_677.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_677.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_677.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_677.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_677, lookup] <;> grind

end CC_677

namespace CC_678_1

structure Findings where
  p1 : Bool -- The person proposes to appeal to the court of appeal or obtain that court's leave to appeal; the notice is given in the manner and within the period directed by court rules.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person proposes to appeal to the court of appeal or obtain that court's leave to appeal; the notice is given in the manner and within the period directed by court rules." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1.statement =
      "The appellant must give notice of appeal or notice of the leave application in the manner and within the period directed by court rules. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1, lookup] <;> grind

end CC_678_1

namespace CC_678_2

structure Findings where
  p1 : Bool -- The time is for giving notice of appeal or notice of an application for leave to appeal; extension may be granted at any time.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The time is for giving notice of appeal or notice of an application for leave to appeal; extension may be granted at any time." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_2.statement =
      "The court of appeal or a judge thereof may at any time extend the time for giving notice of appeal or notice of an application for leave to appeal. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_2.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_2, lookup] <;> grind

end CC_678_2

namespace CC_678_1A

structure Findings where
  p1 : Bool -- The respondent cannot be found after reasonable efforts to serve the respondent; substituted service follows the manner and period directed by a judge of the court of appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The respondent cannot be found after reasonable efforts to serve the respondent; substituted service follows the manner and period directed by a judge of the court of appeal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1A.statement =
      "If a respondent cannot be found after reasonable efforts to serve them, the notice may be effected by substituted service in the manner and within the period directed by a judge of the court of appeal. Prose conditions are marked debt under Design Plan v2." then
    match CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1A.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableRights.rule_CC_678_1A, lookup] <;> grind

end CC_678_1A

end CaLaw.Semantics.CcAppealsIndictableRightsMeaning

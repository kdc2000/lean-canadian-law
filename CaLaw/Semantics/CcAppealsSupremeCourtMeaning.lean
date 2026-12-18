import CaLaw.Rules.CcAppealsSupremeCourt

/-! cc-appeals-supreme-court. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAppealsSupremeCourtMeaning
open CaLaw.Rules

namespace CC_2_COURT_OF_APPEAL

structure Findings where
  hasProvincialJurisdiction : Bool
  hasProvincialAppealCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_COURT_OF_APPEAL.statement =
      "In the Criminal Code, court of appeal means, in all provinces, the Court of Appeal." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_COURT_OF_APPEAL.kind with
    | .definition => (if x.hasProvincialJurisdiction then x.hasProvincialAppealCourt else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_COURT_OF_APPEAL.Findings) : Prop :=
  (x.hasProvincialJurisdiction = true) ∧ (x.hasProvincialAppealCourt = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_COURT_OF_APPEAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_COURT_OF_APPEAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_COURT_OF_APPEAL] <;> grind

end CC_2_COURT_OF_APPEAL

namespace CC_2_PERSON

structure Findings where
  hasNaturalPerson : Bool
  hasOrganisation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PERSON.statement =
      "In the Criminal Code, every one, person, owner and similar expressions include Her Majesty and an organization." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PERSON.kind with
    | .definition => (if x.hasNaturalPerson then true else x.hasOrganisation)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PERSON.Findings) : Prop :=
  ((x.hasNaturalPerson = true) ∨ (x.hasOrganisation = true))

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PERSON.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PERSON.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PERSON] <;> grind

end CC_2_PERSON

namespace CC_2_ORGANIZATION

structure Findings where
  hasListedBody : Bool
  hasAssociation : Bool
  hasCommonPurpose : Bool
  hasStructure : Bool
  hasPublicHoldingOut : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION.statement =
      "In the Criminal Code, organization means a listed public body or legal organization, or an association of persons formed for a common purpose, with an operational structure, that holds itself out publicly as an association." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION.kind with
    | .definition => (if x.hasListedBody then true else (if (if (if x.hasAssociation then x.hasCommonPurpose else false) then x.hasStructure else false) then x.hasPublicHoldingOut else false))
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_ORGANIZATION.Findings) : Prop :=
  ((x.hasListedBody = true) ∨ ((x.hasAssociation = true) ∧ (x.hasCommonPurpose = true) ∧ (x.hasStructure = true) ∧ (x.hasPublicHoldingOut = true)))

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_ORGANIZATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_ORGANIZATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION] <;> grind

end CC_2_ORGANIZATION

namespace CC_2_PROSECUTOR

structure Findings where
  hasAttorneyGeneral : Bool
  hasAgIntervention : Bool
  hasInstitutingParty : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.statement =
      "In the Criminal Code, prosecutor means the Attorney General or, where the Attorney General does not intervene, the person who institutes proceedings under the Act, and includes counsel acting for either." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.kind with
    | .definition => (if x.hasAttorneyGeneral then true else (if (!x.hasAgIntervention) then x.hasInstitutingParty else false))
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROSECUTOR.Findings) : Prop :=
  ((x.hasAttorneyGeneral = true) ∨ (¬ (x.hasAgIntervention = true) ∧ (x.hasInstitutingParty = true)))

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROSECUTOR.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROSECUTOR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR] <;> grind

end CC_2_PROSECUTOR

namespace CC_2_PROVINCIAL_COURT_JUDGE

structure Findings where
  hasAppointedOrAuthorised : Bool
  hasProvincialJudgeFunctions : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.statement =
      "In the Criminal Code, provincial court judge means a person appointed or authorized under provincial legislation, by any title, with the powers and authority of two or more justices of the peace, and includes that person's lawful deputy." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.kind with
    | .definition => (if x.hasAppointedOrAuthorised then x.hasProvincialJudgeFunctions else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROVINCIAL_COURT_JUDGE.Findings) : Prop :=
  (x.hasAppointedOrAuthorised = true) ∧ (x.hasProvincialJudgeFunctions = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROVINCIAL_COURT_JUDGE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROVINCIAL_COURT_JUDGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE] <;> grind

end CC_2_PROVINCIAL_COURT_JUDGE

namespace CC_2_MENTAL_DISORDER

structure Findings where
  hasDiseaseOfMind : Bool
  hasCodeContext : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_MENTAL_DISORDER.statement =
      "In the Criminal Code, mental disorder means a disease of the mind." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_MENTAL_DISORDER.kind with
    | .definition => (if x.hasDiseaseOfMind then x.hasCodeContext else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_MENTAL_DISORDER.Findings) : Prop :=
  (x.hasDiseaseOfMind = true) ∧ (x.hasCodeContext = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_MENTAL_DISORDER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_MENTAL_DISORDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_MENTAL_DISORDER] <;> grind

end CC_2_MENTAL_DISORDER

namespace CC_2_UNFIT_TO_STAND_TRIAL

structure Findings where
  hasMentalDisorder : Bool
  hasUnableToConductDefence : Bool
  hasUnableToInstruct : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_UNFIT_TO_STAND_TRIAL.statement =
      "In the Criminal Code, unfit to stand trial means unable because of mental disorder to conduct a defence before verdict or instruct counsel to do so, and in particular unable to understand the proceedings' nature or object, understand their possible consequences, or communicate with counsel." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_UNFIT_TO_STAND_TRIAL.kind with
    | .definition => (if x.hasMentalDisorder then (if x.hasUnableToConductDefence then true else x.hasUnableToInstruct) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_UNFIT_TO_STAND_TRIAL.Findings) : Prop :=
  (x.hasMentalDisorder = true) ∧ ((x.hasUnableToConductDefence = true) ∨ (x.hasUnableToInstruct = true))

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_UNFIT_TO_STAND_TRIAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_UNFIT_TO_STAND_TRIAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_UNFIT_TO_STAND_TRIAL] <;> grind

end CC_2_UNFIT_TO_STAND_TRIAL

namespace CC_673_1_A

structure Findings where
  hasAppealCourtUnderSectionTwo : Bool
  hasTrialJurisdiction : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_673_1_A.statement =
      "For Part XXI, court of appeal means the court of appeal defined in section 2 for the province or territory where the person was tried by indictment." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_673_1_A.kind with
    | .definition => (if x.hasAppealCourtUnderSectionTwo then x.hasTrialJurisdiction else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_673_1_A.Findings) : Prop :=
  (x.hasAppealCourtUnderSectionTwo = true) ∧ (x.hasTrialJurisdiction = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_673_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_673_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_673_1_A] <;> grind

end CC_673_1_A

namespace CC_691_1_A

structure Findings where
  p1 : Bool -- The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_A.statement =
      "The person may appeal to the Supreme Court of Canada on a question of law on which a court of appeal judge dissents." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_A.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_A, lookup] <;> grind

end CC_691_1_A

namespace CC_691_1_B

structure Findings where
  p1 : Bool -- The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of an indictable offence and the conviction was affirmed by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_B.statement =
      "The person may appeal to the Supreme Court of Canada on a question of law if that Court grants leave." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_B.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_1_B, lookup] <;> grind

end CC_691_1_B

namespace CC_691_2_A

structure Findings where
  p1 : Bool -- The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder, and the court of appeal set it aside.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder, and the court of appeal set it aside." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_A.statement =
      "The person may appeal to the Supreme Court of Canada on a question of law on which a court of appeal judge dissents." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_A.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_A, lookup] <;> grind

end CC_691_2_A

namespace CC_691_2_B

structure Findings where
  p1 : Bool -- The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder, and the court of appeal set it aside by entering a verdict of guilty against the person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder, and the court of appeal set it aside by entering a verdict of guilty against the person." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_B.statement =
      "The person may appeal to the Supreme Court of Canada on a question of law if the Court of Appeal enters a verdict of guilty against the person." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_B.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_B, lookup] <;> grind

end CC_691_2_B

namespace CC_691_2_C

structure Findings where
  p1 : Bool -- The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder and was set aside by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The acquittal was not by reason of a verdict of not criminally responsible on account of mental disorder and was set aside by the court of appeal; the ground raises a question of law; the Supreme Court of Canada grants leave." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_C.statement =
      "The person may appeal to the Supreme Court of Canada on a question of law if that Court grants leave." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_C.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_C.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_691_2_C, lookup] <;> grind

end CC_691_2_C

namespace CC_692_1

structure Findings where
  p1 : Bool -- The person was found not criminally responsible on account of mental disorder; the court of appeal affirms that verdict on that ground or enters a verdict of guilty under subparagraph 686(4)(b)(ii).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was found not criminally responsible on account of mental disorder; the court of appeal affirms that verdict on that ground or enters a verdict of guilty under subparagraph 686(4)(b)(ii)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_1.statement =
      "The person may appeal to the Supreme Court of Canada if the court of appeal affirms that verdict on that ground or enters a verdict of guilty under subparagraph 686(4)(b)(ii)." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_1.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_1, lookup] <;> grind

end CC_692_1

namespace CC_692_2

structure Findings where
  p1 : Bool -- The person was found unfit to stand trial and the court of appeal affirmed that verdict.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was found unfit to stand trial and the court of appeal affirmed that verdict." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_2.statement =
      "The person may appeal to the Supreme Court of Canada if the court of appeal affirms the verdict that the person is unfit to stand trial." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_2.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_2, lookup] <;> grind

end CC_692_2

namespace CC_692_3_A

structure Findings where
  p1 : Bool -- The appeal is under subsection 692(1) or (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appeal is under subsection 692(1) or (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_A.statement =
      "The appeal may raise a question of law on which a court of appeal judge dissents." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_A.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_A, lookup] <;> grind

end CC_692_3_A

namespace CC_692_3_B

structure Findings where
  p1 : Bool -- The appeal is under subsection 692(1) or (2); the ground raises a question of law; the Supreme Court of Canada grants leave.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appeal is under subsection 692(1) or (2); the ground raises a question of law; the Supreme Court of Canada grants leave." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_B.statement =
      "The appeal may raise a question of law if the Supreme Court of Canada grants leave." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_B.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_692_3_B, lookup] <;> grind

end CC_692_3_B

namespace CC_693_1_A

structure Findings where
  p1 : Bool -- A court of appeal judgment sets aside a conviction on an appeal under section 675, or dismisses an appeal under paragraph 676(1)(a), (b) or (c) or subsection 676(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court of appeal judgment sets aside a conviction on an appeal under section 675, or dismisses an appeal under paragraph 676(1)(a), (b) or (c) or subsection 676(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_A.statement =
      "The Attorney General may appeal to the Supreme Court of Canada on a question of law on which a court of appeal judge dissents, where the court of appeal sets aside a conviction on a qualifying appeal or dismisses a qualifying appeal by the accused." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_A.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_A, lookup] <;> grind

end CC_693_1_A

namespace CC_693_1_B

structure Findings where
  p1 : Bool -- A court of appeal judgment sets aside a conviction on an appeal under section 675, or dismisses an appeal under paragraph 676(1)(a), (b) or (c) or subsection 676(3); the ground raises a question of law; the Supreme Court of Canada grants leave.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court of appeal judgment sets aside a conviction on an appeal under section 675, or dismisses an appeal under paragraph 676(1)(a), (b) or (c) or subsection 676(3); the ground raises a question of law; the Supreme Court of Canada grants leave." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_B.statement =
      "The Attorney General may appeal to the Supreme Court of Canada on a question of law if that Court grants leave, where the court of appeal sets aside a conviction on a qualifying appeal or dismisses a qualifying appeal by the accused." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_B.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_1_B, lookup] <;> grind

end CC_693_1_B

namespace CC_693_2

structure Findings where
  p1 : Bool -- Leave to appeal was granted under paragraph 693(1)(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Leave to appeal was granted under paragraph 693(1)(b)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_2.statement =
      "When it grants leave under paragraph 693(1)(b), the Supreme Court of Canada may impose terms it considers appropriate." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_2.kind with
    | .power => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_693_2, lookup] <;> grind

end CC_693_2

namespace CC_694

structure Findings where
  p1 : Bool -- The appellant serves written notice of appeal on the respondent in accordance with the Supreme Court Act.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appellant serves written notice of appeal on the respondent in accordance with the Supreme Court Act." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_694.statement =
      "An appeal lies only if the appellant serves written notice of appeal on the respondent in accordance with the Supreme Court Act. The incorporated Act's procedure is outside this slice." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_694.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_694.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_694.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_694.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_694.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_694, lookup] <;> grind

end CC_694

namespace CC_695_1

structure Findings where
  hasPartXXIAppeal : Bool
  hasOrderAvailableBelow : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_1.statement =
      "On an appeal under Part XXI, the Supreme Court of Canada may make any order that the court of appeal might have made and any rule or order necessary to give effect to its judgment." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_1.kind with
    | .power => (if x.hasPartXXIAppeal then x.hasOrderAvailableBelow else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_1.Findings) : Prop :=
  (x.hasPartXXIAppeal = true) ∧ (x.hasOrderAvailableBelow = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_1] <;> grind

end CC_695_1

namespace CC_695_2

structure Findings where
  p1 : Bool -- The Supreme Court of Canada ordered a new trial before a court composed of a judge and jury; the trial is not governed by the Nunavut rule in subsection 695(3); the prosecutor consents.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Supreme Court of Canada ordered a new trial before a court composed of a judge and jury; the trial is not governed by the Nunavut rule in subsection 695(3); the prosecutor consents." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_2.statement =
      "Subject to subsection 695(3), the accused may elect a trial before a judge without a jury or a provincial court judge, with the prosecutor's consent, where the new trial is to be before a judge and jury; the election is treated as a re-election within subsection 561(5), and subsections 561(5) to (7) apply with required modifications." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_2.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_2, lookup] <;> grind

end CC_695_2

namespace CC_695_3

structure Findings where
  p1 : Bool -- The Supreme Court of Canada ordered a new trial in Nunavut before a court composed of a judge and jury; the prosecutor consents.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Supreme Court of Canada ordered a new trial in Nunavut before a court composed of a judge and jury; the prosecutor consents." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_3.statement =
      "The accused may elect a trial before a judge without a jury, with the prosecutor's consent, where the new trial in Nunavut is to be before a judge and jury; the election is treated as a re-election within subsection 561.1(6), and subsections 561.1(6) to (9) apply with required modifications." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_3.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_695_3, lookup] <;> grind

end CC_695_3

namespace CC_696

structure Findings where
  p1 : Bool -- Proceedings are instituted at the instance of the Government of Canada and conducted by or on behalf of that Government.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings are instituted at the instance of the Government of Canada and conducted by or on behalf of that Government." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_696.statement =
      "In proceedings instituted at the instance of and conducted by or for the Government of Canada, the Attorney General of Canada has the same rights of appeal under Part XXI as a provincial Attorney General." then
    match CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_696.kind with
    | .permission => CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_696.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_696.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_696.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_696.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_696, lookup] <;> grind

end CC_696

end CaLaw.Semantics.CcAppealsSupremeCourtMeaning

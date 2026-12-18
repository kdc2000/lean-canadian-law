import CaLaw.Rules.MiscarriagesOfJustice

/-! cc-appeals-miscarriages. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.MiscarriagesOfJusticeMeaning
open CaLaw.Rules

namespace CC_696_dot_1_1

structure Findings where
  p1 : Bool -- The person was convicted of an offence under an Act of Parliament or a regulation made under such an Act, or was found under Part XXIV to be a dangerous offender or long-term offender.
  p2 : Bool -- The person has exhausted all available rights of judicial review or appeal regarding the conviction or finding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of an offence under an Act of Parliament or a regulation made under such an Act, or was found under Part XXIV to be a dangerous offender or long-term offender." then x.p1 else
  if label = "The person has exhausted all available rights of judicial review or appeal regarding the conviction or finding." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_1.statement =
      "A person who qualifies, or someone acting on that person's behalf, may apply to the Minister of Justice for review on the grounds of miscarriage of justice." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_1.kind with
    | .permission => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_1, lookup] <;> grind

end CC_696_dot_1_1

namespace CC_696_dot_1_2

structure Findings where
  p1 : Bool -- The application is made under Part XXI.1. SOR/2002-416 supplies the applicable form, information and documents.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application is made under Part XXI.1. SOR/2002-416 supplies the applicable form, information and documents." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_2.statement =
      "The application must use the prescribed form, contain the prescribed information and be accompanied by any prescribed documents." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_2.kind with
    | .duty => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_1_2, lookup] <;> grind

end CC_696_dot_1_2

namespace CC_696_dot_2_1

structure Findings where
  p1 : Bool -- The Minister has received an application under Part XXI.1. SOR/2002-416 supplies the applicable review process.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister has received an application under Part XXI.1. SOR/2002-416 supplies the applicable review process." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_1.statement =
      "On receiving a Part XXI.1 application, the Minister must review it in accordance with the regulations." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_1.kind with
    | .duty => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_1, lookup] <;> grind

end CC_696_dot_2_1

namespace CC_696_dot_2_2

structure Findings where
  p1 : Bool -- An investigation relates to an application under Part XXI.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An investigation relates to an application under Part XXI.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_2.statement =
      "For the investigation, the Minister has and may exercise the powers of a commissioner under Part I of the Inquiries Act, and the powers that may be conferred on a commissioner under section 11 of that Act." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_2.kind with
    | .power => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_2, lookup] <;> grind

end CC_696_dot_2_2

namespace CC_696_dot_2_3

structure Findings where
  p1 : Bool -- The delegation is written and is limited to the Minister's subsection 696.2(2) investigation powers.
  p2 : Bool -- The delegate is a member in good standing of a provincial bar, a retired judge, or another individual who in the Minister's opinion has similar background or experience.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The delegation is written and is limited to the Minister's subsection 696.2(2) investigation powers." then x.p1 else
  if label = "The delegate is a member in good standing of a provincial bar, a retired judge, or another individual who in the Minister's opinion has similar background or experience." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_3.statement =
      "The Minister may delegate the power to take evidence, issue subpoenas, enforce witness attendance, compel testimony and otherwise conduct the subsection (2) investigation, by written delegation to a qualified individual." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_3.kind with
    | .power => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_2_3, lookup] <;> grind

end CC_696_dot_2_3

namespace CC_696_dot_3_1

structure Findings where
  hasReviewReferral : Bool
  hasAppealCourtUnder673 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_1.statement =
      "For section 696.3, court of appeal means the court of appeal within the meaning of section 2 for the province in which the person to whom the Part XXI.1 application relates was tried." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_1.kind with
    | .definition => (if x.hasReviewReferral then x.hasAppealCourtUnder673 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_1.Findings) : Prop :=
  (x.hasReviewReferral = true) ∧ (x.hasAppealCourtUnder673 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_1] <;> grind

end CC_696_dot_3_1

namespace CC_696_dot_3_2_REFER

structure Findings where
  p1 : Bool -- The Minister is dealing with an application under Part XXI.1.
  p2 : Bool -- The Minister wants that court's assistance on the question.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister is dealing with an application under Part XXI.1." then x.p1 else
  if label = "The Minister wants that court's assistance on the question." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_REFER.statement =
      "The Minister may at any time refer a question relating to the application to the court of appeal for its opinion." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_REFER.kind with
    | .power => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_REFER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_REFER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_REFER.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_REFER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_REFER, lookup] <;> grind

end CC_696_dot_3_2_REFER

namespace CC_696_dot_3_2_OPINION

structure Findings where
  p1 : Bool -- The Minister refers a question under subsection 696.3(2) for the court's opinion.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister refers a question under subsection 696.3(2) for the court's opinion." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_OPINION.statement =
      "The court of appeal must give its opinion on the question referred by the Minister." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_OPINION.kind with
    | .duty => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_OPINION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_OPINION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_OPINION.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_OPINION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_2_OPINION, lookup] <;> grind

end CC_696_dot_3_2_OPINION

namespace CC_696_dot_3_3_a_i

structure Findings where
  p1 : Bool -- The Minister is dealing with an application under Part XXI.1.
  p2 : Bool -- The Minister is satisfied that there is a reasonable basis to conclude that a miscarriage of justice likely occurred.
  p3 : Bool -- A Part XXIV dangerous offender or long-term offender finding is required only for a direction ordering a new hearing under that Part.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister is dealing with an application under Part XXI.1." then x.p1 else
  if label = "The Minister is satisfied that there is a reasonable basis to conclude that a miscarriage of justice likely occurred." then x.p2 else
  if label = "A Part XXIV dangerous offender or long-term offender finding is required only for a direction ordering a new hearing under that Part." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_i.statement =
      "The Minister may direct by written order a new trial before any court the Minister considers proper, or, for a person found under Part XXIV to be a dangerous offender or long-term offender, a new hearing under that Part." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_i.kind with
    | .power => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_i.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_i, lookup] <;> grind

end CC_696_dot_3_3_a_i

namespace CC_696_dot_3_3_a_ii

structure Findings where
  p1 : Bool -- The Minister is dealing with an application under Part XXI.1.
  p2 : Bool -- The Minister is satisfied that there is a reasonable basis to conclude that a miscarriage of justice likely occurred.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister is dealing with an application under Part XXI.1." then x.p1 else
  if label = "The Minister is satisfied that there is a reasonable basis to conclude that a miscarriage of justice likely occurred." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_ii.statement =
      "At any time, the Minister may refer the matter to the court of appeal to hear and determine as if it were an appeal by the convicted person or the person found under Part XXIV to be a dangerous offender or long-term offender." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_ii.kind with
    | .power => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_ii.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_a_ii, lookup] <;> grind

end CC_696_dot_3_3_a_ii

namespace CC_696_dot_3_3_b

structure Findings where
  p1 : Bool -- The Minister is dealing with an application under Part XXI.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister is dealing with an application under Part XXI.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_b.statement =
      "The Minister may dismiss the Part XXI.1 application." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_b.kind with
    | .power => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_3_b, lookup] <;> grind

end CC_696_dot_3_3_b

namespace CC_696_dot_3_4

structure Findings where
  p1 : Bool -- The decision was made under subsection 696.3(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The decision was made under subsection 696.3(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_4.statement =
      "A Ministerial decision under subsection 696.3(3) is final and cannot be appealed. This record leaves judicial review outside its scope." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_4.kind with
    | .prohibition => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_4.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_3_4, lookup] <;> grind

end CC_696_dot_3_4

namespace CC_696_dot_4

structure Findings where
  p1 : Bool -- When making a subsection 696.3(3) decision, consider whether new matters of significance support the application and were not considered by the courts or previously considered by the Minister on an application concerning the same conviction or Part XXIV finding.
  p2 : Bool -- Consider the relevance and reliability of information presented in connection with the application.
  p3 : Bool -- Consider that the application does not serve as a further appeal and the available remedy is extraordinary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "When making a subsection 696.3(3) decision, consider whether new matters of significance support the application and were not considered by the courts or previously considered by the Minister on an application concerning the same conviction or Part XXIV finding." then x.p1 else
  if label = "Consider the relevance and reliability of information presented in connection with the application." then x.p2 else
  if label = "Consider that the application does not serve as a further appeal and the available remedy is extraordinary." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_4.statement =
      "In deciding the application under subsection 696.3(3), the Minister must consider all matters the Minister considers relevant, including new significant matters, the relevance and reliability of the information, and the extraordinary character and purpose of the review." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_4.kind with
    | .duty => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_4.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_4, lookup] <;> grind

end CC_696_dot_4

namespace CC_696_dot_5

structure Findings where
  p1 : Bool -- Submit the report within six months after the end of each financial year.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Submit the report within six months after the end of each financial year." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_5.statement =
      "The Minister must submit to Parliament an annual report concerning Part XXI.1 applications within six months after the end of each financial year." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_5.kind with
    | .duty => CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_5.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_5, lookup] <;> grind

end CC_696_dot_5

namespace CC_696_dot_6_a

structure Findings where
  hasCabinet : Bool
  hasApplicationFormOrContent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_a.statement =
      "The Governor in Council may prescribe by regulation the form, information and any accompanying documents for a Part XXI.1 application." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_a.kind with
    | .power => (if x.hasCabinet then x.hasApplicationFormOrContent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_a.Findings) : Prop :=
  (x.hasCabinet = true) ∧ (x.hasApplicationFormOrContent = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_a.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_a] <;> grind

end CC_696_dot_6_a

namespace CC_696_dot_6_b

structure Findings where
  hasCabinet : Bool
  hasReviewProcess : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_b.statement =
      "The Governor in Council may prescribe by regulation the review process for Part XXI.1 applications. The text lists preliminary assessment, investigation, reporting on the investigation and decision without exhausting the potential stages. English uses permissive wording for inclusion and French uses wording that introduces an illustrative list. Whether a named stage may be omitted is reserved." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_b.kind with
    | .power => (if x.hasCabinet then x.hasReviewProcess else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_b.Findings) : Prop :=
  (x.hasCabinet = true) ∧ (x.hasReviewProcess = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_b.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_b] <;> grind

end CC_696_dot_6_b

namespace CC_696_dot_6_c

structure Findings where
  hasCabinet : Bool
  hasReportFormOrContent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_c.statement =
      "The Governor in Council may make regulations respecting the form and content of the Minister's annual report under section 696.5." then
    match CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_c.kind with
    | .power => (if x.hasCabinet then x.hasReportFormOrContent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_c.Findings) : Prop :=
  (x.hasCabinet = true) ∧ (x.hasReportFormOrContent = true)

theorem correct (x : CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_c.Findings) :
    reference x ↔ CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MiscarriagesOfJustice.rule_CC_696_dot_6_c] <;> grind

end CC_696_dot_6_c

end CaLaw.Semantics.MiscarriagesOfJusticeMeaning

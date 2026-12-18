import CaLaw.Rules.CcParoleIneligibilityReviewApplication

/-! cc-parole-ineligibility-review-application. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning
open CaLaw.Rules

namespace CC_745_6_1

structure Findings where
  p1 : Bool -- The person meets all four statutory criteria in paragraphs (a), (a.1), (b) and (c).
  p2 : Bool -- The multiple-murder limit and applicable application window permit filing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person meets all four statutory criteria in paragraphs (a), (a.1), (b) and (c)." then x.p1 else
  if label = "The multiple-murder limit and applicable application window permit filing." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1.statement =
      "A person meeting paragraphs (a), (a.1), (b) and (c) may apply in writing to the appropriate Chief Justice in the province of conviction to reduce their imprisonment period without parole eligibility, subject to subsections (2) to (2.6) and applicable transitional law. The application seeks a reduction of ineligibility time, independently of a later release decision. S.C. 2011, c. 2, subsection 7(1) preserves the earlier Code for a pre-commencement application still not finally disposed of on December 2, 2011. Associated subsections 7(2) and (3) preserve separately specified 180-day further windows. Establish applicable historic and constitutional rules before assigning a particular application or a reapplication deadline." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1, lookup] <;> grind

end CC_745_6_1

namespace CC_745_6_1_a

structure Findings where
  p1 : Bool -- The applicant was convicted of murder or high treason.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The applicant was convicted of murder or high treason." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a.statement =
      "The applicant must have been convicted of murder or high treason." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a, lookup] <;> grind

end CC_745_6_1_a

namespace CC_745_6_1_a_1

structure Findings where
  p1 : Bool -- The applicant committed the qualifying murder or high treason before December 2, 2011.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The applicant committed the qualifying murder or high treason before December 2, 2011." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a_1.statement =
      "The murder or high treason for the application must have been committed before December 2, 2011, when this paragraph came into force under S.C. 2011, c. 2, section 8 and SI/2011-108." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a_1.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_a_1, lookup] <;> grind

end CC_745_6_1_a_1

namespace CC_745_6_1_b

structure Findings where
  p1 : Bool -- The life sentence requires more than 15 years to be served before parole eligibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The life sentence requires more than 15 years to be served before parole eligibility." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_b.statement =
      "The applicant must have received a sentence of life imprisonment with a parole ineligibility period of more than 15 years." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_b, lookup] <;> grind

end CC_745_6_1_b

namespace CC_745_6_1_c

structure Findings where
  p1 : Bool -- The applicant has served 15 years or more of the sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The applicant has served 15 years or more of the sentence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_c.statement =
      "The applicant must have served at least 15 years of the sentence. Section 746 separately governs the inclusion of qualifying custody in the calculation." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_c.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_1_c, lookup] <;> grind

end CC_745_6_1_c

namespace CC_745_6_2

structure Findings where
  p1 : Bool -- The person was convicted of more than one murder.
  p2 : Bool -- At least one murder of conviction was committed after this subsection came into force within the scope of S.C. 1996, c. 34, section 6.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of more than one murder." then x.p1 else
  if label = "At least one murder of conviction was committed after this subsection came into force within the scope of S.C. 1996, c. 34, section 6." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2.statement =
      "A person convicted of more than one murder cannot apply under subsection (1) within the scope of this bar, regardless of whether proceedings for any of the murders were commenced before another murder was committed. S.C. 1996, c. 34, section 6 applies the bar only if at least one murder of conviction occurred after the subsection came into force, January 9, 1997." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2.kind with
    | .prohibition => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2, lookup] <;> grind

end CC_745_6_2

namespace CC_745_6_2_1

structure Findings where
  p1 : Bool -- The person was convicted of murder or high treason and had served less than 15 years of the sentence on December 2, 2011.
  p2 : Bool -- The filing is within 90 days after the day 15 years of the sentence have been served, subject to any applicable extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of murder or high treason and had served less than 15 years of the sentence on December 2, 2011." then x.p1 else
  if label = "The filing is within 90 days after the day 15 years of the sentence have been served, subject to any applicable extension." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_1.statement =
      "A person convicted of murder or high treason who had served less than 15 years when this subsection came into force on December 2, 2011 may apply under subsection (1) within 90 days after reaching 15 years served." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_1.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_1, lookup] <;> grind

end CC_745_6_2_1

namespace CC_745_6_2_2

structure Findings where
  p1 : Bool -- The person was convicted of murder or high treason and had served at least 15 years of the sentence on December 2, 2011.
  p2 : Bool -- The filing is within the applicable window under paragraph (a) or (b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of murder or high treason and had served at least 15 years of the sentence on December 2, 2011." then x.p1 else
  if label = "The filing is within the applicable window under paragraph (a) or (b)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2.statement =
      "A person convicted of murder or high treason who had already served 15 or more years of the sentence at commencement on December 2, 2011 may apply under subsection (1) in the relevant 90-day window in paragraph (a) or (b). Subsection (2.3) preserves the named earlier decisions." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2, lookup] <;> grind

end CC_745_6_2_2

namespace CC_745_6_2_2_a

structure Findings where
  p1 : Bool -- The person is in the subsection (2.2) cohort.
  p2 : Bool -- The person was subject to a subsection 745.61(4) determination or a determination or conclusion to which subsection 745.63(8) applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is in the subsection (2.2) cohort." then x.p1 else
  if label = "The person was subject to a subsection 745.61(4) determination or a determination or conclusion to which subsection 745.63(8) applies." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_a.statement =
      "For the subsection (2.2) cohort subject to a determination under subsection 745.61(4) or an outcome to which subsection 745.63(8) applies, the 90-day window follows the end of five years from the named outcome. The French version specifies that the five-year period begins the day after it." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_a.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_a, lookup] <;> grind

end CC_745_6_2_2_a

namespace CC_745_6_2_2_b

structure Findings where
  p1 : Bool -- The person is in the subsection (2.2) cohort.
  p2 : Bool -- The person has not applied under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is in the subsection (2.2) cohort." then x.p1 else
  if label = "The person has not applied under subsection (1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_b.statement =
      "For the subsection (2.2) cohort with no subsection (1) application, the 90-day window follows this subsection's commencement on December 2, 2011." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_b.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_2_b, lookup] <;> grind

end CC_745_6_2_2_b

namespace CC_745_6_2_3_SAVING

structure Findings where
  p1 : Bool -- A determination or decision was made under one of the listed provisions as it read immediately before December 2, 2011.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A determination or decision was made under one of the listed provisions as it read immediately before December 2, 2011." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_SAVING.statement =
      "Subsection (2.2) leaves intact determinations or decisions made under former subsections 745.61(3) or (5) or 745.63(3), (5) or (6), as they read immediately before December 2, 2011." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_SAVING.kind with
    | .saving => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_SAVING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_SAVING.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_SAVING.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_SAVING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_SAVING, lookup] <;> grind

end CC_745_6_2_3_SAVING

namespace CC_745_6_2_3_WINDOW

structure Findings where
  p1 : Bool -- A time was set for the person under the applicable former judicial or jury set-time provision.
  p2 : Bool -- The filing is within 90 days after the end of that time, subject to any applicable extension or separate savings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A time was set for the person under the applicable former judicial or jury set-time provision." then x.p1 else
  if label = "The filing is within 90 days after the end of that time, subject to any applicable extension or separate savings." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_WINDOW.statement =
      "A person given a time under former paragraph 745.61(3)(a) or 745.63(6)(a), as the provision read immediately before December 2, 2011, may apply under subsection (1) within 90 days after the end of that time. French names the former subsections without the paragraph letters and expressly describes the set-time decision. Preserve the stated set-time route." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_WINDOW.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_WINDOW.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_WINDOW.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_WINDOW.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_WINDOW.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_3_WINDOW, lookup] <;> grind

end CC_745_6_2_3_WINDOW

namespace CC_745_6_2_4

structure Findings where
  p1 : Bool -- The person did not apply in accordance with the applicable subsection (2.1), (2.2) or (2.3).
  p2 : Bool -- The person served five further years following the 90-day period identified there.
  p3 : Bool -- The filing is within 90 days after the end of those five further years, subject to any applicable extension.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person did not apply in accordance with the applicable subsection (2.1), (2.2) or (2.3)." then x.p1 else
  if label = "The person served five further years following the 90-day period identified there." then x.p2 else
  if label = "The filing is within 90 days after the end of those five further years, subject to any applicable extension." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_4.statement =
      "A person who did not apply according to the applicable subsection (2.1), (2.2) or (2.3) may apply within 90 days after serving five further years of the sentence following the 90-day period in that subsection. The five years are part of sentence service. French expressly starts those years the day after the listed period ends. The rule identifies those particular missed windows, with no statutory universal renewal cycle stated here." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_4.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_4, lookup] <;> grind

end CC_745_6_2_4

namespace CC_745_6_2_5

structure Findings where
  p1 : Bool -- The person made an application under the applicable subsection 745.6(2.1), (2.2) or (2.3).
  p2 : Bool -- The filing is within the window under paragraph (a) or (b), as applicable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person made an application under the applicable subsection 745.6(2.1), (2.2) or (2.3)." then x.p1 else
  if label = "The filing is within the window under paragraph (a) or (b), as applicable." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5.statement =
      "A person who applied in accordance with the applicable subsection (2.1), (2.2) or (2.3) may apply again under subsection (1) in the 90-day window under paragraph (a) or (b), as applicable. Subsection (2.6) supplies a distinct further-application route using these branches." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5, lookup] <;> grind

end CC_745_6_2_5

namespace CC_745_6_2_5_a

structure Findings where
  p1 : Bool -- The window is reached directly under subsection (2.5) after the applicable initial filing, or is used through the distinct incorporation in subsection (2.6).
  p2 : Bool -- A time was set under the governing judicial or jury set-time branch.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The window is reached directly under subsection (2.5) after the applicable initial filing, or is used through the distinct incorporation in subsection (2.6)." then x.p1 else
  if label = "A time was set under the governing judicial or jury set-time branch." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_a.statement =
      "When a time is set under paragraph 745.61(3)(a) or 745.63(6)(a), the further application must be within 90 days after the end of that time. French describes a decision fixing a time under the corresponding subsections, without separate paragraph letters." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_a.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_a, lookup] <;> grind

end CC_745_6_2_5_a

namespace CC_745_6_2_5_b

structure Findings where
  p1 : Bool -- The window is reached directly under subsection (2.5) after the applicable initial filing, or is used through the distinct incorporation in subsection (2.6).
  p2 : Bool -- A subsection 745.61(4) determination or a determination or conclusion to which subsection 745.63(8) applies occurred.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The window is reached directly under subsection (2.5) after the applicable initial filing, or is used through the distinct incorporation in subsection (2.6)." then x.p1 else
  if label = "A subsection 745.61(4) determination or a determination or conclusion to which subsection 745.63(8) applies occurred." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_b.statement =
      "Following a determination under subsection 745.61(4) or a determination or conclusion to which subsection 745.63(8) applies, the further application's 90-day window follows five years after that outcome. French specifies that the five-year period begins the day after the outcome." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_b.kind with
    | .applicationGate => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_5_b, lookup] <;> grind

end CC_745_6_2_5_b

namespace CC_745_6_2_6

structure Findings where
  p1 : Bool -- The person filed under former subsection (1) before December 2, 2011.
  p2 : Bool -- That application was finally disposed of on or after December 2, 2011.
  p3 : Bool -- The person subsequently applied again.
  p4 : Bool -- Paragraph (2.5)(a) or (b) applies and the relevant filing requirement is met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person filed under former subsection (1) before December 2, 2011." then x.p1 else
  if label = "That application was finally disposed of on or after December 2, 2011." then x.p2 else
  if label = "The person subsequently applied again." then x.p3 else
  if label = "Paragraph (2.5)(a) or (b) applies and the relevant filing requirement is met." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_6.statement =
      "A person who applied under former subsection (1), whose application was finally disposed of on or after December 2, 2011, and who then made a subsequent application may apply again in accordance with subsection (2.5) if paragraph (a) or (b) of that subsection applies. The separate S.C. 2011, c. 2, section 7 saved historic routes also require examination." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_6.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_6, lookup] <;> grind

end CC_745_6_2_6

namespace CC_745_6_2_7

structure Findings where
  p1 : Bool -- The application is referred to in subsections (2.1) to (2.5).
  p2 : Bool -- Circumstances beyond the person's control prevent filing within the 90-day time limit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application is referred to in subsections (2.1) to (2.5)." then x.p1 else
  if label = "Circumstances beyond the person's control prevent filing within the 90-day time limit." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_7.statement =
      "The appropriate Chief Justice or designate may extend a 90-day filing window for an application referred to in subsections (2.1) to (2.5) to a total maximum of 180 days if circumstances beyond the person's control prevent filing within 90 days. The printed list ends at (2.5). Any contested extension through the separate (2.6) cross-reference remains reserved." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_7.kind with
    | .power => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_7, lookup] <;> grind

end CC_745_6_2_7

namespace CC_745_6_2_8

structure Findings where
  p1 : Bool -- The person was convicted of murder.
  p2 : Bool -- The person did not make a subsection (1) application within the applicable maximum time.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of murder." then x.p1 else
  if label = "The person did not make a subsection (1) application within the applicable maximum time." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_8.statement =
      "If a person convicted of murder does not apply under subsection (1) within the maximum applicable time, the Commissioner or designate must immediately give written notice of that nonfiling to a parent, child, spouse or common-law partner of the victim. If notifying any member of that primary group is impossible, notify another relative of the victim. The notice must state the next date at which the person will be eligible to apply. A result depending on the absence of a legally established next date needs separate analysis." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_8.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_2_8, lookup] <;> grind

end CC_745_6_2_8

namespace CC_745_6_3

structure Findings where
  hasCoveredReviewSection : Bool
  hasDesignatedRegionalAuthority : Bool
  hasRepealedParagraphC : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3.statement =
      "For sections 745.6 and 745.61 to 745.64, the appropriate Chief Justice is the authority named in the applicable regional paragraph (a), (b), (d), (e) or (f). Paragraph (c) was repealed on July 15, 2026 by S.C. 2026, c. 11, section 44; paragraph (e) now includes Newfoundland and Labrador." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3.kind with
    | .definition => (if (if x.hasCoveredReviewSection then x.hasDesignatedRegionalAuthority else false) then (!x.hasRepealedParagraphC) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3.Findings) : Prop :=
  (x.hasCoveredReviewSection = true) ∧ (x.hasDesignatedRegionalAuthority = true) ∧ ¬ (x.hasRepealedParagraphC = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3] <;> grind

end CC_745_6_3

namespace CC_745_6_3_a

structure Findings where
  p1 : Bool -- The relevant province is Ontario.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The relevant province is Ontario." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_a.statement =
      "For sections 745.6 and 745.61 to 745.64 in relation to Ontario, the appropriate Chief Justice is the Chief Justice of the Ontario Court, using the name in the Code." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_a.kind with
    | .definition => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_a, lookup] <;> grind

end CC_745_6_3_a

namespace CC_745_6_3_b

structure Findings where
  p1 : Bool -- The relevant province is Quebec.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The relevant province is Quebec." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_b.statement =
      "For sections 745.6 and 745.61 to 745.64 in relation to Quebec, the appropriate Chief Justice is the Chief Justice of the Superior Court." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_b.kind with
    | .definition => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_b, lookup] <;> grind

end CC_745_6_3_b

namespace CC_745_6_3_d

structure Findings where
  p1 : Bool -- The relevant province is New Brunswick, Manitoba, Saskatchewan or Alberta.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The relevant province is New Brunswick, Manitoba, Saskatchewan or Alberta." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_d.statement =
      "For sections 745.6 and 745.61 to 745.64 in relation to New Brunswick, Manitoba, Saskatchewan or Alberta, the appropriate Chief Justice is the Chief Justice of the Court of Queen’s Bench, using the name in the Code. Any question about renamed offices depends on the applicable law." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_d.kind with
    | .definition => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_d, lookup] <;> grind

end CC_745_6_3_d

namespace CC_745_6_3_e

structure Findings where
  p1 : Bool -- The relevant province is Nova Scotia, British Columbia, Prince Edward Island or Newfoundland and Labrador, under the applicable regional version.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The relevant province is Nova Scotia, British Columbia, Prince Edward Island or Newfoundland and Labrador, under the applicable regional version." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_e.statement =
      "Since July 15, 2026, for sections 745.6 and 745.61 to 745.64 in relation to Nova Scotia, British Columbia, Prince Edward Island or Newfoundland and Labrador, the appropriate Chief Justice is the Chief Justice of the Supreme Court. The prior Newfoundland and Labrador designation was separately stated in former paragraph (c)." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_e.kind with
    | .definition => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_e.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_e, lookup] <;> grind

end CC_745_6_3_e

namespace CC_745_6_3_f

structure Findings where
  p1 : Bool -- The relevant territory is Yukon, the Northwest Territories or Nunavut.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The relevant territory is Yukon, the Northwest Territories or Nunavut." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_f.statement =
      "For sections 745.6 and 745.61 to 745.64 in relation to Yukon, the Northwest Territories or Nunavut, the appropriate Chief Justice is the Chief Justice of the Court of Appeal." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_f.kind with
    | .definition => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_f.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_f.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_f.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_f.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_6_3_f, lookup] <;> grind

end CC_745_6_3_f

namespace CC_745_61_1

structure Findings where
  p1 : Bool -- An application under subsection 745.6(1) has been received.
  p2 : Bool -- The printed screening procedure governs, subject to any applicable saved law and Charter limits.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An application under subsection 745.6(1) has been received." then x.p1 else
  if label = "The printed screening procedure governs, subject to any applicable saved law and Charter limits." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1.statement =
      "On receipt of a subsection 745.6(1) application governed by the printed screening rule, the appropriate Chief Justice must determine, or designate a judge of the superior court of criminal jurisdiction to determine, whether the applicant has shown on a balance of probabilities a substantial likelihood of success. The decision is based on the written material identified in paragraphs (a) to (c). Section 745.64(2) supplies an independent territorial designation power. Apply the governing historic version and constitutional limits. In Ontario, Dell, 2018 ONCA 674, bars imposing the screening requirement on applicants who committed murder before January 9, 1997. Joseph, 2026 ONCA 317, applied the earlier reasonable-prospect threshold to its pre-2011 offence and confirms the offence-date screening standard. The printed 2011 threshold is not universal. S.C. 2011, c. 2, subsection 7(1) preserves the earlier Code for a pre-commencement application still not finally disposed of on December 2, 2011. Associated subsections 7(2) and (3) preserve separately specified 180-day further windows. Establish applicable historic and constitutional rules before assigning a particular application or a reapplication deadline." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1, lookup] <;> grind

end CC_745_61_1

namespace CC_745_61_1_a

structure Findings where
  p1 : Bool -- An application under subsection 745.6(1) has been received.
  p2 : Bool -- The application is before the Chief Justice or designated screening judge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An application under subsection 745.6(1) has been received." then x.p1 else
  if label = "The application is before the Chief Justice or designated screening judge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_a.statement =
      "In screening an application under subsection (1), consider the application as part of the written material." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_a.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_a, lookup] <;> grind

end CC_745_61_1_a

namespace CC_745_61_1_b

structure Findings where
  p1 : Bool -- An application under subsection 745.6(1) has been received.
  p2 : Bool -- The Correctional Service of Canada or another correctional authority provided a report.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An application under subsection 745.6(1) has been received." then x.p1 else
  if label = "The Correctional Service of Canada or another correctional authority provided a report." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_b.statement =
      "In screening under subsection (1), consider any report that the Correctional Service of Canada or other correctional authorities supplied." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_b.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_b, lookup] <;> grind

end CC_745_61_1_b

namespace CC_745_61_1_c

structure Findings where
  p1 : Bool -- An application under subsection 745.6(1) has been received.
  p2 : Bool -- The applicant or Attorney General presented other written evidence to the screening Chief Justice or judge, read with the French document wording.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An application under subsection 745.6(1) has been received." then x.p1 else
  if label = "The applicant or Attorney General presented other written evidence to the screening Chief Justice or judge, read with the French document wording." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_c.statement =
      "In screening under subsection (1), consider other written evidence presented by the applicant or Attorney General to the Chief Justice or judge. The French text calls the material other documents. Preserve the common written-material route and reserve any disputed classification that turns on the difference." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_c.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_1_c, lookup] <;> grind

end CC_745_61_1_c

namespace CC_745_61_2

structure Findings where
  p1 : Bool -- The Chief Justice or judge is determining whether the applicant met the screening standard.
  p2 : Bool -- The current criteria provision governs, subject to applicable saved law.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Chief Justice or judge is determining whether the applicant met the screening standard." then x.p1 else
  if label = "The current criteria provision governs, subject to applicable saved law." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_2.statement =
      "In determining whether the applicant met the applicable screening standard, the Chief Justice or judge must consider the criteria in paragraphs 745.63(1)(a) to (e), with modifications required by the circumstances. The printed standard is substantial likelihood. The applicable historical or constitutional standard and any applicable saved criteria must be resolved separately." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_2.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_2, lookup] <;> grind

end CC_745_61_2

namespace CC_745_61_3_a

structure Findings where
  p1 : Bool -- Under the governing printed screening route, the Chief Justice or judge determines that the applicant did not show a substantial likelihood of success.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Under the governing printed screening route, the Chief Justice or judge determines that the applicant did not show a substantial likelihood of success." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_a.statement =
      "After a negative determination under the printed screening rule, the Chief Justice or judge may set a time at or after which the applicant may apply again under subsection 745.6(1). That time must be at least five years after the determination. The earlier regime allowed a two-year minimum where applicable, as illustrated by Joseph, 2026 ONCA 317. Separate filing windows and any historically retained order must be applied." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_a.kind with
    | .power => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_a, lookup] <;> grind

end CC_745_61_3_a

namespace CC_745_61_3_b

structure Findings where
  p1 : Bool -- Under the governing printed screening route, the Chief Justice or judge determines that the applicant did not show a substantial likelihood of success.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Under the governing printed screening route, the Chief Justice or judge determines that the applicant did not show a substantial likelihood of success." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_b.statement =
      "After a negative determination under the printed screening route, the Chief Justice or judge may decide that the applicant cannot make another subsection 745.6(1) application." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_b.kind with
    | .power => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_3_b, lookup] <;> grind

end CC_745_61_3_b

namespace CC_745_61_4

structure Findings where
  p1 : Bool -- Under the governing printed screening route, the Chief Justice or judge determines that the applicant did not show a substantial likelihood of success.
  p2 : Bool -- The Chief Justice or judge neither set a future application time nor decided another application may not be made.
  p3 : Bool -- At least five years have elapsed since the determination under the applicable printed route.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Under the governing printed screening route, the Chief Justice or judge determines that the applicant did not show a substantial likelihood of success." then x.p1 else
  if label = "The Chief Justice or judge neither set a future application time nor decided another application may not be made." then x.p2 else
  if label = "At least five years have elapsed since the determination under the applicable printed route." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_4.statement =
      "If the printed screening determination is negative and no time for reapplication was set and no order barring reapplication was made, the applicant may reapply no earlier than five years after the determination, within the applicable section 745.6 window. Earlier Code provisions use a two-year default where governing; S.C. 2011, c. 2, subsection 7(2) separately supplies the 180-day route for its specified pending-application class." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_4.kind with
    | .permission => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_4, lookup] <;> grind

end CC_745_61_4

namespace CC_745_61_5

structure Findings where
  p1 : Bool -- The Chief Justice or judge found that the applicant met the applicable screening standard.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Chief Justice or judge found that the applicant met the applicable screening standard." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_5.statement =
      "If the applicable screening requirement is met, the Chief Justice must designate a judge of the superior court of criminal jurisdiction to empanel a jury to hear the application. The current printed trigger is a finding of substantial likelihood by the Chief Justice or screening judge. Section 745.64(2) separately governs specified territorial designations. Designation does not decide the reduction application." then
    match CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_5.kind with
    | .duty => CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcParoleIneligibilityReviewApplication.rule_CC_745_61_5, lookup] <;> grind

end CC_745_61_5

end CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning

import CaLaw.Rules.CcMentalDisorderReportPrivilege

/-! cc-mental-disorder-report-privilege. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning
open CaLaw.Rules

namespace CC_672_2_1

structure Findings where
  p1 : Bool -- The authority makes an assessment order in respect of the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The authority makes an assessment order in respect of the accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_1.statement =
      "The assessment order may require the person who makes the assessment to submit a written report on the accused's mental condition. The French text describes a written report of the assessment results." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_1, lookup] <;> grind

end CC_672_2_1

namespace CC_672_2_2

structure Findings where
  p1 : Bool -- The report is an ordered assessment report.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The report is an ordered assessment report." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_2.statement =
      "The assessment report must be filed with the court or Review Board that ordered it, within the period that ordering authority fixed." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_2, lookup] <;> grind

end CC_672_2_2

namespace CC_672_2_3

structure Findings where
  p1 : Bool -- The report was filed with the court pursuant to subsection (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The report was filed with the court pursuant to subsection (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_3.statement =
      "The court must send the Review Board a copy without delay of any report filed with the court under subsection (2), to assist in determining the appropriate disposition for the accused." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_3, lookup] <;> grind

end CC_672_2_3

namespace CC_672_2_4

structure Findings where
  p1 : Bool -- The report has been filed with the court or Review Board under subsection (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The report has been filed with the court or Review Board under subsection (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_4.statement =
      "Copies of a report filed with a court or Review Board under subsection (2) must be provided without delay to the prosecutor, the accused and any counsel representing the accused, subject to withholding from the accused under external subsection 672.51(3). That restriction does not itself create withholding from the prosecutor or counsel. The provision does not designate a particular sender. The Criminal Code s. 2 counsel definition is a named external dependency without a reusable rule link in this slice." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_2_4, lookup] <;> grind

end CC_672_2_4

namespace CC_672_21_1

structure Findings where
  p1 : Bool -- The accused makes the statement during and for the purposes of an assessment or treatment directed by a disposition.
  p2 : Bool -- The recipient is the person specified in the assessment order or disposition, or someone acting under that person's direction.
  p3 : Bool -- A disputed case turning on the French dans le cadre or préposé wording is reserved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused makes the statement during and for the purposes of an assessment or treatment directed by a disposition." then x.p1 else
  if label = "The recipient is the person specified in the assessment order or disposition, or someone acting under that person's direction." then x.p2 else
  if label = "A disputed case turning on the French dans le cadre or préposé wording is reserved." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_1.statement =
      "For this section, a protected statement is made by the accused during and for the purposes of an assessment or of treatment directed by a disposition, to the person specified in the assessment order or disposition, or to someone acting under that person's direction. The French wording uses the assessment or treatment setting and refers to a préposé of the specified person. The rule reserves a disputed case that turns on the distinct context wording or the scope of the recipient descriptions." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_1.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_1, lookup] <;> grind

end CC_672_21_1

namespace CC_672_21_2

structure Findings where
  p1 : Bool -- The accused made the protected statement, or the offered evidence refers to that statement.
  p2 : Bool -- The accused has not consented.
  p3 : Bool -- The proceeding is before a court, tribunal, body or person with jurisdiction to compel production of evidence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused made the protected statement, or the offered evidence refers to that statement." then x.p1 else
  if label = "The accused has not consented." then x.p2 else
  if label = "The proceeding is before a court, tribunal, body or person with jurisdiction to compel production of evidence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_2.statement =
      "Without the accused's consent, a protected statement or a reference to it is inadmissible in a proceeding before a court, tribunal, body or person with jurisdiction to compel production of evidence, subject to subsection (3). Consent removes this subsection's bar. Other admissibility rules remain applicable." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_2.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_2, lookup] <;> grind

end CC_672_21_2

namespace CC_672_21_3

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The evidence is used for one of the specified purposes in paragraphs (a) to (g).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The evidence is used for one of the specified purposes in paragraphs (a) to (g)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3.statement =
      "Despite subsection (2), evidence of a protected statement is admissible for the seven specified statutory purposes in paragraphs (a) to (g). The applicable paragraph supplies its own purpose and predicates." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3, lookup] <;> grind

end CC_672_21_3

namespace CC_672_21_3_a

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The purpose is determining the accused's fitness to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The purpose is determining the accused's fitness to stand trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_a.statement =
      "Under subsection (3), evidence of a protected statement is admissible for deciding whether the accused is unfit to stand trial." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_a.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_a, lookup] <;> grind

end CC_672_21_3_a

namespace CC_672_21_3_b

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The purpose is making a disposition or placement decision concerning the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The purpose is making a disposition or placement decision concerning the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_b.statement =
      "Under subsection (3), evidence of a protected statement is admissible for making a disposition or placement decision concerning the accused." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_b.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_b, lookup] <;> grind

end CC_672_21_3_b

namespace CC_672_21_3_c

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The purpose under section 672.84 is the Review Board's referral decision or the superior court of criminal jurisdiction's revocation decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The purpose under section 672.84 is the Review Board's referral decision or the superior court of criminal jurisdiction's revocation decision." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_c.statement =
      "Under subsection (3), evidence of a protected statement is admissible for the section 672.84 purpose of the Review Board determining whether to refer a high-risk finding to the superior court of criminal jurisdiction for review, or of that court determining whether to revoke it." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_c.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_c, lookup] <;> grind

end CC_672_21_3_c

namespace CC_672_21_3_d

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The accused is a female person charged with an offence arising out of the death of her newborn child.
  p3 : Bool -- The purpose is determining her mental balance at the time of the alleged offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The accused is a female person charged with an offence arising out of the death of her newborn child." then x.p2 else
  if label = "The purpose is determining her mental balance at the time of the alleged offence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_d.statement =
      "Under subsection (3), evidence of a protected statement is admissible to determine whether the balance of the accused's mind was disturbed at the time of the alleged offence, where the accused is a female person charged with an offence arising from the death of her newborn child." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_d.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_d, lookup] <;> grind

end CC_672_21_3_d

namespace CC_672_21_3_e

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The purpose is deciding the accused's automatism or mental disorder at the alleged offence time for the stated subsection 16(1) issue.
  p3 : Bool -- The accused puts mental capacity for criminal intent in issue, or the prosecutor raises the issue after verdict.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The purpose is deciding the accused's automatism or mental disorder at the alleged offence time for the stated subsection 16(1) issue." then x.p2 else
  if label = "The accused puts mental capacity for criminal intent in issue, or the prosecutor raises the issue after verdict." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_e.statement =
      "Under subsection (3), evidence of a protected statement is admissible to determine whether the accused, when the alleged offence occurred, was suffering from automatism or a mental disorder so as to be exempt from criminal responsibility under subsection 16(1), if the accused puts mental capacity for criminal intent in issue or the prosecutor raises the issue after verdict. The general-law meaning of automatism is outside this rule." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_e.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_e.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_e, lookup] <;> grind

end CC_672_21_3_e

namespace CC_672_21_3_f

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The accused testifies in the proceeding and that testimony conflicts in a material particular with the accused's earlier protected statement.
  p3 : Bool -- The purpose is challenging the accused's credibility.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The accused testifies in the proceeding and that testimony conflicts in a material particular with the accused's earlier protected statement." then x.p2 else
  if label = "The purpose is challenging the accused's credibility." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_f.statement =
      "Under subsection (3), evidence of a protected statement is admissible to challenge the accused's credibility in a proceeding if the accused's testimony is materially inconsistent with that earlier protected statement." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_f.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_f.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_f.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_f.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_f.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_f, lookup] <;> grind

end CC_672_21_3_f

namespace CC_672_21_3_g

structure Findings where
  p1 : Bool -- The evidence is of a protected statement as defined in subsection (1).
  p2 : Bool -- The accused is charged with perjury in respect of a statement made in a proceeding.
  p3 : Bool -- The purpose is establishing that perjury.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence is of a protected statement as defined in subsection (1)." then x.p1 else
  if label = "The accused is charged with perjury in respect of a statement made in a proceeding." then x.p2 else
  if label = "The purpose is establishing that perjury." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_g.statement =
      "Under subsection (3), evidence of a protected statement is admissible to establish perjury of an accused charged with perjury in respect of a statement made in a proceeding." then
    match CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_g.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_g.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_g.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_g.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_g.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderReportPrivilege.rule_CC_672_21_3_g, lookup] <;> grind

end CC_672_21_3_g

end CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning

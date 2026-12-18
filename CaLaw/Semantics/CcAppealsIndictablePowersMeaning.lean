import CaLaw.Rules.CcAppealsIndictablePowers

/-! cc-appeals-indictable-powers. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAppealsIndictablePowersMeaning
open CaLaw.Rules

namespace CC_686_1_a_i

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the court of appeal is of the opinion that the verdict should be set aside on the ground that it is unreasonable or cannot be supported by the evidence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the court of appeal is of the opinion that the verdict should be set aside on the ground that it is unreasonable or cannot be supported by the evidence" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_i.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may allow the appeal where it is of the opinion that the verdict should be set aside on the ground that it is unreasonable or cannot be supported by the evidence." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_i.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_i, lookup] <;> grind

end CC_686_1_a_i

namespace CC_686_1_a_ii

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the court of appeal is of the opinion that the judgment of the trial court should be set aside on the ground of a wrong decision on a question of law

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the court of appeal is of the opinion that the judgment of the trial court should be set aside on the ground of a wrong decision on a question of law" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_ii.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may allow the appeal where it is of the opinion that the judgment of the trial court should be set aside on the ground of a wrong decision on a question of law." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_ii.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_ii, lookup] <;> grind

end CC_686_1_a_ii

namespace CC_686_1_a_iii

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the court of appeal is of the opinion that on any ground there was a miscarriage of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the court of appeal is of the opinion that on any ground there was a miscarriage of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_iii.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may allow the appeal where it is of the opinion that on any ground there was a miscarriage of justice." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_iii.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_iii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_iii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_a_iii, lookup] <;> grind

end CC_686_1_a_iii

namespace CC_686_1_b_i

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the court of appeal is of the opinion that the appellant, although not properly convicted on a count or part of the indictment, was properly convicted on another count or part of the indictment

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the court of appeal is of the opinion that the appellant, although not properly convicted on a count or part of the indictment, was properly convicted on another count or part of the indictment" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_i.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may dismiss the appeal where it is of the opinion that the appellant, although not properly convicted on a count or part of the indictment, was properly convicted on another count or part of the indictment." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_i.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_i, lookup] <;> grind

end CC_686_1_b_i

namespace CC_686_1_b_ii

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the appeal is not decided in favour of the appellant on any ground mentioned in s. 686(1)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the appeal is not decided in favour of the appellant on any ground mentioned in s. 686(1)(a)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_ii.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may dismiss the appeal where the appeal is not decided in favour of the appellant on any ground mentioned in s. 686(1)(a)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_ii.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_ii, lookup] <;> grind

end CC_686_1_b_ii

namespace CC_686_1_b_iii

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the court of appeal is of the opinion that no substantial wrong or miscarriage of justice has occurred

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the court of appeal is of the opinion that no substantial wrong or miscarriage of justice has occurred" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iii.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may dismiss the appeal where, notwithstanding that it is of the opinion that on a ground mentioned in s. 686(1)(a)(ii) the appeal might be decided in favour of the appellant, it is of the opinion that no substantial wrong or miscarriage of justice has occurred." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iii.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iii, lookup] <;> grind

end CC_686_1_b_iii

namespace CC_686_1_b_iv

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the trial court had jurisdiction over the class of offence of which the appellant was convicted
  p3 : Bool -- the court of appeal is of the opinion that the appellant suffered no prejudice from the procedural irregularity

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the trial court had jurisdiction over the class of offence of which the appellant was convicted" then x.p2 else
  if label = "the court of appeal is of the opinion that the appellant suffered no prejudice from the procedural irregularity" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iv.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may dismiss the appeal where, notwithstanding any procedural irregularity at trial, the trial court had jurisdiction over the class of offence of which the appellant was convicted and the court of appeal is of the opinion that the appellant suffered no prejudice thereby." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iv.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iv.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iv.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iv.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iv.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_b_iv, lookup] <;> grind

end CC_686_1_b_iv

namespace CC_686_1_c

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the court of appeal is of the opinion that the trial court arrived at a wrong conclusion respecting the effect of a special verdict

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the court of appeal is of the opinion that the trial court arrived at a wrong conclusion respecting the effect of a special verdict" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_c.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, where the court of appeal is of the opinion that the trial court arrived at a wrong conclusion respecting the effect of a special verdict, it may refuse to allow the appeal, may order the conclusion to be recorded that appears to it to be required by the verdict, and may pass a sentence that is warranted in law in substitution for the sentence passed by the trial court." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_c.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_c, lookup] <;> grind

end CC_686_1_c

namespace CC_686_1_d

structure Findings where
  p1 : Bool -- the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is hearing an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_d.statement =
      "On the hearing of an appeal against a conviction or against a verdict that the appellant is unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may set aside a conviction and find the appellant unfit to stand trial or not criminally responsible on account of mental disorder, and may exercise any of the powers of the trial court conferred by or referred to in s. 672.45 in any manner deemed appropriate to the court of appeal in the circumstances." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_d.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_1_d, lookup] <;> grind

end CC_686_1_d

namespace CC_686_2

structure Findings where
  p1 : Bool -- the court of appeal allows an appeal under s. 686(1)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal allows an appeal under s. 686(1)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_2.statement =
      "Where a court of appeal allows an appeal under s. 686(1)(a), it must quash the conviction and either direct a judgment or verdict of acquittal to be entered or order a new trial." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_2.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_2, lookup] <;> grind

end CC_686_2

namespace CC_686_3

structure Findings where
  p1 : Bool -- the court of appeal dismisses an appeal under s. 686(1)(b)(i)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal dismisses an appeal under s. 686(1)(b)(i)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_3.statement =
      "Where a court of appeal dismisses an appeal under s. 686(1)(b)(i), it may substitute the verdict that in its opinion should have been found and either affirm the sentence passed by the trial court or impose a sentence that is warranted in law or remit the matter to the trial court and direct the trial court to impose a sentence that is warranted in law." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_3.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_3, lookup] <;> grind

end CC_686_3

namespace CC_686_4_a

structure Findings where
  p1 : Bool -- the appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_a.statement =
      "If an appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may dismiss the appeal." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_a.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_a, lookup] <;> grind

end CC_686_4_a

namespace CC_686_4_b_i

structure Findings where
  p1 : Bool -- the appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_i.statement =
      "If an appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder, the court of appeal may allow the appeal, set aside the verdict and order a new trial." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_i.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_i.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_i, lookup] <;> grind

end CC_686_4_b_i

namespace CC_686_4_b_ii

structure Findings where
  p1 : Bool -- the appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder
  p2 : Bool -- the verdict is not that of a court composed of a judge and jury
  p3 : Bool -- in the opinion of the court of appeal the accused should have been found guilty of the offence but for the error in law (the English; the French has no "but for the error in law")

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder" then x.p1 else
  if label = "the verdict is not that of a court composed of a judge and jury" then x.p2 else
  if label = "in the opinion of the court of appeal the accused should have been found guilty of the offence but for the error in law (the English; the French has no \"but for the error in law\")" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_ii.statement =
      "If an appeal is from an acquittal or from a verdict that the appellant or respondent was unfit to stand trial or not criminally responsible on account of mental disorder, and the verdict is not that of a court composed of a judge and jury, the court of appeal may allow the appeal, set aside the verdict, enter a verdict of guilty with respect to the offence of which, in its opinion, the accused should have been found guilty but for the error in law, and either pass a sentence that is warranted in law or remit the matter to the trial court and direct it to impose a sentence that is warranted in law. The French text has no equivalent of \"but for the error in law\" (it says only the offence of which, in the court's opinion, the accused should have been found guilty); the rule keeps the English limit as the narrower meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_ii.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_4_b_ii, lookup] <;> grind

end CC_686_4_b_ii

namespace CC_686_5_a

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the court of appeal orders a new trial under Part XXI
  p3 : Bool -- the accused, in the notice of appeal or notice of application for leave to appeal, requested that the new trial, if ordered, be held before a court composed of a judge and jury

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the court of appeal orders a new trial under Part XXI" then x.p2 else
  if label = "the accused, in the notice of appeal or notice of application for leave to appeal, requested that the new trial, if ordered, be held before a court composed of a judge and jury" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_a.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the court of appeal orders a new trial under Part XXI, and the accused in the notice of appeal or notice of application for leave to appeal requested that the new trial, if ordered, be held before a court composed of a judge and jury, the new trial is held accordingly." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_a.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_a, lookup] <;> grind

end CC_686_5_a

namespace CC_686_5_b

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the court of appeal orders a new trial under Part XXI
  p3 : Bool -- the accused, in the notice of appeal or notice of application for leave to appeal, did not request that the new trial, if ordered, be held before a court composed of a judge and jury
  p4 : Bool -- the court of appeal has not directed that the new trial be held before the judge or provincial court judge who tried the accused in the first instance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the court of appeal orders a new trial under Part XXI" then x.p2 else
  if label = "the accused, in the notice of appeal or notice of application for leave to appeal, did not request that the new trial, if ordered, be held before a court composed of a judge and jury" then x.p3 else
  if label = "the court of appeal has not directed that the new trial be held before the judge or provincial court judge who tried the accused in the first instance" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_b.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the court of appeal orders a new trial under Part XXI, and the accused did not request in the notice of appeal or notice of application for leave to appeal that the new trial be held before a court composed of a judge and jury, the new trial is, without further election by the accused, held before a judge or provincial court judge, as the case may be, acting under Part XIX, other than the one who tried the accused in the first instance, unless the court of appeal directs that it be held before the judge or provincial court judge who tried the accused in the first instance." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_b.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_b, lookup] <;> grind

end CC_686_5_b

namespace CC_686_5_c

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the court of appeal orders a new trial under Part XXI
  p3 : Bool -- the court of appeal orders that the new trial be held before a court composed of a judge and jury

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the court of appeal orders a new trial under Part XXI" then x.p2 else
  if label = "the court of appeal orders that the new trial be held before a court composed of a judge and jury" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_c.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the court of appeal orders that the new trial be held before a court composed of a judge and jury, the new trial is commenced by an indictment in writing setting forth the offence in respect of which the new trial was ordered." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_c.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_c, lookup] <;> grind

end CC_686_5_c

namespace CC_686_5_d

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the court of appeal orders a new trial under Part XXI
  p3 : Bool -- the conviction against which the accused appealed was for an offence mentioned in s. 553
  p4 : Bool -- the conviction was made by a provincial court judge
  p5 : Bool -- the court of appeal has not directed that the new trial be held before the provincial court judge who tried the accused in the first instance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the court of appeal orders a new trial under Part XXI" then x.p2 else
  if label = "the conviction against which the accused appealed was for an offence mentioned in s. 553" then x.p3 else
  if label = "the conviction was made by a provincial court judge" then x.p4 else
  if label = "the court of appeal has not directed that the new trial be held before the provincial court judge who tried the accused in the first instance" then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_d.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the court of appeal orders a new trial under Part XXI, and the conviction appealed against was for an offence mentioned in s. 553 and was made by a provincial court judge, the new trial is held, notwithstanding s. 686(5)(a), before a provincial court judge acting under Part XIX other than the one who tried the accused in the first instance, unless the court of appeal directs that it be held before the provincial court judge who tried the accused in the first instance." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_d.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_d, lookup] <;> grind

end CC_686_5_d

namespace CC_686_5_01_a

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the Court of Appeal of Nunavut orders a new trial under Part XXI
  p3 : Bool -- the accused, in the notice of appeal or notice of application for leave to appeal, requested that the new trial, if ordered, be held before a court composed of a judge and jury

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the Court of Appeal of Nunavut orders a new trial under Part XXI" then x.p2 else
  if label = "the accused, in the notice of appeal or notice of application for leave to appeal, requested that the new trial, if ordered, be held before a court composed of a judge and jury" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_a.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the Court of Appeal of Nunavut orders a new trial under Part XXI, and the accused in the notice of appeal or notice of application for leave to appeal requested that the new trial, if ordered, be held before a court composed of a judge and jury, the new trial is held accordingly." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_a.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_a, lookup] <;> grind

end CC_686_5_01_a

namespace CC_686_5_01_b

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the Court of Appeal of Nunavut orders a new trial under Part XXI
  p3 : Bool -- the accused, in the notice of appeal or notice of application for leave to appeal, did not request that the new trial, if ordered, be held before a court composed of a judge and jury
  p4 : Bool -- the Court of Appeal of Nunavut has not directed that the new trial be held before the judge who tried the accused in the first instance (the English; the French says only unless the court of appeal orders otherwise)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the Court of Appeal of Nunavut orders a new trial under Part XXI" then x.p2 else
  if label = "the accused, in the notice of appeal or notice of application for leave to appeal, did not request that the new trial, if ordered, be held before a court composed of a judge and jury" then x.p3 else
  if label = "the Court of Appeal of Nunavut has not directed that the new trial be held before the judge who tried the accused in the first instance (the English; the French says only unless the court of appeal orders otherwise)" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_b.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the Court of Appeal of Nunavut orders a new trial under Part XXI, and the accused did not request in the notice of appeal or notice of application for leave to appeal that the new trial be held before a court composed of a judge and jury, the new trial is, without further election by the accused and without a preliminary inquiry, held before a judge acting under Part XIX other than a judge who tried the accused in the first instance, unless the Court of Appeal of Nunavut directs that it be held before the judge who tried the accused in the first instance. The French text says only \"sauf ordonnance contraire de la cour d'appel\" (unless the court of appeal orders otherwise); the rule keeps the English direction to the original judge as the narrower meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_b.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_b, lookup] <;> grind

end CC_686_5_01_b

namespace CC_686_5_01_c

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the Court of Appeal of Nunavut orders a new trial under Part XXI
  p3 : Bool -- the Court of Appeal of Nunavut orders that the new trial be held before a court composed of a judge and jury

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the Court of Appeal of Nunavut orders a new trial under Part XXI" then x.p2 else
  if label = "the Court of Appeal of Nunavut orders that the new trial be held before a court composed of a judge and jury" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_c.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the Court of Appeal of Nunavut orders that the new trial be held before a court composed of a judge and jury, the new trial is commenced by an indictment in writing setting forth the offence in respect of which the new trial was ordered." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_c.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_c, lookup] <;> grind

end CC_686_5_01_c

namespace CC_686_5_01_d

structure Findings where
  p1 : Bool -- an appeal is taken in respect of proceedings under Part XIX
  p2 : Bool -- the Court of Appeal of Nunavut orders a new trial under Part XXI
  p3 : Bool -- the conviction against which the accused appealed was for an indictable offence mentioned in s. 553
  p4 : Bool -- the Court of Appeal of Nunavut has not directed that the new trial be held before the judge who tried the accused in the first instance (the English; the French says only unless the court of appeal orders otherwise)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken in respect of proceedings under Part XIX" then x.p1 else
  if label = "the Court of Appeal of Nunavut orders a new trial under Part XXI" then x.p2 else
  if label = "the conviction against which the accused appealed was for an indictable offence mentioned in s. 553" then x.p3 else
  if label = "the Court of Appeal of Nunavut has not directed that the new trial be held before the judge who tried the accused in the first instance (the English; the French says only unless the court of appeal orders otherwise)" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_d.statement =
      "If an appeal is taken in respect of proceedings under Part XIX and the Court of Appeal of Nunavut orders a new trial under Part XXI, and the conviction appealed against was for an indictable offence mentioned in s. 553, the new trial is held, despite s. 686(5.01)(a), before a judge acting under Part XIX other than the judge who tried the accused in the first instance, unless the Court of Appeal of Nunavut directs that it be held before the judge who tried the accused in the first instance. The French text says only \"sauf ordonnance contraire de la Cour d'appel\" (unless the Court of Appeal orders otherwise); the rule keeps the English direction to the original judge as the narrower meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_d.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_01_d, lookup] <;> grind

end CC_686_5_01_d

namespace CC_686_5_1_a

structure Findings where
  p1 : Bool -- a new trial ordered by the court of appeal is to be held before a court composed of a judge and jury
  p2 : Bool -- the prosecutor consents

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a new trial ordered by the court of appeal is to be held before a court composed of a judge and jury" then x.p1 else
  if label = "the prosecutor consents" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_a.statement =
      "If a new trial ordered by the court of appeal is to be held before a court composed of a judge and jury, the accused may, with the consent of the prosecutor, elect to have the trial heard before a judge without a jury or a provincial court judge." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_a.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_a, lookup] <;> grind

end CC_686_5_1_a

namespace CC_686_5_1_b

structure Findings where
  p1 : Bool -- the accused elects under s. 686(5.1)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused elects under s. 686(5.1)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_b.statement =
      "An election under s. 686(5.1)(a) is deemed to be a re-election within the meaning of s. 561(5)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_b.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_b, lookup] <;> grind

end CC_686_5_1_b

namespace CC_686_5_1_c

structure Findings where
  p1 : Bool -- the accused elects under s. 686(5.1)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused elects under s. 686(5.1)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_c.statement =
      "Section 561(5) applies, with such modifications as the circumstances require, to an election under s. 686(5.1)(a)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_c.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_1_c, lookup] <;> grind

end CC_686_5_1_c

namespace CC_686_5_2_ELECT

structure Findings where
  p1 : Bool -- a new trial ordered by the Court of Appeal of Nunavut is to be held before a court composed of a judge and jury
  p2 : Bool -- the prosecutor consents

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a new trial ordered by the Court of Appeal of Nunavut is to be held before a court composed of a judge and jury" then x.p1 else
  if label = "the prosecutor consents" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_ELECT.statement =
      "If a new trial ordered by the Court of Appeal of Nunavut is to be held before a court composed of a judge and jury, the accused may, with the consent of the prosecutor, elect to have the trial heard before a judge without a jury." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_ELECT.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_ELECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_ELECT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_ELECT.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_ELECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_ELECT, lookup] <;> grind

end CC_686_5_2_ELECT

namespace CC_686_5_2_DEEM

structure Findings where
  p1 : Bool -- the accused elects under s. 686(5.2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused elects under s. 686(5.2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_DEEM.statement =
      "An election under s. 686(5.2) is deemed to be a re-election within the meaning of s. 561.1(1)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_DEEM.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_DEEM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_DEEM.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_DEEM.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_DEEM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_DEEM, lookup] <;> grind

end CC_686_5_2_DEEM

namespace CC_686_5_2_APPLY

structure Findings where
  p1 : Bool -- the accused elects under s. 686(5.2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused elects under s. 686(5.2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_APPLY.statement =
      "Section 561.1(6) applies, with any modifications that the circumstances require, to an election under s. 686(5.2)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_APPLY.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_APPLY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_APPLY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_APPLY.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_APPLY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_5_2_APPLY, lookup] <;> grind

end CC_686_5_2_APPLY

namespace CC_686_6

structure Findings where
  p1 : Bool -- the court of appeal allows an appeal against a verdict that the accused is unfit to stand trial

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal allows an appeal against a verdict that the accused is unfit to stand trial" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_6.statement =
      "Where a court of appeal allows an appeal against a verdict that the accused is unfit to stand trial, it must, subject to s. 686(7), order a new trial." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_6.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_6, lookup] <;> grind

end CC_686_6

namespace CC_686_7

structure Findings where
  p1 : Bool -- the verdict that the accused is unfit to stand trial was returned after the close of the case for the prosecution
  p2 : Bool -- the court of appeal is of the opinion that the accused should have been acquitted at the close of the case for the prosecution

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the verdict that the accused is unfit to stand trial was returned after the close of the case for the prosecution" then x.p1 else
  if label = "the court of appeal is of the opinion that the accused should have been acquitted at the close of the case for the prosecution" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_7.statement =
      "Where the verdict that the accused is unfit to stand trial was returned after the close of the case for the prosecution, the court of appeal may, notwithstanding that the verdict is proper, if it is of the opinion that the accused should have been acquitted at the close of the case for the prosecution, allow the appeal, set aside the verdict and direct a judgment or verdict of acquittal to be entered." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_7.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_7, lookup] <;> grind

end CC_686_7

namespace CC_686_8

structure Findings where
  p1 : Bool -- the court of appeal exercises a power conferred by s. 686(2), (4), (6) or (7)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal exercises a power conferred by s. 686(2), (4), (6) or (7)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_8.statement =
      "Where a court of appeal exercises any of the powers conferred by s. 686(2), (4), (6) or (7), it may make any order, in addition, that justice requires." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_8.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_686_8, lookup] <;> grind

end CC_686_8

namespace CC_687_1

structure Findings where
  p1 : Bool -- an appeal is taken against sentence
  p2 : Bool -- the sentence is not one fixed by law

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken against sentence" then x.p1 else
  if label = "the sentence is not one fixed by law" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1.statement =
      "Where an appeal is taken against sentence, the court of appeal must, unless the sentence is one fixed by law, consider the fitness of the sentence appealed against." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1, lookup] <;> grind

end CC_687_1

namespace CC_687_1_a

structure Findings where
  p1 : Bool -- an appeal is taken against sentence
  p2 : Bool -- the varied sentence is within the limits prescribed by law for the offence of which the accused was convicted

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken against sentence" then x.p1 else
  if label = "the varied sentence is within the limits prescribed by law for the offence of which the accused was convicted" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_a.statement =
      "Where an appeal is taken against sentence, the court of appeal may, on such evidence, if any, as it thinks fit to require or to receive, vary the sentence within the limits prescribed by law for the offence of which the accused was convicted." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_a.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_a, lookup] <;> grind

end CC_687_1_a

namespace CC_687_1_b

structure Findings where
  p1 : Bool -- an appeal is taken against sentence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken against sentence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_b.statement =
      "Where an appeal is taken against sentence, the court of appeal may, on such evidence, if any, as it thinks fit to require or to receive, dismiss the appeal." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_b.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_1_b, lookup] <;> grind

end CC_687_1_b

namespace CC_687_2

structure Findings where
  p1 : Bool -- the judgment of the court of appeal varies the sentence of an accused who was convicted

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judgment of the court of appeal varies the sentence of an accused who was convicted" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_2.statement =
      "A judgment of a court of appeal that varies the sentence of an accused who was convicted has the same force and effect as if it were a sentence passed by the trial court." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_2.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_687_2, lookup] <;> grind

end CC_687_2

namespace CC_688_1

structure Findings where
  p1 : Bool -- the appellant is in custody
  p2 : Bool -- the appellant wishes to be present
  p3 : Bool -- the appellant is not represented by counsel, or the appeal is not on a ground involving a question of law alone, or rules of court provide that the appellant is entitled to be present, or the court of appeal or a judge of that court has given the appellant leave to be present

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody" then x.p1 else
  if label = "the appellant wishes to be present" then x.p2 else
  if label = "the appellant is not represented by counsel, or the appeal is not on a ground involving a question of law alone, or rules of court provide that the appellant is entitled to be present, or the court of appeal or a judge of that court has given the appellant leave to be present" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_1.statement =
      "An appellant who is in custody is entitled, if the appellant wishes, to be present at the hearing of the appeal. Under s. 688(2)(a), an appellant who is represented by counsel is not so entitled where the appeal is on a ground involving a question of law alone, unless rules of court provide that the appellant is entitled to be present or the court of appeal or a judge of that court gives the appellant leave to be present." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_1.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_1, lookup] <;> grind

end CC_688_1

namespace CC_688_2_a

structure Findings where
  p1 : Bool -- the appellant is in custody and is represented by counsel
  p2 : Bool -- the proceeding is the hearing of the appeal
  p3 : Bool -- the appeal is on a ground involving a question of law alone
  p4 : Bool -- rules of court do not provide that the appellant is entitled to be present
  p5 : Bool -- the court of appeal or a judge of that court has not given the appellant leave to be present

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody and is represented by counsel" then x.p1 else
  if label = "the proceeding is the hearing of the appeal" then x.p2 else
  if label = "the appeal is on a ground involving a question of law alone" then x.p3 else
  if label = "rules of court do not provide that the appellant is entitled to be present" then x.p4 else
  if label = "the court of appeal or a judge of that court has not given the appellant leave to be present" then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_a.statement =
      "An appellant who is in custody and is represented by counsel is not entitled to be present at the hearing of the appeal where the appeal is on a ground involving a question of law alone, unless rules of court provide that the appellant is entitled to be present or the court of appeal or a judge of that court gives the appellant leave to be present." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_a.kind with
    | .exemption => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_a, lookup] <;> grind

end CC_688_2_a

namespace CC_688_2_b

structure Findings where
  p1 : Bool -- the appellant is in custody and is represented by counsel
  p2 : Bool -- the proceeding is an application for leave to appeal
  p3 : Bool -- rules of court do not provide that the appellant is entitled to be present
  p4 : Bool -- the court of appeal or a judge of that court has not given the appellant leave to be present

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody and is represented by counsel" then x.p1 else
  if label = "the proceeding is an application for leave to appeal" then x.p2 else
  if label = "rules of court do not provide that the appellant is entitled to be present" then x.p3 else
  if label = "the court of appeal or a judge of that court has not given the appellant leave to be present" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_b.statement =
      "An appellant who is in custody and is represented by counsel is not entitled to be present on an application for leave to appeal, unless rules of court provide that the appellant is entitled to be present or the court of appeal or a judge of that court gives the appellant leave to be present." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_b.kind with
    | .exemption => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_b, lookup] <;> grind

end CC_688_2_b

namespace CC_688_2_c

structure Findings where
  p1 : Bool -- the appellant is in custody and is represented by counsel
  p2 : Bool -- the proceedings are preliminary or incidental to an appeal
  p3 : Bool -- rules of court do not provide that the appellant is entitled to be present
  p4 : Bool -- the court of appeal or a judge of that court has not given the appellant leave to be present

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody and is represented by counsel" then x.p1 else
  if label = "the proceedings are preliminary or incidental to an appeal" then x.p2 else
  if label = "rules of court do not provide that the appellant is entitled to be present" then x.p3 else
  if label = "the court of appeal or a judge of that court has not given the appellant leave to be present" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_c.statement =
      "An appellant who is in custody and is represented by counsel is not entitled to be present on any proceedings that are preliminary or incidental to an appeal, unless rules of court provide that the appellant is entitled to be present or the court of appeal or a judge of that court gives the appellant leave to be present." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_c.kind with
    | .exemption => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_c, lookup] <;> grind

end CC_688_2_c

namespace CC_688_2_LEAVE

structure Findings where
  p1 : Bool -- the appellant is in custody and is represented by counsel
  p2 : Bool -- the proceeding is the hearing of an appeal on a ground involving a question of law alone, an application for leave to appeal, or proceedings preliminary or incidental to an appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody and is represented by counsel" then x.p1 else
  if label = "the proceeding is the hearing of an appeal on a ground involving a question of law alone, an application for leave to appeal, or proceedings preliminary or incidental to an appeal" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_LEAVE.statement =
      "The court of appeal or a judge of that court may give an appellant who is in custody and is represented by counsel leave to be present at a proceeding listed in s. 688(2)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_LEAVE.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_LEAVE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_LEAVE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_LEAVE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_LEAVE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_LEAVE, lookup] <;> grind

end CC_688_2_LEAVE

namespace CC_688_2_1_a

structure Findings where
  p1 : Bool -- the appellant is in custody and is entitled to be present at the proceedings on the appeal
  p2 : Bool -- the proceeding is an application for leave to appeal or proceedings preliminary or incidental to an appeal
  p3 : Bool -- the technological means is satisfactory to the court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody and is entitled to be present at the proceedings on the appeal" then x.p1 else
  if label = "the proceeding is an application for leave to appeal or proceedings preliminary or incidental to an appeal" then x.p2 else
  if label = "the technological means is satisfactory to the court" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_a.statement =
      "In the case of an appellant who is in custody and is entitled to be present at any proceedings on an appeal, the court may order that, instead of appearing in person at an application for leave to appeal or at any proceedings preliminary or incidental to an appeal, the appellant appear by audioconference or videoconference, if the technological means is satisfactory to the court." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_a.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_a, lookup] <;> grind

end CC_688_2_1_a

namespace CC_688_2_1_b

structure Findings where
  p1 : Bool -- the appellant is in custody and is entitled to be present at the proceedings on the appeal
  p2 : Bool -- the proceeding is the hearing of the appeal
  p3 : Bool -- the appellant has access to legal advice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant is in custody and is entitled to be present at the proceedings on the appeal" then x.p1 else
  if label = "the proceeding is the hearing of the appeal" then x.p2 else
  if label = "the appellant has access to legal advice" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_b.statement =
      "In the case of an appellant who is in custody and is entitled to be present at any proceedings on an appeal, the court may order that, instead of appearing in person at the hearing of the appeal, the appellant appear by closed-circuit television or videoconference, if the appellant has access to legal advice." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_b.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_2_1_b, lookup] <;> grind

end CC_688_2_1_b

namespace CC_688_3_a

structure Findings where
  hasAppellant : Bool
  hasWrittenCaseAndArgument : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_a.statement =
      "An appellant may present the appellant's case on appeal and argument in writing instead of orally." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_a.kind with
    | .permission => (if x.hasAppellant then x.hasWrittenCaseAndArgument else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_a.Findings) : Prop :=
  (x.hasAppellant = true) ∧ (x.hasWrittenCaseAndArgument = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_a] <;> grind

end CC_688_3_a

namespace CC_688_3_b

structure Findings where
  p1 : Bool -- the appellant presents the case on appeal or argument in writing instead of orally

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant presents the case on appeal or argument in writing instead of orally" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_b.statement =
      "The court of appeal must consider any case or argument that an appellant presents in writing under s. 688(3)." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_b.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_3_b, lookup] <;> grind

end CC_688_3_b

namespace CC_688_4

structure Findings where
  p1 : Bool -- the court of appeal is exercising its power to impose sentence
  p2 : Bool -- the appellant is not present

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal is exercising its power to impose sentence" then x.p1 else
  if label = "the appellant is not present" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_4.statement =
      "Section 688(4) preserves a court of appeal's power to impose sentence, including under ss. 686(1)(c), 686(3)(b), 686(4)(b)(ii) and 687(1)(a): the court may exercise it even though the appellant is not present." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_4.kind with
    | .saving => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_688_4, lookup] <;> grind

end CC_688_4

namespace CC_689_1_a

structure Findings where
  p1 : Bool -- the trial court makes an order for compensation or for the restitution of property under s. 738 or 739, or an order of forfeiture of property under s. 164.2(1) or 462.37(1) or (2.01)
  p2 : Bool -- the accused has not waived an appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the trial court makes an order for compensation or for the restitution of property under s. 738 or 739, or an order of forfeiture of property under s. 164.2(1) or 462.37(1) or (2.01)" then x.p1 else
  if label = "the accused has not waived an appeal" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_a.statement =
      "If the trial court makes an order for compensation or for the restitution of property under s. 738 or 739 or an order of forfeiture of property under s. 164.2(1) or 462.37(1) or (2.01), the operation of the order is suspended until the expiration of the period prescribed by rules of court for giving notice of appeal or notice of application for leave to appeal, unless the accused waives an appeal." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_a.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_a, lookup] <;> grind

end CC_689_1_a

namespace CC_689_1_b

structure Findings where
  p1 : Bool -- the trial court makes an order for compensation or for the restitution of property under s. 738 or 739, or an order of forfeiture of property under s. 164.2(1) or 462.37(1) or (2.01)
  p2 : Bool -- an appeal is taken or an application for leave to appeal is made

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the trial court makes an order for compensation or for the restitution of property under s. 738 or 739, or an order of forfeiture of property under s. 164.2(1) or 462.37(1) or (2.01)" then x.p1 else
  if label = "an appeal is taken or an application for leave to appeal is made" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_b.statement =
      "If the trial court makes an order for compensation or for the restitution of property under s. 738 or 739 or an order of forfeiture of property under s. 164.2(1) or 462.37(1) or (2.01), and an appeal is taken or an application for leave to appeal is made, the operation of the order is suspended until the appeal or application has been determined." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_b.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_1_b, lookup] <;> grind

end CC_689_1_b

namespace CC_689_2

structure Findings where
  p1 : Bool -- the trial court made an order with respect to compensation or the restitution of property

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the trial court made an order with respect to compensation or the restitution of property" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_2.statement =
      "The court of appeal may by order annul or vary an order made by the trial court with respect to compensation or the restitution of property, within the limits prescribed by the provision under which the trial court made the order, whether or not the conviction is quashed." then
    match CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_2.kind with
    | .power => CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictablePowers.rule_CC_689_2, lookup] <;> grind

end CC_689_2

end CaLaw.Semantics.CcAppealsIndictablePowersMeaning

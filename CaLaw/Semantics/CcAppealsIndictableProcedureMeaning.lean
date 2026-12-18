import CaLaw.Rules.CcAppealsIndictableProcedure

/-! cc-appeals-indictable-procedure. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAppealsIndictableProcedureMeaning
open CaLaw.Rules

namespace CC_679_1_a

structure Findings where
  p1 : Bool -- the appeal is to the court of appeal against conviction
  p2 : Bool -- the appellant has given notice of appeal or, where leave is required, notice of the application for leave to appeal under s. 678

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is to the court of appeal against conviction" then x.p1 else
  if label = "the appellant has given notice of appeal or, where leave is required, notice of the application for leave to appeal under s. 678" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_a.statement =
      "A judge of the court of appeal may, in accordance with s. 679, release an appellant from custody pending the determination of the appellant's appeal to the court of appeal against conviction, if the appellant has given notice of appeal or, where leave is required, notice of the application for leave to appeal under s. 678." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_a.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_a, lookup] <;> grind

end CC_679_1_a

namespace CC_679_1_b

structure Findings where
  p1 : Bool -- the appeal is to the court of appeal against sentence only
  p2 : Bool -- the appellant has been granted leave to appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is to the court of appeal against sentence only" then x.p1 else
  if label = "the appellant has been granted leave to appeal" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_b.statement =
      "A judge of the court of appeal may, in accordance with s. 679, release an appellant from custody pending the determination of the appellant's appeal to the court of appeal against sentence only, if the appellant has been granted leave to appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_b.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_b, lookup] <;> grind

end CC_679_1_b

namespace CC_679_1_c

structure Findings where
  p1 : Bool -- the appeal or application for leave to appeal is to the Supreme Court of Canada
  p2 : Bool -- the appellant has filed and served the notice of appeal or, where leave is required, the application for leave to appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal or application for leave to appeal is to the Supreme Court of Canada" then x.p1 else
  if label = "the appellant has filed and served the notice of appeal or, where leave is required, the application for leave to appeal" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_c.statement =
      "A judge of the court of appeal may, in accordance with s. 679, release an appellant from custody pending the determination of an appeal or an application for leave to appeal to the Supreme Court of Canada, if the appellant has filed and served the notice of appeal or, where leave is required, the application for leave to appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_c.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_1_c, lookup] <;> grind

end CC_679_1_c

namespace CC_679_2

structure Findings where
  p1 : Bool -- the appellant applies to a judge of the court of appeal to be released pending the determination of the appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appellant applies to a judge of the court of appeal to be released pending the determination of the appeal" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_2.statement =
      "An appellant who applies to a judge of the court of appeal to be released pending the determination of the appeal must give written notice of the application to the prosecutor or to such other person as a judge of the court of appeal directs." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_2.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_2, lookup] <;> grind

end CC_679_2

namespace CC_679_3

structure Findings where
  p1 : Bool -- the appeal is one referred to in s. 679(1)(a) or (c)
  p2 : Bool -- the appellant establishes that the appeal or application for leave to appeal is not frivolous
  p3 : Bool -- the appellant establishes that the appellant will surrender into custody in accordance with the terms of the order
  p4 : Bool -- the appellant establishes that the appellant's detention is not necessary in the public interest

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is one referred to in s. 679(1)(a) or (c)" then x.p1 else
  if label = "the appellant establishes that the appeal or application for leave to appeal is not frivolous" then x.p2 else
  if label = "the appellant establishes that the appellant will surrender into custody in accordance with the terms of the order" then x.p3 else
  if label = "the appellant establishes that the appellant's detention is not necessary in the public interest" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_3.statement =
      "In an appeal referred to in s. 679(1)(a) or (c), a judge of the court of appeal may order that the appellant be released pending the determination of the appeal if the appellant establishes that the appeal or application for leave to appeal is not frivolous, that the appellant will surrender into custody in accordance with the terms of the order, and that the appellant's detention is not necessary in the public interest." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_3.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_3, lookup] <;> grind

end CC_679_3

namespace CC_679_4

structure Findings where
  p1 : Bool -- the appeal is one referred to in s. 679(1)(b)
  p2 : Bool -- the appellant establishes that the appeal has sufficient merit that, in the circumstances, it would cause unnecessary hardship if the appellant were detained in custody
  p3 : Bool -- the appellant establishes that the appellant will surrender into custody in accordance with the terms of the order
  p4 : Bool -- the appellant establishes that the appellant's detention is not necessary in the public interest

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is one referred to in s. 679(1)(b)" then x.p1 else
  if label = "the appellant establishes that the appeal has sufficient merit that, in the circumstances, it would cause unnecessary hardship if the appellant were detained in custody" then x.p2 else
  if label = "the appellant establishes that the appellant will surrender into custody in accordance with the terms of the order" then x.p3 else
  if label = "the appellant establishes that the appellant's detention is not necessary in the public interest" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_4.statement =
      "In an appeal referred to in s. 679(1)(b), a judge of the court of appeal may order that the appellant be released pending the determination of the appeal or until otherwise ordered by a judge of the court of appeal if the appellant establishes that the appeal has sufficient merit that, in the circumstances, it would cause unnecessary hardship if the appellant were detained in custody, that the appellant will surrender into custody in accordance with the terms of the order, and that the appellant's detention is not necessary in the public interest." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_4.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_4, lookup] <;> grind

end CC_679_4

namespace CC_679_5

structure Findings where
  p1 : Bool -- the judge of the court of appeal does not refuse the appellant's application for release

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge of the court of appeal does not refuse the appellant's application for release" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5.statement =
      "If the judge of the court of appeal does not refuse the appellant's application for release, the judge must make a release order referred to in s. 515, whose form may be adapted to suit the circumstances, and which must include a condition that the accused surrender into custody in accordance with the order." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5, lookup] <;> grind

end CC_679_5

namespace CC_679_5_1

structure Findings where
  p1 : Bool -- a release order has been made under s. 679(5)
  p2 : Bool -- the appellant complies with the release order

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a release order has been made under s. 679(5)" then x.p1 else
  if label = "the appellant complies with the release order" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5_1.statement =
      "The person having the custody of the appellant must immediately release the appellant if the appellant complies with the release order." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5_1.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_5_1, lookup] <;> grind

end CC_679_5_1

namespace CC_679_6

structure Findings where
  p1 : Bool -- the proceedings are under s. 679

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under s. 679" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_6.statement =
      "Sections 495.1, 512.3 and 524 apply, with any modifications that the circumstances require, in respect of any proceedings under s. 679." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_6.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_6, lookup] <;> grind

end CC_679_6

namespace CC_679_7

structure Findings where
  p1 : Bool -- the Minister of Justice gives a direction or makes a reference under s. 696.3 with respect to the person

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the Minister of Justice gives a direction or makes a reference under s. 696.3 with respect to the person" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7.statement =
      "If the Minister of Justice gives a direction or makes a reference under s. 696.3 with respect to a person, s. 679 applies to the release or detention of that person pending the hearing and determination of the reference as though that person were an appellant in an appeal described in s. 679(1)(a)." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7, lookup] <;> grind

end CC_679_7

namespace CC_679_7_1

structure Findings where
  p1 : Bool -- the court of appeal or the Supreme Court of Canada orders a new trial with respect to the person

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal or the Supreme Court of Canada orders a new trial with respect to the person" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1.statement =
      "If the court of appeal or the Supreme Court of Canada orders a new trial with respect to a person, s. 515 or s. 522 applies to the release or detention of that person pending the new trial as though that person were charged with the offence for the first time. The English says \"pending the new trial or new hearing\" and \"section 515 or 522, as the case may be\"; the enacted French has neither phrase (it applies the interim release and detention regime of ss. 515 and 522, \"le régime de mise en liberté ou de détention provisoire\"), so the rule encodes release or detention pending the new trial, the meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1, lookup] <;> grind

end CC_679_7_1

namespace CC_679_7_1_JUDGE

structure Findings where
  p1 : Bool -- the court of appeal or the Supreme Court of Canada orders a new trial with respect to the person
  p2 : Bool -- s. 515 or s. 522 applies under s. 679(7.1) to the release or detention of the person pending the new trial (the English adds "or new hearing"; the enacted French has no such phrase)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court of appeal or the Supreme Court of Canada orders a new trial with respect to the person" then x.p1 else
  if label = "s. 515 or s. 522 applies under s. 679(7.1) to the release or detention of the person pending the new trial (the English adds \"or new hearing\"; the enacted French has no such phrase)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1_JUDGE.statement =
      "Where the court of appeal or the Supreme Court of Canada orders a new trial with respect to a person and s. 515 or s. 522 applies under s. 679(7.1) to the release or detention of that person pending the new trial, the powers of a justice under s. 515 or of a judge under s. 522 are exercised by a judge of the court of appeal. The English says \"pending the new trial or new hearing\" and \"section 515 or 522, as the case may be\"; the enacted French has neither phrase (it applies the interim release and detention regime of ss. 515 and 522, \"le régime de mise en liberté ou de détention provisoire\"), so the rule encodes release or detention pending the new trial, the meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1_JUDGE.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1_JUDGE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1_JUDGE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1_JUDGE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1_JUDGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_7_1_JUDGE, lookup] <;> grind

end CC_679_7_1_JUDGE

namespace CC_679_8

structure Findings where
  p1 : Bool -- the application for leave to appeal or the appeal is to the Supreme Court of Canada in summary conviction proceedings

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the application for leave to appeal or the appeal is to the Supreme Court of Canada in summary conviction proceedings" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_8.statement =
      "Section 679 applies to applications for leave to appeal and appeals to the Supreme Court of Canada in summary conviction proceedings." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_8.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_8, lookup] <;> grind

end CC_679_8

namespace CC_679_10

structure Findings where
  p1 : Bool -- for a judge of the court of appeal: on the application of an appellant the judge does not make an order under s. 679(5), or the judge cancels an order previously made under s. 679
  p2 : Bool -- for a judge of the Supreme Court of Canada: the appellant applies in an appeal to that Court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "for a judge of the court of appeal: on the application of an appellant the judge does not make an order under s. 679(5), or the judge cancels an order previously made under s. 679" then x.p1 else
  if label = "for a judge of the Supreme Court of Canada: the appellant applies in an appeal to that Court" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_10.statement =
      "A judge of the court of appeal who, on the application of an appellant, does not make an order under s. 679(5) or cancels an order previously made under s. 679, or a judge of the Supreme Court of Canada on application by an appellant in an appeal to that Court, may give the directions the judge thinks necessary for expediting the hearing of the appeal, the new trial or new hearing, or the hearing of the reference." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_10.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_10.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_10.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_10.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_679_10, lookup] <;> grind

end CC_679_10

namespace CC_680_1_a

structure Findings where
  p1 : Bool -- the chief justice or acting chief justice of the court of appeal directs the review
  p2 : Bool -- the decision is one made by a judge under s. 522, one made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or one made by a judge of the court of appeal under s. 320.25 or 679
  p3 : Bool -- the court of appeal does not confirm the decision

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the chief justice or acting chief justice of the court of appeal directs the review" then x.p1 else
  if label = "the decision is one made by a judge under s. 522, one made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or one made by a judge of the court of appeal under s. 320.25 or 679" then x.p2 else
  if label = "the court of appeal does not confirm the decision" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_a.statement =
      "On the direction of the chief justice or acting chief justice of the court of appeal, the court of appeal may review a decision made by a judge under s. 522, a decision made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or a decision made by a judge of the court of appeal under s. 320.25 or 679, and, if it does not confirm the decision, may vary the decision." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_a.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_a, lookup] <;> grind

end CC_680_1_a

namespace CC_680_1_b

structure Findings where
  p1 : Bool -- the chief justice or acting chief justice of the court of appeal directs the review
  p2 : Bool -- the decision is one made by a judge under s. 522, one made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or one made by a judge of the court of appeal under s. 320.25 or 679
  p3 : Bool -- the court of appeal does not confirm the decision

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the chief justice or acting chief justice of the court of appeal directs the review" then x.p1 else
  if label = "the decision is one made by a judge under s. 522, one made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or one made by a judge of the court of appeal under s. 320.25 or 679" then x.p2 else
  if label = "the court of appeal does not confirm the decision" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_b.statement =
      "On the direction of the chief justice or acting chief justice of the court of appeal, the court of appeal may review a decision made by a judge under s. 522, a decision made under s. 524(3) to (5), (6.1) or (6.2) with respect to an accused referred to in s. 524(1)(a), or a decision made by a judge of the court of appeal under s. 320.25 or 679, and, if it does not confirm the decision, may substitute another decision that, in its opinion, should have been made." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_b.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_1_b, lookup] <;> grind

end CC_680_1_b

namespace CC_680_2

structure Findings where
  p1 : Bool -- the parties consent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the parties consent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_2.statement =
      "On consent of the parties, the powers of the court of appeal under s. 680(1) may be exercised by a judge of that court." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_2.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_2, lookup] <;> grind

end CC_680_2

namespace CC_680_3

structure Findings where
  p1 : Bool -- the decision has been varied or substituted under s. 680

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the decision has been varied or substituted under s. 680" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_3.statement =
      "A decision as varied or substituted under s. 680 has effect and may be enforced in all respects as though it were the decision originally made." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_3.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_680_3, lookup] <;> grind

end CC_680_3

namespace CC_682_1

structure Findings where
  p1 : Bool -- an appeal is taken or an application for leave to appeal is made under Part XXI
  p2 : Bool -- the court of appeal or a judge of that court requests the report

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken or an application for leave to appeal is made under Part XXI" then x.p1 else
  if label = "the court of appeal or a judge of that court requests the report" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_1.statement =
      "Where an appeal is taken or an application for leave to appeal is made under Part XXI, the judge or provincial court judge who presided at the trial must, at the request of the court of appeal or a judge of that court and in accordance with rules of court, furnish a report on the case or on any matter relating to the case that is specified in the request." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_1.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_1, lookup] <;> grind

end CC_682_1

namespace CC_682_2

structure Findings where
  p1 : Bool -- an appeal is taken or an application for leave to appeal is made under Part XXI
  p2 : Bool -- a judge of the court of appeal has not dispensed with it by order

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken or an application for leave to appeal is made under Part XXI" then x.p1 else
  if label = "a judge of the court of appeal has not dispensed with it by order" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2.statement =
      "A copy or transcript of the evidence taken at the trial, of any charge to the jury and any objections made to it, and of the reasons for judgment, if any, must be furnished to the court of appeal, except in so far as it is dispensed with by order of a judge of that court." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2, lookup] <;> grind

end CC_682_2

namespace CC_682_2_d

structure Findings where
  p1 : Bool -- an appeal is taken or an application for leave to appeal is made under Part XXI
  p2 : Bool -- a ground for the appeal is based on either of the addresses
  p3 : Bool -- a judge of the court of appeal has not dispensed with it by order

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken or an application for leave to appeal is made under Part XXI" then x.p1 else
  if label = "a ground for the appeal is based on either of the addresses" then x.p2 else
  if label = "a judge of the court of appeal has not dispensed with it by order" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_d.statement =
      "If a ground for the appeal is based on the address of the prosecutor or of the accused, a copy or transcript of the addresses of the prosecutor and the accused must be furnished to the court of appeal, except in so far as it is dispensed with by order of a judge of that court." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_d.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_d, lookup] <;> grind

end CC_682_2_d

namespace CC_682_2_DISPENSE

structure Findings where
  p1 : Bool -- an appeal is taken or an application for leave to appeal is made under Part XXI

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal is taken or an application for leave to appeal is made under Part XXI" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_DISPENSE.statement =
      "A judge of the court of appeal may, by order, dispense in whole or in part with the copy or transcript that s. 682(2) requires to be furnished to the court of appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_DISPENSE.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_DISPENSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_DISPENSE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_DISPENSE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_DISPENSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_2_DISPENSE, lookup] <;> grind

end CC_682_2_DISPENSE

namespace CC_682_4

structure Findings where
  p1 : Bool -- the person is a party to the appeal
  p2 : Bool -- the person pays any charges that are fixed by rules of court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is a party to the appeal" then x.p1 else
  if label = "the person pays any charges that are fixed by rules of court" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_4.statement =
      "A party to an appeal is entitled to receive, on payment of any charges fixed by rules of court, a copy or transcript of any material prepared under s. 682(1) and (2)." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_4.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_4, lookup] <;> grind

end CC_682_4

namespace CC_682_5

structure Findings where
  p1 : Bool -- the Minister of Justice requests it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the Minister of Justice requests it" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_5.statement =
      "The Minister of Justice is entitled, on request, to receive a copy or transcript of any material prepared under s. 682(1) and (2)." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_5.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_682_5, lookup] <;> grind

end CC_682_5

namespace CC_683_1_a

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_a.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, order the production of any writing, exhibit or other thing connected with the proceedings." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_a.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_a, lookup] <;> grind

end CC_683_1_a

namespace CC_683_1_b_i

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the witness would have been a compellable witness at the trial, whether or not called at the trial

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the witness would have been a compellable witness at the trial, whether or not called at the trial" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_i.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, order any witness who would have been a compellable witness at the trial, whether or not called at the trial, to attend and be examined before the court of appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_i.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_i, lookup] <;> grind

end CC_683_1_b_i

namespace CC_683_1_b_ii

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the witness would have been a compellable witness at the trial, whether or not called at the trial

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the witness would have been a compellable witness at the trial, whether or not called at the trial" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_ii.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, order any witness who would have been a compellable witness at the trial, whether or not called at the trial, to be examined in the manner provided by rules of court before a judge of the court of appeal, or before any officer of the court of appeal, justice of the peace or other person appointed by the court of appeal for the purpose." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_ii.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_b_ii, lookup] <;> grind

end CC_683_1_b_ii

namespace CC_683_1_c

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the examination was taken under s. 683(1)(b)(ii)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the examination was taken under s. 683(1)(b)(ii)" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_c.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, admit as evidence an examination taken under s. 683(1)(b)(ii)." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_c.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_c, lookup] <;> grind

end CC_683_1_c

namespace CC_683_1_d

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the evidence is tendered
  p4 : Bool -- the witness, who may be the appellant, is competent but not compellable

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the evidence is tendered" then x.p3 else
  if label = "the witness, who may be the appellant, is competent but not compellable" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_d.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, receive the evidence, if tendered, of any witness, including the appellant, who is a competent but not compellable witness." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_d.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_d, lookup] <;> grind

end CC_683_1_d

namespace CC_683_1_e

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the question arises on the appeal
  p4 : Bool -- the question involves prolonged examination of writings or accounts, or scientific or local investigation
  p5 : Bool -- in the opinion of the court of appeal the question cannot conveniently be inquired into before the court of appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the question arises on the appeal" then x.p3 else
  if label = "the question involves prolonged examination of writings or accounts, or scientific or local investigation" then x.p4 else
  if label = "in the opinion of the court of appeal the question cannot conveniently be inquired into before the court of appeal" then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_e.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, order that a question arising on the appeal be referred for inquiry and report, in the manner provided by rules of court, to a special commissioner appointed by the court of appeal, if the question involves prolonged examination of writings or accounts, or scientific or local investigation, and cannot in the opinion of the court of appeal conveniently be inquired into before the court of appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_e.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_e.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_e, lookup] <;> grind

end CC_683_1_e

namespace CC_683_1_f

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the commissioner was appointed under s. 683(1)(e)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the commissioner was appointed under s. 683(1)(e)" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_f.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, act on the report of a commissioner appointed under s. 683(1)(e) in so far as it thinks fit to do so." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_f.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_f.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_f.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_f.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_f.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_f, lookup] <;> grind

end CC_683_1_f

namespace CC_683_1_g

structure Findings where
  p1 : Bool -- the proceedings are for the purposes of an appeal under Part XXI
  p2 : Bool -- the court of appeal considers it in the interests of justice
  p3 : Bool -- the court of appeal is not of the opinion that the accused has been misled or prejudiced in the accused's defence or appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are for the purposes of an appeal under Part XXI" then x.p1 else
  if label = "the court of appeal considers it in the interests of justice" then x.p2 else
  if label = "the court of appeal is not of the opinion that the accused has been misled or prejudiced in the accused's defence or appeal" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_g.statement =
      "For the purposes of an appeal under Part XXI, the court of appeal may, where it considers it in the interests of justice, amend the indictment, unless it is of the opinion that the accused has been misled or prejudiced in the accused's defence or appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_g.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_g.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_g.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_g.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_g.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_1_g, lookup] <;> grind

end CC_683_1_g

namespace CC_683_2_EXAMINE

structure Findings where
  p1 : Bool -- the proceedings are under s. 683

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under s. 683" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_EXAMINE.statement =
      "In proceedings under s. 683, the parties or their counsel are entitled to examine or cross-examine witnesses." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_EXAMINE.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_EXAMINE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_EXAMINE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_EXAMINE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_EXAMINE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_EXAMINE, lookup] <;> grind

end CC_683_2_EXAMINE

namespace CC_683_2_INQUIRY

structure Findings where
  p1 : Bool -- the proceedings are an inquiry under s. 683(1)(e)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are an inquiry under s. 683(1)(e)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_INQUIRY.statement =
      "In an inquiry under s. 683(1)(e), the parties or their counsel are entitled to be present during the inquiry, to adduce evidence and to be heard." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_INQUIRY.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_INQUIRY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_INQUIRY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_INQUIRY.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_INQUIRY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_INQUIRY, lookup] <;> grind

end CC_683_2_INQUIRY

namespace CC_683_2_1

structure Findings where
  p1 : Bool -- the proceedings are under s. 683
  p2 : Bool -- the technological means is satisfactory to the court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under s. 683" then x.p1 else
  if label = "the technological means is satisfactory to the court" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_1.statement =
      "In proceedings under s. 683, the court of appeal may order that a party appear by audioconference or videoconference, if the technological means is satisfactory to the court." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_1.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_1, lookup] <;> grind

end CC_683_2_1

namespace CC_683_2_2

structure Findings where
  p1 : Bool -- the examination or cross-examination of a witness is under s. 683

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the examination or cross-examination of a witness is under s. 683" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_2.statement =
      "Sections 714.1 to 714.8 apply, with any modifications that the circumstances require, to examinations and cross-examinations of witnesses under s. 683." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_2.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_2, lookup] <;> grind

end CC_683_2_2

namespace CC_683_2_3

structure Findings where
  p1 : Bool -- the proceedings are under s. 683

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under s. 683" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_3.statement =
      "Sections 715.25 and 715.26 apply, with any modifications that the circumstances require, to proceedings under s. 683." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_3.kind with
    | .applicationGate => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_2_3, lookup] <;> grind

end CC_683_2_3

namespace CC_683_3

structure Findings where
  p1 : Bool -- the powers are exercised in relation to proceedings in the court
  p2 : Bool -- the powers are not mentioned in s. 683(1) and may be exercised by the court on appeals in civil matters
  p3 : Bool -- the process issued is necessary to enforce the orders or sentences of the court
  p4 : Bool -- the powers do not extend to allowing costs to the appellant or respondent on the hearing and determination of an appeal or on proceedings preliminary or incidental to it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the powers are exercised in relation to proceedings in the court" then x.p1 else
  if label = "the powers are not mentioned in s. 683(1) and may be exercised by the court on appeals in civil matters" then x.p2 else
  if label = "the process issued is necessary to enforce the orders or sentences of the court" then x.p3 else
  if label = "the powers do not extend to allowing costs to the appellant or respondent on the hearing and determination of an appeal or on proceedings preliminary or incidental to it" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3.statement =
      "A court of appeal may exercise, in relation to proceedings in the court, any powers not mentioned in s. 683(1) that may be exercised by the court on appeals in civil matters, and may issue any process that is necessary to enforce the orders or sentences of the court." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3, lookup] <;> grind

end CC_683_3

namespace CC_683_3_COSTS

structure Findings where
  p1 : Bool -- the proceedings are the hearing and determination of an appeal under Part XXI, or proceedings preliminary or incidental to it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are the hearing and determination of an appeal under Part XXI, or proceedings preliminary or incidental to it" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3_COSTS.statement =
      "No costs may be allowed to the appellant or respondent on the hearing and determination of an appeal under Part XXI or on any proceedings preliminary or incidental to it." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3_COSTS.kind with
    | .prohibition => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3_COSTS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3_COSTS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3_COSTS.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3_COSTS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_3_COSTS, lookup] <;> grind

end CC_683_3_COSTS

namespace CC_683_4

structure Findings where
  p1 : Bool -- the process is issued by the court of appeal under s. 683

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the process is issued by the court of appeal under s. 683" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_4.statement =
      "Any process issued by the court of appeal under s. 683 may be executed anywhere in Canada." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_4.kind with
    | .definition => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_4, lookup] <;> grind

end CC_683_4

namespace CC_683_5

structure Findings where
  p1 : Bool -- an appeal or an application for leave to appeal has been filed in the court of appeal
  p2 : Bool -- the court or the judge considers it to be in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an appeal or an application for leave to appeal has been filed in the court of appeal" then x.p1 else
  if label = "the court or the judge considers it to be in the interests of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5.statement =
      "If an appeal or an application for leave to appeal has been filed in the court of appeal, that court or a judge of that court may, when it considers it to be in the interests of justice, order that any of the following be suspended until the appeal has been determined: an obligation to pay a fine; an order of forfeiture or disposition of forfeited property; an order to make restitution under s. 738 or 739; an obligation to pay a victim surcharge under s. 737; a probation order under s. 731; and a conditional sentence order under s. 742.1." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5, lookup] <;> grind

end CC_683_5

namespace CC_683_5_1

structure Findings where
  p1 : Bool -- the court or judge is about to make an order under s. 683(5)(e) or (f)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court or judge is about to make an order under s. 683(5)(e) or (f)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5_1.statement =
      "Before making an order under s. 683(5)(e) or (f) suspending a probation order or a conditional sentence order, the court of appeal or a judge of that court may make a release order or order the offender to enter into a recognizance." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5_1.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_5_1, lookup] <;> grind

end CC_683_5_1

namespace CC_683_6

structure Findings where
  p1 : Bool -- the order was made by the court of appeal under s. 683(5)
  p2 : Bool -- the court of appeal considers the revocation to be in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the order was made by the court of appeal under s. 683(5)" then x.p1 else
  if label = "the court of appeal considers the revocation to be in the interests of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_6.statement =
      "The court of appeal may revoke any order it makes under s. 683(5) where it considers the revocation to be in the interests of justice." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_6.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_6, lookup] <;> grind

end CC_683_6

namespace CC_683_7

structure Findings where
  p1 : Bool -- the offender is subject to a release order under s. 683(5.1)
  p2 : Bool -- the court of appeal is determining whether to vary the sentence of the offender

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is subject to a release order under s. 683(5.1)" then x.p1 else
  if label = "the court of appeal is determining whether to vary the sentence of the offender" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_7.statement =
      "If the offender is subject to a release order under s. 683(5.1), the court of appeal must, in determining whether to vary the sentence of the offender, take into account the conditions of that order and the period for which they were imposed on the offender." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_7.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_683_7, lookup] <;> grind

end CC_683_7

namespace CC_684_1

structure Findings where
  p1 : Bool -- the accused is a party to an appeal or to proceedings preliminary or incidental to an appeal
  p2 : Bool -- in the opinion of the court or judge it appears desirable in the interests of justice that the accused should have legal assistance
  p3 : Bool -- it appears that the accused has not sufficient means to obtain that assistance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused is a party to an appeal or to proceedings preliminary or incidental to an appeal" then x.p1 else
  if label = "in the opinion of the court or judge it appears desirable in the interests of justice that the accused should have legal assistance" then x.p2 else
  if label = "it appears that the accused has not sufficient means to obtain that assistance" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_1.statement =
      "A court of appeal or a judge of that court may, at any time, assign counsel to act on behalf of an accused who is a party to an appeal or to proceedings preliminary or incidental to an appeal, where in the opinion of the court or judge it appears desirable in the interests of justice that the accused should have legal assistance and it appears that the accused has not sufficient means to obtain that assistance." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_1.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_1, lookup] <;> grind

end CC_684_1

namespace CC_684_2

structure Findings where
  p1 : Bool -- counsel is assigned under s. 684(1)
  p2 : Bool -- legal aid is not granted to the accused under a provincial legal aid program

def lookup (x : Findings) (label : String) : Bool :=
  if label = "counsel is assigned under s. 684(1)" then x.p1 else
  if label = "legal aid is not granted to the accused under a provincial legal aid program" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_2.statement =
      "Where counsel is assigned under s. 684(1) and legal aid is not granted to the accused under a provincial legal aid program, the fees and disbursements of counsel must be paid by the Attorney General who is the appellant or respondent, as the case may be, in the appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_2.kind with
    | .duty => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_2, lookup] <;> grind

end CC_684_2

namespace CC_684_3_a

structure Findings where
  p1 : Bool -- s. 684(2) applies
  p2 : Bool -- counsel and the Attorney General cannot agree on the fees or disbursements of counsel

def lookup (x : Findings) (label : String) : Bool :=
  if label = "s. 684(2) applies" then x.p1 else
  if label = "counsel and the Attorney General cannot agree on the fees or disbursements of counsel" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_a.statement =
      "Where s. 684(2) applies and counsel and the Attorney General cannot agree on the fees or disbursements of counsel, the Attorney General or the counsel may apply to the registrar of the court of appeal." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_a.kind with
    | .permission => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_a, lookup] <;> grind

end CC_684_3_a

namespace CC_684_3_b

structure Findings where
  p1 : Bool -- s. 684(2) applies
  p2 : Bool -- the Attorney General or the counsel applies to the registrar because they cannot agree on the fees or disbursements

def lookup (x : Findings) (label : String) : Bool :=
  if label = "s. 684(2) applies" then x.p1 else
  if label = "the Attorney General or the counsel applies to the registrar because they cannot agree on the fees or disbursements" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_b.statement =
      "On an application under s. 684(3), the registrar of the court of appeal may tax the disputed fees and disbursements of counsel." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_b.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_684_3_b, lookup] <;> grind

end CC_684_3_b

namespace CC_685_1_REFER

structure Findings where
  p1 : Bool -- the appeal is against a conviction (the French text; the English is not so limited)
  p2 : Bool -- the notice of appeal purports to be on a ground of appeal that involves a question of law alone
  p3 : Bool -- it appears to the registrar that the notice of appeal does not show a substantial ground of appeal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is against a conviction (the French text; the English is not so limited)" then x.p1 else
  if label = "the notice of appeal purports to be on a ground of appeal that involves a question of law alone" then x.p2 else
  if label = "it appears to the registrar that the notice of appeal does not show a substantial ground of appeal" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_REFER.statement =
      "Where it appears to the registrar that a notice of appeal against a conviction which purports to be on a ground of appeal that involves a question of law alone does not show a substantial ground of appeal, the registrar may refer the appeal to the court of appeal for summary determination. The French text limits s. 685(1) to a notice of appeal against a conviction (\"un avis d'appel d'une condamnation\"); the English is not so limited; the rule encodes the narrower meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_REFER.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_REFER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_REFER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_REFER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_REFER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_REFER, lookup] <;> grind

end CC_685_1_REFER

namespace CC_685_1_DISMISS

structure Findings where
  p1 : Bool -- the appeal is against a conviction (the French text; the English is not so limited)
  p2 : Bool -- the appeal is referred under s. 685(1)
  p3 : Bool -- the court of appeal considers that the appeal is frivolous or vexatious
  p4 : Bool -- the court of appeal considers that the appeal can be determined without being adjourned for a full hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is against a conviction (the French text; the English is not so limited)" then x.p1 else
  if label = "the appeal is referred under s. 685(1)" then x.p2 else
  if label = "the court of appeal considers that the appeal is frivolous or vexatious" then x.p3 else
  if label = "the court of appeal considers that the appeal can be determined without being adjourned for a full hearing" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_DISMISS.statement =
      "Where an appeal against a conviction is referred under s. 685(1), the court of appeal may, if it considers that the appeal is frivolous or vexatious and can be determined without being adjourned for a full hearing, dismiss the appeal summarily, without calling on any person to attend the hearing or to appear for the respondent on the hearing. The French text limits s. 685(1) to a notice of appeal against a conviction (\"un avis d'appel d'une condamnation\"); the English is not so limited; the rule encodes the narrower meaning both texts share." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_DISMISS.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_DISMISS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_DISMISS.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_DISMISS.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_DISMISS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_1_DISMISS, lookup] <;> grind

end CC_685_1_DISMISS

namespace CC_685_2_REFER

structure Findings where
  p1 : Bool -- it appears to the registrar that the notice of appeal should have been filed with another court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "it appears to the registrar that the notice of appeal should have been filed with another court" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_REFER.statement =
      "If it appears to the registrar that a notice of appeal should have been filed with another court, the registrar may refer the appeal to a judge of the court of appeal for summary determination." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_REFER.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_REFER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_REFER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_REFER.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_REFER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_REFER, lookup] <;> grind

end CC_685_2_REFER

namespace CC_685_2_DISMISS

structure Findings where
  p1 : Bool -- the appeal is referred to the judge under s. 685(2) because the notice of appeal should have been filed with another court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the appeal is referred to the judge under s. 685(2) because the notice of appeal should have been filed with another court" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_DISMISS.statement =
      "Where an appeal is referred under s. 685(2), the judge of the court of appeal may dismiss the appeal summarily, without calling on any person to attend the hearing or to appear for the respondent on the hearing." then
    match CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_DISMISS.kind with
    | .power => CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_DISMISS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_DISMISS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_DISMISS.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_DISMISS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsIndictableProcedure.rule_CC_685_2_DISMISS, lookup] <;> grind

end CC_685_2_DISMISS

end CaLaw.Semantics.CcAppealsIndictableProcedureMeaning

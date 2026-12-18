import CaLaw.Rules.CcMentalDisorderAppeals

/-! cc-mental-disorder-appeals. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderAppealsMeaning
open CaLaw.Rules

namespace CC_672_72_1

structure Findings where
  hasParty : Bool
  hasDisposition : Bool
  hasPlacementDecision : Bool
  hasProvinceOfDecision : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_1.statement =
      "A party may appeal a court or Review Board disposition, or a Review Board placement decision, to the court of appeal of the province in which it was made. A ground may raise law alone, fact alone, or mixed law and fact." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_1.kind with
    | .permission => (if (if x.hasParty then (if x.hasDisposition then true else x.hasPlacementDecision) else false) then x.hasProvinceOfDecision else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_1.Findings) : Prop :=
  (x.hasParty = true) ∧ ((x.hasDisposition = true) ∨ (x.hasPlacementDecision = true)) ∧ (x.hasProvinceOfDecision = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_1] <;> grind

end CC_672_72_1

namespace CC_672_72_2_NOTICE

structure Findings where
  p1 : Bool -- The appellant is appealing a disposition or placement decision. The French text expressly identifies the rules of the court of appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appellant is appealing a disposition or placement decision. The French text expressly identifies the rules of the court of appeal." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_NOTICE.statement =
      "Give notice in the manner directed by the applicable rules of court within 15 days after the day on which the appellant receives a copy of the disposition or placement decision and the reasons for it, or within any further time directed by the court of appeal or a judge of that court." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_NOTICE.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_NOTICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_NOTICE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_NOTICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_NOTICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_NOTICE, lookup] <;> grind

end CC_672_72_2_NOTICE

namespace CC_672_72_2_EXTEND

structure Findings where
  p1 : Bool -- The time concerns notice of an appeal against a disposition or placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The time concerns notice of an appeal against a disposition or placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_EXTEND.statement =
      "Direct a further time for giving the appellant's notice under subsection 672.72(2)." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_EXTEND.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_EXTEND.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_EXTEND.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_EXTEND.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_EXTEND.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_2_EXTEND, lookup] <;> grind

end CC_672_72_2_EXTEND

namespace CC_672_72_3

structure Findings where
  p1 : Bool -- Notice of appeal against the disposition or placement decision has been given.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Notice of appeal against the disposition or placement decision has been given." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_3.statement =
      "Hear the appeal in or out of the court's regular sessions as soon as practicable after the day notice is given, within any period fixed by the court, a judge of that court, or its rules." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_72_3, lookup] <;> grind

end CC_672_72_3

namespace CC_672_73_1

structure Findings where
  p1 : Bool -- The appeal concerns a court or Review Board disposition or a Review Board placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appeal concerns a court or Review Board disposition or a Review Board placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_1.statement =
      "Base the appeal on the transcript of the proceedings and any other evidence whose admission the court finds necessary in the interests of justice. The French text expressly describes a transcript filed with the court of appeal." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_1, lookup] <;> grind

end CC_672_73_1

namespace CC_672_73_2

structure Findings where
  p1 : Bool -- The procedure for admitting additional evidence under section 672.73 is in issue.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The procedure for admitting additional evidence under section 672.73 is in issue." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_2.statement =
      "Apply subsections 683(1) and (2), with the modifications the circumstances require, when applying the procedure for admitting additional evidence under section 672.73. The French text frames incorporation for application of the section as a whole. Reserve cases that turn on scope beyond the admission of additional evidence." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_2.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_73_2, lookup] <;> grind

end CC_672_73_2

namespace CC_672_74_1

structure Findings where
  p1 : Bool -- The clerk receives notice of an appeal against a disposition or placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The clerk receives notice of an appeal against a disposition or placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_1.statement =
      "On receiving the notice, inform the originating court or Review Board. Both texts identify notice about appeals against dispositions or placement decisions. French expressly identifies the maker of either appealed decision as the recipient. The English recipient clause identifies the maker of the disposition. Reserve cases turning on that difference in a placement-only appeal." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_1, lookup] <;> grind

end CC_672_74_1

namespace CC_672_74_2_TRANSMIT

structure Findings where
  p1 : Bool -- The court or Review Board receives notification under subsection 672.74(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board receives notification under subsection 672.74(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TRANSMIT.statement =
      "Transmit to the court of appeal the disposition or placement decision copy, all filed exhibits or copies, and all other hearing material in the sender's possession. Send it before the appeal is to be heard or within the time the court of appeal or one of its judges directs. French describes an additional period. Reserve cases that turn on whether the direction can shorten the default period." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TRANSMIT.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TRANSMIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TRANSMIT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TRANSMIT.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TRANSMIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TRANSMIT, lookup] <;> grind

end CC_672_74_2_TRANSMIT

namespace CC_672_74_2_TIME

structure Findings where
  p1 : Bool -- The direction concerns the transmission required under subsection 672.74(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The direction concerns the transmission required under subsection 672.74(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TIME.statement =
      "Direct the time for transmitting the required appeal record under subsection 672.74(2). English describes any time directed and French describes an additional period." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TIME.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TIME.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TIME.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TIME.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TIME.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_2_TIME, lookup] <;> grind

end CC_672_74_2_TIME

namespace CC_672_74_3

structure Findings where
  p1 : Bool -- Material is transmitted under subsection 672.74(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Material is transmitted under subsection 672.74(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_3.statement =
      "Keep the material referred to in subsection 672.74(2) with the court of appeal records." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_3, lookup] <;> grind

end CC_672_74_3

namespace CC_672_74_4

structure Findings where
  p1 : Bool -- A stenographer or sound recording apparatus recorded evidence before a court or Review Board.
  p2 : Bool -- Providing the transcript is consistent with court of appeal orders and applicable rules of court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A stenographer or sound recording apparatus recorded evidence before a court or Review Board." then x.p1 else
  if label = "Providing the transcript is consistent with court of appeal orders and applicable rules of court." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_4.statement =
      "Give both the court of appeal and the respondent a transcript of evidence taken before the court or Review Board by stenographer or sound recording, certified by the stenographer or under subsection 540(6), as applicable." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_4.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_4, lookup] <;> grind

end CC_672_74_4

namespace CC_672_74_5

structure Findings where
  p1 : Bool -- The sole ground considered is section 672.74 noncompliance by someone other than the appellant.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole ground considered is section 672.74 noncompliance by someone other than the appellant." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_5.statement =
      "Keep an appeal from being dismissed solely because a person other than the appellant did not comply with a requirement of section 672.74." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_5.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_74_5, lookup] <;> grind

end CC_672_74_5

namespace CC_672_75

structure Findings where
  p1 : Bool -- A notice of appeal against a disposition made under section 672.58 is filed.
  p2 : Bool -- The appeal remains pending.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A notice of appeal against a disposition made under section 672.58 is filed." then x.p1 else
  if label = "The appeal remains pending." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_75.statement =
      "Filing notice of an appeal against a disposition under section 672.58 suspends the application of that disposition until the appeal is determined." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_75.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_75.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_75.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_75.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_75.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_75, lookup] <;> grind

end CC_672_75

namespace CC_672_76_1

structure Findings where
  p1 : Bool -- The party gives notice to every other party within the prescribed time and in the prescribed manner.
  p2 : Bool -- The disposition or placement decision is under appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The party gives notice to every other party within the prescribed time and in the prescribed manner." then x.p1 else
  if label = "The disposition or placement decision is under appeal." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_1.statement =
      "Apply to a judge of the court of appeal for an order under section 672.76 about a disposition or placement decision under appeal." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_1.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_1, lookup] <;> grind

end CC_672_76_1

namespace CC_672_76_2_a

structure Findings where
  p1 : Bool -- The judge receives an application made under subsection 672.76(1).
  p2 : Bool -- The judge is satisfied that the mental condition of the accused justifies the step.
  p3 : Bool -- The disposition under section 672.58 is under appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge receives an application made under subsection 672.76(1)." then x.p1 else
  if label = "The judge is satisfied that the mental condition of the accused justifies the step." then x.p2 else
  if label = "The disposition under section 672.58 is under appeal." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a.statement =
      "By order, direct that the section 672.58 treatment disposition be carried out while the appeal is pending despite the automatic suspension under section 672.75." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a, lookup] <;> grind

end CC_672_76_2_a

namespace CC_672_76_2_a_1

structure Findings where
  p1 : Bool -- The judge receives an application made under subsection 672.76(1).
  p2 : Bool -- The judge is satisfied that the mental condition of the accused justifies the step.
  p3 : Bool -- The disposition under paragraph 672.54(a) is under appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge receives an application made under subsection 672.76(1)." then x.p1 else
  if label = "The judge is satisfied that the mental condition of the accused justifies the step." then x.p2 else
  if label = "The disposition under paragraph 672.54(a) is under appeal." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a_1.statement =
      "By order, suspend a paragraph 672.54(a) disposition pending determination of the appeal." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_a_1, lookup] <;> grind

end CC_672_76_2_a_1

namespace CC_672_76_2_b

structure Findings where
  p1 : Bool -- The judge receives an application made under subsection 672.76(1).
  p2 : Bool -- The judge is satisfied that the mental condition of the accused justifies the step.
  p3 : Bool -- A placement decision or paragraph 672.54(b) or (c) disposition is under appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge receives an application made under subsection 672.76(1)." then x.p1 else
  if label = "The judge is satisfied that the mental condition of the accused justifies the step." then x.p2 else
  if label = "A placement decision or paragraph 672.54(b) or (c) disposition is under appeal." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_b.statement =
      "By order, suspend application of an appealed placement decision or paragraph 672.54(b) or (c) disposition pending determination of the appeal. English expressly gives that endpoint here. The French paragraph identifies the appealed decision without restating the endpoint." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_b, lookup] <;> grind

end CC_672_76_2_b

namespace CC_672_76_2_c

structure Findings where
  p1 : Bool -- The judge receives an application made under subsection 672.76(1).
  p2 : Bool -- The judge is satisfied that the mental condition of the accused justifies the step.
  p3 : Bool -- A disposition is suspended under section 672.75 or paragraph 672.76(2)(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge receives an application made under subsection 672.76(1)." then x.p1 else
  if label = "The judge is satisfied that the mental condition of the accused justifies the step." then x.p2 else
  if label = "A disposition is suspended under section 672.75 or paragraph 672.76(2)(b)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_c.statement =
      "Make an appropriate substitute disposition for the accused while the appeal is pending, excluding paragraph 672.54(a) and section 672.58 dispositions." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_c.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_c, lookup] <;> grind

end CC_672_76_2_c

namespace CC_672_76_2_d

structure Findings where
  p1 : Bool -- The judge receives an application made under subsection 672.76(1).
  p2 : Bool -- The judge is satisfied that the mental condition of the accused justifies the step.
  p3 : Bool -- A paragraph 672.76(2)(b) order suspends application of a placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge receives an application made under subsection 672.76(1)." then x.p1 else
  if label = "The judge is satisfied that the mental condition of the accused justifies the step." then x.p2 else
  if label = "A paragraph 672.76(2)(b) order suspends application of a placement decision." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_d.statement =
      "Make an appropriate substitute placement decision pending determination of the appeal." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_d.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_d, lookup] <;> grind

end CC_672_76_2_d

namespace CC_672_76_2_e

structure Findings where
  p1 : Bool -- The judge receives an application made under subsection 672.76(1).
  p2 : Bool -- The judge is satisfied that the mental condition of the accused justifies the step.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge receives an application made under subsection 672.76(1)." then x.p1 else
  if label = "The judge is satisfied that the mental condition of the accused justifies the step." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_e.statement =
      "Give any directions the judge considers necessary for expediting the appeal. The French describes directions necessary for the appeal to be heard." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_e.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_e.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_2_e, lookup] <;> grind

end CC_672_76_2_e

namespace CC_672_76_3

structure Findings where
  p1 : Bool -- The judge makes an order under section 672.76.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge makes an order under section 672.76." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_3.statement =
      "Send a copy of the order to each party without delay." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_76_3, lookup] <;> grind

end CC_672_76_3

namespace CC_672_77

structure Findings where
  p1 : Bool -- Application of the appealed disposition or placement decision is suspended.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Application of the appealed disposition or placement decision is suspended." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_77.statement =
      "During the appeal, maintain the disposition in force immediately before the appealed disposition or placement decision took effect. If there was no disposition, maintain any interim release or detention order for the accused that was in force at that point. Both effects are subject to a disposition under paragraph 672.76(2)(c)." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_77.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_77.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_77.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_77.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_77.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_77, lookup] <;> grind

end CC_672_77

namespace CC_672_78_1

structure Findings where
  p1 : Bool -- The court of appeal is of the stated opinion on at least one of the grounds in paragraphs (a) to (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court of appeal is of the stated opinion on at least one of the grounds in paragraphs (a) to (c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_1.statement =
      "Allow the appeal against the disposition or placement decision and set aside an order made by the court or Review Board if the appeal court considers the decision unreasonable or unsupported by evidence, based on a wrong decision on law, or marked by a miscarriage of justice. French describes the legal basis as an error of law." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_1, lookup] <;> grind

end CC_672_78_1

namespace CC_672_78_2_a

structure Findings where
  p1 : Bool -- The court is of the opinion that paragraphs 672.78(1)(a), (b) and (c) do not apply.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is of the opinion that paragraphs 672.78(1)(a), (b) and (c) do not apply." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_a.statement =
      "Dismiss the appeal against a disposition or placement decision if the court considers none of the three grounds in subsection (1) to apply." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_a.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_a, lookup] <;> grind

end CC_672_78_2_a

namespace CC_672_78_2_b

structure Findings where
  p1 : Bool -- Paragraph 672.78(1)(b) may apply.
  p2 : Bool -- The court finds that no substantial wrong or miscarriage of justice has occurred.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Paragraph 672.78(1)(b) may apply." then x.p1 else
  if label = "The court finds that no substantial wrong or miscarriage of justice has occurred." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_b.statement =
      "Dismiss the appeal where the legal-error ground in paragraph 672.78(1)(b) may apply but the court finds no substantial wrong or miscarriage of justice." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_2_b, lookup] <;> grind

end CC_672_78_2_b

namespace CC_672_78_3_a

structure Findings where
  p1 : Bool -- The court of appeal allows the appeal against a disposition or placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court of appeal allows the appeal against a disposition or placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_a.statement =
      "After allowing the appeal, make any disposition under section 672.54 or any placement decision the Review Board could have made." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_a.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_a, lookup] <;> grind

end CC_672_78_3_a

namespace CC_672_78_3_b

structure Findings where
  p1 : Bool -- The court of appeal allows the appeal against a disposition or placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court of appeal allows the appeal against a disposition or placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_b.statement =
      "After allowing the appeal, refer the matter to the originating court or Review Board for a whole or partial rehearing under any directions the court of appeal considers appropriate." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_b, lookup] <;> grind

end CC_672_78_3_b

namespace CC_672_78_3_c

structure Findings where
  p1 : Bool -- The court of appeal allows the appeal against a disposition or placement decision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court of appeal allows the appeal against a disposition or placement decision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_c.statement =
      "After allowing the appeal, make any other order that justice requires." then
    match CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_c.kind with
    | .power => CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderAppeals.rule_CC_672_78_3_c, lookup] <;> grind

end CC_672_78_3_c

end CaLaw.Semantics.CcMentalDisorderAppealsMeaning

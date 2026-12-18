import CaLaw.Rules.CcConditionalSentenceModificationTransfer

/-! cc-conditional-sentence-modification-transfer. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning
open CaLaw.Rules

namespace CC_742_4_1

structure Findings where
  p1 : Bool -- The supervisor considers that a change in circumstances makes a change to optional conditions desirable. French describes a change that the supervisor considers justified by changed circumstances. Reserve cases turning on that wording difference.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The supervisor considers that a change in circumstances makes a change to optional conditions desirable. French describes a change that the supervisor considers justified by changed circumstances. Reserve cases turning on that wording difference." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_1.statement =
      "Give the offender, prosecutor and court written notice of the proposed change to optional conditions and the reasons for it." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_1.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_1, lookup] <;> grind

end CC_742_4_1

namespace CC_742_4_2_a

structure Findings where
  p1 : Bool -- The requesting party receives the subsection 742.4(1) notification.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The requesting party receives the subsection 742.4(1) notification." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_a.statement =
      "Request a court hearing on the proposed change within seven days after receiving the subsection (1) notice." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_a.kind with
    | .permission => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_a, lookup] <;> grind

end CC_742_4_2_a

namespace CC_742_4_2_b

structure Findings where
  p1 : Bool -- The court receives the subsection 742.4(1) notification.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court receives the subsection 742.4(1) notification." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_b.statement =
      "Order a hearing on the proposed change on the court's own initiative within seven days after receiving the subsection (1) notice." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_b.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_b, lookup] <;> grind

end CC_742_4_2_b

namespace CC_742_4_2_HEAR

structure Findings where
  p1 : Bool -- A hearing is requested or ordered under subsection 742.4(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A hearing is requested or ordered under subsection 742.4(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_HEAR.statement =
      "Hold a hearing requested or ordered under subsection (2) within 30 days after the court receives the subsection (1) notice." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_HEAR.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_HEAR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_HEAR.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_HEAR.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_HEAR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_2_HEAR, lookup] <;> grind

end CC_742_4_2_HEAR

namespace CC_742_4_3_a

structure Findings where
  p1 : Bool -- A hearing is held under subsection 742.4(2), or this decision rule applies with the necessary adaptations under subsection 742.4(5).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A hearing is held under subsection 742.4(2), or this decision rule applies with the necessary adaptations under subsection 742.4(5)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_a.statement =
      "Approve or refuse to approve the proposed change at the subsection (2) hearing or as adapted under subsection (5)." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_a.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_a, lookup] <;> grind

end CC_742_4_3_a

namespace CC_742_4_3_b

structure Findings where
  p1 : Bool -- A hearing is held under subsection 742.4(2), or this decision rule applies with the necessary adaptations under subsection 742.4(5).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A hearing is held under subsection 742.4(2), or this decision rule applies with the necessary adaptations under subsection 742.4(5)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_b.statement =
      "Make any other change to the optional conditions the court considers appropriate at the subsection (2) hearing or as adapted under subsection (5)." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_b.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_3_b, lookup] <;> grind

end CC_742_4_3_b

namespace CC_742_4_4_EFFECT

structure Findings where
  p1 : Bool -- No request or order for a hearing was made within the subsection 742.4(2) period under the English text.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "No request or order for a hearing was made within the subsection 742.4(2) period under the English text." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_EFFECT.statement =
      "The proposed change takes effect 14 days after the court receives the subsection (1) notice under the English text. French uses a within-14-days formulation and expressly names the absence of a request. Reserve a case that turns on an earlier effective date or a timely court order made without a request." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_EFFECT.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_EFFECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_EFFECT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_EFFECT.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_EFFECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_EFFECT, lookup] <;> grind

end CC_742_4_4_EFFECT

namespace CC_742_4_4_NOTICE

structure Findings where
  p1 : Bool -- The proposed change takes effect under subsection 742.4(4).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proposed change takes effect under subsection 742.4(4)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_NOTICE.statement =
      "Notify the offender of the change taking effect under subsection (4) and file proof of notification with the court." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_NOTICE.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_NOTICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_NOTICE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_NOTICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_NOTICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_4_NOTICE, lookup] <;> grind

end CC_742_4_4_NOTICE

namespace CC_742_4_5_APPLY

structure Findings where
  p1 : Bool -- The offender or prosecutor proposes a change to optional conditions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender or prosecutor proposes a change to optional conditions." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_APPLY.statement =
      "Apply subsections (1) and (3), with any modifications the circumstances require, to a proposal by the offender or prosecutor to change optional conditions." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_APPLY.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_APPLY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_APPLY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_APPLY.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_APPLY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_APPLY, lookup] <;> grind

end CC_742_4_5_APPLY

namespace CC_742_4_5_HEAR

structure Findings where
  p1 : Bool -- The offender or prosecutor proposes a change to optional conditions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender or prosecutor proposes a change to optional conditions." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_HEAR.statement =
      "Hold a hearing in every offender or prosecutor proposal to change optional conditions, within 30 days after the court receives the subsection (1) notice as adapted." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_HEAR.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_HEAR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_HEAR.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_HEAR.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_HEAR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_5_HEAR, lookup] <;> grind

end CC_742_4_5_HEAR

namespace CC_742_4_6

structure Findings where
  p1 : Bool -- The court is exercising a function under section 742.4.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is exercising a function under section 742.4." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_6.statement =
      "Exercise any court function under section 742.4 in chambers. French expressly describes exercise by the judge in chambers." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_6.kind with
    | .permission => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_4_6, lookup] <;> grind

end CC_742_4_6

namespace CC_742_5_1_TRANSFER

structure Findings where
  p1 : Bool -- The offender is bound by a conditional sentence order and becomes a resident of a territorial division other than the one where the order was made.
  p2 : Bool -- A supervisor applies for transfer.
  p3 : Bool -- The receiving court meets the statutory hypothetical jurisdiction test.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is bound by a conditional sentence order and becomes a resident of a territorial division other than the one where the order was made." then x.p1 else
  if label = "A supervisor applies for transfer." then x.p2 else
  if label = "The receiving court meets the statutory hypothetical jurisdiction test." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_TRANSFER.statement =
      "On a supervisor's application, transfer the order to a court in the offender's new territorial division, subject to subsection (1.1). The receiving court must have had jurisdiction to make the order if the offender had been tried and convicted of the same offence there, given the mode of trial." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_TRANSFER.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_TRANSFER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_TRANSFER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_TRANSFER.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_TRANSFER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_TRANSFER, lookup] <;> grind

end CC_742_5_1_TRANSFER

namespace CC_742_5_1_ENFORCE

structure Findings where
  p1 : Bool -- The order was transferred to the court under subsection 742.5(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order was transferred to the court under subsection 742.5(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_ENFORCE.statement =
      "Deal with and enforce the transferred order in all respects as if the receiving court had made the order." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_ENFORCE.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_ENFORCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_ENFORCE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_ENFORCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_ENFORCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_ENFORCE, lookup] <;> grind

end CC_742_5_1_ENFORCE

namespace CC_742_5_1_1

structure Findings where
  p1 : Bool -- The original court is considering transfer under subsection 742.5(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The original court is considering transfer under subsection 742.5(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1.statement =
      "Grant transfer only with the consent required by the applicable paragraph. English joins the provincial and federal routes with an alternative, while French expresses each conditional consent requirement separately. Each single-trigger route is preserved. Reserve cases in which both descriptions apply." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1, lookup] <;> grind

end CC_742_5_1_1

namespace CC_742_5_1_1_a

structure Findings where
  p1 : Bool -- The two territorial divisions are not in the same province.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The two territorial divisions are not in the same province." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_a.statement =
      "The provincial route requires consent from the Attorney General of the province where the order was made when the territorial divisions are in different provinces." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_a, lookup] <;> grind

end CC_742_5_1_1_a

namespace CC_742_5_1_1_b

structure Findings where
  p1 : Bool -- The proceedings leading to the order were instituted by or on behalf of the Attorney General of Canada.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings leading to the order were instituted by or on behalf of the Attorney General of Canada." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_b.statement =
      "The federal route requires consent from the Attorney General of Canada when the proceedings leading to the order were instituted by or on behalf of that Attorney General." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_1_1_b, lookup] <;> grind

end CC_742_5_1_1_b

namespace CC_742_5_2

structure Findings where
  p1 : Bool -- The court made the order or received it by transfer under subsection 742.5(1).
  p2 : Bool -- That court is unable to act for any reason.
  p3 : Bool -- The other court has equivalent jurisdiction and is in the same province as the unable issuing or transferee court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court made the order or received it by transfer under subsection 742.5(1)." then x.p1 else
  if label = "That court is unable to act for any reason." then x.p2 else
  if label = "The other court has equivalent jurisdiction and is in the same province as the unable issuing or transferee court." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_2.statement =
      "Exercise the powers of the issuing or transferee court in relation to the conditional sentence order when that court is unable to act for any reason." then
    match CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_2.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceModificationTransfer.rule_CC_742_5_2, lookup] <;> grind

end CC_742_5_2

end CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning

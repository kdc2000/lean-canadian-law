import CaLaw.Rules.ExtraordinaryRemediesReview

/-! cc-extraordinary-remedies-review. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning
open CaLaw.Rules

namespace CC_777_1_PROTECT

structure Findings where
  p1 : Bool -- The conviction, order or warrant for enforcing a conviction or order has been removed by certiorari.
  p2 : Bool -- On perusal of the evidence, the reviewing court or judge is satisfied that an offence of the nature described was committed.
  p3 : Bool -- The reviewing court or judge is satisfied that there was jurisdiction to make the conviction or order or issue the warrant, as applicable.
  p4 : Bool -- The reviewing court or judge is satisfied that any punishment imposed did not exceed the punishment that might lawfully have been imposed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conviction, order or warrant for enforcing a conviction or order has been removed by certiorari." then x.p1 else
  if label = "On perusal of the evidence, the reviewing court or judge is satisfied that an offence of the nature described was committed." then x.p2 else
  if label = "The reviewing court or judge is satisfied that there was jurisdiction to make the conviction or order or issue the warrant, as applicable." then x.p3 else
  if label = "The reviewing court or judge is satisfied that any punishment imposed did not exceed the punishment that might lawfully have been imposed." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_PROTECT.statement =
      "A conviction, order or enforcing warrant removed by certiorari cannot be held invalid by reason of its irregularity, informality or insufficiency if the three statutory findings are made after reviewing the evidence." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_PROTECT.kind with
    | .prohibition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_PROTECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_PROTECT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_PROTECT.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_PROTECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_PROTECT, lookup] <;> grind

end CC_777_1_PROTECT

namespace CC_777_1_APPEAL_POWERS

structure Findings where
  p1 : Bool -- The court or judge is dealing with the certiorari proceedings described in subsection 777(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or judge is dealing with the certiorari proceedings described in subsection 777(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_APPEAL_POWERS.statement =
      "In the proceedings the reviewing court or judge has the powers conferred on a court to which an appeal might have been taken, to deal with the proceedings in the manner the reviewing court or judge considers proper." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_APPEAL_POWERS.kind with
    | .power => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_APPEAL_POWERS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_APPEAL_POWERS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_APPEAL_POWERS.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_APPEAL_POWERS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_1_APPEAL_POWERS, lookup] <;> grind

end CC_777_1_APPEAL_POWERS

namespace CC_777_2

structure Findings where
  p1 : Bool -- The proceedings are ones to which subsection 777(1) applies.
  p2 : Bool -- The court or judge is satisfied that the person was properly convicted of an offence.
  p3 : Bool -- The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are ones to which subsection 777(1) applies." then x.p1 else
  if label = "The court or judge is satisfied that the person was properly convicted of an offence." then x.p2 else
  if label = "The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2.statement =
      "Correct the sentence under paragraph (a) or remit the matter with the statutory direction under paragraph (b)." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2, lookup] <;> grind

end CC_777_2

namespace CC_777_2_a_i

structure Findings where
  p1 : Bool -- The proceedings are ones to which subsection 777(1) applies.
  p2 : Bool -- The court or judge is satisfied that the person was properly convicted of an offence.
  p3 : Bool -- The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed.
  p4 : Bool -- The court or judge selects the correction route under paragraph 777(2)(a).
  p5 : Bool -- The punishment is a fine.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are ones to which subsection 777(1) applies." then x.p1 else
  if label = "The court or judge is satisfied that the person was properly convicted of an offence." then x.p2 else
  if label = "The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed." then x.p3 else
  if label = "The court or judge selects the correction route under paragraph 777(2)(a)." then x.p4 else
  if label = "The punishment is a fine." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_i.statement =
      "On the fine branch of correction, impose a fine that does not exceed the maximum fine that might lawfully have been imposed." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_i.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_i.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_i, lookup] <;> grind

end CC_777_2_a_i

namespace CC_777_2_a_ii

structure Findings where
  p1 : Bool -- The proceedings are ones to which subsection 777(1) applies.
  p2 : Bool -- The court or judge is satisfied that the person was properly convicted of an offence.
  p3 : Bool -- The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed.
  p4 : Bool -- The court or judge selects the correction route under paragraph 777(2)(a).
  p5 : Bool -- The punishment is imprisonment.
  p6 : Bool -- The term already served under the sentence is strictly shorter than the term of imprisonment that might lawfully have been imposed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are ones to which subsection 777(1) applies." then x.p1 else
  if label = "The court or judge is satisfied that the person was properly convicted of an offence." then x.p2 else
  if label = "The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed." then x.p3 else
  if label = "The court or judge selects the correction route under paragraph 777(2)(a)." then x.p4 else
  if label = "The punishment is imprisonment." then x.p5 else
  if label = "The term already served under the sentence is strictly shorter than the term of imprisonment that might lawfully have been imposed." then x.p6 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_ii.statement =
      "On the imprisonment branch of correction, impose a term that does not exceed the maximum term of imprisonment that might lawfully have been imposed." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_ii.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_ii.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_ii, lookup] <;> grind

end CC_777_2_a_ii

namespace CC_777_2_a_iii

structure Findings where
  p1 : Bool -- The proceedings are ones to which subsection 777(1) applies.
  p2 : Bool -- The court or judge is satisfied that the person was properly convicted of an offence.
  p3 : Bool -- The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed.
  p4 : Bool -- The court or judge selects the correction route under paragraph 777(2)(a).
  p5 : Bool -- The punishment consists of a fine and imprisonment.
  p6 : Bool -- The corresponding requirements of subparagraph (i) or (ii) apply as the case requires.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are ones to which subsection 777(1) applies." then x.p1 else
  if label = "The court or judge is satisfied that the person was properly convicted of an offence." then x.p2 else
  if label = "The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed." then x.p3 else
  if label = "The court or judge selects the correction route under paragraph 777(2)(a)." then x.p4 else
  if label = "The punishment consists of a fine and imprisonment." then x.p5 else
  if label = "The corresponding requirements of subparagraph (i) or (ii) apply as the case requires." then x.p6 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_iii.statement =
      "On the combined fine-and-imprisonment branch, impose a punishment in accordance with subparagraph (i) or (ii), as the case requires." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_iii.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_iii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_iii.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_a_iii, lookup] <;> grind

end CC_777_2_a_iii

namespace CC_777_2_b

structure Findings where
  p1 : Bool -- The proceedings are ones to which subsection 777(1) applies.
  p2 : Bool -- The court or judge is satisfied that the person was properly convicted of an offence.
  p3 : Bool -- The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed.
  p4 : Bool -- The court or judge selects the remittal route under paragraph 777(2)(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are ones to which subsection 777(1) applies." then x.p1 else
  if label = "The court or judge is satisfied that the person was properly convicted of an offence." then x.p2 else
  if label = "The court or judge is satisfied that the punishment imposed exceeds the punishment that might lawfully have been imposed." then x.p3 else
  if label = "The court or judge selects the remittal route under paragraph 777(2)(b)." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_b.statement =
      "On the remittal route, remit the matter to the convicting judge, justice or provincial court judge and direct that officer to impose punishment no greater than what may lawfully be imposed." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_b.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_2_b, lookup] <;> grind

end CC_777_2_b

namespace CC_777_3

structure Findings where
  p1 : Bool -- The adjudication was varied under subsection 777(1) or (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The adjudication was varied under subsection 777(1) or (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_3.statement =
      "Amend the conviction and the warrant of committal, if there is one, to conform to the adjudication as varied." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_3.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_3.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_3, lookup] <;> grind

end CC_777_3

namespace CC_777_4

structure Findings where
  p1 : Bool -- The statement appears in the conviction and is sufficient for its purposes.
  p2 : Bool -- The same statement appears in the information, summons, order or warrant in the proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The statement appears in the conviction and is sufficient for its purposes." then x.p1 else
  if label = "The same statement appears in the information, summons, order or warrant in the proceedings." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_4.statement =
      "A statement sufficient for the conviction is sufficient for the purposes of an information, summons, order or warrant in which it also appears in the proceedings." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_4.kind with
    | .definition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_4.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_777_4, lookup] <;> grind

end CC_777_4

namespace CC_778

structure Findings where
  p1 : Bool -- At least one branch applies: the statement of the adjudication or another matter or thing is in past tense instead of present tense; the punishment is strictly less than what could lawfully have been imposed for the offence appearing from the evidence; or circumstances that would make the act complained of lawful were not negatived, whether written as an exception or otherwise in the charging provision or stated in another provision.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "At least one branch applies: the statement of the adjudication or another matter or thing is in past tense instead of present tense; the punishment is strictly less than what could lawfully have been imposed for the offence appearing from the evidence; or circumstances that would make the act complained of lawful were not negatived, whether written as an exception or otherwise in the charging provision or stated in another provision." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_778.statement =
      "Without restricting the generality of section 777, deem that section to apply to a past-tense statement in place of present tense, a punishment less than that lawfully available for the offence disclosed by the evidence, or an omission to negative circumstances that would make the complained-of act lawful." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_778.kind with
    | .definition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_778.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_778.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_778.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_778.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_778, lookup] <;> grind

end CC_778

namespace CC_779_1_GENERAL_ORDER

structure Findings where
  p1 : Bool -- The court has authority to quash the conviction, order or proceeding on certiorari.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has authority to quash the conviction, order or proceeding on certiorari." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_GENERAL_ORDER.statement =
      "The court may prescribe by general order that motions to quash a conviction, order or other proceeding removed to it by certiorari require the security specified in this subsection." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_GENERAL_ORDER.kind with
    | .power => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_GENERAL_ORDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_GENERAL_ORDER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_GENERAL_ORDER.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_GENERAL_ORDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_GENERAL_ORDER, lookup] <;> grind

end CC_779_1_GENERAL_ORDER

namespace CC_779_1_SECURITY

structure Findings where
  p1 : Bool -- A qualifying general order under subsection 779(1) applies to this motion to quash an item removed to the court by certiorari.
  p2 : Bool -- The defendant has entered into a recognizance with one or more sufficient sureties before one or more justices of the division where the conviction or order was made, or before a judge or other officer, or has made the prescribed deposit.
  p3 : Bool -- The security carries the subsection's prosecution, delay and, if ordered, costs conditions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A qualifying general order under subsection 779(1) applies to this motion to quash an item removed to the court by certiorari." then x.p1 else
  if label = "The defendant has entered into a recognizance with one or more sufficient sureties before one or more justices of the division where the conviction or order was made, or before a judge or other officer, or has made the prescribed deposit." then x.p2 else
  if label = "The security carries the subsection's prosecution, delay and, if ordered, costs conditions." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_SECURITY.statement =
      "Under the general order, hear the motion only after a qualifying recognizance or prescribed deposit. The security requires the defendant to prosecute the writ at their own expense and without wilful delay and, if ordered, to pay the person in whose favour the conviction, order or proceeding is affirmed the full costs and charges, taxed according to the practice of the court where it is affirmed." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_SECURITY.kind with
    | .applicationGate => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_SECURITY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_SECURITY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_SECURITY.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_SECURITY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_1_SECURITY, lookup] <;> grind

end CC_779_1_SECURITY

namespace CC_779_2

structure Findings where
  p1 : Bool -- The recognizance was entered into under section 779.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The recognizance was entered into under section 779." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_2.statement =
      "The Part XXV provisions governing forfeiture of an amount set out in a recognizance apply to a recognizance entered into under section 779." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_2.kind with
    | .applicationGate => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_779_2, lookup] <;> grind

end CC_779_2

namespace CC_780_RETURN

structure Findings where
  p1 : Bool -- The court refused a motion to quash the conviction, order or proceeding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court refused a motion to quash the conviction, order or proceeding." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_RETURN.statement =
      "The order refusing the motion gives the clerk sufficient authority to return the conviction, order or proceeding forthwith to the court or person from which it was removed." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_RETURN.kind with
    | .power => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_RETURN.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_RETURN.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_RETURN.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_RETURN.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_RETURN, lookup] <;> grind

end CC_780_RETURN

namespace CC_780_ENFORCE

structure Findings where
  p1 : Bool -- The court refused a motion to quash the conviction, order or proceeding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court refused a motion to quash the conviction, order or proceeding." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_ENFORCE.statement =
      "The order refusing the motion gives sufficient authority to take proceedings to enforce the conviction, order or other proceeding." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_ENFORCE.kind with
    | .power => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_ENFORCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_ENFORCE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_ENFORCE.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_ENFORCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_780_ENFORCE, lookup] <;> grind

end CC_780_ENFORCE

namespace CC_781_1

structure Findings where
  p1 : Bool -- The sole ground is lack of proof of a Governor in Council or lieutenant governor in council proclamation or order; of a rule, regulation or by-law made by one of those bodies under the applicable federal or provincial Act; or of publication of such an instrument in the Canada Gazette or official provincial gazette.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole ground is lack of proof of a Governor in Council or lieutenant governor in council proclamation or order; of a rule, regulation or by-law made by one of those bodies under the applicable federal or provincial Act; or of publication of such an instrument in the Canada Gazette or official provincial gazette." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_1.statement =
      "Do not quash or set aside an order, conviction or other proceeding, or discharge a defendant, solely for lack of proof of a listed instrument or publication." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_1.kind with
    | .prohibition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_1, lookup] <;> grind

end CC_781_1

namespace CC_781_2

structure Findings where
  p1 : Bool -- The instrument or its publication is one mentioned in subsection 781(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The instrument or its publication is one mentioned in subsection 781(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_2.statement =
      "Take judicial notice of the proclamations, orders, rules, regulations and by-laws mentioned in subsection (1), and of their publication." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_2.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_781_2, lookup] <;> grind

end CC_781_2

namespace CC_782

structure Findings where
  p1 : Bool -- The proceeding is certiorari or habeas corpus and the proposed sole ground of invalidity is a warrant defect.
  p2 : Bool -- The warrant alleges that the defendant was convicted.
  p3 : Bool -- A valid conviction sustains the warrant.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is certiorari or habeas corpus and the proposed sole ground of invalidity is a warrant defect." then x.p1 else
  if label = "The warrant alleges that the defendant was convicted." then x.p2 else
  if label = "A valid conviction sustains the warrant." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_782.statement =
      "On certiorari or habeas corpus a warrant of committal may not be held void solely for a defect in the warrant if it alleges the defendant's conviction and a valid conviction sustains it." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_782.kind with
    | .prohibition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_782.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_782.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_782.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_782.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_782, lookup] <;> grind

end CC_782

namespace CC_783

structure Findings where
  p1 : Bool -- The application seeks to quash a conviction, order or other proceeding of a provincial court judge acting under Part XIX or a justice, on the ground that the judicial officer exceeded jurisdiction.
  p2 : Bool -- The court or judge quashes that conviction, order or proceeding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application seeks to quash a conviction, order or other proceeding of a provincial court judge acting under Part XIX or a justice, on the ground that the judicial officer exceeded jurisdiction." then x.p1 else
  if label = "The court or judge quashes that conviction, order or proceeding." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_783.statement =
      "On quashing the item, the court or judge may order that no civil proceedings be taken against the justice or provincial court judge, or an officer who acted under the item or under a warrant issued to enforce it." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_783.kind with
    | .power => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_783.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_783.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_783.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_783.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_783, lookup] <;> grind

end CC_783

namespace CC_784_1

structure Findings where
  p1 : Bool -- A decision granted or refused relief sought in mandamus, certiorari or prohibition proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A decision granted or refused relief sought in mandamus, certiorari or prohibition proceedings." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_1.statement =
      "An appeal lies to the court of appeal from a decision granting or refusing relief sought through mandamus, certiorari or prohibition." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_1.kind with
    | .permission => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_1, lookup] <;> grind

end CC_784_1

namespace CC_784_2

structure Findings where
  p1 : Bool -- The appeal is brought under section 784.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appeal is brought under section 784." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_2.statement =
      "Apply Part XXI to an appeal under section 784 with the modifications that the circumstances require, except where section 784 provides otherwise." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_2.kind with
    | .applicationGate => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_2, lookup] <;> grind

end CC_784_2

namespace CC_784_3_REPEAT

structure Findings where
  p1 : Bool -- A judge of a court having jurisdiction refused the application for a writ of habeas corpus ad subjiciendum.
  p2 : Bool -- The proposed application rests on the same grounds.
  p3 : Bool -- No fresh evidence is adduced.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge of a court having jurisdiction refused the application for a writ of habeas corpus ad subjiciendum." then x.p1 else
  if label = "The proposed application rests on the same grounds." then x.p2 else
  if label = "No fresh evidence is adduced." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_REPEAT.statement =
      "A habeas corpus ad subjiciendum application refused by a judge of a court with jurisdiction cannot be made again on the same grounds to the same or another court or judge unless fresh evidence is adduced." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_REPEAT.kind with
    | .prohibition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_REPEAT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_REPEAT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_REPEAT.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_REPEAT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_REPEAT, lookup] <;> grind

end CC_784_3_REPEAT

namespace CC_784_3_COURT_OF_APPEAL

structure Findings where
  p1 : Bool -- A judge of a court having jurisdiction refused the application for a writ of habeas corpus ad subjiciendum.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge of a court having jurisdiction refused the application for a writ of habeas corpus ad subjiciendum." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_COURT_OF_APPEAL.statement =
      "An appeal lies from the refusal of the habeas corpus ad subjiciendum application to the court of appeal." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_COURT_OF_APPEAL.kind with
    | .permission => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_COURT_OF_APPEAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_COURT_OF_APPEAL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_COURT_OF_APPEAL.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_COURT_OF_APPEAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_COURT_OF_APPEAL, lookup] <;> grind

end CC_784_3_COURT_OF_APPEAL

namespace CC_784_3_SUPREME_COURT

structure Findings where
  p1 : Bool -- A judge of a court having jurisdiction refused the application for a writ of habeas corpus ad subjiciendum.
  p2 : Bool -- The application was refused on appeal in the court of appeal.
  p3 : Bool -- The Supreme Court of Canada has granted leave for the further appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge of a court having jurisdiction refused the application for a writ of habeas corpus ad subjiciendum." then x.p1 else
  if label = "The application was refused on appeal in the court of appeal." then x.p2 else
  if label = "The Supreme Court of Canada has granted leave for the further appeal." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_SUPREME_COURT.statement =
      "If the application is refused on appeal, a further appeal lies to the Supreme Court of Canada with that Court's leave." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_SUPREME_COURT.kind with
    | .permission => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_SUPREME_COURT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_SUPREME_COURT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_SUPREME_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_SUPREME_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_3_SUPREME_COURT, lookup] <;> grind

end CC_784_3_SUPREME_COURT

namespace CC_784_4

structure Findings where
  p1 : Bool -- A judge has granted the writ of habeas corpus ad subjiciendum.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judge has granted the writ of habeas corpus ad subjiciendum." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_4.statement =
      "No party may appeal a judge's grant of the writ of habeas corpus ad subjiciendum." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_4.kind with
    | .prohibition => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_4.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_4, lookup] <;> grind

end CC_784_4

namespace CC_784_5_COURT_OF_APPEAL

structure Findings where
  p1 : Bool -- A judgment was issued on the return of a writ of habeas corpus ad subjiciendum.
  p2 : Bool -- The appeal is at the instance of the applicant, the Attorney General of the province concerned or the Attorney General of Canada.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judgment was issued on the return of a writ of habeas corpus ad subjiciendum." then x.p1 else
  if label = "The appeal is at the instance of the applicant, the Attorney General of the province concerned or the Attorney General of Canada." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_COURT_OF_APPEAL.statement =
      "On judgment issued on return of the writ, an appeal lies to the court of appeal only at the instance of the applicant, the Attorney General of the province concerned or the Attorney General of Canada." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_COURT_OF_APPEAL.kind with
    | .permission => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_COURT_OF_APPEAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_COURT_OF_APPEAL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_COURT_OF_APPEAL.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_COURT_OF_APPEAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_COURT_OF_APPEAL, lookup] <;> grind

end CC_784_5_COURT_OF_APPEAL

namespace CC_784_5_SUPREME_COURT

structure Findings where
  p1 : Bool -- A judgment was issued on the return of a writ of habeas corpus ad subjiciendum.
  p2 : Bool -- The court of appeal made a judgment on the appeal from the judgment on return.
  p3 : Bool -- The appeal is at the instance of the applicant, the Attorney General of the province concerned or the Attorney General of Canada.
  p4 : Bool -- The Supreme Court of Canada has granted leave for the further appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judgment was issued on the return of a writ of habeas corpus ad subjiciendum." then x.p1 else
  if label = "The court of appeal made a judgment on the appeal from the judgment on return." then x.p2 else
  if label = "The appeal is at the instance of the applicant, the Attorney General of the province concerned or the Attorney General of Canada." then x.p3 else
  if label = "The Supreme Court of Canada has granted leave for the further appeal." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_SUPREME_COURT.statement =
      "From that judgment of the court of appeal, a further appeal lies to the Supreme Court of Canada with that Court’s leave, at the instance of the applicant, the Attorney General of the province concerned or the Attorney General of Canada." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_SUPREME_COURT.kind with
    | .permission => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_SUPREME_COURT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_SUPREME_COURT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_SUPREME_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_SUPREME_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_5_SUPREME_COURT, lookup] <;> grind

end CC_784_5_SUPREME_COURT

namespace CC_784_6

structure Findings where
  p1 : Bool -- An appeal in a habeas corpus matter is directed to the court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An appeal in a habeas corpus matter is directed to the court." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_6.statement =
      "Hear the appeal in habeas corpus at an early date, within or outside the prescribed sessions." then
    match CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_6.kind with
    | .duty => CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_6.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraordinaryRemediesReview.rule_CC_784_6, lookup] <;> grind

end CC_784_6

end CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning

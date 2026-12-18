import CaLaw.Rules.CcMentalDisorderStays

/-! cc-mental-disorder-stays. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderStaysMeaning
open CaLaw.Rules

namespace CC_672_851_1

structure Findings where
  p1 : Bool -- The accused has been found unfit to stand trial.
  p2 : Bool -- The Review Board has held a hearing under section 672.81 or 672.82 in respect of the accused.
  p3 : Bool -- On the basis of any relevant information, in the Board's opinion the accused remains unfit, is not likely ever to become fit, and poses no significant threat to public safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused has been found unfit to stand trial." then x.p1 else
  if label = "The Review Board has held a hearing under section 672.81 or 672.82 in respect of the accused." then x.p2 else
  if label = "On the basis of any relevant information, in the Board's opinion the accused remains unfit, is not likely ever to become fit, and poses no significant threat to public safety." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_1.statement =
      "The Review Board may, on its own motion, recommend a stay inquiry to the court with jurisdiction over the offence charged against the accused found unfit to stand trial. It must have held a hearing for that accused under section 672.81 or 672.82 and consider that the accused remains unfit, is unlikely ever to become fit, and poses no significant threat to public safety. Its opinion is based on any relevant information, including disposition information within subsection 672.51(1) and an assessment report from an assessment ordered under paragraph 672.121(a)." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_1, lookup] <;> grind

end CC_672_851_1

namespace CC_672_851_2

structure Findings where
  p1 : Bool -- The Review Board recommends that the court hold an inquiry under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Review Board recommends that the court hold an inquiry under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_2.statement =
      "If it recommends that the court hold an inquiry, the Review Board must notify the accused, the prosecutor and any other party it considers to have a substantial interest in protecting the interests of the accused. The French describes that party as having an intérêt réel in protecting the accused's interests. Reserve disputed party eligibility that turns on the distinction." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_2, lookup] <;> grind

end CC_672_851_2

namespace CC_672_851_3

structure Findings where
  p1 : Bool -- The court receives the recommendation under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court receives the recommendation under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_3.statement =
      "As soon as practicable after receiving the Review Board recommendation under subsection (1), the court may hold an inquiry to determine whether to order a stay." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_3.kind with
    | .power => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_3, lookup] <;> grind

end CC_672_851_3

namespace CC_672_851_4

structure Findings where
  p1 : Bool -- On the basis of relevant information, the court considers that the accused remains unfit, is not likely ever to become fit, and poses no significant threat to public safety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On the basis of relevant information, the court considers that the accused remains unfit, is not likely ever to become fit, and poses no significant threat to public safety." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_4.statement =
      "On its own motion, the court may hold an inquiry to determine whether to order a stay if it considers, based on relevant information, that the accused remains unfit, is unlikely ever to become fit, and poses no significant threat to public safety." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_4.kind with
    | .power => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_4, lookup] <;> grind

end CC_672_851_4

namespace CC_672_851_5

structure Findings where
  p1 : Bool -- The court holds an inquiry under subsection (3) or (4).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court holds an inquiry under subsection (3) or (4)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_5.statement =
      "The court must order an assessment of the accused when it holds an inquiry under subsection (3) or (4)." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_5.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_5, lookup] <;> grind

end CC_672_851_5

namespace CC_672_851_6

structure Findings where
  p1 : Bool -- The court holds an inquiry under section 672.851.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court holds an inquiry under section 672.851." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_6.statement =
      "Section 672.51 applies to a court inquiry under section 672.851, whether the inquiry follows a Review Board recommendation or proceeds on the court's own motion." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_6.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_6, lookup] <;> grind

end CC_672_851_6

namespace CC_672_851_7

structure Findings where
  p1 : Bool -- The court completes an inquiry under this section.
  p2 : Bool -- On the basis of clear information, the court is satisfied the accused remains unfit and is unlikely ever to become fit.
  p3 : Bool -- The court is satisfied the accused poses no significant threat to public safety.
  p4 : Bool -- The court is satisfied a stay serves the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court completes an inquiry under this section." then x.p1 else
  if label = "On the basis of clear information, the court is satisfied the accused remains unfit and is unlikely ever to become fit." then x.p2 else
  if label = "The court is satisfied the accused poses no significant threat to public safety." then x.p3 else
  if label = "The court is satisfied a stay serves the proper administration of justice." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_7.statement =
      "On completing the inquiry, the court may order a stay if it is satisfied of all three requirements. On clear information it must be satisfied the accused remains unfit and is not likely ever to become fit. It must also be satisfied the accused poses no significant threat to public safety and that a stay serves the proper administration of justice. The French uses renseignements concluants for the information about unfitness. Reserve cases that turn on the precise difference between those expressions." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_7.kind with
    | .power => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_7, lookup] <;> grind

end CC_672_851_7

namespace CC_672_851_8

structure Findings where
  p1 : Bool -- The court is deciding whether a stay serves the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is deciding whether a stay serves the proper administration of justice." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_8.statement =
      "To decide whether a stay serves the proper administration of justice, the court must consider any submissions of the prosecutor, the accused and all other parties. It must also consider the nature and seriousness of the alleged offence, both beneficial and adverse effects of a stay including effects on public confidence in justice, elapsed time since the alleged offence and whether a section 672.33 evidence-sufficiency inquiry has taken place, and any other factor it considers relevant." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_8.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_8, lookup] <;> grind

end CC_672_851_8

namespace CC_672_851_9_GRANTED

structure Findings where
  p1 : Bool -- The court orders a stay under this section.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court orders a stay under this section." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_GRANTED.statement =
      "If the court orders a stay, any disposition made in respect of the accused ceases to have effect." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_GRANTED.kind with
    | .applicationGate => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_GRANTED.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_GRANTED.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_GRANTED.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_GRANTED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_GRANTED, lookup] <;> grind

end CC_672_851_9_GRANTED

namespace CC_672_851_9_REFUSED

structure Findings where
  p1 : Bool -- The court determines the inquiry without ordering a stay.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court determines the inquiry without ordering a stay." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_REFUSED.statement =
      "If the court does not order a stay, the unfitness finding and any disposition respecting the accused remain in force until the Review Board holds a disposition hearing and makes a disposition respecting the accused under section 672.83." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_REFUSED.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_REFUSED.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_REFUSED.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_REFUSED.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_REFUSED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_851_9_REFUSED, lookup] <;> grind

end CC_672_851_9_REFUSED

namespace CC_672_852_1

structure Findings where
  p1 : Bool -- The appeal is against a stay granted under subsection 672.851(7).
  p2 : Bool -- In the Court of Appeal's opinion the order is unreasonable or cannot be supported by the evidence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The appeal is against a stay granted under subsection 672.851(7)." then x.p1 else
  if label = "In the Court of Appeal's opinion the order is unreasonable or cannot be supported by the evidence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_1.statement =
      "The Court of Appeal may allow an appeal against an order granting a stay under subsection 672.851(7) if it considers the order unreasonable or unsupported by the evidence." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_1, lookup] <;> grind

end CC_672_852_1

namespace CC_672_852_2

structure Findings where
  p1 : Bool -- The Court of Appeal allows the appeal against the stay under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Court of Appeal allows the appeal against the stay under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_2.statement =
      "After allowing the appeal, the Court of Appeal may set aside the stay order and restore the unfitness finding and the disposition made respecting the accused in the English text. The French joins those two restored items with ou. Reserve a remedy that restores just one item or otherwise turns on that difference." then
    match CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderStays.rule_CC_672_852_2, lookup] <;> grind

end CC_672_852_2

end CaLaw.Semantics.CcMentalDisorderStaysMeaning

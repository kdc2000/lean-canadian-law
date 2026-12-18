import CaLaw.Rules.CcMentalDisorderFitness

/-! cc-mental-disorder-fitness. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderFitnessMeaning
open CaLaw.Rules

namespace CC_672_22

structure Findings where
  hasAccused : Bool
  hasUnfitnessEstablished : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_22.statement =
      "An accused is presumed fit to stand trial unless the court is satisfied on the balance of probabilities that the accused is unfit to stand trial." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_22.kind with
    | .definition => (if x.hasAccused then (!x.hasUnfitnessEstablished) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_22.Findings) : Prop :=
  (x.hasAccused = true) ∧ ¬ (x.hasUnfitnessEstablished = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_22.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_22.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_22] <;> grind

end CC_672_22

namespace CC_672_23_1

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe the accused is unfit to stand trial.
  p2 : Bool -- The direction is before a verdict is rendered.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe the accused is unfit to stand trial." then x.p1 else
  if label = "The direction is before a verdict is rendered." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_1.statement =
      "The court may direct the issue of the accused’s fitness to be tried, on its own motion or on an application by the accused or prosecutor." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_1, lookup] <;> grind

end CC_672_23_1

namespace CC_672_23_2

structure Findings where
  p1 : Bool -- The accused or prosecutor makes an application under subsection 672.23(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused or prosecutor makes an application under subsection 672.23(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_2.statement =
      "An accused or prosecutor who applies under subsection (1) bears the burden of proving that the accused is unfit to stand trial. The burden allocation is carried as a definition under the project convention; no separate burden kind exists." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_2.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_23_2, lookup] <;> grind

end CC_672_23_2

namespace CC_672_24_1

structure Findings where
  p1 : Bool -- The court has reasonable grounds to believe the accused is unfit to stand trial.
  p2 : Bool -- The accused is not represented by counsel.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has reasonable grounds to believe the accused is unfit to stand trial." then x.p1 else
  if label = "The accused is not represented by counsel." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_1.statement =
      "The court shall order that an unrepresented accused be represented by counsel." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_1, lookup] <;> grind

end CC_672_24_1

namespace CC_672_24_2

structure Findings where
  p1 : Bool -- Counsel was assigned under subsection 672.24(1).
  p2 : Bool -- Legal aid was not granted under a provincial legal aid program.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Counsel was assigned under subsection 672.24(1)." then x.p1 else
  if label = "Legal aid was not granted under a provincial legal aid program." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_2.statement =
      "The Attorney General shall pay assigned counsel’s fees and disbursements to the extent the accused is unable to pay them." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_2, lookup] <;> grind

end CC_672_24_2

namespace CC_672_24_3_APPLICATION

structure Findings where
  p1 : Bool -- Counsel and the Attorney General cannot agree on counsel’s fees or disbursements.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Counsel and the Attorney General cannot agree on counsel’s fees or disbursements." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_APPLICATION.statement =
      "The English text permits the Attorney General or counsel to apply to the registrar to tax disputed counsel fees or disbursements when they cannot agree. The French text specifies that this occurs in applying subsection (2); cases turning on that added scope are reserved." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_APPLICATION.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_APPLICATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_APPLICATION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_APPLICATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_APPLICATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_APPLICATION, lookup] <;> grind

end CC_672_24_3_APPLICATION

namespace CC_672_24_3_TAXATION

structure Findings where
  p1 : Bool -- Counsel and the Attorney General cannot agree on counsel’s fees or disbursements.
  p2 : Bool -- The Attorney General or counsel applies to the registrar.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Counsel and the Attorney General cannot agree on counsel’s fees or disbursements." then x.p1 else
  if label = "The Attorney General or counsel applies to the registrar." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_TAXATION.statement =
      "The registrar may tax disputed counsel fees and disbursements after an application by the Attorney General or counsel when they cannot agree on the amount. The French text specifies application of subsection (2); cases turning on that additional scope are reserved." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_TAXATION.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_TAXATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_TAXATION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_TAXATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_TAXATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_24_3_TAXATION, lookup] <;> grind

end CC_672_24_3_TAXATION

namespace CC_672_25_1

structure Findings where
  p1 : Bool -- The offence may be prosecuted by indictment or is punishable on summary conviction.
  p2 : Bool -- The prosecutor has not yet elected to proceed by indictment or summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence may be prosecuted by indictment or is punishable on summary conviction." then x.p1 else
  if label = "The prosecutor has not yet elected to proceed by indictment or summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_1.statement =
      "The court shall postpone directing a fitness trial until the prosecutor elects to proceed by indictment or summary conviction in the specified proceedings." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_1, lookup] <;> grind

end CC_672_25_1

namespace CC_672_25_2_a

structure Findings where
  p1 : Bool -- The fitness issue arises before the close of the prosecution case at a preliminary inquiry.
  p2 : Bool -- Any postponement ends no later than when the accused is called on to answer the charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The fitness issue arises before the close of the prosecution case at a preliminary inquiry." then x.p1 else
  if label = "Any postponement ends no later than when the accused is called on to answer the charge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_a.statement =
      "The court may postpone directing the fitness trial, where the issue arises before the prosecution closes at a preliminary inquiry, until no later than when the accused is called on to answer the charge." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_a.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_a, lookup] <;> grind

end CC_672_25_2_a

namespace CC_672_25_2_b

structure Findings where
  p1 : Bool -- The fitness issue arises before the close of the prosecution case at trial.
  p2 : Bool -- Any postponement ends no later than the opening of the defence case unless the accused moves for a later time directed by the court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The fitness issue arises before the close of the prosecution case at trial." then x.p1 else
  if label = "Any postponement ends no later than the opening of the defence case unless the accused moves for a later time directed by the court." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_b.statement =
      "The court may postpone directing the fitness trial, where the issue arises before the prosecution closes at trial, until no later than the opening of the defence case, or later on the accused’s motion." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_b.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_25_2_b, lookup] <;> grind

end CC_672_25_2_b

namespace CC_672_26_a

structure Findings where
  p1 : Bool -- The accused is tried or is to be tried before a judge and jury.
  p2 : Bool -- The judge directs the fitness trial before the accused is given in charge to a jury for trial on the indictment.
  p3 : Bool -- The accused consents before the jury is sworn to try issues on the indictment; consent is not a prerequisite to swearing the jury to try fitness.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is tried or is to be tried before a judge and jury." then x.p1 else
  if label = "The judge directs the fitness trial before the accused is given in charge to a jury for trial on the indictment." then x.p2 else
  if label = "The accused consents before the jury is sworn to try issues on the indictment; consent is not a prerequisite to swearing the jury to try fitness." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_a.statement =
      "If the judge directs a fitness trial before the accused is given in charge, the required provincial jury shall be sworn to try fitness; with the accused’s consent, that jury is also sworn to try the issues on the indictment." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_a, lookup] <;> grind

end CC_672_26_a

namespace CC_672_26_b

structure Findings where
  p1 : Bool -- The accused is tried or is to be tried before a judge and jury.
  p2 : Bool -- The judge directs the fitness trial after the accused has been given in charge to a jury for trial on the indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is tried or is to be tried before a judge and jury." then x.p1 else
  if label = "The judge directs the fitness trial after the accused has been given in charge to a jury for trial on the indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_b.statement =
      "If the judge directs a fitness trial after the accused has been given in charge to a jury, that jury shall also be sworn to try fitness." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_26_b, lookup] <;> grind

end CC_672_26_b

namespace CC_672_27

structure Findings where
  p1 : Bool -- The accused is tried or is to be tried before a court other than a court composed of a judge and jury; or the issue arises before a court at a preliminary inquiry or another stage of proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is tried or is to be tried before a court other than a court composed of a judge and jury; or the issue arises before a court at a preliminary inquiry or another stage of proceedings." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_27.statement =
      "The court shall determine the fitness issue and render a verdict if the accused is tried or to be tried before a court other than a judge-and-jury court, or if the issue arises at a preliminary inquiry or another stage of proceedings. French consolidation combines the two English branches in one sentence." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_27.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_27.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_27.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_27.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_27.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_27, lookup] <;> grind

end CC_672_27

namespace CC_672_28

structure Findings where
  p1 : Bool -- The verdict on the fitness issue is that the accused is fit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The verdict on the fitness issue is that the accused is fit to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_28.statement =
      "When the verdict is that the accused is fit, the proceeding shall continue as if the fitness issue had never arisen." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_28.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_28.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_28.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_28.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_28.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_28, lookup] <;> grind

end CC_672_28

namespace CC_672_29

structure Findings where
  p1 : Bool -- The accused is detained in custody when a verdict of fitness is delivered.
  p2 : Bool -- The court has reasonable grounds to believe the accused would become unfit if released.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is detained in custody when a verdict of fitness is delivered." then x.p1 else
  if label = "The court has reasonable grounds to believe the accused would become unfit if released." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_29.statement =
      "The court may detain an accused in a hospital until trial is complete if the accused is in custody after a fit verdict and release would likely make the accused unfit." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_29.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_29.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_29.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_29.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_29.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_29, lookup] <;> grind

end CC_672_29

namespace CC_672_3

structure Findings where
  p1 : Bool -- The court postponed directing the fitness trial under subsection 672.25(2).
  p2 : Bool -- The accused is discharged or acquitted before the issue is tried.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court postponed directing the fitness trial under subsection 672.25(2)." then x.p1 else
  if label = "The accused is discharged or acquitted before the issue is tried." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_3.statement =
      "The English text says that after a postponement under subsection 672.25(2), the fitness issue shall not be tried if the accused is discharged or acquitted before it is tried. The French text says the court is then dessaisi of the question. This slice records both formulations and does not decide whether their procedural effects are identical." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_3.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderFitness.CC_672_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_3, lookup] <;> grind

end CC_672_3

namespace CC_672_31

structure Findings where
  p1 : Bool -- The verdict on trial of the issue is that the accused is unfit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The verdict on trial of the issue is that the accused is unfit to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_31.statement =
      "On a verdict that the accused is unfit, any plea made shall be set aside and any jury discharged." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_31.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_31.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_31.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_31.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_31.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_31, lookup] <;> grind

end CC_672_31

namespace CC_672_32_1

structure Findings where
  p1 : Bool -- The accused was found unfit to stand trial.
  p2 : Bool -- The accused subsequently becomes fit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was found unfit to stand trial." then x.p1 else
  if label = "The accused subsequently becomes fit to stand trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_1.statement =
      "A verdict of unfit does not prevent a later trial if the accused becomes fit to stand trial." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_1.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_1, lookup] <;> grind

end CC_672_32_1

namespace CC_672_32_2

structure Findings where
  p1 : Bool -- A party asserts that the accused subsequently became fit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A party asserts that the accused subsequently became fit to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_2.statement =
      "The party asserting that the accused subsequently became fit bears the burden of proving it on a balance of probabilities. The burden allocation is carried as a definition under the project convention; no separate burden kind exists." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_2.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_32_2, lookup] <;> grind

end CC_672_32_2

namespace CC_672_33_1

structure Findings where
  p1 : Bool -- The accused was found unfit to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was found unfit to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1.statement =
      "The court shall hold an inquiry no later than two years after an unfit verdict and every two years thereafter until acquittal under subsection (6) or trial, to decide whether sufficient evidence can then be adduced for trial." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1, lookup] <;> grind

end CC_672_33_1

namespace CC_672_33_1_1

structure Findings where
  p1 : Bool -- An application is made by the prosecutor or accused.
  p2 : Bool -- The court is satisfied that an extension is necessary for the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An application is made by the prosecutor or accused." then x.p1 else
  if label = "The court is satisfied that an extension is necessary for the proper administration of justice." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1_1.statement =
      "Despite subsection (1), the court may extend the inquiry period if satisfied on an application by the prosecutor or accused that extension is necessary for the proper administration of justice." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1_1.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_1_1, lookup] <;> grind

end CC_672_33_1_1

namespace CC_672_33_2

structure Findings where
  p1 : Bool -- The accused applies.
  p2 : Bool -- The application and any written material submitted by the accused give reason to doubt there is a prima facie case against the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused applies." then x.p1 else
  if label = "The application and any written material submitted by the accused give reason to doubt there is a prima facie case against the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_2.statement =
      "On the accused’s application, the court may order an inquiry at any time if the application and submitted written material give reason to doubt a prima facie case." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_2.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_2, lookup] <;> grind

end CC_672_33_2

namespace CC_672_33_3

structure Findings where
  p1 : Bool -- An inquiry is held under section 672.33.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An inquiry is held under section 672.33." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_3.statement =
      "At an inquiry under this section, the prosecutor bears the burden of proving that sufficient evidence can be adduced to put the accused on trial. The burden allocation is carried as a definition under the project convention; no separate burden kind exists." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_3.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_3, lookup] <;> grind

end CC_672_33_3

namespace CC_672_33_4_a

structure Findings where
  p1 : Bool -- An inquiry is held under section 672.33.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An inquiry is held under section 672.33." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_a.statement =
      "English scope: at an inquiry, the court shall receive as evidence an affidavit containing evidence that would be admissible if its maker gave it as a witness in court. The French text instead states that an affidavit is admissible and qualifies it by its contents; this slice records the distinct wording and reserves cases turning on the difference." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_a, lookup] <;> grind

end CC_672_33_4_a

namespace CC_672_33_4_b

structure Findings where
  p1 : Bool -- An inquiry is held under section 672.33.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An inquiry is held under section 672.33." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_b.statement =
      "English scope: at an inquiry, the court shall receive as evidence a certified copy of oral testimony given at a prior inquiry or hearing before a court concerning the charged offence. The French text covers prior similar hearings or judicial proceedings concerning the offence; this slice records the broader French wording and reserves cases turning on that scope difference." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_4_b, lookup] <;> grind

end CC_672_33_4_b

namespace CC_672_33_5

structure Findings where
  p1 : Bool -- An inquiry is held under section 672.33.
  p2 : Bool -- The court concludes that the interests of justice require following those practices and procedures.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An inquiry is held under section 672.33." then x.p1 else
  if label = "The court concludes that the interests of justice require following those practices and procedures." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_5.statement =
      "The court may determine how an inquiry is conducted and may follow preliminary-inquiry practices and procedures in Part XVIII if the interests of justice so require." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_5.kind with
    | .power => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_5, lookup] <;> grind

end CC_672_33_5

namespace CC_672_33_6

structure Findings where
  p1 : Bool -- An inquiry under section 672.33 is complete.
  p2 : Bool -- English text: the court is satisfied sufficient evidence cannot be adduced to put the accused on trial.
  p3 : Bool -- French text: at an inquiry under subsection (1), the prosecutor has not demonstrated that sufficient evidence still exists to order trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An inquiry under section 672.33 is complete." then x.p1 else
  if label = "English text: the court is satisfied sufficient evidence cannot be adduced to put the accused on trial." then x.p2 else
  if label = "French text: at an inquiry under subsection (1), the prosecutor has not demonstrated that sufficient evidence still exists to order trial." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_6.statement =
      "The English text requires acquittal on completion of the inquiry if the court is satisfied that sufficient evidence cannot be adduced to put the accused on trial. The French text requires acquittal if, at an inquiry under subsection (1), the prosecutor has not demonstrated that sufficient evidence still exists. This slice records both formulations and reserves any case turning on their distinct test or timing." then
    match CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_6.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderFitness.CC_672_33_6, lookup] <;> grind

end CC_672_33_6

end CaLaw.Semantics.CcMentalDisorderFitnessMeaning

import CaLaw.Rules.SentencingHearings

/-! cc-sentencing-procedure-hearing. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingHearingsMeaning
open CaLaw.Rules

namespace CC_723_1

structure Findings where
  p1 : Bool -- Before the court determines the sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Before the court determines the sentence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_723_1.statement =
      "Give the prosecutor and the offender (or the offender's counsel, as applicable in the French text) an opportunity to make submissions on facts relevant to the proposed sentence." then
    match CaLaw.Rules.SentencingHearings.rule_CC_723_1.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_723_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_723_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_723_1, lookup] <;> grind

end CC_723_1

namespace CC_723_2

structure Findings where
  p1 : Bool -- The prosecutor or the offender presents relevant evidence at sentencing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor or the offender presents relevant evidence at sentencing." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_723_2.statement =
      "Hear all relevant evidence presented by the prosecutor or the offender." then
    match CaLaw.Rules.SentencingHearings.rule_CC_723_2.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_723_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_723_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_723_2, lookup] <;> grind

end CC_723_2

namespace CC_723_3

structure Findings where
  p1 : Bool -- The court acts on its own motion.
  p2 : Bool -- The court has heard argument from the prosecutor and the offender.
  p3 : Bool -- The evidence would assist in determining the appropriate sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court acts on its own motion." then x.p1 else
  if label = "The court has heard argument from the prosecutor and the offender." then x.p2 else
  if label = "The evidence would assist in determining the appropriate sentence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_723_3.statement =
      "On its own motion the court may require production of evidence that would assist it in determining the appropriate sentence." then
    match CaLaw.Rules.SentencingHearings.rule_CC_723_3.kind with
    | .power => CaLaw.Rules.SentencingHearings.rule_CC_723_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_723_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_723_3, lookup] <;> grind

end CC_723_3

namespace CC_723_4

structure Findings where
  p1 : Bool -- The court has consulted the parties.
  p2 : Bool -- Compulsion is necessary in the interests of justice.
  p3 : Bool -- The person is a compellable witness whose appearance would assist in determining the appropriate sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has consulted the parties." then x.p1 else
  if label = "Compulsion is necessary in the interests of justice." then x.p2 else
  if label = "The person is a compellable witness whose appearance would assist in determining the appropriate sentence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_723_4.statement =
      "Compel a person who is a compellable witness to appear to assist it in determining the appropriate sentence." then
    match CaLaw.Rules.SentencingHearings.rule_CC_723_4.kind with
    | .power => CaLaw.Rules.SentencingHearings.rule_CC_723_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_723_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_723_4, lookup] <;> grind

end CC_723_4

namespace CC_723_5_HEARSAY

structure Findings where
  p1 : Bool -- The proceeding is a sentencing proceeding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is a sentencing proceeding." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_723_5_HEARSAY.statement =
      "Hearsay evidence is admissible at sentencing proceedings." then
    match CaLaw.Rules.SentencingHearings.rule_CC_723_5_HEARSAY.kind with
    | .permission => CaLaw.Rules.SentencingHearings.rule_CC_723_5_HEARSAY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_HEARSAY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_HEARSAY.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_HEARSAY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_723_5_HEARSAY, lookup] <;> grind

end CC_723_5_HEARSAY

namespace CC_723_5_COMPEL

structure Findings where
  p1 : Bool -- The proceeding is a sentencing proceeding.
  p2 : Bool -- The court considers compulsion in the interests of justice.
  p3 : Bool -- The person has personal knowledge of the matter (paragraph (a)).
  p4 : Bool -- The person is reasonably available; the French text says normally available to appear (paragraph (b)).
  p5 : Bool -- The person is a compellable witness (paragraph (c)).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is a sentencing proceeding." then x.p1 else
  if label = "The court considers compulsion in the interests of justice." then x.p2 else
  if label = "The person has personal knowledge of the matter (paragraph (a))." then x.p3 else
  if label = "The person is reasonably available; the French text says normally available to appear (paragraph (b))." then x.p4 else
  if label = "The person is a compellable witness (paragraph (c))." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_723_5_COMPEL.statement =
      "The court may compel testimony under the separate interests-of-justice test in subsection (5)." then
    match CaLaw.Rules.SentencingHearings.rule_CC_723_5_COMPEL.kind with
    | .power => CaLaw.Rules.SentencingHearings.rule_CC_723_5_COMPEL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_COMPEL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_COMPEL.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_COMPEL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_723_5_COMPEL, lookup] <;> grind

end CC_723_5_COMPEL

namespace CC_724_1

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- The information was disclosed during trial or sentencing, or both the prosecutor and the offender agreed on the fact.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "The information was disclosed during trial or sentencing, or both the prosecutor and the offender agreed on the fact." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_1.statement =
      "The court may accept as proved information disclosed at trial or at sentencing and facts agreed on by the prosecutor and the offender." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_1.kind with
    | .power => CaLaw.Rules.SentencingHearings.rule_CC_724_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_1, lookup] <;> grind

end CC_724_1

namespace CC_724_2A

structure Findings where
  p1 : Bool -- The court is composed of a judge and jury.
  p2 : Bool -- The fact was essential to the jury's guilty verdict.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is composed of a judge and jury." then x.p1 else
  if label = "The fact was essential to the jury's guilty verdict." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_2A.statement =
      "Accept as proved all express or implied facts essential to the jury's guilty verdict." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_2A.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_724_2A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_2A, lookup] <;> grind

end CC_724_2A

namespace CC_724_2B

structure Findings where
  p1 : Bool -- The court is composed of a judge and jury.
  p2 : Bool -- The other fact is relevant and was disclosed by trial evidence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is composed of a judge and jury." then x.p1 else
  if label = "The other fact is relevant and was disclosed by trial evidence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_2B.statement =
      "Find another relevant fact disclosed by the trial evidence proved, or hear evidence about that fact from either party." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_2B.kind with
    | .power => CaLaw.Rules.SentencingHearings.rule_CC_724_2B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_2B, lookup] <;> grind

end CC_724_2B

namespace CC_724_3A

structure Findings where
  p1 : Bool -- A fact relevant to determining the sentence is disputed.
  p2 : Bool -- The court is not satisfied that sufficient evidence was adduced at the trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A fact relevant to determining the sentence is disputed." then x.p1 else
  if label = "The court is not satisfied that sufficient evidence was adduced at the trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_3A.statement =
      "Request evidence of the disputed fact's existence unless satisfied that sufficient evidence was adduced at trial." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_3A.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_724_3A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_3A, lookup] <;> grind

end CC_724_3A

namespace CC_724_3B

structure Findings where
  p1 : Bool -- A fact relevant to determining the sentence is disputed.
  p2 : Bool -- The party wishes to rely on the fact.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A fact relevant to determining the sentence is disputed." then x.p1 else
  if label = "The party wishes to rely on the fact." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_3B.statement =
      "The party wishing to rely on a disputed relevant fact bears the burden of proving it, including when the fact appears in a presentence report." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_3B.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_724_3B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_3B, lookup] <;> grind

end CC_724_3B

namespace CC_724_3C

structure Findings where
  p1 : Bool -- A fact relevant to determining the sentence is disputed.
  p2 : Bool -- The other party called the witness.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A fact relevant to determining the sentence is disputed." then x.p1 else
  if label = "The other party called the witness." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_3C.statement =
      "Cross-examine any witness called by the other party." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_3C.kind with
    | .permission => CaLaw.Rules.SentencingHearings.rule_CC_724_3C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_3C, lookup] <;> grind

end CC_724_3C

namespace CC_724_3D

structure Findings where
  p1 : Bool -- A fact relevant to determining the sentence is disputed.
  p2 : Bool -- The court proposes to rely on the fact to determine the sentence.
  p3 : Bool -- Paragraph (e) does not govern the fact.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A fact relevant to determining the sentence is disputed." then x.p1 else
  if label = "The court proposes to rely on the fact to determine the sentence." then x.p2 else
  if label = "Paragraph (e) does not govern the fact." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_3D.statement =
      "Subject to paragraph (e), be satisfied on a balance of probabilities that the disputed fact exists before relying on it to determine sentence." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_3D.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_724_3D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3D.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_3D, lookup] <;> grind

end CC_724_3D

namespace CC_724_3E

structure Findings where
  p1 : Bool -- A fact relevant to determining the sentence is disputed.
  p2 : Bool -- The dispute concerns an aggravating fact or previous conviction of the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A fact relevant to determining the sentence is disputed." then x.p1 else
  if label = "The dispute concerns an aggravating fact or previous conviction of the offender." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_724_3E.statement =
      "Establish the existence of any disputed aggravating fact or previous conviction of the offender by proof beyond a reasonable doubt." then
    match CaLaw.Rules.SentencingHearings.rule_CC_724_3E.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_724_3E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3E.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3E.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_724_3E, lookup] <;> grind

end CC_724_3E

namespace CC_725_1A

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- The same court found the offender guilty of each other offence.
  p3 : Bool -- It is possible and appropriate to do so.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "The same court found the offender guilty of each other offence." then x.p2 else
  if label = "It is possible and appropriate to do so." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1A.statement =
      "Consider the other offences of which the same court found the offender guilty when it is possible and appropriate to do so." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1A.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1A, lookup] <;> grind

end CC_725_1A

namespace CC_725_1A_SENTENCE

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- The same court found the offender guilty of each other offence.
  p3 : Bool -- It is possible and appropriate to do so.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "The same court found the offender guilty of each other offence." then x.p2 else
  if label = "It is possible and appropriate to do so." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1A_SENTENCE.statement =
      "Determine the sentence to impose for each of the other offences of which the same court found the offender guilty when it is possible and appropriate to do so." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1A_SENTENCE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_1A_SENTENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A_SENTENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A_SENTENCE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A_SENTENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1A_SENTENCE, lookup] <;> grind

end CC_725_1A_SENTENCE

namespace CC_725_1B

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- Both the Attorney General and the offender consent.
  p3 : Bool -- The offender consents to plead guilty to the outstanding charge and actually pleads guilty.
  p4 : Bool -- The court has jurisdiction to try the charge.
  p5 : Bool -- The court does not consider separate prosecution necessary in the public interest for the charge in question.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "Both the Attorney General and the offender consent." then x.p2 else
  if label = "The offender consents to plead guilty to the outstanding charge and actually pleads guilty." then x.p3 else
  if label = "The court has jurisdiction to try the charge." then x.p4 else
  if label = "The court does not consider separate prosecution necessary in the public interest for the charge in question." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1B.statement =
      "Consider each eligible outstanding charge against the offender, subject to the court's public-interest separate-prosecution exception." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1B.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1B, lookup] <;> grind

end CC_725_1B

namespace CC_725_1B_SENTENCE

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- Both the Attorney General and the offender consent.
  p3 : Bool -- The offender consents to plead guilty to the outstanding charge and actually pleads guilty.
  p4 : Bool -- The court has jurisdiction to try the charge.
  p5 : Bool -- The court does not consider separate prosecution necessary in the public interest for the charge in question.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "Both the Attorney General and the offender consent." then x.p2 else
  if label = "The offender consents to plead guilty to the outstanding charge and actually pleads guilty." then x.p3 else
  if label = "The court has jurisdiction to try the charge." then x.p4 else
  if label = "The court does not consider separate prosecution necessary in the public interest for the charge in question." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1B_SENTENCE.statement =
      "Determine the sentence to impose for each eligible outstanding charge, subject to the court's public-interest separate-prosecution exception." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1B_SENTENCE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_1B_SENTENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_SENTENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_SENTENCE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_SENTENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1B_SENTENCE, lookup] <;> grind

end CC_725_1B_SENTENCE

namespace CC_725_1B_1

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- The court does not consider separate prosecution necessary in the public interest for the charge in question.
  p3 : Bool -- (i) Both the Attorney General and the offender consent.
  p4 : Bool -- (ii) The court has jurisdiction to try each charge.
  p5 : Bool -- (iii) Each charge was described in open court. The French text says the proceeding took place in a public hearing.
  p6 : Bool -- (iv) The offender agreed with the facts asserted in the description of each charge. The French text says the offender acknowledged the truth of the facts in question.
  p7 : Bool -- (v) The offender acknowledged having committed the offence described in each charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "The court does not consider separate prosecution necessary in the public interest for the charge in question." then x.p2 else
  if label = "(i) Both the Attorney General and the offender consent." then x.p3 else
  if label = "(ii) The court has jurisdiction to try each charge." then x.p4 else
  if label = "(iii) Each charge was described in open court. The French text says the proceeding took place in a public hearing." then x.p5 else
  if label = "(iv) The offender agreed with the facts asserted in the description of each charge. The French text says the offender acknowledged the truth of the facts in question." then x.p6 else
  if label = "(v) The offender acknowledged having committed the offence described in each charge." then x.p7 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1B_1.statement =
      "Consider each eligible outstanding charge against the offender, except where the court considers separate prosecution necessary in the public interest. All five statutory conditions apply." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1B_1.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_1B_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true) ∧ (x.p7 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1B_1, lookup] <;> grind

end CC_725_1B_1

namespace CC_725_1C

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- The facts form part of the circumstances of the offence and could support a separate charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "The facts form part of the circumstances of the offence and could support a separate charge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1C.statement =
      "Consider facts that form part of the circumstances of the offence and could form the basis of a separate charge." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1C.kind with
    | .power => CaLaw.Rules.SentencingHearings.rule_CC_725_1C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1C, lookup] <;> grind

end CC_725_1C

namespace CC_725_1_1

structure Findings where
  p1 : Bool -- Consent under paragraph (1)(b) or (1)(b.1) is under consideration.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Consent under paragraph (1)(b) or (1)(b.1) is under consideration." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_1_1.statement =
      "Take the public interest into account before giving consent for paragraph (1)(b) or (1)(b.1)." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_1_1.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_1_1, lookup] <;> grind

end CC_725_1_1

namespace CC_725_2A

structure Findings where
  p1 : Bool -- An outstanding charge was considered in determining sentence under paragraph (1)(b.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An outstanding charge was considered in determining sentence under paragraph (1)(b.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_2A.statement =
      "Note the outstanding charges considered under paragraph (1)(b.1) on the information or indictment." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_2A.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_2A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_2A, lookup] <;> grind

end CC_725_2A

namespace CC_725_2B

structure Findings where
  p1 : Bool -- Facts were considered in determining sentence under paragraph (1)(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Facts were considered in determining sentence under paragraph (1)(c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_2B.statement =
      "Note the facts considered under paragraph (1)(c) on the information or indictment." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_2B.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_725_2B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_2B, lookup] <;> grind

end CC_725_2B

namespace CC_725_2_BAR

structure Findings where
  p1 : Bool -- The offence was described in a charge the court must note under paragraph (a) or disclosed by facts it must note under paragraph (b).
  p2 : Bool -- The underlying conviction has not been set aside or quashed on appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence was described in a charge the court must note under paragraph (a) or disclosed by facts it must note under paragraph (b)." then x.p1 else
  if label = "The underlying conviction has not been set aside or quashed on appeal." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_725_2_BAR.statement =
      "Further proceedings may not be taken for an offence described in the charges the court must note under paragraph (a) or disclosed by the facts it must note under paragraph (b), unless the underlying conviction for which sentence is imposed is set aside or quashed on appeal." then
    match CaLaw.Rules.SentencingHearings.rule_CC_725_2_BAR.kind with
    | .prohibition => CaLaw.Rules.SentencingHearings.rule_CC_725_2_BAR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2_BAR.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2_BAR.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2_BAR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_725_2_BAR, lookup] <;> grind

end CC_725_2_BAR

namespace CC_726_ALLOCUTION

structure Findings where
  p1 : Bool -- Before the court determines the sentence.
  p2 : Bool -- The offender is present.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Before the court determines the sentence." then x.p1 else
  if label = "The offender is present." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_ALLOCUTION.statement =
      "Before determining sentence, ask the offender, if present, whether they have anything to say. The French text expresses this as giving the present offender the opportunity to make submissions." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_ALLOCUTION.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_ALLOCUTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_ALLOCUTION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_ALLOCUTION.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_ALLOCUTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_ALLOCUTION, lookup] <;> grind

end CC_726_ALLOCUTION

namespace CC_726_1_CONSIDER

structure Findings where
  p1 : Bool -- The court is determining the sentence.
  p2 : Bool -- Relevant information was placed before the court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence." then x.p1 else
  if label = "Relevant information was placed before the court." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_1_CONSIDER.statement =
      "Consider all relevant information placed before the court, including representations or submissions by or on behalf of the prosecutor or the offender." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_1_CONSIDER.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_1_CONSIDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_1_CONSIDER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_1_CONSIDER.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_1_CONSIDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_1_CONSIDER, lookup] <;> grind

end CC_726_1_CONSIDER

namespace CC_726_11_ENDORSE

structure Findings where
  p1 : Bool -- An offender is found guilty under s. 263.1(1).
  p2 : Bool -- Section 726.11 is in force from July 17, 2026.
  p3 : Bool -- From July 18, 2026 the offence reference in s. 263.1(1) is read with s. 3.01(1) and (2)(b.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender is found guilty under s. 263.1(1)." then x.p1 else
  if label = "Section 726.11 is in force from July 17, 2026." then x.p2 else
  if label = "From July 18, 2026 the offence reference in s. 263.1(1) is read with s. 3.01(1) and (2)(b.1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_11_ENDORSE.statement =
      "The court must endorse the included offence referred to in s. 263.1(1) and proved by the evidence on the information or indictment, as the case may be." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_11_ENDORSE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_11_ENDORSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_ENDORSE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_ENDORSE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_ENDORSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_11_ENDORSE, lookup] <;> grind

end CC_726_11_ENDORSE

namespace CC_726_11_PROOF

structure Findings where
  p1 : Bool -- An offender is found guilty under s. 263.1(1).
  p2 : Bool -- Section 726.11 is in force from July 17, 2026.
  p3 : Bool -- From July 18, 2026 the offence reference in s. 263.1(1) is read with s. 3.01(1) and (2)(b.1).
  p4 : Bool -- An endorsement under this section exists.
  p5 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender is found guilty under s. 263.1(1)." then x.p1 else
  if label = "Section 726.11 is in force from July 17, 2026." then x.p2 else
  if label = "From July 18, 2026 the offence reference in s. 263.1(1) is read with s. 3.01(1) and (2)(b.1)." then x.p3 else
  if label = "An endorsement under this section exists." then x.p4 else
  if label = "There is no evidence to the contrary." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_11_PROOF.statement =
      "The endorsement is proof of the included offence referred to in s. 263.1(1) and proved by the evidence in the absence of evidence to the contrary." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_11_PROOF.kind with
    | .definition => CaLaw.Rules.SentencingHearings.rule_CC_726_11_PROOF.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_PROOF.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_PROOF.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_PROOF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_11_PROOF, lookup] <;> grind

end CC_726_11_PROOF

namespace CC_726_2_STATE

structure Findings where
  p1 : Bool -- The court is imposing sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is imposing sentence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_2_STATE.statement =
      "State the terms of the sentence imposed and the reasons for it." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_2_STATE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_2_STATE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_STATE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_STATE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_STATE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_2_STATE, lookup] <;> grind

end CC_726_2_STATE

namespace CC_726_2_RECORD

structure Findings where
  p1 : Bool -- The court is imposing sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is imposing sentence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_2_RECORD.statement =
      "Enter the sentence terms and reasons into the record of the proceedings. The French text expresses the record requirement in the passive voice." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_2_RECORD.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_2_RECORD.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_RECORD.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_RECORD.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_RECORD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_2_RECORD, lookup] <;> grind

end CC_726_2_RECORD

namespace CC_726_21_ENDORSE

structure Findings where
  p1 : Bool -- The court finds the offender guilty of an offence involving the use, threat or attempt of violence against the offender's intimate partner, including an offence against that partner within s. 3.01(1) and (2)(e).
  p2 : Bool -- Section 726.21 is in force from July 18, 2026, including matters or proceedings ongoing at commencement under S.C. 2026, c. 19, s. 113.
  p3 : Bool -- Section 3.01(1) includes offences of a sexual nature or committed for a sexual purpose, criminal harassment (s. 264), and offences under ss. 279.01 and 279.011. For this endorsement, the offence must be against the offender's intimate partner.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court finds the offender guilty of an offence involving the use, threat or attempt of violence against the offender's intimate partner, including an offence against that partner within s. 3.01(1) and (2)(e)." then x.p1 else
  if label = "Section 726.21 is in force from July 18, 2026, including matters or proceedings ongoing at commencement under S.C. 2026, c. 19, s. 113." then x.p2 else
  if label = "Section 3.01(1) includes offences of a sexual nature or committed for a sexual purpose, criminal harassment (s. 264), and offences under ss. 279.01 and 279.011. For this endorsement, the offence must be against the offender's intimate partner." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_21_ENDORSE.statement =
      "The court must endorse the fact that the offence involved violence used, threatened or attempted against the offender's intimate partner as read with s. 3.01 on the information or indictment, as the case may be." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_21_ENDORSE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_21_ENDORSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_ENDORSE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_ENDORSE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_ENDORSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_21_ENDORSE, lookup] <;> grind

end CC_726_21_ENDORSE

namespace CC_726_21_PROOF

structure Findings where
  p1 : Bool -- The court finds the offender guilty of an offence involving the use, threat or attempt of violence against the offender's intimate partner, including an offence against that partner within s. 3.01(1) and (2)(e).
  p2 : Bool -- Section 726.21 is in force from July 18, 2026, including matters or proceedings ongoing at commencement under S.C. 2026, c. 19, s. 113.
  p3 : Bool -- Section 3.01(1) includes offences of a sexual nature or committed for a sexual purpose, criminal harassment (s. 264), and offences under ss. 279.01 and 279.011. For this endorsement, the offence must be against the offender's intimate partner.
  p4 : Bool -- An endorsement under this section exists.
  p5 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court finds the offender guilty of an offence involving the use, threat or attempt of violence against the offender's intimate partner, including an offence against that partner within s. 3.01(1) and (2)(e)." then x.p1 else
  if label = "Section 726.21 is in force from July 18, 2026, including matters or proceedings ongoing at commencement under S.C. 2026, c. 19, s. 113." then x.p2 else
  if label = "Section 3.01(1) includes offences of a sexual nature or committed for a sexual purpose, criminal harassment (s. 264), and offences under ss. 279.01 and 279.011. For this endorsement, the offence must be against the offender's intimate partner." then x.p3 else
  if label = "An endorsement under this section exists." then x.p4 else
  if label = "There is no evidence to the contrary." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_21_PROOF.statement =
      "The endorsement is proof of the fact that the offence involved violence used, threatened or attempted against the offender's intimate partner as read with s. 3.01 in the absence of evidence to the contrary." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_21_PROOF.kind with
    | .definition => CaLaw.Rules.SentencingHearings.rule_CC_726_21_PROOF.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_PROOF.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_PROOF.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_PROOF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_21_PROOF, lookup] <;> grind

end CC_726_21_PROOF

namespace CC_726_22_ENDORSE

structure Findings where
  p1 : Bool -- An offender is found guilty under s. 320.1001(1).
  p2 : Bool -- The coordinated s. 726.22 is in force from July 18, 2026.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender is found guilty under s. 320.1001(1)." then x.p1 else
  if label = "The coordinated s. 726.22 is in force from July 18, 2026." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_22_ENDORSE.statement =
      "The court must endorse the included offence proved by the evidence on the information or indictment, as the case may be." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_22_ENDORSE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_22_ENDORSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_ENDORSE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_ENDORSE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_ENDORSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_22_ENDORSE, lookup] <;> grind

end CC_726_22_ENDORSE

namespace CC_726_22_PROOF

structure Findings where
  p1 : Bool -- An offender is found guilty under s. 320.1001(1).
  p2 : Bool -- The coordinated s. 726.22 is in force from July 18, 2026.
  p3 : Bool -- An endorsement under this section exists.
  p4 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender is found guilty under s. 320.1001(1)." then x.p1 else
  if label = "The coordinated s. 726.22 is in force from July 18, 2026." then x.p2 else
  if label = "An endorsement under this section exists." then x.p3 else
  if label = "There is no evidence to the contrary." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_22_PROOF.statement =
      "The endorsement is proof of the included offence proved by the evidence in the absence of evidence to the contrary." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_22_PROOF.kind with
    | .definition => CaLaw.Rules.SentencingHearings.rule_CC_726_22_PROOF.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_PROOF.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_PROOF.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_PROOF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_22_PROOF, lookup] <;> grind

end CC_726_22_PROOF

namespace CC_726_3_INQUIRE

structure Findings where
  p1 : Bool -- The court is imposing sentence.
  p2 : Bool -- Section 726.3 is in force from October 26, 2023.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is imposing sentence." then x.p1 else
  if label = "Section 726.3 is in force from October 26, 2023." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_3_INQUIRE.statement =
      "Ask the prosecutor whether reasonable steps were taken to determine whether the victim wishes to receive information about the sentence and its administration." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_3_INQUIRE.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_3_INQUIRE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_INQUIRE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_INQUIRE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_INQUIRE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_3_INQUIRE, lookup] <;> grind

end CC_726_3_INQUIRE

namespace CC_726_3_RECORD

structure Findings where
  p1 : Bool -- The court is imposing sentence.
  p2 : Bool -- The victim's wishes are known.
  p3 : Bool -- Section 726.3 is in force from October 26, 2023.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is imposing sentence." then x.p1 else
  if label = "The victim's wishes are known." then x.p2 else
  if label = "Section 726.3 is in force from October 26, 2023." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingHearings.rule_CC_726_3_RECORD.statement =
      "Enter the victim's wishes concerning information about the sentence and its administration in the record of proceedings if those wishes are known. The French text expresses the record requirement in the passive voice." then
    match CaLaw.Rules.SentencingHearings.rule_CC_726_3_RECORD.kind with
    | .duty => CaLaw.Rules.SentencingHearings.rule_CC_726_3_RECORD.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_RECORD.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_RECORD.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_RECORD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingHearings.rule_CC_726_3_RECORD, lookup] <;> grind

end CC_726_3_RECORD

end CaLaw.Semantics.SentencingHearingsMeaning

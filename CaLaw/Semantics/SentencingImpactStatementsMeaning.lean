import CaLaw.Rules.SentencingImpactStatements

/-! cc-sentencing-procedure-impact-statements. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingImpactStatementsMeaning
open CaLaw.Rules

namespace CC_722_1

structure Findings where
  p1 : Bool -- The court is determining the sentence or whether to discharge the offender under s. 730.
  p2 : Bool -- A victim statement was prepared in accordance with s. 722 and filed with the court.
  p3 : Bool -- It describes the specified offence-caused harms or loss and the impact of the offence on the victim.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence or whether to discharge the offender under s. 730." then x.p1 else
  if label = "A victim statement was prepared in accordance with s. 722 and filed with the court." then x.p2 else
  if label = "It describes the specified offence-caused harms or loss and the impact of the offence on the victim." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1.statement =
      "When sentencing or deciding a discharge under s. 730 for any offence, the court must consider a compliant, filed victim statement. It describes the physical or emotional harm, property damage or economic loss the offender's offence caused the victim and the offence's impact on the victim." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1, lookup] <;> grind

end CC_722_1

namespace CC_722_2

structure Findings where
  p1 : Bool -- As soon as feasible after a finding of guilt, and before imposing sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "As soon as feasible after a finding of guilt, and before imposing sentence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2.statement =
      "The court must ask the prosecutor whether reasonable steps were taken to give the victim a chance to prepare a statement under subsection (1), as soon as feasible after guilt is found and before sentencing." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2, lookup] <;> grind

end CC_722_2

namespace CC_722_3

structure Findings where
  p1 : Bool -- A prosecutor or victim applies, or the court moves on its own initiative.
  p2 : Bool -- The adjournment allows the victim to prepare the statement or present evidence under subsection (9).
  p3 : Bool -- The court is satisfied the adjournment would not interfere with the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A prosecutor or victim applies, or the court moves on its own initiative." then x.p1 else
  if label = "The adjournment allows the victim to prepare the statement or present evidence under subsection (9)." then x.p2 else
  if label = "The court is satisfied the adjournment would not interfere with the proper administration of justice." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_3.statement =
      "The court may adjourn to allow the victim to prepare a statement under subsection (1) or present evidence under subsection (9), on an application from the prosecutor or a victim or on its own motion, subject to the proper-administration-of-justice test." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_3.kind with
    | .power => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_3, lookup] <;> grind

end CC_722_3

namespace CC_722_4

structure Findings where
  hasVictimStatement : Bool
  hasWritten : Bool
  hasForm34_2 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_4.statement =
      "Prepare the statement in writing on Form 34.2 in Part XXVIII under the procedures of the program designated for that purpose by the lieutenant governor in council of the province where the court exercises jurisdiction. The French text identifies the province where the court sits. Form details and local designation procedures are outside this slice." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_4.kind with
    | .duty => (if (if x.hasVictimStatement then x.hasWritten else false) then x.hasForm34_2 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_4.Findings) : Prop :=
  (x.hasVictimStatement = true) ∧ (x.hasWritten = true) ∧ (x.hasForm34_2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_4] <;> grind

end CC_722_4

namespace CC_722_5A

structure Findings where
  p1 : Bool -- The victim requests to present the statement in this mode.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The victim requests to present the statement in this mode." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5A.statement =
      "On request, the court must permit the victim to present the statement by reading it." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5A.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5A, lookup] <;> grind

end CC_722_5A

namespace CC_722_5B

structure Findings where
  p1 : Bool -- The victim requests to present the statement in this mode.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The victim requests to present the statement in this mode." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5B.statement =
      "On request, the court must permit the victim to present the statement by reading it in the presence and close proximity of a support person of the victim's choice or a support animal." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5B.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5B, lookup] <;> grind

end CC_722_5B

namespace CC_722_5C

structure Findings where
  p1 : Bool -- The victim requests to present the statement in this mode.
  p2 : Bool -- The reading is outside the courtroom or uses a screen or another device that lets the presenter avoid seeing the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The victim requests to present the statement in this mode." then x.p1 else
  if label = "The reading is outside the courtroom or uses a screen or another device that lets the presenter avoid seeing the offender." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5C.statement =
      "On request, the court must permit the victim to present the statement by reading it outside the courtroom or behind a screen or other device that lets the presenter avoid seeing the offender. The separate outside-courtroom safeguards apply." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5C.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5C, lookup] <;> grind

end CC_722_5C

namespace CC_722_5D

structure Findings where
  p1 : Bool -- The victim requests to present the statement in this mode.
  p2 : Bool -- The court considers the proposed manner appropriate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The victim requests to present the statement in this mode." then x.p1 else
  if label = "The court considers the proposed manner appropriate." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5D.statement =
      "On request, the court must permit the victim to present the statement in another manner that the court considers appropriate." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5D.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5D.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_5D, lookup] <;> grind

end CC_722_5D

namespace CC_722_6A

structure Findings where
  p1 : Bool -- Presentation is underway and the victim has a photograph of themselves taken before the offence.
  p2 : Bool -- In the court's opinion, the photograph would not disrupt the proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Presentation is underway and the victim has a photograph of themselves taken before the offence." then x.p1 else
  if label = "In the court's opinion, the photograph would not disrupt the proceedings." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6A.statement =
      "During presentation, the victim may have a photograph of themselves from before the offence if the court considers it non-disruptive." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6A.kind with
    | .permission => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6A, lookup] <;> grind

end CC_722_6A

namespace CC_722_6B

structure Findings where
  p1 : Bool -- The individual is presenting for the victim and has a photograph of the victim taken before the offence.
  p2 : Bool -- In the court's opinion, the photograph would not disrupt the proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The individual is presenting for the victim and has a photograph of the victim taken before the offence." then x.p1 else
  if label = "In the court's opinion, the photograph would not disrupt the proceedings." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6B.statement =
      "During presentation on the victim's behalf, the presenter may have a photograph of the victim from before the offence if the court considers it non-disruptive. Representative eligibility remains governed by s. 2.2." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6B.kind with
    | .permission => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_6B, lookup] <;> grind

end CC_722_6B

namespace CC_722_7

structure Findings where
  p1 : Bool -- The presentation is outside the courtroom.
  p2 : Bool -- Arrangements allow both the offender and the judge or justice to watch by closed-circuit television or videoconference.
  p3 : Bool -- The offender is permitted to communicate with their counsel while watching (French: during the presentation).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The presentation is outside the courtroom." then x.p1 else
  if label = "Arrangements allow both the offender and the judge or justice to watch by closed-circuit television or videoconference." then x.p2 else
  if label = "The offender is permitted to communicate with their counsel while watching (French: during the presentation)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_7.statement =
      "Outside-room presentation is permitted only if the offender and the judge or justice can watch by closed-circuit television or videoconference and the offender is permitted to communicate with their counsel while watching. The French text ties that permission to the presentation." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_7.kind with
    | .applicationGate => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_7.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_7, lookup] <;> grind

end CC_722_7

namespace CC_722_8

structure Findings where
  p1 : Bool -- The court is considering the statement for a determination under subsection (1).
  p2 : Bool -- Its assessment of relevance governs which portions it takes into account; it disregards all other portions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is considering the statement for a determination under subsection (1)." then x.p1 else
  if label = "Its assessment of relevance governs which portions it takes into account; it disregards all other portions." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_8.statement =
      "When assessing the victim statement, take into account the portions the court considers relevant to the decision in subsection (1) and disregard the rest." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_8.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_8.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_8, lookup] <;> grind

end CC_722_8

namespace CC_722_9

structure Findings where
  p1 : Bool -- The court is determining the sentence or whether to discharge the offender under s. 730.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence or whether to discharge the offender under s. 730." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_9.statement =
      "The court may consider other evidence concerning any victim of the offence for sentencing or a s. 730 discharge decision. This applies regardless of whether a statement was prepared and filed in accordance with this section." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_9.kind with
    | .power => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_9.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_9.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_9, lookup] <;> grind

end CC_722_9

namespace CC_722_1_COPY

structure Findings where
  p1 : Bool -- There is a finding of guilt and a subsection 722(1) statement to copy.
  p2 : Bool -- Delivery takes place as soon as practicable after the finding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a finding of guilt and a subsection 722(1) statement to copy." then x.p1 else
  if label = "Delivery takes place as soon as practicable after the finding." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1_COPY.statement =
      "As soon as practicable after a finding of guilt, give a copy of the subsection 722(1) statement to the offender or defence counsel and also to the prosecutor." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1_COPY.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1_COPY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1_COPY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1_COPY.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1_COPY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_1_COPY, lookup] <;> grind

end CC_722_1_COPY

namespace CC_722_2_1

structure Findings where
  p1 : Bool -- The court is determining the sentence or whether to discharge the offender under s. 730.
  p2 : Bool -- An individual made the statement on behalf of the community.
  p3 : Bool -- The statement was prepared in accordance with this section and filed with the court; French expressly attributes filing to the individual acting for the community.
  p4 : Bool -- It identifies the offence-caused harm or loss and the impact on the community.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence or whether to discharge the offender under s. 730." then x.p1 else
  if label = "An individual made the statement on behalf of the community." then x.p2 else
  if label = "The statement was prepared in accordance with this section and filed with the court; French expressly attributes filing to the individual acting for the community." then x.p3 else
  if label = "It identifies the offence-caused harm or loss and the impact on the community." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1.statement =
      "When sentencing or deciding discharge under s. 730 for any offence, the court must consider a compliant filed statement made by an individual on the community's behalf, describing the offence-caused harm or loss and impact on the community. The French text expressly attaches filing to the individual acting for the community." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1, lookup] <;> grind

end CC_722_2_1

namespace CC_722_2_1_1

structure Findings where
  p1 : Bool -- As soon as feasible after a finding of guilt, and before imposing sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "As soon as feasible after a finding of guilt, and before imposing sentence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_1.statement =
      "As soon as feasible after guilt is found and before imposing sentence, the court must ask the prosecutor whether reasonable steps were taken to provide an opportunity to prepare the subsection (1) statement." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_1.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_1, lookup] <;> grind

end CC_722_2_1_1

namespace CC_722_2_1_2

structure Findings where
  p1 : Bool -- The prosecutor or community applies, or the court moves on its own initiative.
  p2 : Bool -- The adjournment allows the statement to be prepared or other evidence to be presented under subsection (6).
  p3 : Bool -- The court is satisfied the adjournment would not interfere with the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor or community applies, or the court moves on its own initiative." then x.p1 else
  if label = "The adjournment allows the statement to be prepared or other evidence to be presented under subsection (6)." then x.p2 else
  if label = "The court is satisfied the adjournment would not interfere with the proper administration of justice." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_2.statement =
      "On application from the prosecutor or the community or on its own motion, the court may adjourn to allow preparation of the subsection (1) statement or presentation of evidence under subsection (6), subject to the proper-administration-of-justice test." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_2.kind with
    | .power => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_1_2, lookup] <;> grind

end CC_722_2_1_2

namespace CC_722_2_2

structure Findings where
  hasCommunityStatement : Bool
  hasWritten : Bool
  hasForm34_3 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_2.statement =
      "Prepare the statement in writing on Form 34.3 in Part XXVIII under the procedures of the program designated for that purpose by the lieutenant governor in council of the province where the court exercises jurisdiction. The French text identifies the province where the court sits. Form details and local designation procedures are outside this slice." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_2.kind with
    | .duty => (if (if x.hasCommunityStatement then x.hasWritten else false) then x.hasForm34_3 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_2.Findings) : Prop :=
  (x.hasCommunityStatement = true) ∧ (x.hasWritten = true) ∧ (x.hasForm34_3 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_2] <;> grind

end CC_722_2_2

namespace CC_722_2_3A

structure Findings where
  p1 : Bool -- The individual making the statement requests to present it in this mode.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The individual making the statement requests to present it in this mode." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3A.statement =
      "On request, the court must permit the individual making the statement to present the statement by reading it." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3A.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3A, lookup] <;> grind

end CC_722_2_3A

namespace CC_722_2_3B

structure Findings where
  p1 : Bool -- The individual making the statement requests to present it in this mode.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The individual making the statement requests to present it in this mode." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3B.statement =
      "On request, the court must permit the individual making the statement to present the statement by reading it in the presence and close proximity of a support person of the individual making the statement's choice or a support animal." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3B.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3B, lookup] <;> grind

end CC_722_2_3B

namespace CC_722_2_3C

structure Findings where
  p1 : Bool -- The individual making the statement requests to present it in this mode.
  p2 : Bool -- The reading is outside the courtroom or uses a screen or another device that lets the presenter avoid seeing the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The individual making the statement requests to present it in this mode." then x.p1 else
  if label = "The reading is outside the courtroom or uses a screen or another device that lets the presenter avoid seeing the offender." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3C.statement =
      "On request, the court must permit the individual making the statement to present the statement by reading it outside the courtroom or behind a screen or other device that lets the presenter avoid seeing the offender. The separate outside-courtroom safeguards apply." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3C.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3C, lookup] <;> grind

end CC_722_2_3C

namespace CC_722_2_3D

structure Findings where
  p1 : Bool -- The individual making the statement requests to present it in this mode.
  p2 : Bool -- The court considers the proposed manner appropriate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The individual making the statement requests to present it in this mode." then x.p1 else
  if label = "The court considers the proposed manner appropriate." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3D.statement =
      "On request, the court must permit the individual making the statement to present the statement in another manner that the court considers appropriate." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3D.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3D.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_3D, lookup] <;> grind

end CC_722_2_3D

namespace CC_722_2_4

structure Findings where
  p1 : Bool -- The presentation is outside the courtroom.
  p2 : Bool -- Arrangements allow both the offender and the judge or justice to watch by closed-circuit television or videoconference.
  p3 : Bool -- The offender is permitted to communicate with their counsel while watching (French: during the presentation).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The presentation is outside the courtroom." then x.p1 else
  if label = "Arrangements allow both the offender and the judge or justice to watch by closed-circuit television or videoconference." then x.p2 else
  if label = "The offender is permitted to communicate with their counsel while watching (French: during the presentation)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_4.statement =
      "Outside-room presentation is permitted only if the offender and the judge or justice can watch by closed-circuit television or videoconference and the offender is permitted to communicate with their counsel while watching. The French text ties that permission to the presentation." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_4.kind with
    | .applicationGate => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_4, lookup] <;> grind

end CC_722_2_4

namespace CC_722_2_5

structure Findings where
  p1 : Bool -- There is a finding of guilt and a community statement to copy.
  p2 : Bool -- Delivery takes place as soon as feasible after the finding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a finding of guilt and a community statement to copy." then x.p1 else
  if label = "Delivery takes place as soon as feasible after the finding." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_5.statement =
      "As soon as feasible after a finding of guilt, give a copy of the community statement to the offender or defence counsel and also to the prosecutor." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_5.kind with
    | .duty => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_5, lookup] <;> grind

end CC_722_2_5

namespace CC_722_2_6

structure Findings where
  p1 : Bool -- The court is determining the sentence or whether to discharge the offender under s. 730.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining the sentence or whether to discharge the offender under s. 730." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_6.statement =
      "The court may consider other evidence concerning the community for sentencing or a s. 730 discharge decision, regardless of whether a statement was prepared and filed in accordance with the section." then
    match CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_6.kind with
    | .power => CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_6.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingImpactStatements.rule_CC_722_2_6, lookup] <;> grind

end CC_722_2_6

end CaLaw.Semantics.SentencingImpactStatementsMeaning

import CaLaw.Rules.CcConditionalSentenceConditions

/-! cc-conditional-sentence-conditions. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcConditionalSentenceConditionsMeaning
open CaLaw.Rules

namespace CC_742p3_1

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_1.statement =
      "The court must prescribe, as compulsory conditions of every conditional sentence order, that the offender: (a) keep the peace and be of good behaviour; (b) appear before the court when required to do so by the court; (c) report to a supervisor within two working days (or such longer period as the court directs) after the making of the order, and thereafter when required by the supervisor and in the manner directed by the supervisor; (d) remain within the jurisdiction of the court unless written permission to go outside that jurisdiction is obtained from the court or the supervisor; and (e) notify the court or the supervisor in advance of any change of name or address, and promptly notify the court or the supervisor of any change of employment or occupation. The English says advance notice for changes of name or address; French requires notice with prévenir and no express advance qualifier. Cases turning on that wording are reserved." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_1.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_1, lookup] <;> grind

end CC_742p3_1

namespace CC_742p3_2_a

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_a.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender abstain from the consumption of drugs except in accordance with a medical prescription, of alcohol, or of any other intoxicating substance." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_a.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_a, lookup] <;> grind

end CC_742p3_2_a

namespace CC_742p3_2_ap1

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap1.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender provide a prescribed bodily-substance sample for analysis. Under an imposed condition, the offender provides the sample at the place, time and day specified in a demand made by a peace officer, the supervisor or a person designated under subsection 742.3(7), if that demand-maker has reasonable grounds to suspect the offender has breached an abstention condition covering drugs, alcohol or another intoxicating substance. The demand and the grounds govern operation of the condition once imposed." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap1.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap1, lookup] <;> grind

end CC_742p3_2_ap1

namespace CC_742p3_2_ap2

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.
  p2 : Bool -- A condition of the order requires the offender to abstain from the consumption of drugs, alcohol, or any other intoxicating substance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  if label = "A condition of the order requires the offender to abstain from the consumption of drugs, alcohol, or any other intoxicating substance." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap2.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender provide, for the purpose of analysis, a sample of a bodily substance prescribed by regulation at regular intervals specified by the supervisor in a notice in Form 51 served on the offender, if a condition of the order requires the offender to abstain from the consumption of drugs, alcohol, or any other intoxicating substance." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap2.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap2, lookup] <;> grind

end CC_742p3_2_ap2

namespace CC_742p3_2_ap3

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap3.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender abstain from communicating, directly or indirectly, with any victim, witness, or other person identified in the order, or from going to any place or geographic area specified in the order, except in accordance with any specified conditions that the justice (French: le tribunal, the court) considers necessary. Cases turning on the identity of that decision-maker are reserved." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap3.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap3.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_ap3, lookup] <;> grind

end CC_742p3_2_ap3

namespace CC_742p3_2_b

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_b.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender abstain from owning, possessing, or carrying a weapon." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_b.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_b, lookup] <;> grind

end CC_742p3_2_b

namespace CC_742p3_2_c

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_c.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender provide for the support or care of dependants (French: prendre soin des personnes à sa charge et de subvenir à leurs besoins, expressed conjunctively). Cases turning on whether one component suffices are reserved." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_c.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_c, lookup] <;> grind

end CC_742p3_2_c

namespace CC_742p3_2_d

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_d.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender perform up to 240 hours of community service over a period not exceeding 18 months." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_d.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_d, lookup] <;> grind

end CC_742p3_2_d

namespace CC_742p3_2_e

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.
  p2 : Bool -- The treatment program is approved by the province.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  if label = "The treatment program is approved by the province." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_e.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender attend a treatment program approved by the province." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_e.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_e.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_e.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_e, lookup] <;> grind

end CC_742p3_2_e

namespace CC_742p3_2_f

structure Findings where
  p1 : Bool -- The court makes a conditional sentence order.
  p2 : Bool -- The court considers the reasonable conditions desirable for securing the offender's good conduct and preventing repetition of the same offence or commission of other offences.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes a conditional sentence order." then x.p1 else
  if label = "The court considers the reasonable conditions desirable for securing the offender's good conduct and preventing repetition of the same offence or commission of other offences." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_f.statement =
      "The court may prescribe, as an optional condition of a conditional sentence order, that the offender comply with such other reasonable conditions as the court considers desirable, subject to any regulations made under subsection 738(2), for securing the good conduct of the offender and for preventing a repetition by the offender of the same offence or the commission of other offences." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_f.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_f.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_f.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_f.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_f.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_2_f, lookup] <;> grind

end CC_742p3_2_f

namespace CC_742p3_3

structure Findings where
  p1 : Bool -- The court makes an order under section 742.3.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes an order under section 742.3." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_3.statement =
      "A court that makes an order under section 742.3 must: (a) cause a copy of the order to be given to the offender and, on request, to the victim; (b) explain the substance of subsection 742.3(1) and sections 742.4 and 742.6 to the offender; (c) cause an explanation to be given to the offender of the procedure for applying under section 742.4 for a change to the optional conditions; and (d) take reasonable measures to ensure that the offender understands the order and the explanations." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_3.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_3, lookup] <;> grind

end CC_742p3_3

namespace CC_742p3_4

structure Findings where
  p1 : Bool -- There is a failure to comply with subsection 742.3(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a failure to comply with subsection 742.3(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_4.statement =
      "For greater certainty, a failure to comply with the court's delivery and explanation obligations in subsection 742.3(3) does not affect the validity of the conditional sentence order." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_4.kind with
    | .saving => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_4, lookup] <;> grind

end CC_742p3_4

namespace CC_742p3_5

structure Findings where
  p1 : Bool -- Sampling is scheduled under paragraph 742.3(2)(a.2) through the Form 51 notice. Timing of the first sample runs from service of the notice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sampling is scheduled under paragraph 742.3(2)(a.2) through the Form 51 notice. Timing of the first sample runs from service of the notice." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_5.statement =
      "The notice in Form 51 referred to in paragraph 742.3(2)(a.2) must specify the places, times, and days on which the offender must provide samples of a bodily substance. The first sample may not be taken earlier than 24 hours after the offender is served with the notice, and subsequent samples must be taken at regular intervals of at least seven days." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_5.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_5, lookup] <;> grind

end CC_742p3_5

namespace CC_742p3_6

structure Findings where
  p1 : Bool -- Applies for the purposes of paragraphs 742.3(2)(a.1) and (a.2) with respect to the province or territory.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Applies for the purposes of paragraphs 742.3(2)(a.1) and (a.2) with respect to the province or territory." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_6.statement =
      "For the purposes of paragraphs 742.3(2)(a.1) and (a.2) and subject to the regulations, the Attorney General of a province or the minister of justice of a territory must, with respect to that province or territory: (a) designate persons or classes of persons who may take samples; (b) designate places or classes of places where samples are to be taken; (c) specify the manner of taking samples; (d) specify the manner of analyzing samples; (e) specify the manner of storing, handling, and destroying samples; (f) specify the manner of protecting and destroying records of analysis results; (g) designate persons or classes of persons who may destroy samples; and (h) designate persons or classes of persons who may destroy records of analysis results." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_6.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_6, lookup] <;> grind

end CC_742p3_6

namespace CC_742p3_7

structure Findings where
  p1 : Bool -- Applies for the purpose of paragraph 742.3(2)(a.1) with respect to the province or territory.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Applies for the purpose of paragraph 742.3(2)(a.1) with respect to the province or territory." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_7.statement =
      "For the purpose of paragraph 742.3(2)(a.1) and subject to the regulations, the Attorney General of a province or the minister of justice of a territory may, with respect to that province or territory, designate persons or classes of persons to make a demand for a sample of a bodily substance." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_7.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_7, lookup] <;> grind

end CC_742p3_7

namespace CC_742p3_8

structure Findings where
  p1 : Bool -- The sample is one referred to in paragraph 742.3(2)(a.1) or (a.2), or the record contains its analysis results.
  p2 : Bool -- The action is outside the designations and specifications made under subsection 742.3(6).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sample is one referred to in paragraph 742.3(2)(a.1) or (a.2), or the record contains its analysis results." then x.p1 else
  if label = "The action is outside the designations and specifications made under subsection 742.3(6)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_8.statement =
      "Samples of bodily substances referred to in paragraphs 742.3(2)(a.1) and (a.2) may not be taken, analyzed, stored, handled, or destroyed, and records of the results of the analysis of those samples may not be protected or destroyed, except in accordance with the designations and specifications made under subsection 742.3(6)." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_8.kind with
    | .prohibition => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_8, lookup] <;> grind

end CC_742p3_8

namespace CC_742p3_9

structure Findings where
  p1 : Bool -- A sample of a bodily substance has been provided under a conditional sentence order.
  p2 : Bool -- The sample is not reasonably expected to be used as evidence in proceedings under section 742.6.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A sample of a bodily substance has been provided under a conditional sentence order." then x.p1 else
  if label = "The sample is not reasonably expected to be used as evidence in proceedings under section 742.6." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_9.statement =
      "The Attorney General of a province or the minister of justice of a territory, or a person authorized by either of them, must cause all samples of bodily substances provided under a conditional sentence order to be destroyed within the periods prescribed by regulation, unless the samples are reasonably expected to be used as evidence in proceedings under section 742.6. For samples provided under paragraph (2)(a.1) or (a.2), section 15 of SOR/2014-304 prescribes destruction within one year after the day the sample is provided." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_9.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_9.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_9.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_9, lookup] <;> grind

end CC_742p3_9

namespace CC_742p3_10

structure Findings where
  hasGovernorInCouncil : Bool
  hasBodilySubstancePrescription : Bool
  hasDesignationsOrSpecifications : Bool
  hasDestructionPeriod : Bool
  hasOtherAuthorizedSamplingMatter : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_10.statement =
      "The Governor in Council may make regulations: (a) prescribing bodily substances for the purposes of paragraphs 742.3(2)(a.1) and (a.2); (b) respecting the designations and specifications referred to in subsections 742.3(6) and (7); (c) prescribing the periods within which samples of bodily substances are to be destroyed under subsection 742.3(9); and (d) respecting any other matters relating to the samples of bodily substances." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_10.kind with
    | .power => (if x.hasGovernorInCouncil then (if (if (if x.hasBodilySubstancePrescription then true else x.hasDesignationsOrSpecifications) then true else x.hasDestructionPeriod) then true else x.hasOtherAuthorizedSamplingMatter) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_10.Findings) : Prop :=
  (x.hasGovernorInCouncil = true) ∧ ((x.hasBodilySubstancePrescription = true) ∨ (x.hasDesignationsOrSpecifications = true) ∨ (x.hasDestructionPeriod = true) ∨ (x.hasOtherAuthorizedSamplingMatter = true))

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_10.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p3_10] <;> grind

end CC_742p3_10

namespace CC_742p31_1

structure Findings where
  p1 : Bool -- A bodily substance was provided under a conditional sentence order.
  p2 : Bool -- The use is for a purpose other than checking compliance with that order's abstention condition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A bodily substance was provided under a conditional sentence order." then x.p1 else
  if label = "The use is for a purpose other than checking compliance with that order's abstention condition." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_1.statement =
      "No person may use a bodily substance provided under a conditional sentence order except for the purpose of determining whether an offender is complying with a condition of the order that they abstain from the consumption of drugs, alcohol, or any other intoxicating substance." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_1.kind with
    | .prohibition => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_1, lookup] <;> grind

end CC_742p31_1

namespace CC_742p31_2

structure Findings where
  p1 : Bool -- The results are from the analysis of a bodily substance provided under a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The results are from the analysis of a bodily substance provided under a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_2.statement =
      "Subject to subsection 742.31(3), no person may use, disclose, or allow the disclosure of the results of the analysis of a bodily substance provided under a conditional sentence order." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_2.kind with
    | .prohibition => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_2, lookup] <;> grind

end CC_742p31_2

namespace CC_742p31_3

structure Findings where
  p1 : Bool -- The results are from analyzing a bodily substance provided under a conditional sentence order.
  p2 : Bool -- Disclosure is to the offender to whom the results relate, or use/disclosure is in the course of proceedings under section 742.6, or the results are made anonymous and used/disclosed for statistical or other research purposes.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The results are from analyzing a bodily substance provided under a conditional sentence order." then x.p1 else
  if label = "Disclosure is to the offender to whom the results relate, or use/disclosure is in the course of proceedings under section 742.6, or the results are made anonymous and used/disclosed for statistical or other research purposes." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_3.statement =
      "The results of the analysis of a bodily substance provided under a conditional sentence order may be disclosed to the offender to whom they relate, and may also be used or disclosed in the course of proceedings under section 742.6 or, if the results are made anonymous, for statistical or other research purposes." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_3.kind with
    | .permission => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_3, lookup] <;> grind

end CC_742p31_3

namespace CC_742p31_4

structure Findings where
  p1 : Bool -- The person contravenes subsection 742.31(1) or subsection 742.31(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes subsection 742.31(1) or subsection 742.31(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_4.statement =
      "Every person who contravenes subsection 742.31(1) or (2) is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_4.kind with
    | .penalty => CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceConditions.rule_CC_742p31_4, lookup] <;> grind

end CC_742p31_4

end CaLaw.Semantics.CcConditionalSentenceConditionsMeaning

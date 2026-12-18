import CaLaw.Rules.CcConditionalSentenceEligibility

/-! cc-conditional-sentence-eligibility. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning
open CaLaw.Rules

namespace CC_742_CHANGE

structure Findings where
  p1 : Bool -- The change is in relation to optional conditions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The change is in relation to optional conditions." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_CHANGE.statement =
      "For sections 742.1 to 742.7, change in relation to optional conditions includes deleting and adding conditions." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_CHANGE.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_CHANGE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_CHANGE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_CHANGE.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_CHANGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_CHANGE, lookup] <;> grind

end CC_742_CHANGE

namespace CC_742_OPTIONAL_CONDITIONS

structure Findings where
  hasConditionalSentence : Bool
  hasCondition742_3_2 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_OPTIONAL_CONDITIONS.statement =
      "For sections 742.1 to 742.7, optional conditions are the conditions referred to in subsection 742.3(2)." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_OPTIONAL_CONDITIONS.kind with
    | .definition => (if x.hasConditionalSentence then x.hasCondition742_3_2 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_OPTIONAL_CONDITIONS.Findings) : Prop :=
  (x.hasConditionalSentence = true) ∧ (x.hasCondition742_3_2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_OPTIONAL_CONDITIONS.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_OPTIONAL_CONDITIONS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_OPTIONAL_CONDITIONS] <;> grind

end CC_742_OPTIONAL_CONDITIONS

namespace CC_742_SUPERVISOR

structure Findings where
  hasPerson : Bool
  hasAgDesignation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_SUPERVISOR.statement =
      "For sections 742.1 to 742.7, a supervisor is a person the Attorney General designates by name or by title of office as a supervisor for those sections." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_SUPERVISOR.kind with
    | .definition => (if x.hasPerson then x.hasAgDesignation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_SUPERVISOR.Findings) : Prop :=
  (x.hasPerson = true) ∧ (x.hasAgDesignation = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_SUPERVISOR.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_SUPERVISOR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_SUPERVISOR] <;> grind

end CC_742_SUPERVISOR

namespace CC_742_1

structure Findings where
  p1 : Bool -- The person was convicted of an offence.
  p2 : Bool -- The court imposes a term of imprisonment of less than two years.
  p3 : Bool -- All statutory prerequisites in paragraphs (a) to (d) applicable to the offence are met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person was convicted of an offence." then x.p1 else
  if label = "The court imposes a term of imprisonment of less than two years." then x.p2 else
  if label = "All statutory prerequisites in paragraphs (a) to (d) applicable to the offence are met." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1.statement =
      "When a person has been convicted of an offence and the court sentences them to imprisonment for less than two years, the court may order the offender to serve that sentence in the community to supervise their behaviour there, subject to the conditions imposed under section 742.3 and the cumulative prerequisites in paragraphs (a) to (d) as applicable to the offence. Meeting the prerequisites leaves the court discretion. The new exclusions enacted by the Bail and Sentencing Reform Act, S.C. 2026, c. 11, section 43, apply only to offences committed on or after July 15, 2026 under sections 58(1) and 84(1). For earlier offences, the paired statutory comparison verifies the November 17, 2022 to July 14, 2026 version even if sentencing is later. An earlier, unknown or interval-spanning commission date needs separate applicability evidence. The Criminal Code section 2 definition of offender is an external closure gap." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1, lookup] <;> grind

end CC_742_1

namespace CC_742_1_a

structure Findings where
  p1 : Bool -- The court is satisfied that serving the sentence in the community would not endanger community safety.
  p2 : Bool -- The court is satisfied that serving the sentence in the community would be consistent with the fundamental purpose and principles of sentencing in sections 718 to 718.2.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is satisfied that serving the sentence in the community would not endanger community safety." then x.p1 else
  if label = "The court is satisfied that serving the sentence in the community would be consistent with the fundamental purpose and principles of sentencing in sections 718 to 718.2." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_a.statement =
      "The court's power under section 742.1 requires it to be satisfied both that serving the sentence in the community would not endanger community safety and that this service would be consistent with the fundamental purpose and principles of sentencing in sections 718 to 718.2." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_a, lookup] <;> grind

end CC_742_1_a

namespace CC_742_1_b

structure Findings where
  p1 : Bool -- The offence is not punishable by a minimum term of imprisonment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is not punishable by a minimum term of imprisonment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_b.statement =
      "The offence must be one that is not punishable by a minimum term of imprisonment for the power under section 742.1 to be available. The statutory minimum is a question distinct from the actual duration of the sentence. Where subsection 718.4(1) applies and the court imposes a shorter term under it, subsection 718.4(5) treats that term as a minimum term of imprisonment for Part XXIII." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_b, lookup] <;> grind

end CC_742_1_b

namespace CC_742_1_c

structure Findings where
  p1 : Bool -- None of the subparagraphs of paragraph (c) applicable to the offence excludes it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "None of the subparagraphs of paragraph (c) applicable to the offence excludes it." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c.statement =
      "The court's power under section 742.1 requires that the offence fall outside each applicable branch in paragraph (c). Sections 269.1 and 318 and the specified paragraph 239(1)(b) sentencing branch are present in both compared versions. The July 2026 amendments add subparagraphs (ii.1) and (ii.2) only for the applicable offence dates." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c, lookup] <;> grind

end CC_742_1_c

namespace CC_742_1_c_i

structure Findings where
  p1 : Bool -- The offence is under section 239 and the sentence is imposed under paragraph 239(1)(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is under section 239 and the sentence is imposed under paragraph 239(1)(b)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_i.statement =
      "Subparagraph 742.1(c)(i) excludes a section 239 offence for which the sentence is imposed under paragraph 239(1)(b)." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_i.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_i.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_i, lookup] <;> grind

end CC_742_1_c_i

namespace CC_742_1_c_ii

structure Findings where
  p1 : Bool -- The offence is under section 269.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is under section 269.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii.statement =
      "Subparagraph 742.1(c)(ii) excludes an offence under section 269.1." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii, lookup] <;> grind

end CC_742_1_c_ii

namespace CC_742_1_c_ii_1

structure Findings where
  p1 : Bool -- The offence was committed on or after July 15, 2026.
  p2 : Bool -- The offence is under section 272.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence was committed on or after July 15, 2026." then x.p1 else
  if label = "The offence is under section 272." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_1.statement =
      "Subparagraph 742.1(c)(ii.1) excludes an offence under section 272. The Bail and Sentencing Reform Act, S.C. 2026, c. 11, sections 43, 58(1) and 84(1), applies this amendment only to offences committed on or after July 15, 2026." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_1.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_1, lookup] <;> grind

end CC_742_1_c_ii_1

namespace CC_742_1_c_ii_2

structure Findings where
  p1 : Bool -- The offence was committed on or after July 15, 2026.
  p2 : Bool -- The offence is under section 273.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence was committed on or after July 15, 2026." then x.p1 else
  if label = "The offence is under section 273." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_2.statement =
      "Subparagraph 742.1(c)(ii.2) excludes an offence under section 273. The Bail and Sentencing Reform Act, S.C. 2026, c. 11, sections 43, 58(1) and 84(1), applies this amendment only to offences committed on or after July 15, 2026." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_2.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_ii_2, lookup] <;> grind

end CC_742_1_c_ii_2

namespace CC_742_1_c_iii

structure Findings where
  p1 : Bool -- The offence is under section 318.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is under section 318." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_iii.statement =
      "Subparagraph 742.1(c)(iii) excludes an offence under section 318." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_iii.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_iii.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_iii.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_iii, lookup] <;> grind

end CC_742_1_c_iii

namespace CC_742_1_c_1

structure Findings where
  p1 : Bool -- The offence was committed on or after July 15, 2026.
  p2 : Bool -- The offence is prosecuted by way of indictment.
  p3 : Bool -- The offence is under section 153.1 or section 271.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence was committed on or after July 15, 2026." then x.p1 else
  if label = "The offence is prosecuted by way of indictment." then x.p2 else
  if label = "The offence is under section 153.1 or section 271." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_1.statement =
      "Paragraph 742.1(c.1) excludes an offence under section 153.1 or 271 when prosecuted by way of indictment. The Bail and Sentencing Reform Act, S.C. 2026, c. 11, sections 43, 58(1) and 84(1), applies this amendment only to offences committed on or after July 15, 2026." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_1.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_1, lookup] <;> grind

end CC_742_1_c_1

namespace CC_742_1_c_2

structure Findings where
  p1 : Bool -- The offence was committed on or after July 15, 2026.
  p2 : Bool -- The offence is prosecuted by way of indictment.
  p3 : Bool -- The offence is of a sexual nature or was committed for a sexual purpose.
  p4 : Bool -- The offence involves a victim younger than 18.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence was committed on or after July 15, 2026." then x.p1 else
  if label = "The offence is prosecuted by way of indictment." then x.p2 else
  if label = "The offence is of a sexual nature or was committed for a sexual purpose." then x.p3 else
  if label = "The offence involves a victim younger than 18." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_2.statement =
      "Paragraph 742.1(c.2) excludes an offence prosecuted by way of indictment if it involves a victim younger than 18 and is either of a sexual nature or committed for a sexual purpose. The Bail and Sentencing Reform Act, S.C. 2026, c. 11, sections 43, 58(1) and 84(1), applies this amendment only to offences committed on or after July 15, 2026." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_2.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_c_2, lookup] <;> grind

end CC_742_1_c_2

namespace CC_742_1_d

structure Findings where
  p1 : Bool -- The offence is a terrorism offence or a criminal organization offence.
  p2 : Bool -- The offence is prosecuted by way of indictment.
  p3 : Bool -- The offence carries a maximum term of imprisonment of 10 years or more.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is a terrorism offence or a criminal organization offence." then x.p1 else
  if label = "The offence is prosecuted by way of indictment." then x.p2 else
  if label = "The offence carries a maximum term of imprisonment of 10 years or more." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_d.statement =
      "Paragraph 742.1(d) excludes an offence that is a terrorism offence or a criminal organization offence, is prosecuted by way of indictment, and carries a maximum term of imprisonment of at least ten years. Both qualifications apply to either offence category, as the French wording makes explicit. The section 2 definitions of those two offence categories are external closure gaps." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_d.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_1_d, lookup] <;> grind

end CC_742_1_d

namespace CC_742_2_1

structure Findings where
  p1 : Bool -- The court is about to impose a conditional sentence under section 742.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is about to impose a conditional sentence under section 742.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_1.statement =
      "Before imposing a conditional sentence under section 742.1, the court must consider whether section 109 or 110 is applicable. The French describes verifying applicability before granting the conditional sentence. An outcome turning on a difference in the degree of verification is reserved." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_1.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_1, lookup] <;> grind

end CC_742_2_1

namespace CC_742_2_2

structure Findings where
  p1 : Bool -- A paragraph 742.3(2)(b) condition is included in the conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A paragraph 742.3(2)(b) condition is included in the conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_2.statement =
      "Adding a condition referred to in paragraph 742.3(2)(b) to a conditional sentence order leaves the operation of sections 109 and 110 intact." then
    match CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_2.kind with
    | .saving => CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceEligibility.rule_CC_742_2_2, lookup] <;> grind

end CC_742_2_2

end CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning

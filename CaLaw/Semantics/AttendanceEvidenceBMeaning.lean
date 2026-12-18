import CaLaw.Rules.AttendanceEvidenceB

/-! cc-attendance-evidence-b. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.AttendanceEvidenceBMeaning
open CaLaw.Rules

namespace CC_714

structure Findings where
  p1 : Bool -- The matter concerns a commissioner under Part XXII.
  p2 : Bool -- Equivalent procedure applies as far as possible and where Part XXII or rules of court do not provide otherwise.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The matter concerns a commissioner under Part XXII." then x.p1 else
  if label = "Equivalent procedure applies as far as possible and where Part XXII or rules of court do not provide otherwise." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714.statement =
      "As far as possible, use the equivalent civil practice and procedure in the superior court of the province where the proceedings are taken for appointing commissioners under Part XXII, taking evidence by commissioners, certifying and returning that evidence, and using the evidence in the proceedings." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714.kind with
    | .duty => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714, lookup] <;> grind

end CC_714

namespace CC_714_dot_1

structure Findings where
  p1 : Bool -- The witness is in Canada.
  p2 : Bool -- The court considers the proposed method appropriate having regard to all the circumstances.
  p3 : Bool -- Consider all the circumstances, including the location and personal circumstances of the witness.
  p4 : Bool -- Consider the costs if the witness were to appear in person.
  p5 : Bool -- Consider the nature of the anticipated evidence.
  p6 : Bool -- Consider whether the place from which the witness would testify is suitable.
  p7 : Bool -- Consider the accused’s right to a fair and public hearing.
  p8 : Bool -- Consider the nature and seriousness of the offence.
  p9 : Bool -- If the contemplated order is for audioconference, consider potential prejudice to the parties from their inability to see the witness.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The witness is in Canada." then x.p1 else
  if label = "The court considers the proposed method appropriate having regard to all the circumstances." then x.p2 else
  if label = "Consider all the circumstances, including the location and personal circumstances of the witness." then x.p3 else
  if label = "Consider the costs if the witness were to appear in person." then x.p4 else
  if label = "Consider the nature of the anticipated evidence." then x.p5 else
  if label = "Consider whether the place from which the witness would testify is suitable." then x.p6 else
  if label = "Consider the accused’s right to a fair and public hearing." then x.p7 else
  if label = "Consider the nature and seriousness of the offence." then x.p8 else
  if label = "If the contemplated order is for audioconference, consider potential prejudice to the parties from their inability to see the witness." then x.p9 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_1.statement =
      "The court may order that a witness in Canada testify by audioconference or videoconference if the court considers that appropriate having regard to all the circumstances, including the listed factors." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_1.kind with
    | .power => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true) ∧ (x.p7 = true) ∧ (x.p8 = true) ∧ (x.p9 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_1, lookup] <;> grind

end CC_714_dot_1

namespace CC_714_dot_2_1

structure Findings where
  p1 : Bool -- The witness is physically outside Canada.
  p2 : Bool -- The witness gives evidence by videoconference.
  p3 : Bool -- No party satisfies the court that receiving the testimony would be contrary to the principles of fundamental justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The witness is physically outside Canada." then x.p1 else
  if label = "The witness gives evidence by videoconference." then x.p2 else
  if label = "No party satisfies the court that receiving the testimony would be contrary to the principles of fundamental justice." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_1.statement =
      "The court must receive evidence given by a witness outside Canada by videoconference unless a party satisfies the court that receiving that testimony would be contrary to the principles of fundamental justice." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_1.kind with
    | .duty => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_1, lookup] <;> grind

end CC_714_dot_2_1

namespace CC_714_dot_2_2

structure Findings where
  p1 : Bool -- The party wishes to call a witness under subsection 714.2(1).
  p2 : Bool -- Give notice at least 10 days before the witness is scheduled to testify to the court before which the evidence will be given and to the other parties.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The party wishes to call a witness under subsection 714.2(1)." then x.p1 else
  if label = "Give notice at least 10 days before the witness is scheduled to testify to the court before which the evidence will be given and to the other parties." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_2.statement =
      "The calling party must notify the receiving court and the other parties of its intention to call the witness under subsection 714.2(1), at least 10 days before the witness is scheduled to testify." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_2.kind with
    | .duty => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_2_2, lookup] <;> grind

end CC_714_dot_2_2

namespace CC_714_dot_3

structure Findings where
  p1 : Bool -- The witness is physically outside Canada.
  p2 : Bool -- The court considers audioconference appropriate having regard to all the circumstances, including paragraphs 714.1(a) to (g).
  p3 : Bool -- Consider all the circumstances, including the location and personal circumstances of the witness.
  p4 : Bool -- Consider the costs if the witness were to appear in person.
  p5 : Bool -- Consider the nature of the anticipated evidence.
  p6 : Bool -- Consider whether the place from which the witness would testify is suitable.
  p7 : Bool -- Consider the accused’s right to a fair and public hearing.
  p8 : Bool -- Consider the nature and seriousness of the offence.
  p9 : Bool -- If the contemplated order is for audioconference, consider potential prejudice to the parties from their inability to see the witness.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The witness is physically outside Canada." then x.p1 else
  if label = "The court considers audioconference appropriate having regard to all the circumstances, including paragraphs 714.1(a) to (g)." then x.p2 else
  if label = "Consider all the circumstances, including the location and personal circumstances of the witness." then x.p3 else
  if label = "Consider the costs if the witness were to appear in person." then x.p4 else
  if label = "Consider the nature of the anticipated evidence." then x.p5 else
  if label = "Consider whether the place from which the witness would testify is suitable." then x.p6 else
  if label = "Consider the accused’s right to a fair and public hearing." then x.p7 else
  if label = "Consider the nature and seriousness of the offence." then x.p8 else
  if label = "If the contemplated order is for audioconference, consider potential prejudice to the parties from their inability to see the witness." then x.p9 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_3.statement =
      "The court may receive evidence from a witness outside Canada by audioconference if the court considers that appropriate in all the circumstances, including the circumstances specified in paragraphs 714.1(a) to (g)." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_3.kind with
    | .power => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true) ∧ (x.p7 = true) ∧ (x.p8 = true) ∧ (x.p9 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_3.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_3, lookup] <;> grind

end CC_714_dot_3

namespace CC_714_dot_4

structure Findings where
  p1 : Bool -- The court decides against making an order under section 714.1 or against receiving evidence under section 714.2 or 714.3.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court decides against making an order under section 714.1 or against receiving evidence under section 714.2 or 714.3." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_4.statement =
      "The court must state its reasons on the record when it decides against making an order under section 714.1 or against receiving evidence under section 714.2 or 714.3." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_4.kind with
    | .duty => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_4.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_4, lookup] <;> grind

end CC_714_dot_4

namespace CC_714_dot_41

structure Findings where
  p1 : Bool -- A technological means referred to in section 714.1, 714.2 or 714.3 is in use for witness evidence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A technological means referred to in section 714.1, 714.2 or 714.3 is in use for witness evidence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_41.statement =
      "The court may at any time discontinue the use of the witness technology under section 714.1, 714.2 or 714.3 and take any measure it considers appropriate in the circumstances so the witness can give evidence." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_41.kind with
    | .power => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_41.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_41.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_41.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_41.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_41, lookup] <;> grind

end CC_714_dot_41

namespace CC_714_dot_5

structure Findings where
  p1 : Bool -- The witness is physically outside Canada.
  p2 : Bool -- The witness gives evidence under section 714.2 or 714.3.
  p3 : Bool -- Give the evidence under oath or affirmation in accordance with Canadian law, under oath or affirmation in accordance with the law of the place where the witness is physically present, or in another manner demonstrating that the witness understands the obligation to tell the truth.
  p4 : Bool -- Only for the two oath or affirmation alternatives, the shared reading uses the testimony instrument before the witness gives evidence. The French text expressly contains those qualifications.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The witness is physically outside Canada." then x.p1 else
  if label = "The witness gives evidence under section 714.2 or 714.3." then x.p2 else
  if label = "Give the evidence under oath or affirmation in accordance with Canadian law, under oath or affirmation in accordance with the law of the place where the witness is physically present, or in another manner demonstrating that the witness understands the obligation to tell the truth." then x.p3 else
  if label = "Only for the two oath or affirmation alternatives, the shared reading uses the testimony instrument before the witness gives evidence. The French text expressly contains those qualifications." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_5.statement =
      "Give the evidence under an oath or affirmation under Canadian law, under an oath or affirmation under the law of the place where the witness is physically present, or in another manner demonstrating that the witness understands the obligation to tell the truth. The French text expressly places the two oath or affirmation routes before testimony and requires the instrument used for testimony. Situations turning on an oath or affirmation given at a different time or through a different instrument are reserved." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_5.kind with
    | .duty => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_5.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_5, lookup] <;> grind

end CC_714_dot_5

namespace CC_714_dot_6

structure Findings where
  p1 : Bool -- The witness is physically outside Canada.
  p2 : Bool -- The witness gives evidence under section 714.2 or 714.3.
  p3 : Bool -- The deemings apply only for the laws relating to evidence, procedure, perjury and contempt of court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The witness is physically outside Canada." then x.p1 else
  if label = "The witness gives evidence under section 714.2 or 714.3." then x.p2 else
  if label = "The deemings apply only for the laws relating to evidence, procedure, perjury and contempt of court." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_6.statement =
      "For the laws relating to evidence, procedure, perjury and contempt of court, treat testimony of a witness outside Canada under section 714.2 or 714.3 as given in Canada under oath or affirmation in accordance with Canadian law." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_6.kind with
    | .definition => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_6.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_6, lookup] <;> grind

end CC_714_dot_6

namespace CC_714_dot_7

structure Findings where
  p1 : Bool -- The party calls a witness to give evidence by the technology in section 714.1, 714.2 or 714.3.
  p2 : Bool -- The court has not ordered otherwise.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The party calls a witness to give evidence by the technology in section 714.1, 714.2 or 714.3." then x.p1 else
  if label = "The court has not ordered otherwise." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_7.statement =
      "The party calling a witness to testify by technology referred to in section 714.1, 714.2 or 714.3 pays the costs associated with using it unless the court orders otherwise." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_7.kind with
    | .duty => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_7.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_7, lookup] <;> grind

end CC_714_dot_7

namespace CC_714_dot_8

structure Findings where
  p1 : Bool -- The parties consent to the court receiving witness evidence by audioconference or videoconference.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The parties consent to the court receiving witness evidence by audioconference or videoconference." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_8.statement =
      "Where the parties consent, preserve the court’s ability to receive evidence by audioconference or videoconference against a construction of sections 714.1 to 714.7 that would prevent it." then
    match CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_8.kind with
    | .saving => CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_8.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidenceB.rule_CC_714_dot_8, lookup] <;> grind

end CC_714_dot_8

end CaLaw.Semantics.AttendanceEvidenceBMeaning

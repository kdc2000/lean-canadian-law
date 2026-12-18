import CaLaw.Rules.AttendanceProcessA

/-! cc-attendance-process-a. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.AttendanceProcessAMeaning
open CaLaw.Rules

namespace CC_697

structure Findings where
  p1 : Bool -- A person is required to attend to give evidence in a proceeding to which this Act applies
  p2 : Bool -- Section 527 does not apply

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A person is required to attend to give evidence in a proceeding to which this Act applies" then x.p1 else
  if label = "Section 527 does not apply" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_697.statement =
      "This Part applies when a person is required to attend to give evidence in a proceeding to which the Act applies, except where section 527 applies." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_697.kind with
    | .applicationGate => CaLaw.Rules.AttendanceProcessA.rule_CC_697.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_697.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_697.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_697.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_697, lookup] <;> grind

end CC_697

namespace CC_698_1

structure Findings where
  p1 : Bool -- The person is likely to give material evidence in a proceeding to which this Act applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is likely to give material evidence in a proceeding to which this Act applies" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_698_1.statement =
      "A subpoena may require a person likely to give material evidence in an applicable proceeding to attend to give evidence." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_698_1.kind with
    | .power => CaLaw.Rules.AttendanceProcessA.rule_CC_698_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_698_1, lookup] <;> grind

end CC_698_1

namespace CC_698_2

structure Findings where
  p1 : Bool -- It is made to appear that the person likely to give material evidence will not attend in response to a subpoena if issued, or is evading service of a subpoena

def lookup (x : Findings) (label : String) : Bool :=
  if label = "It is made to appear that the person likely to give material evidence will not attend in response to a subpoena if issued, or is evading service of a subpoena" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_698_2.statement =
      "The authority may issue a Form 17 warrant to arrest and bring a likely material witness to give evidence if it appears the witness will not attend if subpoenaed or is evading service." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_698_2.kind with
    | .power => CaLaw.Rules.AttendanceProcessA.rule_CC_698_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_698_2, lookup] <;> grind

end CC_698_2

namespace CC_698_3

structure Findings where
  p1 : Bool -- Paragraph 698(2)(a) does not apply

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Paragraph 698(2)(a) does not apply" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_698_3.statement =
      "Except where paragraph 698(2)(a) applies, a Form 17 warrant may not issue unless a subpoena was first issued." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_698_3.kind with
    | .prohibition => CaLaw.Rules.AttendanceProcessA.rule_CC_698_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_3.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_698_3, lookup] <;> grind

end CC_698_3

namespace CC_699_1

structure Findings where
  p1 : Bool -- Attendance is required before one of the courts listed in subsection 699(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Attendance is required before one of the courts listed in subsection 699(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_1.statement =
      "For the listed courts and proceedings, the subpoena must issue out of the court before which attendance is required. The English text also lists an appeal court, a separate category not expressly listed in French s. 699(1); this bilingual divergence is unresolved." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_1.kind with
    | .duty => CaLaw.Rules.AttendanceProcessA.rule_CC_699_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_1, lookup] <;> grind

end CC_699_1

namespace CC_699_2

structure Findings where
  p1 : Bool -- Attendance is required in a proceeding described in subsection 699(2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Attendance is required in a proceeding described in subsection 699(2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_2.statement =
      "For the listed proceedings, a subpoena must issue from an authorized provincial court judge or justice when the witness is in the province, or from a provincial court judge or the specified superior court when the witness is outside it." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_2.kind with
    | .duty => CaLaw.Rules.AttendanceProcessA.rule_CC_699_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_2, lookup] <;> grind

end CC_699_2

namespace CC_699_3

structure Findings where
  p1 : Bool -- The subpoena is issued under paragraph 699(2)(b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The subpoena is issued under paragraph 699(2)(b)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_3.statement =
      "A subpoena under paragraph 699(2)(b) may issue out of a superior court only on a judge's order made on a party's application." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_3.kind with
    | .prohibition => CaLaw.Rules.AttendanceProcessA.rule_CC_699_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_3.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_3, lookup] <;> grind

end CC_699_3

namespace CC_699_4

structure Findings where
  hasCourtIssued : Bool
  hasSubpoena : Bool
  hasWarrant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_4.statement =
      "A subpoena or warrant issued by a court under this Part must bear the court's seal and be signed by a judge or court clerk." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_4.kind with
    | .duty => (if x.hasCourtIssued then (if x.hasSubpoena then true else x.hasWarrant) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_4.Findings) : Prop :=
  (x.hasCourtIssued = true) ∧ ((x.hasSubpoena = true) ∨ (x.hasWarrant = true))

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_4.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_4] <;> grind

end CC_699_4

namespace CC_699_5

structure Findings where
  hasJusticeOrProvincialJudge : Bool
  hasSubpoena : Bool
  hasWarrant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_5.statement =
      "A subpoena or warrant issued by a justice or provincial court judge must be signed by that official or the court clerk." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_5.kind with
    | .duty => (if x.hasJusticeOrProvincialJudge then (if x.hasSubpoena then true else x.hasWarrant) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5.Findings) : Prop :=
  (x.hasJusticeOrProvincialJudge = true) ∧ ((x.hasSubpoena = true) ∨ (x.hasWarrant = true))

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_5] <;> grind

end CC_699_5

namespace CC_699_5_1

structure Findings where
  p1 : Bool -- The offence is referred to in section 278.11 and the subpoena requires the witness to bring a record or therapeutic record whose production is governed by sections 278.1 to 278.19

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is referred to in section 278.11 and the subpoena requires the witness to bring a record or therapeutic record whose production is governed by sections 278.1 to 278.19" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_5_1.statement =
      "Despite subsections 699(1) to (5), a subpoena in a section 278.11 offence that requires a witness to bring a record or therapeutic record whose production is governed by sections 278.1 to 278.19 must be issued by a judge and signed by a judge or court clerk." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_5_1.kind with
    | .duty => CaLaw.Rules.AttendanceProcessA.rule_CC_699_5_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_5_1, lookup] <;> grind

end CC_699_5_1

namespace CC_699_6

structure Findings where
  hasSubpoena : Bool
  hasException699_7 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_6.statement =
      "Subject to subsection 699(7), a subpoena under this Part may be in Form 16." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_6.kind with
    | .permission => (if x.hasSubpoena then (!x.hasException699_7) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_6.Findings) : Prop :=
  (x.hasSubpoena = true) ∧ ¬ (x.hasException699_7 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_6.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_6] <;> grind

end CC_699_6

namespace CC_699_7

structure Findings where
  p1 : Bool -- The offence is referred to in section 278.11 and the subpoena requires the witness to bring anything to court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence is referred to in section 278.11 and the subpoena requires the witness to bring anything to court" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_699_7.statement =
      "For an offence referred to in section 278.11, a subpoena requiring a witness to bring anything to court must be in Form 16.1." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_699_7.kind with
    | .duty => CaLaw.Rules.AttendanceProcessA.rule_CC_699_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_7.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_699_7, lookup] <;> grind

end CC_699_7

namespace CC_700_1

structure Findings where
  hasSubpoena : Bool
  hasAttendanceForEvidence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_700_1.statement =
      "A subpoena must state the time and place for attendance to give evidence and, if required, to bring things in the person's possession or control relating to the proceeding's subject matter." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_700_1.kind with
    | .duty => (if x.hasSubpoena then x.hasAttendanceForEvidence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_1.Findings) : Prop :=
  (x.hasSubpoena = true) ∧ (x.hasAttendanceForEvidence = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_700_1] <;> grind

end CC_700_1

namespace CC_700_2

structure Findings where
  p1 : Bool -- The person is served with a subpoena issued under this Part

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is served with a subpoena issued under this Part" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_700_2.statement =
      "A person served with a subpoena under this Part must attend and remain throughout the proceedings unless excused by the presiding judge, justice or provincial court judge." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_700_2.kind with
    | .duty => CaLaw.Rules.AttendanceProcessA.rule_CC_700_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_700_2, lookup] <;> grind

end CC_700_2

namespace CC_701_1

structure Findings where
  hasServiceInProvince : Bool
  hasException701_2 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_701_1.statement =
      "Subject to subsection 701(2), a subpoena must be served in a province by a peace officer or a person qualified there to serve civil process, in accordance with subsection 509(2) with necessary modifications." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_701_1.kind with
    | .duty => (if x.hasServiceInProvince then (!x.hasException701_2) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_1.Findings) : Prop :=
  (x.hasServiceInProvince = true) ∧ ¬ (x.hasException701_2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_701_1] <;> grind

end CC_701_1

namespace CC_701_2

structure Findings where
  p1 : Bool -- The subpoena is issued under paragraph 699(2)(b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The subpoena is issued under paragraph 699(2)(b)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_701_2.statement =
      "A subpoena issued under paragraph 699(2)(b) must be served personally on its addressee." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_701_2.kind with
    | .duty => CaLaw.Rules.AttendanceProcessA.rule_CC_701_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_701_2, lookup] <;> grind

end CC_701_2

namespace CC_702_1

structure Findings where
  hasProvincialJudge : Bool
  hasListedCourt : Bool
  hasSubpoena : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_702_1.statement =
      "A subpoena issued by a provincial court judge or from one of the listed courts has effect throughout Canada according to its terms." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_702_1.kind with
    | .definition => (if (if x.hasProvincialJudge then true else x.hasListedCourt) then x.hasSubpoena else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_1.Findings) : Prop :=
  ((x.hasProvincialJudge = true) ∨ (x.hasListedCourt = true)) ∧ (x.hasSubpoena = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_702_1] <;> grind

end CC_702_1

namespace CC_702_2

structure Findings where
  hasJusticeIssued : Bool
  hasSubpoena : Bool
  hasIssuingProvince : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_702_2.statement =
      "A subpoena issued by a justice has effect throughout the province where it was issued." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_702_2.kind with
    | .definition => (if (if x.hasJusticeIssued then x.hasSubpoena else false) then x.hasIssuingProvince else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_2.Findings) : Prop :=
  (x.hasJusticeIssued = true) ∧ (x.hasSubpoena = true) ∧ (x.hasIssuingProvince = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_702_2] <;> grind

end CC_702_2

namespace CC_703_1

structure Findings where
  hasSuperiorCriminalCourt : Bool
  hasArrestOrCommittalWarrant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_703_1.statement =
      "A warrant of arrest or committal issued out of a superior court of criminal jurisdiction, court of appeal, appeal court within the meaning of section 812, or court of criminal jurisdiction other than a provincial court judge acting under Part XIX may be executed anywhere in Canada." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_703_1.kind with
    | .permission => (if x.hasSuperiorCriminalCourt then x.hasArrestOrCommittalWarrant else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1.Findings) : Prop :=
  (x.hasSuperiorCriminalCourt = true) ∧ (x.hasArrestOrCommittalWarrant = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_703_1] <;> grind

end CC_703_1

namespace CC_703_2

structure Findings where
  hasJusticeWarrant : Bool
  hasSpecifiedException : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_703_2.statement =
      "Subject to the specified provisions, a warrant of arrest or committal issued by a justice or provincial court judge may be executed anywhere in the issuing province." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_703_2.kind with
    | .permission => (if x.hasJusticeWarrant then (!x.hasSpecifiedException) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2.Findings) : Prop :=
  (x.hasJusticeWarrant = true) ∧ ¬ (x.hasSpecifiedException = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_703_2] <;> grind

end CC_703_2

namespace CC_703_1_SUMMONS

structure Findings where
  hasSummons : Bool
  hasServedInCanada : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_703_1_SUMMONS.statement =
      "A summons may be served anywhere in Canada and, if served, is effective despite the territorial jurisdiction of its issuing authority." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_703_1_SUMMONS.kind with
    | .permission => (if x.hasSummons then x.hasServedInCanada else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1_SUMMONS.Findings) : Prop :=
  (x.hasSummons = true) ∧ (x.hasServedInCanada = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1_SUMMONS.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1_SUMMONS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_703_1_SUMMONS] <;> grind

end CC_703_1_SUMMONS

namespace CC_703_2_ORG

structure Findings where
  p1 : Bool -- No other method of service is provided

def lookup (x : Findings) (label : String) : Bool :=
  if label = "No other method of service is provided" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceProcessA.rule_CC_703_2_ORG.statement =
      "Where no other service method is provided, a summons, notice or other process required or permitted to be served on an organization may be delivered, for a municipality, to its mayor, warden, reeve, other chief officer, secretary, treasurer or clerk; and for any other organization, to its manager, secretary or other senior officer of the organization or one of its branches." then
    match CaLaw.Rules.AttendanceProcessA.rule_CC_703_2_ORG.kind with
    | .permission => CaLaw.Rules.AttendanceProcessA.rule_CC_703_2_ORG.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2_ORG.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2_ORG.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2_ORG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceProcessA.rule_CC_703_2_ORG, lookup] <;> grind

end CC_703_2_ORG

end CaLaw.Semantics.AttendanceProcessAMeaning

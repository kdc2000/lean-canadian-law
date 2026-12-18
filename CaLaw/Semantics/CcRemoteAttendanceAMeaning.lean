import CaLaw.Rules.CcRemoteAttendanceA

/-! cc-remote-attendance-a. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcRemoteAttendanceAMeaning
open CaLaw.Rules

namespace CC_715_21

structure Findings where
  p1 : Bool -- The person appears at, participates in or presides at a proceeding.
  p2 : Bool -- No other provision of the Criminal Code makes a different arrangement applicable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person appears at, participates in or presides at a proceeding." then x.p1 else
  if label = "No other provision of the Criminal Code makes a different arrangement applicable." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_21.statement =
      "The person must appear, participate or preside in person unless the Criminal Code provides otherwise." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_21.kind with
    | .duty => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_21.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_21.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_21.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_21.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_21, lookup] <;> grind

end CC_715_21

namespace CC_715_22

structure Findings where
  hasAppearanceProvision : Bool
  hasRemoteParticipation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_22.statement =
      "The purpose of the provisions allowing a person to appear, participate or preside by audioconference or videoconference in accordance with rules of court is the proper administration of justice, including fair and efficient proceedings and better access to justice." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_22.kind with
    | .definition => (if x.hasAppearanceProvision then x.hasRemoteParticipation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_22.Findings) : Prop :=
  (x.hasAppearanceProvision = true) ∧ (x.hasRemoteParticipation = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_22.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_22.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_22] <;> grind

end CC_715_22

namespace CC_715_221

structure Findings where
  p1 : Bool -- The court denies a request about a person's appearance or participation by audioconference or videoconference under Part XXII.01.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court denies a request about a person's appearance or participation by audioconference or videoconference under Part XXII.01." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_221.statement =
      "When the court denies a request under Part XXII.01 for a person's appearance or participation by audioconference or videoconference, it must state the reasons for denial in the record." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_221.kind with
    | .duty => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_221.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_221.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_221.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_221.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_221, lookup] <;> grind

end CC_715_221

namespace CC_715_222

structure Findings where
  p1 : Bool -- The court allows or requires a person's appearance or participation by audioconference or videoconference under Part XXII.01.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court allows or requires a person's appearance or participation by audioconference or videoconference under Part XXII.01." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_222.statement =
      "After allowing or requiring a person's appearance or participation by audio or video under Part XXII.01, the court may at any time stop the use of those means and take any measure it considers appropriate in the circumstances to have that person appear or participate." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_222.kind with
    | .power => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_222.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_222.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_222.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_222.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_222, lookup] <;> grind

end CC_715_222

namespace CC_715_23

structure Findings where
  p1 : Bool -- The court is deciding under one of ss. 715.231–715.241 whether to allow or require an accused or offender to appear by audioconference or videoconference.
  p2 : Bool -- The court considers the proposed means appropriate, having regard to all the circumstances.
  p3 : Bool -- Consider the accused's or offender's location and personal circumstances.
  p4 : Bool -- Consider the costs that would arise if the accused or offender appeared in person.
  p5 : Bool -- Consider the suitability of the location from which the accused or offender would appear.
  p6 : Bool -- Consider the accused's or offender's right to a fair and public hearing.
  p7 : Bool -- Consider the nature and seriousness of the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is deciding under one of ss. 715.231–715.241 whether to allow or require an accused or offender to appear by audioconference or videoconference." then x.p1 else
  if label = "The court considers the proposed means appropriate, having regard to all the circumstances." then x.p2 else
  if label = "Consider the accused's or offender's location and personal circumstances." then x.p3 else
  if label = "Consider the costs that would arise if the accused or offender appeared in person." then x.p4 else
  if label = "Consider the suitability of the location from which the accused or offender would appear." then x.p5 else
  if label = "Consider the accused's or offender's right to a fair and public hearing." then x.p6 else
  if label = "Consider the nature and seriousness of the offence." then x.p7 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_23.statement =
      "Before allowing or requiring an accused or offender to appear by audioconference or videoconference under any of ss. 715.231–715.241, the court must consider appearance by the proposed means appropriate in all the circumstances. The statutory considerations include the five listed factors and do not exhaust the circumstances to be considered. The definition of offender in s. 2 is a source dependency outside this slice, without its own linked rule record." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_23.kind with
    | .applicationGate => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_23.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_23.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true) ∧ (x.p7 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_23.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_23.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_23, lookup] <;> grind

end CC_715_23

namespace CC_715_231

structure Findings where
  p1 : Bool -- The proceeding is the accused's preliminary inquiry.
  p2 : Bool -- The accused consents to appearing by videoconference.
  p3 : Bool -- The prosecutor consents to the accused appearing by videoconference.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is the accused's preliminary inquiry." then x.p1 else
  if label = "The accused consents to appearing by videoconference." then x.p2 else
  if label = "The prosecutor consents to the accused appearing by videoconference." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_231.statement =
      "The court may allow the accused to appear by videoconference at the preliminary inquiry with the consent of the prosecutor and the accused. The appropriateness gate in s. 715.23 applies. Separately, s. 715.241 authorizes the court to allow or require video for an accused in custody with access to legal advice, except during any part in which a witness's evidence is taken. If the accused lacks access to legal advice during the proceedings, s. 715.242 separately requires the court to be satisfied, before allowing remote appearance, that the accused will be able to understand the proceedings and that any decisions they make during the proceedings will be voluntary." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_231.kind with
    | .power => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_231.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_231.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_231.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_231.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_231, lookup] <;> grind

end CC_715_231

namespace CC_715_232_a

structure Findings where
  p1 : Bool -- The trial is for a summary conviction offence.
  p2 : Bool -- The accused is not in custody.
  p3 : Bool -- The accused consents to appearing by videoconference.
  p4 : Bool -- The prosecutor consents to the accused appearing by videoconference.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The trial is for a summary conviction offence." then x.p1 else
  if label = "The accused is not in custody." then x.p2 else
  if label = "The accused consents to appearing by videoconference." then x.p3 else
  if label = "The prosecutor consents to the accused appearing by videoconference." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_a.statement =
      "At a trial for a summary conviction offence the court may allow an accused who is not in custody to appear by videoconference with the consent of the accused and prosecutor. The appropriateness gate in s. 715.23 applies. Separately, s. 715.241 authorizes the court to allow or require video for an accused in custody with access to legal advice, except during any part in which a witness's evidence is taken. If the accused lacks access to legal advice during the proceedings, s. 715.242 separately requires the court to be satisfied, before allowing remote appearance, that the accused will be able to understand the proceedings and that any decisions they make during the proceedings will be voluntary." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_a.kind with
    | .power => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_a, lookup] <;> grind

end CC_715_232_a

namespace CC_715_232_b

structure Findings where
  p1 : Bool -- The trial is for a summary conviction offence.
  p2 : Bool -- The accused is in custody.
  p3 : Bool -- The accused consents to appearing by videoconference.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The trial is for a summary conviction offence." then x.p1 else
  if label = "The accused is in custody." then x.p2 else
  if label = "The accused consents to appearing by videoconference." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_b.statement =
      "At a trial for a summary conviction offence the court may allow an accused in custody to appear by videoconference with the accused's consent. The appropriateness gate in s. 715.23 applies. Separately, s. 715.241 authorizes the court to allow or require video for an accused in custody with access to legal advice, except during any part in which a witness's evidence is taken. If the accused lacks access to legal advice during the proceedings, s. 715.242 separately requires the court to be satisfied, before allowing remote appearance, that the accused will be able to understand the proceedings and that any decisions they make during the proceedings will be voluntary." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_b.kind with
    | .power => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_232_b, lookup] <;> grind

end CC_715_232_b

namespace CC_715_233_POWER

structure Findings where
  p1 : Bool -- The trial is for an indictable offence.
  p2 : Bool -- The accused consents to appearing by videoconference.
  p3 : Bool -- The prosecutor consents to the accused appearing by videoconference.
  p4 : Bool -- If it is a jury trial, evidence is not then being presented to the jury.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The trial is for an indictable offence." then x.p1 else
  if label = "The accused consents to appearing by videoconference." then x.p2 else
  if label = "The prosecutor consents to the accused appearing by videoconference." then x.p3 else
  if label = "If it is a jury trial, evidence is not then being presented to the jury." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_POWER.statement =
      "The court may allow the accused to appear by videoconference at a trial for an indictable offence with the consent of the prosecutor and the accused, subject to s. 715.23 and to the prohibition on video appearance while evidence is presented to the jury. Separately, s. 715.241 authorizes the court to allow or require video for an accused in custody with access to legal advice, except during any part in which a witness's evidence is taken. If the accused lacks access to legal advice during the proceedings, s. 715.242 separately requires the court to be satisfied, before allowing remote appearance, that the accused will be able to understand the proceedings and that any decisions they make during the proceedings will be voluntary." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_POWER.kind with
    | .power => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_POWER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_POWER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_POWER.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_POWER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_POWER, lookup] <;> grind

end CC_715_233_POWER

namespace CC_715_233_JURY

structure Findings where
  p1 : Bool -- Evidence is being presented to the jury in a jury trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence is being presented to the jury in a jury trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_JURY.statement =
      "Under s. 715.233 the accused must not appear by videoconference while evidence is being presented to the jury, even if the accused and prosecutor have consented. Separately, s. 715.241 authorizes the court to allow or require video for an accused in custody with access to legal advice, except during any part in which a witness's evidence is taken. How that separate provision applies to jury evidence presented without taking evidence from a witness is outside this encoding." then
    match CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_JURY.kind with
    | .prohibition => CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_JURY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_JURY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_JURY.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_JURY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemoteAttendanceA.rule_CC_715_233_JURY, lookup] <;> grind

end CC_715_233_JURY

end CaLaw.Semantics.CcRemoteAttendanceAMeaning

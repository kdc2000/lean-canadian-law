import CaLaw.Rules.UndertakingsContinuity

/-! cc-undertakings-continuity. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.UndertakingsContinuityMeaning
open CaLaw.Rules

namespace CC_762_1

structure Findings where
  p1 : Bool -- The application seeks forfeiture of an amount set out in an undertaking, release order or recognizance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application seeks forfeiture of an amount set out in an undertaking, release order or recognizance." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_762_1.statement =
      "Apply in the court designated in column II of the Part XXV schedule for the corresponding jurisdiction in column I, according to the applicable row." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_762_1.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_762_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_1.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_762_1, lookup] <;> grind

end CC_762_1

namespace CC_762_2_CLERK

structure Findings where
  hasPartXXV : Bool
  hasOfficerInApplicableColumn : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_762_2_CLERK.statement =
      "For Part XXV, clerk of the court is the officer in column III of the schedule for the court shown in column II of the same row." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_762_2_CLERK.kind with
    | .definition => (if x.hasPartXXV then x.hasOfficerInApplicableColumn else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_CLERK.Findings) : Prop :=
  (x.hasPartXXV = true) ∧ (x.hasOfficerInApplicableColumn = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_CLERK.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_CLERK.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_762_2_CLERK] <;> grind

end CC_762_2_CLERK

namespace CC_762_2_SCHEDULE

structure Findings where
  hasPartXXV : Bool
  hasScheduleToThatPart : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_762_2_SCHEDULE.statement =
      "For Part XXV, schedule means the schedule to that Part." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_762_2_SCHEDULE.kind with
    | .definition => (if x.hasPartXXV then x.hasScheduleToThatPart else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_SCHEDULE.Findings) : Prop :=
  (x.hasPartXXV = true) ∧ (x.hasScheduleToThatPart = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_SCHEDULE.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_SCHEDULE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_762_2_SCHEDULE] <;> grind

end CC_762_2_SCHEDULE

namespace CC_763_1

structure Findings where
  p1 : Bool -- The person is bound by one of those instruments to appear for any purpose before a court, provincial court judge or justice.
  p2 : Bool -- The court's session or sittings, or the proceedings, are adjourned, or an order changes the place of trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is bound by one of those instruments to appear for any purpose before a court, provincial court judge or justice." then x.p1 else
  if label = "The court's session or sittings, or the proceedings, are adjourned, or an order changes the place of trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_763_1.statement =
      "Continue to be bound by the undertaking, release order or recognizance as if it had been entered into or issued for the resumed proceedings or the trial at the date, time and place ordered for the resumption or trial." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_763_1.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_763_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_1.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_763_1, lookup] <;> grind

end CC_763_1

namespace CC_763_2

structure Findings where
  hasUndertaking : Bool
  hasReleaseOrder : Bool
  hasRecognizance : Bool
  hasSummaryOf763 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_763_2.statement =
      "Include a summary of section 763 in any undertaking, release order or recognizance." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_763_2.kind with
    | .duty => (if (if (if x.hasUndertaking then true else x.hasReleaseOrder) then true else x.hasRecognizance) then x.hasSummaryOf763 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_2.Findings) : Prop :=
  ((x.hasUndertaking = true) ∨ (x.hasReleaseOrder = true) ∨ (x.hasRecognizance = true)) ∧ (x.hasSummaryOf763 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_2.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_763_2] <;> grind

end CC_763_2

namespace CC_764_1

structure Findings where
  p1 : Bool -- The accused is bound by an undertaking or a release order to appear for trial.
  p2 : Bool -- The accused is arraigned or convicted.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is bound by an undertaking or a release order to appear for trial." then x.p1 else
  if label = "The accused is arraigned or convicted." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_764_1.statement =
      "Arraignment or conviction does not cancel the undertaking or release order. It continues to bind the accused and their sureties for the accused’s appearance until the accused is discharged or sentenced, as the case may be." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_764_1.kind with
    | .saving => CaLaw.Rules.UndertakingsContinuity.rule_CC_764_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_1.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_764_1, lookup] <;> grind

end CC_764_1

namespace CC_764_2

structure Findings where
  p1 : Bool -- The accused is bound by an undertaking or a release order to appear for trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is bound by an undertaking or a release order to appear for trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_764_2.statement =
      "Despite subsection 764(1), the decision-maker may commit the accused to prison or require new or additional sureties for their appearance until the accused is discharged or sentenced, as the case may be." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_764_2.kind with
    | .power => CaLaw.Rules.UndertakingsContinuity.rule_CC_764_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_2.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_764_2, lookup] <;> grind

end CC_764_2

namespace CC_764_3

structure Findings where
  p1 : Bool -- The accused is bound by a release order to appear for trial.
  p2 : Bool -- The accused is committed to prison under subsection 764(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is bound by a release order to appear for trial." then x.p1 else
  if label = "The accused is committed to prison under subsection 764(2)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_764_3.statement =
      "The sureties of an accused bound by a release order to appear for trial are discharged on committal of the accused under subsection 764(2)." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_764_3.kind with
    | .exemption => CaLaw.Rules.UndertakingsContinuity.rule_CC_764_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_3.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_764_3, lookup] <;> grind

end CC_764_3

namespace CC_764_4

structure Findings where
  hasUndertaking : Bool
  hasReleaseOrder : Bool
  hasRecognizance : Bool
  hasSummaryOf764FirstThree : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_764_4.statement =
      "Include a summary of subsections 764(1) to (3) in any undertaking or release order." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_764_4.kind with
    | .duty => (if (if (if x.hasUndertaking then true else x.hasReleaseOrder) then true else x.hasRecognizance) then x.hasSummaryOf764FirstThree else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_4.Findings) : Prop :=
  ((x.hasUndertaking = true) ∨ (x.hasReleaseOrder = true) ∨ (x.hasRecognizance = true)) ∧ (x.hasSummaryOf764FirstThree = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_4.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_764_4] <;> grind

end CC_764_4

namespace CC_765

structure Findings where
  p1 : Bool -- The accused is bound by an undertaking or a release order to appear for trial.
  p2 : Bool -- The accused is arrested on another charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is bound by an undertaking or a release order to appear for trial." then x.p1 else
  if label = "The accused is arrested on another charge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_765.statement =
      "Arrest on another charge does not cancel the original undertaking or release order. It continues to bind the accused and their sureties for the accused’s appearance until the accused is discharged or sentenced, as the case may be, for the offence to which that instrument relates." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_765.kind with
    | .saving => CaLaw.Rules.UndertakingsContinuity.rule_CC_765.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_765.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_765.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_765.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_765, lookup] <;> grind

end CC_765

namespace CC_766_1_APPLICATION

structure Findings where
  p1 : Bool -- The person is subject to a release order or recognizance and the applicant is their surety.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is subject to a release order or recognizance and the applicant is their surety." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_APPLICATION.statement =
      "Apply in writing to a court, provincial court judge or justice to be relieved of the obligation under the release order or recognizance." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_APPLICATION.kind with
    | .permission => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_APPLICATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_APPLICATION.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_APPLICATION.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_APPLICATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_APPLICATION, lookup] <;> grind

end CC_766_1_APPLICATION

namespace CC_766_1_ORDER

structure Findings where
  p1 : Bool -- The person is subject to a release order or recognizance and the applicant is their surety.
  p2 : Bool -- The surety applies in writing to the court, provincial court judge or justice under subsection 766(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is subject to a release order or recognizance and the applicant is their surety." then x.p1 else
  if label = "The surety applies in writing to the court, provincial court judge or justice under subsection 766(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_ORDER.statement =
      "Make a written order committing the person named in the application to the prison specified in the order." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_ORDER.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_ORDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_ORDER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_ORDER.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_ORDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_1_ORDER, lookup] <;> grind

end CC_766_1_ORDER

namespace CC_766_2_DELIVERY

structure Findings where
  p1 : Bool -- A court, provincial court judge or justice made a committal order under subsection 766(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court, provincial court judge or justice made a committal order under subsection 766(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_DELIVERY.statement =
      "Give the committal order to the surety." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_DELIVERY.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_DELIVERY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_DELIVERY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_DELIVERY.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_DELIVERY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_DELIVERY, lookup] <;> grind

end CC_766_2_DELIVERY

namespace CC_766_2_ARREST

structure Findings where
  p1 : Bool -- A court, provincial court judge or justice made a committal order under subsection 766(1).
  p2 : Bool -- The surety has received the order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court, provincial court judge or justice made a committal order under subsection 766(1)." then x.p1 else
  if label = "The surety has received the order." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_ARREST.statement =
      "Arrest the person named in the order and deliver them with the order to the keeper of the designated prison." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_ARREST.kind with
    | .power => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_ARREST.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_ARREST.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_ARREST.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_ARREST.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_ARREST, lookup] <;> grind

end CC_766_2_ARREST

namespace CC_766_2_KEEPER

structure Findings where
  p1 : Bool -- A court, provincial court judge or justice made a committal order under subsection 766(1).
  p2 : Bool -- The named person is delivered with the order to the keeper of the prison named in it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court, provincial court judge or justice made a committal order under subsection 766(1)." then x.p1 else
  if label = "The named person is delivered with the order to the keeper of the prison named in it." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_KEEPER.statement =
      "Receive the person and imprison them until they are discharged according to law." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_KEEPER.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_KEEPER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_KEEPER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_KEEPER.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_KEEPER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_2_KEEPER, lookup] <;> grind

end CC_766_2_KEEPER

namespace CC_766_3

structure Findings where
  p1 : Bool -- A court, provincial court judge or justice made a committal order under subsection 766(1).
  p2 : Bool -- The issuing court, provincial court judge or justice receives the sheriff’s certificate that the person named in the order was committed to prison under subsection 766(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court, provincial court judge or justice made a committal order under subsection 766(1)." then x.p1 else
  if label = "The issuing court, provincial court judge or justice receives the sheriff’s certificate that the person named in the order was committed to prison under subsection 766(2)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_3.statement =
      "Order that the committal be endorsed on the applicable release order or recognizance." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_3.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_3.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_3, lookup] <;> grind

end CC_766_3

namespace CC_766_4

structure Findings where
  p1 : Bool -- The committal has been endorsed under subsection 766(3) on the relevant instrument.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The committal has been endorsed under subsection 766(3) on the relevant instrument." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_766_4.statement =
      "An endorsement under subsection 766(3) cancels the release order or recognizance and discharges its sureties." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_766_4.kind with
    | .exemption => CaLaw.Rules.UndertakingsContinuity.rule_CC_766_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_4.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_766_4, lookup] <;> grind

end CC_766_4

namespace CC_767_RENDER

structure Findings where
  p1 : Bool -- The person is subject to a release order or recognizance.
  p2 : Bool -- The actor is the person’s surety under that release order or recognizance.
  p3 : Bool -- The court is sitting and the person’s trial has not begun.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is subject to a release order or recognizance." then x.p1 else
  if label = "The actor is the person’s surety under that release order or recognizance." then x.p2 else
  if label = "The court is sitting and the person’s trial has not begun." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_767_RENDER.statement =
      "Bring the person before the court where they are required to appear or where they entered into the recognizance. The surety may discharge their obligation under the release order or recognizance by giving the person into that court’s custody." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_767_RENDER.kind with
    | .permission => CaLaw.Rules.UndertakingsContinuity.rule_CC_767_RENDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_RENDER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_RENDER.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_RENDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_767_RENDER, lookup] <;> grind

end CC_767_RENDER

namespace CC_767_COMMIT

structure Findings where
  p1 : Bool -- The surety has given the person into the court’s custody under section 767.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The surety has given the person into the court’s custody under section 767." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_767_COMMIT.statement =
      "Commit the person to prison until they are discharged according to law." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_767_COMMIT.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_767_COMMIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_COMMIT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_COMMIT.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_COMMIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_767_COMMIT, lookup] <;> grind

end CC_767_COMMIT

namespace CC_767_dot_1_1

structure Findings where
  p1 : Bool -- The person is subject to a release order or recognizance.
  p2 : Bool -- The original surety is the person’s surety under that release order or recognizance.
  p3 : Bool -- Either the surety has given the person into a court’s custody under section 767, or the surety has applied for relief under subsection 766(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is subject to a release order or recognizance." then x.p1 else
  if label = "The original surety is the person’s surety under that release order or recognizance." then x.p2 else
  if label = "Either the surety has given the person into a court’s custody under section 767, or the surety has applied for relief under subsection 766(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_1.statement =
      "Instead of committing the person to prison or issuing a committal order, substitute another surety under the same release order or recognizance. The English text expressly requires a suitable person; the French text refers to another surety. Cases turning on the wording difference are reserved." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_1.kind with
    | .power => CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_1, lookup] <;> grind

end CC_767_dot_1_1

namespace CC_767_dot_1_2_DISCHARGE

structure Findings where
  p1 : Bool -- The substituted surety under subsection 767.1(1) signs the release order or recognizance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The substituted surety under subsection 767.1(1) signs the release order or recognizance." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_DISCHARGE.statement =
      "Discharge the original surety upon the signature of the substituted surety." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_DISCHARGE.kind with
    | .exemption => CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_DISCHARGE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_DISCHARGE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_DISCHARGE.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_DISCHARGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_DISCHARGE, lookup] <;> grind

end CC_767_dot_1_2_DISCHARGE

namespace CC_767_dot_1_2_PRESERVE

structure Findings where
  p1 : Bool -- The substituted surety under subsection 767.1(1) signs the release order or recognizance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The substituted surety under subsection 767.1(1) signs the release order or recognizance." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_PRESERVE.statement =
      "The release order or recognizance remains otherwise unaffected by the substitution and signature." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_PRESERVE.kind with
    | .saving => CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_PRESERVE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_PRESERVE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_PRESERVE.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_PRESERVE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_767_dot_1_2_PRESERVE, lookup] <;> grind

end CC_767_dot_1_2_PRESERVE

namespace CC_768

structure Findings where
  p1 : Bool -- The person is subject to a release order or recognizance.
  p2 : Bool -- The actor is the person’s surety under that release order or recognizance.
  p3 : Bool -- The surety already has a right to take and give the person into custody.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is subject to a release order or recognizance." then x.p1 else
  if label = "The actor is the person’s surety under that release order or recognizance." then x.p2 else
  if label = "The surety already has a right to take and give the person into custody." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_768.statement =
      "Part XXV preserves any existing right of a surety to take and give into custody the person they stand surety for under a release order or recognizance." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_768.kind with
    | .saving => CaLaw.Rules.UndertakingsContinuity.rule_CC_768.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_768.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_768.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_768.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_768, lookup] <;> grind

end CC_768

namespace CC_769_INTERIM

structure Findings where
  p1 : Bool -- The surety has rendered the person into custody.
  p2 : Bool -- The person has been committed to prison following that render.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The surety has rendered the person into custody." then x.p1 else
  if label = "The person has been committed to prison following that render." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_769_INTERIM.statement =
      "Apply the provisions of Parts XVI, XXI and XXVII on judicial interim release to the person, with the modifications that the circumstances require." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_769_INTERIM.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_769_INTERIM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_INTERIM.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_INTERIM.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_INTERIM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_769_INTERIM, lookup] <;> grind

end CC_769_INTERIM

namespace CC_769_APPEARANCE

structure Findings where
  p1 : Bool -- The surety has rendered the person into custody.
  p2 : Bool -- The person has been committed to prison following that render.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The surety has rendered the person into custody." then x.p1 else
  if label = "The person has been committed to prison following that render." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_769_APPEARANCE.statement =
      "For the purposes of those judicial interim release provisions, bring the person forthwith before a justice or judge, as an accused charged with an offence or as an appellant, as the case may be." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_769_APPEARANCE.kind with
    | .duty => CaLaw.Rules.UndertakingsContinuity.rule_CC_769_APPEARANCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_APPEARANCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_APPEARANCE.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_APPEARANCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_769_APPEARANCE, lookup] <;> grind

end CC_769_APPEARANCE

namespace CC_SCH_XXV_ON_APPEAL

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Ontario.
  p2 : Bool -- The instrument is a release order or recognizance for appearance before the Ontario Court of Appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Ontario." then x.p1 else
  if label = "The instrument is a release order or recognizance for appearance before the Ontario Court of Appeal." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_APPEAL.statement =
      "The court designated in column II is “A judge of the Court of Appeal in respect of a release order or recognizance for the appearance of a person before the Court”. The clerk designated in column III is “The Registrar of the Court of Appeal”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_APPEAL.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_APPEAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_APPEAL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_APPEAL.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_APPEAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_APPEAL, lookup] <;> grind

end CC_SCH_XXV_ON_APPEAL

namespace CC_SCH_XXV_ON_SUPERIOR

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Ontario.
  p2 : Bool -- The instrument is an undertaking, or a release order or recognizance outside the Ontario Court of Appeal row.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Ontario." then x.p1 else
  if label = "The instrument is an undertaking, or a release order or recognizance outside the Ontario Court of Appeal row." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_SUPERIOR.statement =
      "The court designated in column II is “The Superior Court of Justice in respect of undertakings or all other release orders or recognizances”. The clerk designated in column III is “A Registrar of the Superior Court of Justice”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_SUPERIOR.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_SUPERIOR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_SUPERIOR.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_SUPERIOR.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_SUPERIOR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_ON_SUPERIOR, lookup] <;> grind

end CC_SCH_XXV_ON_SUPERIOR

namespace CC_SCH_XXV_QC

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Quebec.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Quebec." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_QC.statement =
      "The court designated in column II is “The Court of Quebec, Criminal and Penal Division”. The clerk designated in column III is “The Clerk of the Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_QC.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_QC.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_QC.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_QC.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_QC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_QC, lookup] <;> grind

end CC_SCH_XXV_QC

namespace CC_SCH_XXV_NS

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Nova Scotia.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Nova Scotia." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NS.statement =
      "The court designated in column II is “The Supreme Court”. The clerk designated in column III is “A Prothonotary of the Supreme Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NS.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NS.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NS.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NS, lookup] <;> grind

end CC_SCH_XXV_NS

namespace CC_SCH_XXV_NB

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is New Brunswick.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is New Brunswick." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NB.statement =
      "The court designated in column II is “The Court of Queen’s Bench”. The clerk designated in column III is “The Registrar of the Court of Queen’s Bench”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NB.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NB.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NB.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NB.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NB.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NB, lookup] <;> grind

end CC_SCH_XXV_NB

namespace CC_SCH_XXV_BC_SUPERIOR

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is British Columbia.
  p2 : Bool -- The undertaking, release order or recognizance requires appearance before the British Columbia Supreme Court or Court of Appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is British Columbia." then x.p1 else
  if label = "The undertaking, release order or recognizance requires appearance before the British Columbia Supreme Court or Court of Appeal." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_SUPERIOR.statement =
      "The court designated in column II is “The Supreme Court in respect of an undertaking, release order or recognizance for the appearance of a person before that Court or the Court of Appeal”. The clerk designated in column III is “The District Registrar of the Supreme Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_SUPERIOR.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_SUPERIOR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_SUPERIOR.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_SUPERIOR.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_SUPERIOR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_SUPERIOR, lookup] <;> grind

end CC_SCH_XXV_BC_SUPERIOR

namespace CC_SCH_XXV_BC_PROVINCIAL

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is British Columbia.
  p2 : Bool -- The undertaking, release order or recognizance requires appearance before a judge of the British Columbia Provincial Court or a justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is British Columbia." then x.p1 else
  if label = "The undertaking, release order or recognizance requires appearance before a judge of the British Columbia Provincial Court or a justice." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_PROVINCIAL.statement =
      "The court designated in column II is “A Provincial Court in respect of an undertaking, release order or recognizance for the appearance of a person before a judge of that Court or a justice”. The clerk designated in column III is “The Clerk of the Provincial Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_PROVINCIAL.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_PROVINCIAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_PROVINCIAL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_PROVINCIAL.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_PROVINCIAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_BC_PROVINCIAL, lookup] <;> grind

end CC_SCH_XXV_BC_PROVINCIAL

namespace CC_SCH_XXV_PE

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Prince Edward Island.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Prince Edward Island." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_PE.statement =
      "The court designated in column II is “The Supreme Court”. The clerk designated in column III is “The Prothonotary”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_PE.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_PE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_PE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_PE.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_PE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_PE, lookup] <;> grind

end CC_SCH_XXV_PE

namespace CC_SCH_XXV_MB

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Manitoba.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Manitoba." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_MB.statement =
      "The court designated in column II is “The Court of Queen’s Bench”. The clerk designated in column III is “The registrar or a deputy registrar of the Court of Queen’s Bench”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_MB.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_MB.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_MB.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_MB.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_MB.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_MB, lookup] <;> grind

end CC_SCH_XXV_MB

namespace CC_SCH_XXV_SK

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Saskatchewan.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Saskatchewan." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_SK.statement =
      "The court designated in column II is “The Court of Queen’s Bench”. The clerk designated in column III is “The Local Registrar of the Court of Queen’s Bench”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_SK.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_SK.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_SK.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_SK.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_SK.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_SK, lookup] <;> grind

end CC_SCH_XXV_SK

namespace CC_SCH_XXV_AB

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Alberta.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Alberta." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_AB.statement =
      "The court designated in column II is “The Court of Queen’s Bench”. The clerk designated in column III is “The Clerk of the Court of Queen’s Bench”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_AB.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_AB.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_AB.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_AB.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_AB.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_AB, lookup] <;> grind

end CC_SCH_XXV_AB

namespace CC_SCH_XXV_NL

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Newfoundland and Labrador.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Newfoundland and Labrador." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NL.statement =
      "The court designated in column II is “The Supreme Court”. The clerk designated in column III is “The Registrar of the Supreme Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NL.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NL.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NL, lookup] <;> grind

end CC_SCH_XXV_NL

namespace CC_SCH_XXV_YT

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Yukon.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Yukon." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_YT.statement =
      "The court designated in column II is “The Supreme Court”. The clerk designated in column III is “The Clerk of the Supreme Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_YT.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_YT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_YT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_YT.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_YT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_YT, lookup] <;> grind

end CC_SCH_XXV_YT

namespace CC_SCH_XXV_NT

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Northwest Territories.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Northwest Territories." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NT.statement =
      "The court designated in column II is “The Supreme Court”. The clerk designated in column III is “The Clerk of the Supreme Court”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NT.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NT.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NT, lookup] <;> grind

end CC_SCH_XXV_NT

namespace CC_SCH_XXV_NU

structure Findings where
  p1 : Bool -- The jurisdiction designated in column I is Nunavut.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The jurisdiction designated in column I is Nunavut." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NU.statement =
      "The court designated in column II is “The Nunavut Court of Justice”. The clerk designated in column III is “The Clerk of the Nunavut Court of Justice”." then
    match CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NU.kind with
    | .applicationGate => CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NU.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NU.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NU.Findings) :
    reference x ↔ CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NU.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.UndertakingsContinuity.rule_CC_SCH_XXV_NU, lookup] <;> grind

end CC_SCH_XXV_NU

end CaLaw.Semantics.UndertakingsContinuityMeaning

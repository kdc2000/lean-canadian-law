import CaLaw.Rules.CcAttendanceProcessB

/-! cc-attendance-process-b. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAttendanceProcessBMeaning
open CaLaw.Rules

namespace apb_704_1

structure Findings where
  p1 : Bool -- Person is bound by recognizance to give evidence in any proceedings
  p2 : Bool -- Justice is satisfied on information in writing and under oath that the person is about to abscond or has absconded

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person is bound by recognizance to give evidence in any proceedings" then x.p1 else
  if label = "Justice is satisfied on information in writing and under oath that the person is about to abscond or has absconded" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_1.statement =
      "Where a person is bound by recognizance to give evidence in any proceedings and the justice is satisfied on written information under oath that the person is about to abscond or has absconded, may issue a warrant in Form 18 directing a peace officer to arrest that person and bring them before the court, judge, justice, or provincial court judge before whom they are bound to appear." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_1.kind with
    | .power => CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_1, lookup] <;> grind

end apb_704_1

namespace apb_704_2

structure Findings where
  hasWarrant704 : Bool
  hasEndorsement528 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_2.statement =
      "Section 528 (endorsement of warrant) applies, with such modifications as the circumstances require, to a warrant issued under s. 704." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_2.kind with
    | .applicationGate => (if x.hasWarrant704 then x.hasEndorsement528 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_2.Findings) : Prop :=
  (x.hasWarrant704 = true) ∧ (x.hasEndorsement528 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_2] <;> grind

end apb_704_2

namespace apb_704_3

structure Findings where
  p1 : Bool -- Person is arrested under section 704 and requests a copy of the information

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person is arrested under section 704 and requests a copy of the information" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_3.statement =
      "Entitled, on request, to receive a copy of the information on which the warrant for their arrest was issued." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_3.kind with
    | .permission => CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_704_3, lookup] <;> grind

end apb_704_3

namespace apb_705_1

structure Findings where
  p1 : Bool -- Person served with a subpoena to give evidence does not attend or remain in attendance
  p2 : Bool -- (a) Established that the subpoena was served in accordance with Part XXII
  p3 : Bool -- (b) Established that the person is likely to give material evidence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person served with a subpoena to give evidence does not attend or remain in attendance" then x.p1 else
  if label = "(a) Established that the subpoena was served in accordance with Part XXII" then x.p2 else
  if label = "(b) Established that the person is likely to give material evidence" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_1.statement =
      "If a person served with a subpoena to give evidence in a proceeding does not attend or remain in attendance, may issue a warrant in Form 17 for their arrest if established that (a) the subpoena was served in accordance with Part XXII, and (b) the person is likely to give material evidence." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_1.kind with
    | .power => CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_1, lookup] <;> grind

end apb_705_1

namespace apb_705_2

structure Findings where
  p1 : Bool -- Person bound by a recognizance to attend to give evidence does not attend or does not remain in attendance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person bound by a recognizance to attend to give evidence does not attend or does not remain in attendance" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_2.statement =
      "If a person bound by a recognizance to attend to give evidence in any proceeding does not attend or does not remain in attendance, may issue a warrant in Form 17 for the arrest of that person." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_2.kind with
    | .power => CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_2, lookup] <;> grind

end apb_705_2

namespace apb_705_3

structure Findings where
  hasWarrant705 : Bool
  hasExecutionInCanada : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_3.statement =
      "May be executed anywhere in Canada." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_3.kind with
    | .applicationGate => (if x.hasWarrant705 then x.hasExecutionInCanada else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_3.Findings) : Prop :=
  (x.hasWarrant705 = true) ∧ (x.hasExecutionInCanada = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_3] <;> grind

end apb_705_3

namespace apb_705_4

structure Findings where
  hasWarrant705 : Bool
  hasForm29_1Endorsement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_4.statement =
      "May, by making an endorsement on the warrant in Form 29.1, authorize the release of the person referred to in the warrant on an undertaking with conditions." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_4.kind with
    | .power => (if x.hasWarrant705 then x.hasForm29_1Endorsement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_4.Findings) : Prop :=
  (x.hasWarrant705 = true) ∧ (x.hasForm29_1Endorsement = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_4] <;> grind

end apb_705_4

namespace apb_705_5

structure Findings where
  hasReleaseAuthorisation : Bool
  hasNecessaryForAttendance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_5.statement =
      "Must include any conditions of the undertaking that it considers necessary to ensure that the person will appear and give evidence in the proceeding." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_5.kind with
    | .duty => (if x.hasReleaseAuthorisation then x.hasNecessaryForAttendance else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_5.Findings) : Prop :=
  (x.hasReleaseAuthorisation = true) ∧ (x.hasNecessaryForAttendance = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_5] <;> grind

end apb_705_5

namespace apb_705_6

structure Findings where
  hasUndertaking705 : Bool
  hasVariationRequest : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_6.statement =
      "May apply to the court, judge, justice or provincial court judge to vary the undertaking in respect of which they have been released." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_6.kind with
    | .permission => (if x.hasUndertaking705 then x.hasVariationRequest else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_6.Findings) : Prop :=
  (x.hasUndertaking705 = true) ∧ (x.hasVariationRequest = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_6] <;> grind

end apb_705_6

namespace apb_705_7

structure Findings where
  hasUndertaking705 : Bool
  hasVariationGranted : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_7.statement =
      "An undertaking that is varied under s. 705(6) is deemed to be an undertaking given under s. 705.1." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_7.kind with
    | .applicationGate => (if x.hasUndertaking705 then x.hasVariationGranted else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_7.Findings) : Prop :=
  (x.hasUndertaking705 = true) ∧ (x.hasVariationGranted = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705_7] <;> grind

end apb_705_7

namespace apb_705p1_1

structure Findings where
  p1 : Bool -- Person was arrested by a peace officer under a warrant issued under subsection 705(1) or (2)
  p2 : Bool -- Warrant was endorsed under subsection 705(4)
  p3 : Bool -- Person gives an undertaking in Form 10.1

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person was arrested by a peace officer under a warrant issued under subsection 705(1) or (2)" then x.p1 else
  if label = "Warrant was endorsed under subsection 705(4)" then x.p2 else
  if label = "Person gives an undertaking in Form 10.1" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_1.statement =
      "If a person has been arrested by a peace officer under a s. 705(1) or (2) warrant endorsed under s. 705(4), may release the person if they give an undertaking in Form 10.1." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_1.kind with
    | .power => CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_1, lookup] <;> grind

end apb_705p1_1

namespace apb_705p1_2

structure Findings where
  hasWitnessUndertaking : Bool
  hasIdentificationAndContact : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_2.statement =
      "Must set out (a) the name, date of birth, and contact information of the person, and (b) information about the proceeding in which the person was served a subpoena or bound by a recognizance to attend to give evidence." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_2.kind with
    | .duty => (if x.hasWitnessUndertaking then x.hasIdentificationAndContact else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_2.Findings) : Prop :=
  (x.hasWitnessUndertaking = true) ∧ (x.hasIdentificationAndContact = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_2] <;> grind

end apb_705p1_2

namespace apb_705p1_3

structure Findings where
  hasWitnessUndertaking : Bool
  hasCourtAttendance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_3.statement =
      "Must include a condition that the person attend court at the time and place stated in the undertaking and attend afterwards as required by the court." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_3.kind with
    | .duty => (if x.hasWitnessUndertaking then x.hasCourtAttendance else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_3.Findings) : Prop :=
  (x.hasWitnessUndertaking = true) ∧ (x.hasCourtAttendance = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_3] <;> grind

end apb_705p1_3

namespace apb_705p1_4

structure Findings where
  hasWitnessUndertaking : Bool
  hasConditionImposed : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_4.statement =
      "Must include any condition imposed by the court, judge, justice or provincial court judge under s. 705(5) and set out in the Form 29.1 endorsement." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_4.kind with
    | .duty => (if x.hasWitnessUndertaking then x.hasConditionImposed else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_4.Findings) : Prop :=
  (x.hasWitnessUndertaking = true) ∧ (x.hasConditionImposed = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_4] <;> grind

end apb_705p1_4

namespace apb_705p1_5

structure Findings where
  hasPersonUnder705_1 : Bool
  hasPersonUnder705_2 : Bool
  hasUndertakingGiven : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_5.statement =
      "The person referred to in s. 705(1) or (2) shall be requested to sign their undertaking in duplicate, and whether or not they comply with that request, one of the duplicates shall be given to them." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_5.kind with
    | .duty => (if (if x.hasPersonUnder705_1 then true else x.hasPersonUnder705_2) then x.hasUndertakingGiven else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_5.Findings) : Prop :=
  ((x.hasPersonUnder705_1 = true) ∨ (x.hasPersonUnder705_2 = true)) ∧ (x.hasUndertakingGiven = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_5] <;> grind

end apb_705p1_5

namespace apb_705p1_6

structure Findings where
  p1 : Bool -- The person fails or refuses to sign the undertaking

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person fails or refuses to sign the undertaking" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_6.statement =
      "If the person fails or refuses to sign, the lack of the person's signature does not invalidate the undertaking." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_6.kind with
    | .saving => CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_6, lookup] <;> grind

end apb_705p1_6

namespace apb_705p1_7

structure Findings where
  hasUndertaking : Bool
  hasCancelled : Bool
  hasChanged : Bool
  hasAppearanceAndDischarge : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_7.statement =
      "Remain in effect until they are cancelled or changed, or until the person appears and remains in attendance at the proceeding as required by the mandatory condition." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_7.kind with
    | .applicationGate => (if (if (if x.hasUndertaking then (!x.hasCancelled) else false) then (!x.hasChanged) else false) then (!x.hasAppearanceAndDischarge) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_7.Findings) : Prop :=
  (x.hasUndertaking = true) ∧ ¬ (x.hasCancelled = true) ∧ ¬ (x.hasChanged = true) ∧ ¬ (x.hasAppearanceAndDischarge = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_705p1_7] <;> grind

end apb_705p1_7

namespace apb_706

structure Findings where
  p1 : Bool -- Person is brought before the court, judge, provincial court judge or justice under a warrant issued under subsection 698(2) or section 704 or 705

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person is brought before the court, judge, provincial court judge or justice under a warrant issued under subsection 698(2) or section 704 or 705" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_706.statement =
      "If a person is brought before them under a warrant issued under s. 698(2), s. 704, or s. 705, may, so that the person will appear and give evidence when required, order that the person be detained in custody or be released on recognizance, with or without sureties." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_706.kind with
    | .power => CaLaw.Rules.CcAttendanceProcessB.rule_apb_706.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_706.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_706.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_706.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_706, lookup] <;> grind

end apb_706

namespace apb_707_1

structure Findings where
  p1 : Bool -- Detention is under the Criminal Code for the purpose only of appearing and giving evidence as a witness

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Detention is under the Criminal Code for the purpose only of appearing and giving evidence as a witness" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_1.statement =
      "No person shall be detained in custody under the authority of any provision of the Criminal Code, for the purpose only of appearing and giving evidence when required as a witness, for any period exceeding 30 days unless prior to the expiration of those 30 days they have been brought before a judge of a superior court of criminal jurisdiction in the province in which they are being detained." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_1.kind with
    | .prohibition => CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_1, lookup] <;> grind

end apb_707_1

namespace apb_707_2

structure Findings where
  p1 : Bool -- Prior to expiration of the 30-day period in subsection 707(1), a detained witness applies to be brought before a judge of a superior court of criminal jurisdiction

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Prior to expiration of the 30-day period in subsection 707(1), a detained witness applies to be brought before a judge of a superior court of criminal jurisdiction" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_2.statement =
      "Where prior to expiration of the 30 days in s. 707(1) a detained witness applies to be brought before a superior court judge, the judge shall fix a hearing time prior to expiration of the 30 days and cause notice to be given to the witness, the custodian, and any other specified persons; and at the fixed time the custodian shall cause the witness to be brought before a judge of the court." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_2.kind with
    | .duty => CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_2, lookup] <;> grind

end apb_707_2

namespace apb_707_3

structure Findings where
  hasWitnessDetained : Bool
  hasContinuedDetentionJustified : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_3.statement =
      "If not satisfied that continued detention of the witness is justified, shall order them discharged or released on recognizance (with or without sureties); if satisfied continued detention is justified, may order continued detention until they comply with s. 550, the trial concludes, or they appear and give evidence when required, except that total detention from first detention shall in no case exceed 90 days." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_3.kind with
    | .power => (if x.hasWitnessDetained then (!x.hasContinuedDetentionJustified) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_3.Findings) : Prop :=
  (x.hasWitnessDetained = true) ∧ ¬ (x.hasContinuedDetentionJustified = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_707_3] <;> grind

end apb_707_3

namespace apb_708_1

structure Findings where
  p1 : Bool -- Person is required by law to attend or remain in attendance to give evidence
  p2 : Bool -- Person fails to attend or remain in attendance

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person is required by law to attend or remain in attendance to give evidence" then x.p1 else
  if label = "Person fails to attend or remain in attendance" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_1.statement =
      "A person who, being required by law to attend or remain in attendance for the purpose of giving evidence, fails without lawful excuse to attend or remain in attendance accordingly is guilty of contempt of court." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_1.kind with
    | .prohibition => CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_1, lookup] <;> grind

end apb_708_1

namespace apb_708_2

structure Findings where
  p1 : Bool -- Person is guilty of contempt of court under section 708

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Person is guilty of contempt of court under section 708" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_2.statement =
      "May deal summarily with a person guilty of contempt under s. 708; the person is liable to a fine not exceeding $5,000, imprisonment for a term not exceeding two years less a day, or both, and may be ordered to pay costs incident to service of process under Part XXII and to detention, if any." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_2.kind with
    | .penalty => CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_2, lookup] <;> grind

end apb_708_2

namespace apb_708_3

structure Findings where
  hasContemptConviction : Bool
  hasRelatedCommittal : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_3.statement =
      "A conviction under s. 708 may be in Form 38 and a warrant of committal in respect of a conviction under s. 708 may be in Form 25." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_3.kind with
    | .permission => (if x.hasContemptConviction then true else x.hasRelatedCommittal)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_3.Findings) : Prop :=
  ((x.hasContemptConviction = true) ∨ (x.hasRelatedCommittal = true))

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_708_3] <;> grind

end apb_708_3

namespace apb_708p1

structure Findings where
  hasQualifyingCopy : Bool
  hasCodeProceeding : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceProcessB.rule_apb_708p1.statement =
      "Has the same probative force as the original for the purposes of the Criminal Code." then
    match CaLaw.Rules.CcAttendanceProcessB.rule_apb_708p1.kind with
    | .applicationGate => (if x.hasQualifyingCopy then x.hasCodeProceeding else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708p1.Findings) : Prop :=
  (x.hasQualifyingCopy = true) ∧ (x.hasCodeProceeding = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708p1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708p1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceProcessB.rule_apb_708p1] <;> grind

end apb_708p1

end CaLaw.Semantics.CcAttendanceProcessBMeaning

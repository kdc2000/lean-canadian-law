import CaLaw.Rules.AttendanceEvidence

/-! cc-attendance-evidence-c. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.AttendanceEvidenceMeaning
open CaLaw.Rules

namespace CC_715_1

structure Findings where
  p1 : Bool -- Evidence was given at a previous trial on the same charge or was taken in the investigation of that charge or its preliminary inquiry.
  p2 : Bool -- The witness refuses to be sworn or to testify, or facts proved on oath support a reasonable inference that the witness is dead, has since become and remains insane (the statutory wording), is too ill to travel or testify, or is outside Canada.
  p3 : Bool -- It is proved that the evidence was taken in the accused’s presence.
  p4 : Bool -- The accused has not proved a lack of full opportunity to cross-examine.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence was given at a previous trial on the same charge or was taken in the investigation of that charge or its preliminary inquiry." then x.p1 else
  if label = "The witness refuses to be sworn or to testify, or facts proved on oath support a reasonable inference that the witness is dead, has since become and remains insane (the statutory wording), is too ill to travel or testify, or is outside Canada." then x.p2 else
  if label = "It is proved that the evidence was taken in the accused’s presence." then x.p3 else
  if label = "The accused has not proved a lack of full opportunity to cross-examine." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_1.statement =
      "At trial the court may receive the earlier evidence without further proof when the prescribed unavailability and presence conditions are established." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_1.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_1, lookup] <;> grind

end CC_715_1

namespace CC_715_2

structure Findings where
  p1 : Bool -- The evidence was taken at the preliminary inquiry or other investigation of a charge against the same accused.
  p2 : Bool -- The proof and manner of admission are the same in all respects as would be lawful on prosecution of the original offence charged when the evidence was taken.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence was taken at the preliminary inquiry or other investigation of a charge against the same accused." then x.p1 else
  if label = "The proof and manner of admission are the same in all respects as would be lawful on prosecution of the original offence charged when the evidence was taken." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_2.statement =
      "In prosecuting another offence against the same accused, the court may receive evidence taken on the preliminary inquiry or other investigation of the original charge on the same proof and in the same manner in all respects as would be lawful for the original prosecution." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_2.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_2, lookup] <;> grind

end CC_715_2

namespace CC_715_2_dot_1

structure Findings where
  p1 : Bool -- The accused was absent from the preliminary inquiry pursuant to permission granted by a justice under paragraph 537(1)(j.1).
  p2 : Bool -- The testimony was given by a witness at that preliminary inquiry in the accused’s absence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was absent from the preliminary inquiry pursuant to permission granted by a justice under paragraph 537(1)(j.1)." then x.p1 else
  if label = "The testimony was given by a witness at that preliminary inquiry in the accused’s absence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_2_dot_1.statement =
      "For purposes of subsections (1) and (2), preliminary-inquiry testimony taken during an absence pursuant to a justice’s permission may be admitted despite the accused’s actual absence." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_2_dot_1.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_2_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2_dot_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_2_dot_1, lookup] <;> grind

end CC_715_2_dot_1

namespace CC_715_3

structure Findings where
  p1 : Bool -- The accused absconded and was therefore absent when evidence was taken at a previous trial, preliminary hearing or other proceeding in respect of the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused absconded and was therefore absent when evidence was taken at a previous trial, preliminary hearing or other proceeding in respect of the accused." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_3.statement =
      "For section 715, deem the absconding accused both present during the taking of the evidence and to have had a full opportunity to cross-examine the witness." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_3.kind with
    | .definition => CaLaw.Rules.AttendanceEvidence.rule_CC_715_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_3.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_3, lookup] <;> grind

end CC_715_3

namespace CC_715_4

structure Findings where
  p1 : Bool -- The evidence was received under subsection 540(7).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence was received under subsection 540(7)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_4.statement =
      "Subsections (1) to (3), including (2.1), do not apply to evidence received under subsection 540(7)." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_4.kind with
    | .applicationGate => CaLaw.Rules.AttendanceEvidence.rule_CC_715_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_4.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_4, lookup] <;> grind

end CC_715_4

namespace CC_715_dot_01_1

structure Findings where
  p1 : Bool -- The witness meets the definition of police officer in section 183.
  p2 : Bool -- The testimony was given in the accused’s presence at a voir dire or preliminary inquiry held in relation to that trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The witness meets the definition of police officer in section 183." then x.p1 else
  if label = "The testimony was given in the accused’s presence at a voir dire or preliminary inquiry held in relation to that trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_1.statement =
      "The transcript of testimony by a section 183 police officer is admissible at the accused’s trial under this route when its terms are met, despite section 715." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_1.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_1, lookup] <;> grind

end CC_715_dot_01_1

namespace CC_715_dot_01_2

structure Findings where
  p1 : Bool -- The party intending to produce the transcript has given the party against whom the transcript is intended to be produced reasonable notice of the intention and a copy of the transcript.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The party intending to produce the transcript has given the party against whom the transcript is intended to be produced reasonable notice of the intention and a copy of the transcript." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_2.statement =
      "The transcript may be received only after reasonable notice of the intention to produce it and a copy have been given to the party against whom it is to be produced." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_2.kind with
    | .applicationGate => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_2, lookup] <;> grind

end CC_715_dot_01_2

namespace CC_715_dot_01_3

structure Findings where
  p1 : Bool -- The transcript proceeding concerns testimony of a police officer within section 183.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The transcript proceeding concerns testimony of a police officer within section 183." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_3.statement =
      "The court may require the police officer to attend for examination or cross-examination, as appropriate." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_3.kind with
    | .power => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_3.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_3, lookup] <;> grind

end CC_715_dot_01_3

namespace CC_715_dot_01_4

structure Findings where
  p1 : Bool -- The accused was absent from the preliminary inquiry pursuant to permission granted by a justice under paragraph 537(1)(j.1).
  p2 : Bool -- The transcript concerns testimony of the section 183 police officer taken during that absence at the preliminary inquiry held in relation to the trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused was absent from the preliminary inquiry pursuant to permission granted by a justice under paragraph 537(1)(j.1)." then x.p1 else
  if label = "The transcript concerns testimony of the section 183 police officer taken during that absence at the preliminary inquiry held in relation to the trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_4.statement =
      "Under the subsection (1) police-officer transcript route, the accused’s trial court may receive testimony from the related preliminary inquiry taken while the accused was absent pursuant to a justice’s authorization." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_4.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_4.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_4, lookup] <;> grind

end CC_715_dot_01_4

namespace CC_715_dot_01_5

structure Findings where
  p1 : Bool -- The accused absconded and was therefore absent when evidence was taken during a voir dire or preliminary inquiry.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused absconded and was therefore absent when evidence was taken during a voir dire or preliminary inquiry." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_5.statement =
      "For section 715.01, deem the absconding accused both present during the taking of evidence and to have had a full opportunity to cross-examine the witness." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_5.kind with
    | .definition => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_5.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_5, lookup] <;> grind

end CC_715_dot_01_5

namespace CC_715_dot_01_6

structure Findings where
  p1 : Bool -- The evidence was received under subsection 540(7).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The evidence was received under subsection 540(7)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_6.statement =
      "Section 715.01 does not apply to any evidence received under subsection 540(7)." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_6.kind with
    | .applicationGate => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_6.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_01_6, lookup] <;> grind

end CC_715_dot_01_6

namespace CC_715_dot_1_1

structure Findings where
  p1 : Bool -- This is a proceeding against an accused, and the victim or other witness was under eighteen when the offence was allegedly committed.
  p2 : Bool -- A video was made within a reasonable time after the alleged offence and shows the victim or witness describing the acts complained of.
  p3 : Bool -- The victim or witness adopts the contents while testifying.
  p4 : Bool -- The presiding judge or justice does not consider admission to interfere with the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "This is a proceeding against an accused, and the victim or other witness was under eighteen when the offence was allegedly committed." then x.p1 else
  if label = "A video was made within a reasonable time after the alleged offence and shows the victim or witness describing the acts complained of." then x.p2 else
  if label = "The victim or witness adopts the contents while testifying." then x.p3 else
  if label = "The presiding judge or justice does not consider admission to interfere with the proper administration of justice." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_1.statement =
      "The victim’s or other witness’s video recording is admissible when the age, timing, content and adoption requirements are met and admission would not interfere with the proper administration of justice in the presiding judge’s or justice’s opinion." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_1.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_1, lookup] <;> grind

end CC_715_dot_1_1

namespace CC_715_dot_1_2

structure Findings where
  p1 : Bool -- The video recording is one referred to in subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The video recording is one referred to in subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_2.statement =
      "The presiding judge or justice may prohibit any other use of a recording referred to in subsection (1)." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_2.kind with
    | .power => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_1_2, lookup] <;> grind

end CC_715_dot_1_2

namespace CC_715_dot_2_1

structure Findings where
  p1 : Bool -- This is a proceeding against an accused.
  p2 : Bool -- The victim or other witness can communicate evidence but has difficulty doing so because of a mental or physical disability, satisfying both language texts.
  p3 : Bool -- A video was made within a reasonable time after the alleged offence and shows the victim or witness describing the acts complained of.
  p4 : Bool -- The victim or witness adopts the contents while testifying.
  p5 : Bool -- The presiding judge or justice does not consider admission to interfere with the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "This is a proceeding against an accused." then x.p1 else
  if label = "The victim or other witness can communicate evidence but has difficulty doing so because of a mental or physical disability, satisfying both language texts." then x.p2 else
  if label = "A video was made within a reasonable time after the alleged offence and shows the victim or witness describing the acts complained of." then x.p3 else
  if label = "The victim or witness adopts the contents while testifying." then x.p4 else
  if label = "The presiding judge or justice does not consider admission to interfere with the proper administration of justice." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_1.statement =
      "A recording of a victim or witness who can communicate evidence but has difficulty doing so because of a mental or physical disability is admissible when the timing and description requirements are met and the witness adopts it during testimony, subject to the judicial exception. French describes actual difficulty communicating and English also contemplates possible difficulty. Cases with only possible difficulty are reserved." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_1.kind with
    | .permission => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_1, lookup] <;> grind

end CC_715_dot_2_1

namespace CC_715_dot_2_2

structure Findings where
  p1 : Bool -- The video recording is one referred to in subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The video recording is one referred to in subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_2.statement =
      "The presiding judge or justice may prohibit any other use of a recording referred to in subsection (1)." then
    match CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_2.kind with
    | .power => CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AttendanceEvidence.rule_CC_715_dot_2_2, lookup] <;> grind

end CC_715_dot_2_2

end CaLaw.Semantics.AttendanceEvidenceMeaning

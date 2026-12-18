import CaLaw.Rules.CcAttendanceEvidenceA

/-! cc-attendance-evidence-a. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAttendanceEvidenceAMeaning
open CaLaw.Rules

namespace aea_709_1

structure Findings where
  p1 : Bool -- Proceedings are by way of indictment or summary conviction
  p2 : Bool -- Witness either (a) is not likely to be able to attend trial due to physical disability arising out of illness or other good and sufficient cause, OR (b) is out of Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings are by way of indictment or summary conviction" then x.p1 else
  if label = "Witness either (a) is not likely to be able to attend trial due to physical disability arising out of illness or other good and sufficient cause, OR (b) is out of Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_1.statement =
      "May apply for an order appointing a commissioner to take the evidence of a witness who (a) is not likely to be able to attend at the time the trial is held by reason of (i) physical disability arising out of illness or (ii) any other good and sufficient cause, or (b) is out of Canada." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_1.kind with
    | .permission => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_1, lookup] <;> grind

end aea_709_1

namespace aea_709_2

structure Findings where
  hasDecisionUnder709_1 : Bool
  hasRelatedTrial : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_2.statement =
      "A decision under s. 709(1) is deemed to have been made at the trial held in relation to the proceedings mentioned in s. 709(1)." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_2.kind with
    | .applicationGate => (if x.hasDecisionUnder709_1 then x.hasRelatedTrial else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_2.Findings) : Prop :=
  (x.hasDecisionUnder709_1 = true) ∧ (x.hasRelatedTrial = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_709_2] <;> grind

end aea_709_2

namespace aea_710_1

structure Findings where
  p1 : Bool -- Application is made under paragraph 709(1)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Application is made under paragraph 709(1)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_1.statement =
      "An application under para. 709(1)(a) shall be made (a) to a judge of a superior court of the province in which the proceedings are taken; (b) to a judge of a county or district court in the territorial division in which the proceedings are taken; or (c) to a provincial court judge where (i) at the time the application is made, the accused is before a provincial court judge presiding over a Part XVIII preliminary inquiry, or (ii) the accused or defendant is to be tried by a provincial court judge acting under Part XIX or XXVII." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_1.kind with
    | .duty => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_1, lookup] <;> grind

end aea_710_1

namespace aea_710_2

structure Findings where
  p1 : Bool -- Application is made under subparagraph 709(1)(a)(i)
  p2 : Bool -- Supported by the evidence of a registered medical practitioner

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Application is made under subparagraph 709(1)(a)(i)" then x.p1 else
  if label = "Supported by the evidence of a registered medical practitioner" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_2.statement =
      "May grant an application under subpara. 709(1)(a)(i) (physical disability arising out of illness) on the evidence of a registered medical practitioner." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_2.kind with
    | .power => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_710_2, lookup] <;> grind

end aea_710_2

namespace aea_711

structure Findings where
  p1 : Bool -- Evidence of a paragraph 709(1)(a) witness was taken by a commissioner appointed under section 710
  p2 : Bool -- (a) Proved by oral evidence or affidavit that witness is unable to attend due to death, physical disability arising out of illness, or other good and sufficient cause
  p3 : Bool -- (b) Transcript is signed by the commissioner by or before whom the evidence purports to have been taken
  p4 : Bool -- (c) Proved to court's satisfaction that reasonable notice of the time for taking evidence was given to the other party and the accused/counsel or prosecutor/counsel had or might have had full opportunity to cross-examine

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence of a paragraph 709(1)(a) witness was taken by a commissioner appointed under section 710" then x.p1 else
  if label = "(a) Proved by oral evidence or affidavit that witness is unable to attend due to death, physical disability arising out of illness, or other good and sufficient cause" then x.p2 else
  if label = "(b) Transcript is signed by the commissioner by or before whom the evidence purports to have been taken" then x.p3 else
  if label = "(c) Proved to court's satisfaction that reasonable notice of the time for taking evidence was given to the other party and the accused/counsel or prosecutor/counsel had or might have had full opportunity to cross-examine" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_711.statement =
      "Evidence of a witness mentioned in para. 709(1)(a) taken by a commissioner appointed under s. 710 may be admitted in evidence in the proceedings if: (a) proved by oral evidence or affidavit that the witness is unable to attend due to death, physical disability arising out of illness, or other good and sufficient cause; (b) the transcript is signed by the commissioner by or before whom it purports to have been taken; and (c) proved to the satisfaction of the court that reasonable notice of the time for taking the evidence was given to the other party and the accused/counsel or prosecutor/counsel had or might have had full opportunity to cross-examine the witness." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_711.kind with
    | .permission => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_711.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_711.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_711.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_711.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_711, lookup] <;> grind

end aea_711

namespace aea_712_1

structure Findings where
  p1 : Bool -- Application is made under paragraph 709(1)(b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Application is made under paragraph 709(1)(b)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_1.statement =
      "An application under para. 709(1)(b) (witness out of Canada) shall be made (a) to a judge of a superior court of criminal jurisdiction or of a court of criminal jurisdiction before which the accused is to be tried; or (b) to a provincial court judge where the accused or defendant is to be tried by a provincial court judge acting under Part XIX or XXVII." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_1.kind with
    | .duty => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_1, lookup] <;> grind

end aea_712_1

namespace aea_712_2

structure Findings where
  p1 : Bool -- Evidence of a witness is taken by a commissioner appointed under section 712

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence of a witness is taken by a commissioner appointed under section 712" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_2.statement =
      "Where the evidence of a witness is taken by a commissioner appointed under s. 712, it may be admitted in evidence in the proceedings." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_2.kind with
    | .permission => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_712_2, lookup] <;> grind

end aea_712_2

namespace aea_713_1

structure Findings where
  p1 : Bool -- Judge or provincial court judge appoints a commissioner

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Judge or provincial court judge appoints a commissioner" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1.statement =
      "May make provision in the order to enable an accused to be present or represented by counsel when the evidence is taken." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1.kind with
    | .power => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1, lookup] <;> grind

end aea_713_1

namespace aea_713_1_saving

structure Findings where
  p1 : Bool -- The accused failed to be present or to be represented by counsel in accordance with the order
  p2 : Bool -- Evidence was otherwise taken in accordance with the order and Part XXII

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused failed to be present or to be represented by counsel in accordance with the order" then x.p1 else
  if label = "Evidence was otherwise taken in accordance with the order and Part XXII" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1_saving.statement =
      "Failure of the accused to be present or represented by counsel in accordance with the order does not prevent admission of the evidence in the proceedings if the evidence was otherwise taken in accordance with the order and Part XXII." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1_saving.kind with
    | .saving => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1_saving.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1_saving.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1_saving.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1_saving.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_1_saving, lookup] <;> grind

end aea_713_1_saving

namespace aea_713_2

structure Findings where
  hasCommissionOrder : Bool
  hasReturnOfficerSpecified : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_2.statement =
      "Shall indicate the officer of the court to whom the evidence taken under the order shall be returned." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_2.kind with
    | .duty => (if x.hasCommissionOrder then x.hasReturnOfficerSpecified else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_2.Findings) : Prop :=
  (x.hasCommissionOrder = true) ∧ (x.hasReturnOfficerSpecified = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713_2] <;> grind

end aea_713_2

namespace aea_713p1

structure Findings where
  p1 : Bool -- Evidence was taken by a commissioner appointed under section 712
  p2 : Bool -- Process used to take the evidence is consistent with the law of the country where it was taken
  p3 : Bool -- Process used to take the evidence was not contrary to the principles of fundamental justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Evidence was taken by a commissioner appointed under section 712" then x.p1 else
  if label = "Process used to take the evidence is consistent with the law of the country where it was taken" then x.p2 else
  if label = "Process used to take the evidence was not contrary to the principles of fundamental justice" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713p1.statement =
      "Evidence taken by a commissioner appointed under s. 712 shall not be excluded by reason only that it would have been taken differently in Canada, provided that the process used to take the evidence is consistent with the law of the country where it was taken and not contrary to the principles of fundamental justice." then
    match CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713p1.kind with
    | .saving => CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713p1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713p1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713p1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713p1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAttendanceEvidenceA.rule_aea_713p1, lookup] <;> grind

end aea_713p1

end CaLaw.Semantics.CcAttendanceEvidenceAMeaning

import CaLaw.Rules.CcMentalDisorderHearingRecords

/-! cc-mental-disorder-hearing-records. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning
open CaLaw.Rules

namespace CC_672_51_1

structure Findings where
  p1 : Bool -- The item is an assessment report or part of one submitted to the court or Review Board, or other written information before that forum about the accused and relevant to making or reviewing a disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The item is an assessment report or part of one submitted to the court or Review Board, or other written information before that forum about the accused and relevant to making or reviewing a disposition." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_1.statement =
      "For this section, disposition information consists of all or part of an assessment report submitted to the court or Review Board and any other written information before that forum about the accused that is relevant to making or reviewing a disposition. The French describes the other material as a written document. Reserve disputes turning on that distinction." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_1.kind with
    | .definition => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_1, lookup] <;> grind

end CC_672_51_1

namespace CC_672_51_2

structure Findings where
  p1 : Bool -- There is disposition information.
  p2 : Bool -- The recipient qualifies as a party or as counsel representing the accused, subject to the English and French recipient wording and the rest of this section.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is disposition information." then x.p1 else
  if label = "The recipient qualifies as a party or as counsel representing the accused, subject to the English and French recipient wording and the rest of this section." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_2.statement =
      "Subject to section 672.51, all disposition information must be available for inspection by each party and any counsel representing the accused, and the court or Review Board must provide a copy to each of those recipients. The French names the other parties and the lawyer representing the accused. Reserve cases that turn on that wording difference. The section 2 counsel definition remains external." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_2, lookup] <;> grind

end CC_672_51_2

namespace CC_672_51_3

structure Findings where
  p1 : Bool -- The court or Review Board is satisfied, on the basis of the disposition information and the evidence or report of the medical practitioner responsible for the accused's assessment or treatment, that disclosure would likely endanger another person's life or safety or would seriously impair the accused's treatment or recovery.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board is satisfied, on the basis of the disposition information and the evidence or report of the medical practitioner responsible for the accused's assessment or treatment, that disclosure would likely endanger another person's life or safety or would seriously impair the accused's treatment or recovery." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_3.statement =
      "The court or Review Board must withhold some or all disposition information from the accused if satisfied from that information and the evidence or report of the medical practitioner responsible for the accused's assessment or treatment that disclosure would likely endanger another person's life or safety, or would seriously impair the accused's treatment or recovery. Subsection (4) can permit release." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_3, lookup] <;> grind

end CC_672_51_3

namespace CC_672_51_4

structure Findings where
  p1 : Bool -- The court or Review Board considers disclosure to the accused essential in the interests of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board considers disclosure to the accused essential in the interests of justice." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_4.statement =
      "Despite subsection (3), the court or Review Board may release some or all disposition information to the accused if it considers disclosure essential in the interests of justice." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_4.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_4, lookup] <;> grind

end CC_672_51_4

namespace CC_672_51_5

structure Findings where
  p1 : Bool -- The recipient is a party other than the accused or an Attorney General.
  p2 : Bool -- In the court or Review Board's opinion, disclosure to that party is unnecessary to the proceeding and may prejudice the accused.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The recipient is a party other than the accused or an Attorney General." then x.p1 else
  if label = "In the court or Review Board's opinion, disclosure to that party is unnecessary to the proceeding and may prejudice the accused." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_5.statement =
      "The court or Review Board must withhold disposition information from a party other than the accused or an Attorney General if it considers disclosure to that party unnecessary to the proceeding and potentially prejudicial to the accused." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_5.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_5, lookup] <;> grind

end CC_672_51_5

namespace CC_672_51_6_a

structure Findings where
  p1 : Bool -- The court or Review Board withholds the information from the accused or another party under subsection (3) or (5).
  p2 : Bool -- The information is being presented orally.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board withholds the information from the accused or another party under subsection (3) or (5)." then x.p1 else
  if label = "The information is being presented orally." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_a.statement =
      "A court or Review Board withholding disposition information from the accused or another party under subsection (3) or (5) must exclude that person from the hearing during oral presentation of that information." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_a.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_a, lookup] <;> grind

end CC_672_51_6_a

namespace CC_672_51_6_b

structure Findings where
  p1 : Bool -- The court or Review Board withholds the information from the accused or another party under subsection (3) or (5).
  p2 : Bool -- The forum is questioning, or a person is being cross-examined, about that information.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board withholds the information from the accused or another party under subsection (3) or (5)." then x.p1 else
  if label = "The forum is questioning, or a person is being cross-examined, about that information." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_b.statement =
      "A court or Review Board withholding disposition information from the accused or another party under subsection (3) or (5) must exclude that person from the hearing during the forum's questioning or the cross-examination of any person about that information." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_b.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_6_b, lookup] <;> grind

end CC_672_51_6_b

namespace CC_672_51_7_a

structure Findings where
  p1 : Bool -- The proposed recipient is not a party to the proceeding.
  p2 : Bool -- The disposition information has been withheld from the accused or another party under subsection (3) or (5).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proposed recipient is not a party to the proceeding." then x.p1 else
  if label = "The disposition information has been withheld from the accused or another party under subsection (3) or (5)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_a.statement =
      "Subject to subsection (9), disposition information withheld from the accused or another party under subsection (3) or (5) must not be available for inspection by or disclosed to a nonparty." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_a.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_a, lookup] <;> grind

end CC_672_51_7_a

namespace CC_672_51_7_b

structure Findings where
  p1 : Bool -- The proposed recipient is not a party to the proceeding.
  p2 : Bool -- The court or Review Board considers disclosure a serious prejudice to the accused and the accused's protection to take precedence over the public interest in disclosure in the circumstances, subject to the exact bilingual wording of the balance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proposed recipient is not a party to the proceeding." then x.p1 else
  if label = "The court or Review Board considers disclosure a serious prejudice to the accused and the accused's protection to take precedence over the public interest in disclosure in the circumstances, subject to the exact bilingual wording of the balance." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_b.statement =
      "Subject to subsection (9), disposition information must not be available for inspection by or disclosed to a nonparty if the court or Review Board considers disclosure seriously prejudicial to the accused and the accused's protection to take precedence, in the circumstances, over the public interest in disclosure. The French expresses that balance as prejudice outweighing the public interest in disclosure of the whole record." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_b.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_7_b, lookup] <;> grind

end CC_672_51_7_b

namespace CC_672_51_8

structure Findings where
  p1 : Bool -- The part of the record corresponds to an exclusion under subparagraph 672.5(10)(b)(ii) or (iii).
  p2 : Bool -- The proposed recipient is the accused or a nonparty.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The part of the record corresponds to an exclusion under subparagraph 672.5(10)(b)(ii) or (iii)." then x.p1 else
  if label = "The proposed recipient is the accused or a nonparty." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_8.statement =
      "Subject to subsection (9), the record segment corresponding to exclusion of the accused under subparagraph 672.5(10)(b)(ii) or (iii) must not be available for inspection by the accused or a nonparty. The French also describes provision of the segment and communication of its contents to those recipients. Reserve cases turning on the mode of access described." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_8.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_8, lookup] <;> grind

end CC_672_51_8

namespace CC_672_51_9

structure Findings where
  p1 : Bool -- A request is made for disposition information or a copy.
  p2 : Bool -- A person or member of a class of persons qualifies under paragraph (a), (b) or (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A request is made for disposition information or a copy." then x.p1 else
  if label = "A person or member of a class of persons qualifies under paragraph (a), (b) or (c)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9.statement =
      "Despite subsections (7) and (8), the court or Review Board may make disposition information or a copy available on request to a person or member of a class of persons under one of paragraphs (a) to (c). Paragraph (c) concerns inspection by the eligible person. The statutory subject of the power is disposition information or a copy of it. Exclusion alone does not bring the whole record segment within that subject." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9, lookup] <;> grind

end CC_672_51_9

namespace CC_672_51_9_a

structure Findings where
  p1 : Bool -- A request is made for disposition information or a copy.
  p2 : Bool -- The requester has a valid interest in the information for research or statistical purposes.
  p3 : Bool -- The court or Review Board is satisfied that disclosure is in the public interest.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A request is made for disposition information or a copy." then x.p1 else
  if label = "The requester has a valid interest in the information for research or statistical purposes." then x.p2 else
  if label = "The court or Review Board is satisfied that disclosure is in the public interest." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_a.statement =
      "On request under subsection (9), the court or Review Board may make disposition information or a copy available to a person or member of a class with a valid research or statistical interest if the forum is satisfied that disclosure serves the public interest." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_a.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_a, lookup] <;> grind

end CC_672_51_9_a

namespace CC_672_51_9_b

structure Findings where
  p1 : Bool -- A request is made for disposition information or a copy.
  p2 : Bool -- The requester has a valid interest in the information for the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A request is made for disposition information or a copy." then x.p1 else
  if label = "The requester has a valid interest in the information for the proper administration of justice." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_b.statement =
      "On request under subsection (9), the court or Review Board may make disposition information or a copy available to a person or member of a class with a valid interest for the proper administration of justice." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_b.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_b, lookup] <;> grind

end CC_672_51_9_b

namespace CC_672_51_9_c

structure Findings where
  p1 : Bool -- A request is made for disposition information or a copy.
  p2 : Bool -- The accused requests the inspection by the person or authorizes it in writing, with disputed writing requirements for a request reserved.
  p3 : Bool -- The court or Review Board is satisfied that the recipient will neither disclose nor give the accused a copy of the protected material under subsection (3) or (8), or that the reasons for withholding from the accused have ended.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A request is made for disposition information or a copy." then x.p1 else
  if label = "The accused requests the inspection by the person or authorizes it in writing, with disputed writing requirements for a request reserved." then x.p2 else
  if label = "The court or Review Board is satisfied that the recipient will neither disclose nor give the accused a copy of the protected material under subsection (3) or (8), or that the reasons for withholding from the accused have ended." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_c.statement =
      "On request under subsection (9), the court or Review Board may make disposition information or a copy available for inspection by a person the accused requests or authorizes in writing. The forum must be satisfied that the person will neither disclose nor give a copy to the accused of information withheld under subsection (3) or the record part referred to in subsection (8), or that the reasons for withholding from the accused no longer exist. The French expressly attaches writing to authorization. Reserve disputed cases about the form of the request." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_c.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_9_c, lookup] <;> grind

end CC_672_51_9_c

namespace CC_672_51_10

structure Findings where
  p1 : Bool -- The court or Review Board made the information available to the recipient under paragraph (9)(a).
  p2 : Bool -- Disclosure is for research or statistical purposes.
  p3 : Bool -- Its form and manner could not reasonably be expected to identify any person to whom it relates.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board made the information available to the recipient under paragraph (9)(a)." then x.p1 else
  if label = "Disclosure is for research or statistical purposes." then x.p2 else
  if label = "Its form and manner could not reasonably be expected to identify any person to whom it relates." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_10.statement =
      "A recipient given disposition information under paragraph (9)(a) may disclose it for research or statistical purposes only in a form and manner that could not reasonably be expected to identify a person to whom it relates." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_10.kind with
    | .permission => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_10.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_10.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_10.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_10, lookup] <;> grind

end CC_672_51_10

namespace CC_672_51_11_a

structure Findings where
  p1 : Bool -- The material for publication, broadcast or transmission is disposition information prohibited from disclosure under subsection (7).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The material for publication, broadcast or transmission is disposition information prohibited from disclosure under subsection (7)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_a.statement =
      "No person may publish in a document, broadcast or otherwise transmit disposition information that is prohibited from disclosure under subsection (7)." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_a.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_a, lookup] <;> grind

end CC_672_51_11_a

namespace CC_672_51_11_b

structure Findings where
  p1 : Bool -- The part of the record corresponds to an exclusion under subparagraph 672.5(10)(b)(ii) or (iii).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The part of the record corresponds to an exclusion under subparagraph 672.5(10)(b)(ii) or (iii)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_b.statement =
      "No person may publish in a document, broadcast or otherwise transmit a record segment corresponding to the accused's exclusion under subparagraph 672.5(10)(b)(ii) or (iii)." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_b.kind with
    | .prohibition => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_11_b, lookup] <;> grind

end CC_672_51_11_b

namespace CC_672_51_12

structure Findings where
  hasIndependentPower : Bool
  hasCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_12.statement =
      "The section preserves powers a court may exercise independently of it, except where section 672.51 provides otherwise." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_12.kind with
    | .saving => (if x.hasIndependentPower then x.hasCourt else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_12.Findings) : Prop :=
  (x.hasIndependentPower = true) ∧ (x.hasCourt = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_12.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_12.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_51_12] <;> grind

end CC_672_51_12

namespace CC_672_52_1

structure Findings where
  p1 : Bool -- The court or Review Board holds a disposition hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board holds a disposition hearing." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_1.statement =
      "The court or Review Board must ensure that a record of its disposition hearings is kept and include every assessment report submitted." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_1.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_1, lookup] <;> grind

end CC_672_52_1

namespace CC_672_52_2

structure Findings where
  p1 : Bool -- A court holds a disposition hearing under subsection 672.45(1).
  p2 : Bool -- The court possesses the relevant transcript, document, information or exhibit, subject to the precise bilingual scope of the material named.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court holds a disposition hearing under subsection 672.45(1)." then x.p1 else
  if label = "The court possesses the relevant transcript, document, information or exhibit, subject to the precise bilingual scope of the material named." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_2.statement =
      "After a hearing under subsection 672.45(1), the court must send the jurisdictional Review Board without delay each item it possesses from the following categories: the hearing transcript, other related documents or information and all filed exhibits. It may send the originals or copies and must send each available item whether or not it makes a disposition. The French names the procès-verbal of the hearing and related information or exhibits in possession. Reserve disputes that depend on the precise record or material described." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_2.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_2, lookup] <;> grind

end CC_672_52_2

namespace CC_672_52_3

structure Findings where
  p1 : Bool -- The court or Review Board makes a disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court or Review Board makes a disposition." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_3.statement =
      "The court or Review Board must state its reasons for making a disposition in the proceedings record and give each party a copy of the disposition and those reasons." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_3.kind with
    | .duty => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_52_3, lookup] <;> grind

end CC_672_52_3

namespace CC_672_53

structure Findings where
  p1 : Bool -- There is a procedural irregularity connected with a disposition hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a procedural irregularity connected with a disposition hearing." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_53.statement =
      "An irregularity connected with a disposition hearing does not affect its validity unless the irregularity causes substantial prejudice to the accused. In that event this protection no longer resolves validity. The French refers to the validity of proceedings. Reserve cases that turn on a broader reach of that wording." then
    match CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_53.kind with
    | .saving => CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_53.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_53.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_53.Findings) :
    reference x ↔ CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_53.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMentalDisorderHearingRecords.rule_CC_672_53, lookup] <;> grind

end CC_672_53

end CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning

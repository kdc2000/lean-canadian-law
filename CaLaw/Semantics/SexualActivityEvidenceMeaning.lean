import CaLaw.Rules.SexualActivityEvidence

/-! cc-sexual-activity-evidence. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SexualActivityEvidenceMeaning
open CaLaw.Rules

namespace CC_276_1

structure Findings where
  p1 : Bool -- proceedings are in respect of an offence under s. 151, 152, 153, 153.1 or 155, s. 160(2) or (3), or s. 170, 171, 172, 173, 271, 272 or 273, or any other offence under the Criminal Code or another Act of Parliament that is of a sexual nature or committed for a sexual purpose
  p2 : Bool -- the evidence is that the complainant has engaged in sexual activity, whether with the accused or with any other person
  p3 : Bool -- the evidence is adduced to support an inference that, by reason of the sexual nature of that activity, the complainant is more likely to have consented to the charged sexual activity or is less worthy of belief

def lookup (x : Findings) (label : String) : Bool :=
  if label = "proceedings are in respect of an offence under s. 151, 152, 153, 153.1 or 155, s. 160(2) or (3), or s. 170, 171, 172, 173, 271, 272 or 273, or any other offence under the Criminal Code or another Act of Parliament that is of a sexual nature or committed for a sexual purpose" then x.p1 else
  if label = "the evidence is that the complainant has engaged in sexual activity, whether with the accused or with any other person" then x.p2 else
  if label = "the evidence is adduced to support an inference that, by reason of the sexual nature of that activity, the complainant is more likely to have consented to the charged sexual activity or is less worthy of belief" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1.statement =
      "In proceedings for a listed sexual offence (ss. 151, 152, 153, 153.1, 155, 160(2), 160(3), 170, 171, 172, 173, 271, 272 or 273) or any other offence under the Criminal Code or another Act of Parliament of a sexual nature or committed for a sexual purpose, evidence that the complainant has engaged in sexual activity (with the accused or anyone else) is not admissible to support an inference that, by reason of the sexual nature of that activity, the complainant (a) is more likely to have consented to the sexual activity forming the subject-matter of the charge, or (b) is less worthy of belief. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1, lookup] <;> grind

end CC_276_1

namespace CC_276_2

structure Findings where
  p1 : Bool -- proceedings are in respect of an offence referred to in s. 276(1)
  p2 : Bool -- the evidence is that the complainant has engaged in sexual activity other than the sexual activity that forms the subject matter of the charge
  p3 : Bool -- the judge, provincial court judge or justice has not determined under s. 276.01, 276.02, 276.06, 276.1, 278.3 or 278.35 that the evidence is not adduced for a s. 276(1) inference, is relevant to an issue at trial, is of specific instances of sexual activity, and meets para. (a) (accused: significant probative value not substantially outweighed by prejudice) or para. (b) (prosecutor: probative value not outweighed by prejudice)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "proceedings are in respect of an offence referred to in s. 276(1)" then x.p1 else
  if label = "the evidence is that the complainant has engaged in sexual activity other than the sexual activity that forms the subject matter of the charge" then x.p2 else
  if label = "the judge, provincial court judge or justice has not determined under s. 276.01, 276.02, 276.06, 276.1, 278.3 or 278.35 that the evidence is not adduced for a s. 276(1) inference, is relevant to an issue at trial, is of specific instances of sexual activity, and meets para. (a) (accused: significant probative value not substantially outweighed by prejudice) or para. (b) (prosecutor: probative value not outweighed by prejudice)" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_2.statement =
      "In proceedings for a s. 276(1) offence, evidence that the complainant has engaged in sexual activity other than the charged activity (with the accused or anyone else) shall not be adduced unless the judge, provincial court judge or justice determines, under the procedures in ss. 276.01, 276.02, 276.06, 276.1, 278.3 and 278.35 as applicable, that the evidence is not adduced to support a s. 276(1) inference, is relevant to an issue is relevant to an issue at trial, is of specific instances of sexual activity, and (a) if sought by or on behalf of the accused, has significant probative value not substantially outweighed by the danger of prejudice to the proper administration of justice, or (b) if sought by or on behalf of the prosecutor, has probative value not outweighed by that danger. External cross-references: ss. 278.3 and 278.35 (sibling block cc-records-production). Case-law gap: probative value and prejudice balancing. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_2.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_2, lookup] <;> grind

end CC_276_2

namespace CC_276_3

structure Findings where
  p1 : Bool -- the judge, provincial court judge or justice is determining whether evidence is admissible under s. 276(2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge, provincial court judge or justice is determining whether evidence is admissible under s. 276(2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_3.statement =
      "In determining admissibility under s. 276(2), the judge, provincial court judge or justice shall take into account (a) the interests of justice (including the accused's right to make full answer and defence), (b) society's interest in encouraging reporting of sexual assault offences, (c) whether there is a reasonable prospect the evidence will assist in arriving at a just determination, (d) the need to remove discriminatory belief or bias from fact-finding, (e) the risk of unduly arousing prejudice, sympathy or hostility in the jury, (f) potential prejudice to the complainant's personal dignity and privacy, (g) the right of the complainant and every individual to personal security and full protection and benefit of the law, and (h) any other relevant factor. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_3.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_3.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_3, lookup] <;> grind

end CC_276_3

namespace CC_276_4

structure Findings where
  hasSection276 : Bool
  hasSexualCommunication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_4.statement =
      "For s. 276, 'sexual activity' includes any communication made for a sexual purpose or whose content is of a sexual nature." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_4.kind with
    | .definition => (if x.hasSection276 then x.hasSexualCommunication else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_4.Findings) : Prop :=
  (x.hasSection276 = true) ∧ (x.hasSexualCommunication = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_4.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_4] <;> grind

end CC_276_4

namespace CC_276_5

structure Findings where
  hasSection276 : Bool
  hasEvidenceOfInactivity : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_5.statement =
      "For the purposes of s. 276, and for greater certainty, 'evidence of sexual activity' includes evidence of sexual inactivity." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_5.kind with
    | .definition => (if x.hasSection276 then x.hasEvidenceOfInactivity else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_5.Findings) : Prop :=
  (x.hasSection276 = true) ∧ (x.hasEvidenceOfInactivity = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_5.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_5] <;> grind

end CC_276_5

namespace CC_276_01_1

structure Findings where
  hasAdmissibilityApplication : Bool
  hasCompetentJudge : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_1.statement =
      "Application may be made to the judge, provincial court judge or justice by or on behalf of the accused for a hearing under s. 276.02 to determine whether evidence is admissible under s. 276(2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_1.kind with
    | .permission => (if x.hasAdmissibilityApplication then x.hasCompetentJudge else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_1.Findings) : Prop :=
  (x.hasAdmissibilityApplication = true) ∧ (x.hasCompetentJudge = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_1] <;> grind

end CC_276_01_1

namespace CC_276_01_2

structure Findings where
  p1 : Bool -- an application is made under s. 276.01(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an application is made under s. 276.01(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_2.statement =
      "An application under s. 276.01(1) must be made in writing, accompanied by an affidavit setting out detailed particulars of the evidence sought to be adduced and its relevance to an issue at trial, and a copy of both must be given to the prosecutor and filed with the clerk of the court. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_2.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_2, lookup] <;> grind

end CC_276_01_2

namespace CC_276_01_3

structure Findings where
  p1 : Bool -- an application is made under s. 276.01(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an application is made under s. 276.01(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_3.statement =
      "The judge, provincial court judge or justice shall consider a s. 276.01 application with the jury and the public excluded. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_3.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_3.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_3, lookup] <;> grind

end CC_276_01_3

namespace CC_276_01_4

structure Findings where
  p1 : Bool -- the judge, provincial court judge or justice is satisfied that the application was made in accordance with s. 276.01(2)
  p2 : Bool -- a copy of the application was given to the prosecutor and filed with the clerk of the court at least 60 days previously or within any shorter interval allowed in the interests of justice
  p3 : Bool -- the evidence sought to be adduced is capable of being admissible under s. 276(2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge, provincial court judge or justice is satisfied that the application was made in accordance with s. 276.01(2)" then x.p1 else
  if label = "a copy of the application was given to the prosecutor and filed with the clerk of the court at least 60 days previously or within any shorter interval allowed in the interests of justice" then x.p2 else
  if label = "the evidence sought to be adduced is capable of being admissible under s. 276(2)" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_4.statement =
      "If satisfied that the application complied with s. 276.01(2), was given to the prosecutor and filed with the clerk at least 60 days previously (or within a shorter interval allowed in the interests of justice), and that the evidence is capable of being admissible under s. 276(2), the judge, provincial court judge or justice shall grant the application and hold a hearing under s. 276.02. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_4.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_4.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_4, lookup] <;> grind

end CC_276_01_4

namespace CC_276_01_5

structure Findings where
  p1 : Bool -- the judge, provincial court judge or justice grants the s. 276.01 application and agrees to hold the hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge, provincial court judge or justice grants the s. 276.01 application and agrees to hold the hearing" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_5.statement =
      "If the judge, provincial court judge or justice grants the s. 276.01 application and agrees to hold the hearing, the accused shall cause a copy of the application to be given to the complainant by a person other than the accused. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_5.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_5.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_01_5, lookup] <;> grind

end CC_276_01_5

namespace CC_276_02_1

structure Findings where
  p1 : Bool -- a hearing is held under s. 276.02 to determine admissibility under s. 276(2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a hearing is held under s. 276.02 to determine admissibility under s. 276(2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_1.statement =
      "The jury and the public shall be excluded from a s. 276.02 hearing to determine whether evidence is admissible under s. 276(2). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_1.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_1, lookup] <;> grind

end CC_276_02_1

namespace CC_276_02_2

structure Findings where
  p1 : Bool -- a hearing is held under s. 276.02

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a hearing is held under s. 276.02" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_2.statement =
      "The complainant is not a compellable witness at a s. 276.02 hearing, but may appear and make submissions. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_2.kind with
    | .exemption => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_2, lookup] <;> grind

end CC_276_02_2

namespace CC_276_02_3

structure Findings where
  p1 : Bool -- the complainant participates in a s. 276.02 hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the complainant participates in a s. 276.02 hearing" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_3.statement =
      "The judge, provincial court judge or justice shall, as soon as feasible, inform a complainant who participates in a s. 276.02 hearing of their right to be represented by counsel. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_3.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_3.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_3, lookup] <;> grind

end CC_276_02_3

namespace CC_276_02_4

structure Findings where
  p1 : Bool -- a hearing under s. 276.02 has concluded

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a hearing under s. 276.02 has concluded" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_4.statement =
      "At the conclusion of a s. 276.02 hearing, the judge, provincial court judge or justice shall determine whether the evidence or any part of it is admissible under s. 276(2) and provide reasons stating (a) the part to be admitted if not all is admitted, (b) the s. 276(3) factors that affected the determination, and (c) the expected manner of relevance to an issue at trial if any part is admitted. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_4.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_4.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_4, lookup] <;> grind

end CC_276_02_4

namespace CC_276_02_5

structure Findings where
  p1 : Bool -- reasons are provided under s. 276.02(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "reasons are provided under s. 276.02(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_5.statement =
      "The reasons provided under s. 276.02(4) must be entered in the record of the proceedings or, if the proceedings are not recorded, provided in writing. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_5.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_5.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_02_5, lookup] <;> grind

end CC_276_02_5

namespace CC_276_03_1

structure Findings where
  p1 : Bool -- the material is (a) contents of a s. 276.01(1) application, (b) evidence, information or representations at s. 276.01(1) consideration or a s. 276.02 hearing, (c) a s. 276.01(4) decision not ordered publishable, or (d) a s. 276.02(4) determination and reasons where evidence is not determined admissible and publication is not ordered
  p2 : Bool -- no exception under s. 276.03(1.1) applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the material is (a) contents of a s. 276.01(1) application, (b) evidence, information or representations at s. 276.01(1) consideration or a s. 276.02 hearing, (c) a s. 276.01(4) decision not ordered publishable, or (d) a s. 276.02(4) determination and reasons where evidence is not determined admissible and publication is not ordered" then x.p1 else
  if label = "no exception under s. 276.03(1.1) applies" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1.statement =
      "A person shall not publish in any document, or broadcast or transmit in any way, (a) the contents of a s. 276.01(1) application, (b) any evidence, information or representations at consideration of that application or at a s. 276.02 hearing, (c) a s. 276.01(4) decision (unless ordered publishable after considering the complainant's privacy and the interests of justice), or (d) a s. 276.02(4) determination and reasons (unless evidence is determined admissible or publication is ordered after considering privacy and the interests of justice). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1, lookup] <;> grind

end CC_276_03_1

namespace CC_276_03_1_1

structure Findings where
  p1 : Bool -- the disclosure is (a) in the course of the administration of justice not to make the information known in the community, (b) by the complainant or a witness about themselves without intentionally or recklessly revealing another protected person's identity, or (c) by the complainant or a witness not to make the information known to the public (including to a legal or health care professional or person in a relationship of trust)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the disclosure is (a) in the course of the administration of justice not to make the information known in the community, (b) by the complainant or a witness about themselves without intentionally or recklessly revealing another protected person's identity, or (c) by the complainant or a witness not to make the information known to the public (including to a legal or health care professional or person in a relationship of trust)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1_1.statement =
      "The s. 276.03(1) publication ban does not apply if the disclosure of paras. (1)(a)-(d) information is (a) in the course of the administration of justice not for the purpose of making it known in the community, (b) by the complainant or a witness about themselves and their own particulars in any forum without intentionally or recklessly revealing another protected person's identity or identifying particulars, or (c) by the complainant or a witness not to make it known to the public (including to a legal or health care professional or person in a relationship of trust). Bilingual note (para. (b)): EN 'about that complainant or witness and their particulars ... did not intentionally or recklessly reveal' vs FR 'concernent cette personne ou ses détails ... n'a pas été faite pour révéler, intentionnellement ou avec insouciance'; shared meaning bars intentional or reckless revelation of another protected person's identity. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1_1.kind with
    | .exemption => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_1_1, lookup] <;> grind

end CC_276_03_1_1

namespace CC_276_03_2

structure Findings where
  p1 : Bool -- the person contravenes s. 276.03(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person contravenes s. 276.03(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_2.statement =
      "Every person who contravenes s. 276.03(1) is guilty of an offence punishable on summary conviction. External gap: general summary conviction penalty (s. 787(1)). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_2.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_03_2, lookup] <;> grind

end CC_276_03_2

namespace CC_276_04

structure Findings where
  p1 : Bool -- evidence is admitted at trial on the basis of a determination made under s. 276.02(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence is admitted at trial on the basis of a determination made under s. 276.02(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_04.statement =
      "If evidence is admitted at trial on the basis of a s. 276.02(4) determination, the judge shall instruct the jury as to the uses that the jury may and may not make of that evidence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_04.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_04.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_04.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_04.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_04.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_04, lookup] <;> grind

end CC_276_04

namespace CC_276_05

structure Findings where
  hasAppeal675Or676 : Bool
  hasQualifyingDeterminationUnder276_05 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_05.statement =
      "For the purposes of ss. 675 and 676 (appeals), a determination made under s. 276.02(4) is deemed to be a question of law. External gap: ss. 675 and 676." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_05.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasQualifyingDeterminationUnder276_05 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_05.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasQualifyingDeterminationUnder276_05 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_05.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_05.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_05] <;> grind

end CC_276_05

namespace CC_276_06_1

structure Findings where
  hasApplicationUnder276_06 : Bool
  hasCompetentJudge : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_1.statement =
      "Application may be made to the judge, provincial court judge or justice by the prosecutor to determine whether evidence is admissible under s. 276(2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_1.kind with
    | .permission => (if x.hasApplicationUnder276_06 then x.hasCompetentJudge else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_1.Findings) : Prop :=
  (x.hasApplicationUnder276_06 = true) ∧ (x.hasCompetentJudge = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_1] <;> grind

end CC_276_06_1

namespace CC_276_06_2

structure Findings where
  p1 : Bool -- the prosecutor makes an application under s. 276.06(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the prosecutor makes an application under s. 276.06(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_2.statement =
      "A prosecutor's application under s. 276.06(1) must be made in writing and set out detailed particulars of the evidence sought to be adduced and its relevance to an issue at trial. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_2.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_2, lookup] <;> grind

end CC_276_06_2

namespace CC_276_06_3

structure Findings where
  p1 : Bool -- the prosecutor makes an application under s. 276.06(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the prosecutor makes an application under s. 276.06(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_3.statement =
      "A prosecutor's application under s. 276.06 need not be supported by any affidavit or oral testimony of the complainant or any other person with knowledge of the complainant's sexual history, any preliminary inquiry transcript, or any sworn police statement. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_3.kind with
    | .exemption => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_3.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_3, lookup] <;> grind

end CC_276_06_3

namespace CC_276_06_4

structure Findings where
  p1 : Bool -- the prosecutor makes an application under s. 276.06(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the prosecutor makes an application under s. 276.06(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_4.statement =
      "A copy of the prosecutor's s. 276.06 application must be given to the accused and filed with the clerk of the court at least 60 days before the hearing, or within any shorter interval allowed by the judge, provincial court judge or justice in the interests of justice. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_4.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_4.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_4, lookup] <;> grind

end CC_276_06_4

namespace CC_276_06_5

structure Findings where
  p1 : Bool -- a hearing is held under s. 276.06

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a hearing is held under s. 276.06" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_5.statement =
      "The jury and the public shall be excluded from a s. 276.06 hearing. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_5.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_5.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_5, lookup] <;> grind

end CC_276_06_5

namespace CC_276_06_6

structure Findings where
  p1 : Bool -- a hearing is held under s. 276.06

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a hearing is held under s. 276.06" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_6.statement =
      "The complainant is not a compellable witness at a s. 276.06 hearing. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_6.kind with
    | .exemption => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_6.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_6, lookup] <;> grind

end CC_276_06_6

namespace CC_276_06_7

structure Findings where
  p1 : Bool -- a hearing under s. 276.06 has concluded

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a hearing under s. 276.06 has concluded" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_7.statement =
      "At the conclusion of a s. 276.06 hearing, the judge, provincial court judge or justice shall determine whether the evidence or any part of it is admissible under s. 276(2) and provide reasons stating (a) the part to be admitted if not all is admitted, (b) the s. 276(3) factors that affected the determination, and (c) the expected manner of relevance to an issue at trial if any part is admitted. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_7.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_7.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_7, lookup] <;> grind

end CC_276_06_7

namespace CC_276_06_8

structure Findings where
  p1 : Bool -- reasons are provided under s. 276.06(7)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "reasons are provided under s. 276.06(7)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_8.statement =
      "The reasons provided under s. 276.06(7) must be entered in the record of the proceedings or, if the proceedings are not recorded, provided in writing. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_8.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_8.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_06_8, lookup] <;> grind

end CC_276_06_8

namespace CC_276_07_1

structure Findings where
  p1 : Bool -- the material is (a) contents of a s. 276.06(1) application, (b) evidence, information or representations at s. 276.06(1) consideration or a s. 276.06 hearing, or (c) a s. 276.06(7) determination and reasons where evidence is not determined admissible and publication is not ordered
  p2 : Bool -- no exception under s. 276.07(1.1) applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the material is (a) contents of a s. 276.06(1) application, (b) evidence, information or representations at s. 276.06(1) consideration or a s. 276.06 hearing, or (c) a s. 276.06(7) determination and reasons where evidence is not determined admissible and publication is not ordered" then x.p1 else
  if label = "no exception under s. 276.07(1.1) applies" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1.statement =
      "A person shall not publish in any document, or broadcast or transmit in any way, (a) the contents of a s. 276.06(1) application, (b) any evidence, information or representations at consideration of that application or at a s. 276.06 hearing, or (c) a s. 276.06(7) determination and reasons (unless evidence is determined admissible or publication is ordered after considering the complainant's privacy and the interests of justice). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1, lookup] <;> grind

end CC_276_07_1

namespace CC_276_07_1_1

structure Findings where
  p1 : Bool -- the disclosure is (a) in the course of the administration of justice not to make the information known in the community, (b) by the complainant or a witness about themselves without intentionally or recklessly revealing another protected person's identity, or (c) by the complainant or a witness not to make the information known to the public (including to a legal or health care professional or person in a relationship of trust)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the disclosure is (a) in the course of the administration of justice not to make the information known in the community, (b) by the complainant or a witness about themselves without intentionally or recklessly revealing another protected person's identity, or (c) by the complainant or a witness not to make the information known to the public (including to a legal or health care professional or person in a relationship of trust)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1_1.statement =
      "The s. 276.07(1) publication ban does not apply if the disclosure of paras. (1)(a)-(c) information is (a) in the course of the administration of justice not for the purpose of making it known in the community, (b) by the complainant or a witness about themselves and their own particulars in any forum without intentionally or recklessly revealing another protected person's identity or identifying particulars, or (c) by the complainant or a witness not to make it known to the public (including to a legal or health care professional or person in a relationship of trust). Bilingual note (para. (b)): EN 'about that complainant or witness and their particulars ... did not intentionally or recklessly reveal' vs FR 'concernent cette personne ou ses détails ... n'a pas été faite pour révéler, intentionnellement ou avec insouciance'; shared meaning bars intentional or reckless revelation of another protected person's identity. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1_1.kind with
    | .exemption => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_1_1, lookup] <;> grind

end CC_276_07_1_1

namespace CC_276_07_2

structure Findings where
  p1 : Bool -- the person contravenes s. 276.07(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person contravenes s. 276.07(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_2.statement =
      "Every person who contravenes s. 276.07(1) is guilty of an offence punishable on summary conviction. External gap: general summary conviction penalty (s. 787(1)). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_2.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_07_2, lookup] <;> grind

end CC_276_07_2

namespace CC_276_08

structure Findings where
  p1 : Bool -- evidence is admitted at trial on the basis of a determination made under s. 276.06(7)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence is admitted at trial on the basis of a determination made under s. 276.06(7)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_08.statement =
      "If evidence is admitted at trial on the basis of a s. 276.06(7) determination, the judge shall instruct the jury as to the uses that the jury may and may not make of that evidence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_08.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_08.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_08.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_08.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_08.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_08, lookup] <;> grind

end CC_276_08

namespace CC_276_09

structure Findings where
  hasAppeal675Or676 : Bool
  hasQualifyingDeterminationUnder276_09 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_09.statement =
      "For the purposes of ss. 675 and 676 (appeals), a determination made under s. 276.06(7) is deemed to be a question of law. External gap: ss. 675 and 676." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_09.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasQualifyingDeterminationUnder276_09 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_09.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasQualifyingDeterminationUnder276_09 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_09.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_09.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_09] <;> grind

end CC_276_09

namespace CC_276_1_1

structure Findings where
  hasProsecutorJoins : Bool
  hasAccusedJoins : Bool
  hasComplainantJoins : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_1.statement =
      "The prosecutor, the accused and the complainant may jointly apply to the judge, provincial court judge or justice for a determination as to whether s. 276(1) evidence is admissible under s. 276(2) without holding a hearing under s. 276.02." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_1.kind with
    | .permission => (if (if x.hasProsecutorJoins then x.hasAccusedJoins else false) then x.hasComplainantJoins else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_1.Findings) : Prop :=
  (x.hasProsecutorJoins = true) ∧ (x.hasAccusedJoins = true) ∧ (x.hasComplainantJoins = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_1] <;> grind

end CC_276_1_1

namespace CC_276_1_2

structure Findings where
  p1 : Bool -- a joint application is made under s. 276.1(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a joint application is made under s. 276.1(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_2.statement =
      "A joint application under s. 276.1(1) must be made in writing, signed by the applicants, and set out detailed particulars of the evidence, (a) its relevance to an issue at trial, (b) how the s. 276(2) conditions are satisfied, and (c) any information the applicants consider necessary to assist the judge with the s. 276(3) factors. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_2.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_2, lookup] <;> grind

end CC_276_1_2

namespace CC_276_1_3

structure Findings where
  p1 : Bool -- a joint application is made under s. 276.1(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a joint application is made under s. 276.1(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_3.statement =
      "A copy of a joint application under s. 276.1 must be filed with the clerk of the court at least 60 days before the trial. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_3.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_3, lookup] <;> grind

end CC_276_1_3

namespace CC_276_1_4

structure Findings where
  p1 : Bool -- a joint application is made under s. 276.1(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a joint application is made under s. 276.1(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_4.statement =
      "The judge, provincial court judge or justice shall consider a s. 276.1 joint application in the absence of the applicants and without holding a hearing, make a determination no later than 30 days after the application is made as to whether the evidence or any part of it is admissible under s. 276(2), and provide reasons stating (a) the part to be admitted if not all is admitted, (b) the s. 276(3) factors that affected the determination, and (c) the expected manner of relevance to an issue at trial if any part is admitted. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_4.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_4, lookup] <;> grind

end CC_276_1_4

namespace CC_276_1_5

structure Findings where
  p1 : Bool -- a joint application is considered under s. 276.1(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a joint application is considered under s. 276.1(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_5.statement =
      "If satisfied that the sexual activity evidence is admissible under s. 276(2), taking into account the s. 276(3) factors, the judge, provincial court judge or justice shall grant the joint application; if not so satisfied, they shall hold a hearing under s. 276.02 to determine admissibility under s. 276(2). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_5.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_5, lookup] <;> grind

end CC_276_1_5

namespace CC_276_1_6

structure Findings where
  p1 : Bool -- evidence of sexual activity is determined to be admissible under s. 276.1

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence of sexual activity is determined to be admissible under s. 276.1" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_6.statement =
      "If evidence of sexual activity is determined to be admissible under s. 276.1, the judge, provincial court judge or justice shall direct the applicants as to the uses that they may and may not make of that evidence. Bilingual note: English triggers on 'determined to be admissible', whereas French triggers on 'qui accorde la demande' (grants the application); shared meaning aligns on granted joint applications. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_6.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_6.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_6, lookup] <;> grind

end CC_276_1_6

namespace CC_276_1_7

structure Findings where
  hasJointApplication : Bool
  hasComplainant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_7.statement =
      "For greater certainty, the complainant has the right to be represented by counsel in respect of a s. 276.1 joint application." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_7.kind with
    | .definition => (if x.hasJointApplication then x.hasComplainant else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_7.Findings) : Prop :=
  (x.hasJointApplication = true) ∧ (x.hasComplainant = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_7.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_1_7] <;> grind

end CC_276_1_7

namespace CC_276_11_1

structure Findings where
  p1 : Bool -- the material is (a) contents of a s. 276.1(1) application, (b) evidence, information or representations at its consideration, or (c) a s. 276.1 determination and reasons where evidence is not determined admissible and publication is not ordered
  p2 : Bool -- no exception under s. 276.11(1.1) applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the material is (a) contents of a s. 276.1(1) application, (b) evidence, information or representations at its consideration, or (c) a s. 276.1 determination and reasons where evidence is not determined admissible and publication is not ordered" then x.p1 else
  if label = "no exception under s. 276.11(1.1) applies" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1.statement =
      "A person shall not publish in any document, or broadcast or transmit in any way, (a) the contents of a s. 276.1(1) joint application, (b) any evidence, information or representations at consideration of that application, or (c) the determination and reasons under s. 276.1 (unless evidence is determined admissible or publication is ordered after considering the complainant's privacy and the interests of justice). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1, lookup] <;> grind

end CC_276_11_1

namespace CC_276_11_1_1

structure Findings where
  p1 : Bool -- the disclosure is (a) in the course of the administration of justice not to make the information known in the community, (b) by the complainant or a witness about themselves without intentionally or recklessly revealing another protected person's identity, or (c) by the complainant or a witness not to make the information known to the public (including to a legal or health care professional or person in a relationship of trust)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the disclosure is (a) in the course of the administration of justice not to make the information known in the community, (b) by the complainant or a witness about themselves without intentionally or recklessly revealing another protected person's identity, or (c) by the complainant or a witness not to make the information known to the public (including to a legal or health care professional or person in a relationship of trust)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1_1.statement =
      "The s. 276.11(1) publication ban does not apply if the disclosure of paras. (1)(a)-(c) information is (a) in the course of the administration of justice not for the purpose of making it known in the community, (b) by the complainant or a witness about themselves and their own particulars in any forum without intentionally or recklessly revealing another protected person's identity or identifying particulars, or (c) by the complainant or a witness not to make it known to the public (including to a legal or health care professional or person in a relationship of trust). Bilingual note (para. (b)): EN 'about that complainant or witness and their particulars ... did not intentionally or recklessly reveal' vs FR 'concernent cette personne ou ses détails ... n'a pas été faite pour révéler, intentionnellement ou avec insouciance'; shared meaning bars intentional or reckless revelation of another protected person's identity. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1_1.kind with
    | .exemption => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_1_1, lookup] <;> grind

end CC_276_11_1_1

namespace CC_276_11_2

structure Findings where
  p1 : Bool -- the person contravenes s. 276.11(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person contravenes s. 276.11(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_2.statement =
      "Every person who contravenes s. 276.11(1) is guilty of an offence punishable on summary conviction. External gap: general summary conviction penalty (s. 787(1)). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_2.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_2.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_11_2, lookup] <;> grind

end CC_276_11_2

namespace CC_276_12

structure Findings where
  p1 : Bool -- evidence is admitted at trial on the basis of a determination made under s. 276.1(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence is admitted at trial on the basis of a determination made under s. 276.1(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_12.statement =
      "If evidence is admitted at trial on the basis of a s. 276.1(4) determination, the judge shall instruct the jury as to the uses that the jury may and may not make of that evidence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_12.kind with
    | .duty => CaLaw.Rules.SexualActivityEvidence.rule_CC_276_12.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_12.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_12.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_12.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_12, lookup] <;> grind

end CC_276_12

namespace CC_276_13

structure Findings where
  hasAppeal675Or676 : Bool
  hasQualifyingDeterminationUnder276_13 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_276_13.statement =
      "For the purposes of ss. 675 and 676 (appeals), a determination made under s. 276.1(4) or (5) is deemed to be a question of law. External gap: ss. 675 and 676." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_276_13.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasQualifyingDeterminationUnder276_13 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_13.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasQualifyingDeterminationUnder276_13 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_13.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_13.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_276_13] <;> grind

end CC_276_13

namespace CC_277

structure Findings where
  p1 : Bool -- proceedings are in respect of an offence under s. 151, 152, 153, 153.1 or 155, s. 160(2) or (3), or s. 170, 171, 172, 173, 271, 272 or 273
  p2 : Bool -- the evidence is evidence of sexual reputation, whether general or specific
  p3 : Bool -- the evidence is adduced for the purpose of challenging or supporting the credibility of the complainant

def lookup (x : Findings) (label : String) : Bool :=
  if label = "proceedings are in respect of an offence under s. 151, 152, 153, 153.1 or 155, s. 160(2) or (3), or s. 170, 171, 172, 173, 271, 272 or 273" then x.p1 else
  if label = "the evidence is evidence of sexual reputation, whether general or specific" then x.p2 else
  if label = "the evidence is adduced for the purpose of challenging or supporting the credibility of the complainant" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_277.statement =
      "In proceedings for a listed sexual offence (ss. 151, 152, 153, 153.1, 155, 160(2), 160(3), 170, 171, 172, 173, 271, 272 or 273), evidence of sexual reputation, whether general or specific, is not admissible for the purpose of challenging or supporting the credibility of the complainant. Bilingual note: English explicitly specifies 'whether general or specific', whereas French reads 'une preuve de réputation sexuelle' without that qualifier; shared meaning covers all sexual reputation evidence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_277.kind with
    | .prohibition => CaLaw.Rules.SexualActivityEvidence.rule_CC_277.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_277.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_277.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_277.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_277, lookup] <;> grind

end CC_277

namespace CC_278

structure Findings where
  hasSpouse : Bool
  hasListedSexualAssaultOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SexualActivityEvidence.rule_CC_278.statement =
      "A husband or wife may be charged with an offence under s. 271, 272 or 273 in respect of his or her spouse, whether or not the spouses were living together at the time the activity forming the subject-matter of the charge occurred. Bilingual note: English uses 'husband or wife ... spouse', whereas French uses gender-neutral 'Un conjoint ... l'autre conjoint'; shared meaning covers any legally married spouse." then
    match CaLaw.Rules.SexualActivityEvidence.rule_CC_278.kind with
    | .permission => (if x.hasSpouse then x.hasListedSexualAssaultOffence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_278.Findings) : Prop :=
  (x.hasSpouse = true) ∧ (x.hasListedSexualAssaultOffence = true)

theorem correct (x : CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_278.Findings) :
    reference x ↔ CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_278.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SexualActivityEvidence.rule_CC_278] <;> grind

end CC_278

end CaLaw.Semantics.SexualActivityEvidenceMeaning

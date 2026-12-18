import CaLaw.Rules.CcAssaults

/-! cc-assaults. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAssaultsMeaning
open CaLaw.Rules

namespace CC_2_BH

structure Findings where
  hasHurtOrInjury : Bool
  hasInterferesHealthOrComfort : Bool
  hasMerelyTransientOrTrifling : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_2_BH.statement =
      "In the Criminal Code, \"bodily harm\" means any hurt or injury to a person that interferes with the health or comfort of the person and that is more than merely transient or trifling in nature. The French uses blessure and refers to health or well-being." then
    match CaLaw.Rules.CcAssaults.rule_CC_2_BH.kind with
    | .definition => (if (if x.hasHurtOrInjury then x.hasInterferesHealthOrComfort else false) then (!x.hasMerelyTransientOrTrifling) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_BH.Findings) : Prop :=
  (x.hasHurtOrInjury = true) ∧ (x.hasInterferesHealthOrComfort = true) ∧ ¬ (x.hasMerelyTransientOrTrifling = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_BH.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_2_BH.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_2_BH] <;> grind

end CC_2_BH

namespace CC_2_COMP

structure Findings where
  hasVictim : Bool
  hasAllegedOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_2_COMP.statement =
      "In the Criminal Code, \"complainant\" means the victim of an alleged offence." then
    match CaLaw.Rules.CcAssaults.rule_CC_2_COMP.kind with
    | .definition => (if x.hasVictim then x.hasAllegedOffence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_COMP.Findings) : Prop :=
  (x.hasVictim = true) ∧ (x.hasAllegedOffence = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_COMP.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_2_COMP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_2_COMP] <;> grind

end CC_2_COMP

namespace CC_2_PO

structure Findings where
  hasListedPeaceRole : Bool
  hasWithinRoleLimits : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_2_PO.statement =
      "The Criminal Code defines peace officer by an inclusive list. It covers the officers and office holders in paragraphs (a) to (c), designated cross-border officers during operations or incidental activity, authorized customs, excise and immigration officers on the terms stated, designated fishery guardians and officers carrying out their specified duties, pilots in command of the aircraft described in paragraph (f) while in flight, and Canadian Forces personnel appointed or assigned duties under paragraph (g). The appointments, designations and aircraft qualification requirements refer to the legislation in the quote." then
    match CaLaw.Rules.CcAssaults.rule_CC_2_PO.kind with
    | .definition => (if x.hasListedPeaceRole then x.hasWithinRoleLimits else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_PO.Findings) : Prop :=
  (x.hasListedPeaceRole = true) ∧ (x.hasWithinRoleLimits = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_PO.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_2_PO.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_2_PO] <;> grind

end CC_2_PO

namespace CC_2_PUBO

structure Findings where
  hasCustomsOfficer : Bool
  hasExciseOfficer : Bool
  hasOtherListedOfficer : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_2_PUBO.statement =
      "In the Criminal Code, \"public officer\" includes an officer of customs or excise, an officer of the Canadian Forces, an officer of the Royal Canadian Mounted Police, and any officer while engaged in enforcing the laws of Canada relating to revenue, customs, excise, trade or navigation." then
    match CaLaw.Rules.CcAssaults.rule_CC_2_PUBO.kind with
    | .definition => (if (if x.hasCustomsOfficer then true else x.hasExciseOfficer) then true else x.hasOtherListedOfficer)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_PUBO.Findings) : Prop :=
  ((x.hasCustomsOfficer = true) ∨ (x.hasExciseOfficer = true) ∨ (x.hasOtherListedOfficer = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_2_PUBO.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_2_PUBO.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_2_PUBO] <;> grind

end CC_2_PUBO

namespace CC_264_1_1

structure Findings where
  p1 : Bool -- The person knowingly utters, conveys or causes someone to receive a threat in one of the three categories in s. 264.1(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person knowingly utters, conveys or causes someone to receive a threat in one of the three categories in s. 264.1(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_264_1_1.statement =
      "A person commits an offence by knowingly uttering, conveying or causing someone to receive a threat to (a) cause death or bodily harm to a person, (b) burn, destroy or damage real or personal property, or (c) kill, poison or injure an animal or bird that is a person's property. The case-law content of the mental element is a named gap (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_264_1_1.kind with
    | .prohibition => CaLaw.Rules.CcAssaults.rule_CC_264_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_264_1_1, lookup] <;> grind

end CC_264_1_1

namespace CC_264_1_2

structure Findings where
  p1 : Bool -- The person commits the offence in s. 264.1(1)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the offence in s. 264.1(1)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_264_1_2.statement =
      "A person who commits the offence in paragraph 264.1(1)(a) is liable on indictment to imprisonment for at most five years or is guilty of an offence punishable on summary conviction (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_264_1_2.kind with
    | .penalty => CaLaw.Rules.CcAssaults.rule_CC_264_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_264_1_2, lookup] <;> grind

end CC_264_1_2

namespace CC_264_1_3

structure Findings where
  p1 : Bool -- The person commits the offence in s. 264.1(1)(b) or (c)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the offence in s. 264.1(1)(b) or (c)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_264_1_3.statement =
      "A person who commits the offence in paragraph 264.1(1)(b) or (c) is liable on indictment to imprisonment for at most two years or is guilty of an offence punishable on summary conviction (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_264_1_3.kind with
    | .penalty => CaLaw.Rules.CcAssaults.rule_CC_264_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_264_1_3, lookup] <;> grind

end CC_264_1_3

namespace CC_265_1

structure Findings where
  p1 : Bool -- mode (a): force applied intentionally, directly or indirectly, without the consent of the other person
  p2 : Bool -- mode (b): an attempt or threat, by act or gesture, to apply force, where the person has present ability to effect the purpose or causes the other person to believe on reasonable grounds that the ability is present
  p3 : Bool -- mode (c): while openly wearing or carrying a weapon or an imitation of one, the person accosts or impedes another person or begs

def lookup (x : Findings) (label : String) : Bool :=
  if label = "mode (a): force applied intentionally, directly or indirectly, without the consent of the other person" then x.p1 else
  if label = "mode (b): an attempt or threat, by act or gesture, to apply force, where the person has present ability to effect the purpose or causes the other person to believe on reasonable grounds that the ability is present" then x.p2 else
  if label = "mode (c): while openly wearing or carrying a weapon or an imitation of one, the person accosts or impedes another person or begs" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_265_1.statement =
      "A person commits an assault when, without the consent of another person, the person applies force intentionally to that other person, directly or indirectly; or attempts or threatens, by an act or gesture, to apply force to another person, with present ability to effect the purpose (or causing that other person to believe on reasonable grounds that there is present ability); or, while openly wearing or carrying a weapon or an imitation of one, accosts or impedes another person or begs." then
    match CaLaw.Rules.CcAssaults.rule_CC_265_1.kind with
    | .prohibition => CaLaw.Rules.CcAssaults.rule_CC_265_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_265_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_265_1, lookup] <;> grind

end CC_265_1

namespace CC_265_2

structure Findings where
  hasOrdinaryAssault : Bool
  hasSexualAssault : Bool
  hasAggravatedAssault : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_265_2.statement =
      "Section 265 applies to all forms of assault, including sexual assault, sexual assault with a weapon, threats to a third party or causing bodily harm, and aggravated sexual assault. Carried as a definition of the reach of s. 265, per the scope-provision convention in docs/rule-shape.md; the sexual assault offences themselves are in the cc-sexual-offences sub-block, not here." then
    match CaLaw.Rules.CcAssaults.rule_CC_265_2.kind with
    | .definition => (if (if x.hasOrdinaryAssault then true else x.hasSexualAssault) then true else x.hasAggravatedAssault)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_2.Findings) : Prop :=
  ((x.hasOrdinaryAssault = true) ∨ (x.hasSexualAssault = true) ∨ (x.hasAggravatedAssault = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_265_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_265_2] <;> grind

end CC_265_2

namespace CC_265_3

structure Findings where
  p1 : Bool -- submission or non-resistance by reason of force applied to the complainant or another person
  p2 : Bool -- submission or non-resistance by reason of threats or fear of force to the complainant or another person
  p3 : Bool -- submission or non-resistance by reason of fraud
  p4 : Bool -- submission or non-resistance by reason of the exercise of authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "submission or non-resistance by reason of force applied to the complainant or another person" then x.p1 else
  if label = "submission or non-resistance by reason of threats or fear of force to the complainant or another person" then x.p2 else
  if label = "submission or non-resistance by reason of fraud" then x.p3 else
  if label = "submission or non-resistance by reason of the exercise of authority" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_265_3.statement =
      "For the purposes of s. 265, no consent is obtained where the complainant submits or does not resist by reason of the application of force to the complainant or to another person, threats or fear of the application of force to the complainant or to another person, fraud, or the exercise of authority." then
    match CaLaw.Rules.CcAssaults.rule_CC_265_3.kind with
    | .definition => CaLaw.Rules.CcAssaults.rule_CC_265_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_265_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_265_3, lookup] <;> grind

end CC_265_3

namespace CC_265_4

structure Findings where
  p1 : Bool -- the accused alleges a belief that the complainant consented to the conduct charged
  p2 : Bool -- the judge is satisfied there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused alleges a belief that the complainant consented to the conduct charged" then x.p1 else
  if label = "the judge is satisfied there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_265_4.statement =
      "Where an accused alleges that he believed the complainant consented to the conduct that is the subject-matter of the charge, a judge who is satisfied that there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence, shall instruct the jury, when reviewing all the evidence relating to the determination of the honesty of the accused’s belief, to consider the presence or absence of reasonable grounds for that belief." then
    match CaLaw.Rules.CcAssaults.rule_CC_265_4.kind with
    | .duty => CaLaw.Rules.CcAssaults.rule_CC_265_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_265_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_265_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_265_4, lookup] <;> grind

end CC_265_4

namespace CC_266

structure Findings where
  hasAssault : Bool
  hasIndictment : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_266.statement =
      "Every one who commits an assault (s. 265) is guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or is guilty of an offence punishable on summary conviction. The general summary conviction measure (s. 787) is outside this sub-block and is not encoded." then
    match CaLaw.Rules.CcAssaults.rule_CC_266.kind with
    | .penalty => (if x.hasAssault then (if x.hasIndictment then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_266.Findings) : Prop :=
  (x.hasAssault = true) ∧ ((x.hasIndictment = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_266.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_266.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_266] <;> grind

end CC_266

namespace CC_267

structure Findings where
  p1 : Bool -- The person commits an assault
  p2 : Bool -- The person carries, uses or threatens to use a weapon or an imitation, causes bodily harm to the complainant, or chokes, suffocates or strangles the complainant

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits an assault" then x.p1 else
  if label = "The person carries, uses or threatens to use a weapon or an imitation, causes bodily harm to the complainant, or chokes, suffocates or strangles the complainant" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_267.statement =
      "A person who, in committing an assault, carries, uses or threatens to use a weapon or an imitation of one, causes bodily harm to the complainant, or chokes, suffocates or strangles the complainant is liable on indictment to imprisonment for at most ten years or is guilty of an offence punishable on summary conviction (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_267.kind with
    | .penalty => CaLaw.Rules.CcAssaults.rule_CC_267.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_267.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_267.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_267.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_267, lookup] <;> grind

end CC_267

namespace CC_268_1

structure Findings where
  hasWounds : Bool
  hasMaims : Bool
  hasDisfigures : Bool
  hasEndangersLife : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_268_1.statement =
      "Every one commits an aggravated assault who wounds, maims, disfigures or endangers the life of the complainant. \"Wounds\" and \"maims\" carry their ordinary meaning outside the s. 268(3) extension (CC-268-3); no statutory definition of those words is encoded, and that is a named gap." then
    match CaLaw.Rules.CcAssaults.rule_CC_268_1.kind with
    | .prohibition => (if (if (if x.hasWounds then true else x.hasMaims) then true else x.hasDisfigures) then true else x.hasEndangersLife)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_1.Findings) : Prop :=
  ((x.hasWounds = true) ∨ (x.hasMaims = true) ∨ (x.hasDisfigures = true) ∨ (x.hasEndangersLife = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_268_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_268_1] <;> grind

end CC_268_1

namespace CC_268_2

structure Findings where
  hasAggravatedAssault : Bool
  hasIndictment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_268_2.statement =
      "Every one who commits an aggravated assault is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years." then
    match CaLaw.Rules.CcAssaults.rule_CC_268_2.kind with
    | .penalty => (if x.hasAggravatedAssault then x.hasIndictment else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_2.Findings) : Prop :=
  (x.hasAggravatedAssault = true) ∧ (x.hasIndictment = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_268_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_268_2] <;> grind

end CC_268_2

namespace CC_268_3

structure Findings where
  p1 : Bool -- exception (a): a surgical procedure performed by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of normal reproductive functions or normal sexual appearance or function
  p2 : Bool -- exception (b): the person is at least eighteen years of age and there is no resulting bodily harm

def lookup (x : Findings) (label : String) : Bool :=
  if label = "exception (a): a surgical procedure performed by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of normal reproductive functions or normal sexual appearance or function" then x.p1 else
  if label = "exception (b): the person is at least eighteen years of age and there is no resulting bodily harm" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_268_3.statement =
      "For greater certainty, in s. 268, \"wounds\" or \"maims\" includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where a surgical procedure is performed, by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of that person having normal reproductive functions or normal sexual appearance or function, or where the person is at least eighteen years of age and there is no resulting bodily harm." then
    match CaLaw.Rules.CcAssaults.rule_CC_268_3.kind with
    | .definition => CaLaw.Rules.CcAssaults.rule_CC_268_3.conditions.any (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_3.Findings) : Prop :=
  (x.p1 = true) ∨ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_268_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_268_3, lookup] <;> grind

end CC_268_3

namespace CC_268_4

structure Findings where
  p1 : Bool -- except in the cases described in s. 268(3)(a) (qualified surgical procedure) and s. 268(3)(b) (person at least eighteen, no resulting bodily harm)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "except in the cases described in s. 268(3)(a) (qualified surgical procedure) and s. 268(3)(b) (person at least eighteen, no resulting bodily harm)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_268_4.statement =
      "For the purposes of s. 268 and s. 265, no consent to the excision, infibulation or mutilation, in whole or in part, of the labia majora, labia minora or clitoris of a person is valid, except in the cases described in s. 268(3)(a) and (b)." then
    match CaLaw.Rules.CcAssaults.rule_CC_268_4.kind with
    | .definition => CaLaw.Rules.CcAssaults.rule_CC_268_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_268_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_268_4, lookup] <;> grind

end CC_268_4

namespace CC_268_1_1

structure Findings where
  hasSterilisationProcedure : Bool
  hasSection268Inquiry : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_268_1_1.statement =
      "For purposes of s. 268(1), a sterilization procedure is an act that wounds or maims a person." then
    match CaLaw.Rules.CcAssaults.rule_CC_268_1_1.kind with
    | .definition => (if x.hasSterilisationProcedure then x.hasSection268Inquiry else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_1.Findings) : Prop :=
  (x.hasSterilisationProcedure = true) ∧ (x.hasSection268Inquiry = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_268_1_1] <;> grind

end CC_268_1_1

namespace CC_268_1_2

structure Findings where
  hasCoveredMethod : Bool
  hasReproductiveCapacityAffected : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_268_1_2.statement =
      "In s. 268.1, sterilization procedure means severing, clipping, tying or cauterizing all or part of a person's Fallopian tubes, ovaries or uterus, or any other procedure on a person resulting in permanent prevention of reproduction, regardless of whether the procedure is reversible by later surgery." then
    match CaLaw.Rules.CcAssaults.rule_CC_268_1_2.kind with
    | .definition => (if x.hasCoveredMethod then x.hasReproductiveCapacityAffected else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_2.Findings) : Prop :=
  (x.hasCoveredMethod = true) ∧ (x.hasReproductiveCapacityAffected = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_268_1_2] <;> grind

end CC_268_1_2

namespace CC_269

structure Findings where
  hasUnlawfulConduct : Bool
  hasCausesBodilyHarm : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269.statement =
      "Every one who unlawfully causes bodily harm to any person commits the offence under s. 269. The punishment is carried in CC-269-P. What makes the causing \"unlawful\" is fixed by the rest of the Code and by case law, not by this section; that is a named gap, and no mental element beyond the text is encoded." then
    match CaLaw.Rules.CcAssaults.rule_CC_269.kind with
    | .prohibition => (if x.hasUnlawfulConduct then x.hasCausesBodilyHarm else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269.Findings) : Prop :=
  (x.hasUnlawfulConduct = true) ∧ (x.hasCausesBodilyHarm = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269] <;> grind

end CC_269

namespace CC_269_P

structure Findings where
  hasUnlawfulBodilyHarm : Bool
  hasIndictment : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_P.statement =
      "Every one who unlawfully causes bodily harm to any person is guilty of an indictable offence and liable to imprisonment for a term not exceeding ten years, or is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_P.kind with
    | .penalty => (if x.hasUnlawfulBodilyHarm then (if x.hasIndictment then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_P.Findings) : Prop :=
  (x.hasUnlawfulBodilyHarm = true) ∧ ((x.hasIndictment = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_P.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_P.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_P] <;> grind

end CC_269_P

namespace CC_269_01_1

structure Findings where
  p1 : Bool -- The court imposes a sentence for an offence referred to in s. 264.1(1)(a) or ss. 266 to 269
  p2 : Bool -- At the time of the offence the victim was a public transit employee performing their duty

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court imposes a sentence for an offence referred to in s. 264.1(1)(a) or ss. 266 to 269" then x.p1 else
  if label = "At the time of the offence the victim was a public transit employee performing their duty" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_01_1.statement =
      "When sentencing for an offence referred to in paragraph 264.1(1)(a) or ss. 266 to 269, the court must treat as an aggravating circumstance that the victim was a public transit employee performing their duty at the time of the offence (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_01_1.kind with
    | .duty => CaLaw.Rules.CcAssaults.rule_CC_269_01_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_01_1, lookup] <;> grind

end CC_269_01_1

namespace CC_269_01_EMPLOYEE

structure Findings where
  hasEmployedOrContracted : Bool
  hasPublicTransit : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_01_EMPLOYEE.statement =
      "In s. 269.01, a public transit employee is an individual working for or contracted to work for an organization that provides passenger transportation services to the public. The French includes contractors within a common clause." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_01_EMPLOYEE.kind with
    | .definition => (if x.hasEmployedOrContracted then x.hasPublicTransit else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_EMPLOYEE.Findings) : Prop :=
  (x.hasEmployedOrContracted = true) ∧ (x.hasPublicTransit = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_EMPLOYEE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_EMPLOYEE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_01_EMPLOYEE] <;> grind

end CC_269_01_EMPLOYEE

namespace CC_269_01_VEHICLE

structure Findings where
  hasBus : Bool
  hasParatransit : Bool
  hasLicensedTaxi : Bool
  hasTrain : Bool
  hasOtherCoveredVehicle : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_01_VEHICLE.statement =
      "In s. 269.01, vehicle includes a bus, paratransit vehicle, licensed taxi cab, train, subway, tram and ferry." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_01_VEHICLE.kind with
    | .definition => (if (if (if (if x.hasBus then true else x.hasParatransit) then true else x.hasLicensedTaxi) then true else x.hasTrain) then true else x.hasOtherCoveredVehicle)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_VEHICLE.Findings) : Prop :=
  ((x.hasBus = true) ∨ (x.hasParatransit = true) ∨ (x.hasLicensedTaxi = true) ∨ (x.hasTrain = true) ∨ (x.hasOtherCoveredVehicle = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_VEHICLE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_VEHICLE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_01_VEHICLE] <;> grind

end CC_269_01_VEHICLE

namespace CC_269_1_1

structure Findings where
  hasOfficial : Bool
  hasOfficialInstigation : Bool
  hasOfficialConsentOrAcquiescence : Bool
  hasInflictsTorture : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_1_1.statement =
      "Every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture on any other person commits the offence under s. 269.1(1). The punishment is carried in CC-269.1-1P." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_1_1.kind with
    | .prohibition => (if (if (if x.hasOfficial then true else x.hasOfficialInstigation) then true else x.hasOfficialConsentOrAcquiescence) then x.hasInflictsTorture else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1.Findings) : Prop :=
  ((x.hasOfficial = true) ∨ (x.hasOfficialInstigation = true) ∨ (x.hasOfficialConsentOrAcquiescence = true)) ∧ (x.hasInflictsTorture = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_1_1] <;> grind

end CC_269_1_1

namespace CC_269_1_1P

structure Findings where
  hasTortureOffence : Bool
  hasIndictment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_1_1P.statement =
      "The s. 269.1(1) offence is an indictable offence, and the person is liable to imprisonment for a term not exceeding fourteen years." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_1_1P.kind with
    | .penalty => (if x.hasTortureOffence then x.hasIndictment else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1P.Findings) : Prop :=
  (x.hasTortureOffence = true) ∧ (x.hasIndictment = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1P.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1P.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_1_1P] <;> grind

end CC_269_1_1P

namespace CC_269_1_OFFICIAL

structure Findings where
  hasPeaceOfficer : Bool
  hasPublicOfficer : Bool
  hasOtherListedOfficial : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_1_OFFICIAL.statement =
      "For the purposes of s. 269.1, \"official\" means a peace officer, a public officer, a member of the Canadian Forces, or any person who may exercise powers, under a law in force in a foreign state, that would, in Canada, be exercised by a peace officer, public officer or member of the Canadian Forces, whether the person exercises the powers in Canada or outside Canada." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_1_OFFICIAL.kind with
    | .definition => (if (if x.hasPeaceOfficer then true else x.hasPublicOfficer) then true else x.hasOtherListedOfficial)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_OFFICIAL.Findings) : Prop :=
  ((x.hasPeaceOfficer = true) ∨ (x.hasPublicOfficer = true) ∨ (x.hasOtherListedOfficial = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_OFFICIAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_OFFICIAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_1_OFFICIAL] <;> grind

end CC_269_1_OFFICIAL

namespace CC_269_1_TORTURE

structure Findings where
  p1 : Bool -- excludes any act or omission arising only from, inherent in or incidental to lawful sanctions

def lookup (x : Findings) (label : String) : Bool :=
  if label = "excludes any act or omission arising only from, inherent in or incidental to lawful sanctions" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_1_TORTURE.statement =
      "For the purposes of s. 269.1, \"torture\" means any act or omission by which severe pain or suffering, whether physical or mental, is intentionally inflicted on a person for a purpose including obtaining information or a statement from the person or a third person, punishing the person for an act the person or a third person committed or is suspected of having committed, or intimidating or coercing the person or a third person, or for any reason based on discrimination of any kind; it does not include any act or omission arising only from, inherent in or incidental to lawful sanctions." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_1_TORTURE.kind with
    | .definition => CaLaw.Rules.CcAssaults.rule_CC_269_1_TORTURE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_TORTURE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_TORTURE.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_TORTURE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_1_TORTURE, lookup] <;> grind

end CC_269_1_TORTURE

namespace CC_269_1_3

structure Findings where
  hasTortureCharge : Bool
  hasSuperiorOrder : Bool
  hasExceptionalCircumstances : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_1_3.statement =
      "It is no defence to a charge under s. 269.1 that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge, or that the act or omission is alleged to have been justified by exceptional circumstances, including a state of war, a threat of war, internal political instability or any other public emergency." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_1_3.kind with
    | .prohibition => (if x.hasTortureCharge then (if x.hasSuperiorOrder then true else x.hasExceptionalCircumstances) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_3.Findings) : Prop :=
  (x.hasTortureCharge = true) ∧ ((x.hasSuperiorOrder = true) ∨ (x.hasExceptionalCircumstances = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_1_3] <;> grind

end CC_269_1_3

namespace CC_269_1_4

structure Findings where
  p1 : Bool -- exception: the statement is admissible as evidence that it was obtained as a result of the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "exception: the statement is admissible as evidence that it was obtained as a result of the offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_269_1_4.statement =
      "In any proceedings over which Parliament has jurisdiction, any statement obtained as a result of the commission of an offence under s. 269.1 is inadmissible in evidence, except as evidence that the statement was so obtained." then
    match CaLaw.Rules.CcAssaults.rule_CC_269_1_4.kind with
    | .prohibition => CaLaw.Rules.CcAssaults.rule_CC_269_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_269_1_4, lookup] <;> grind

end CC_269_1_4

namespace CC_270_1

structure Findings where
  p1 : Bool -- mode (a): the victim is a public officer or peace officer engaged in the execution of duty, or a person acting in aid of such an officer
  p2 : Bool -- mode (b): the assault is committed with intent to resist or prevent a lawful arrest or detention
  p3 : Bool -- mode (c): the victim is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or the assault is committed with intent to rescue anything so taken

def lookup (x : Findings) (label : String) : Bool :=
  if label = "mode (a): the victim is a public officer or peace officer engaged in the execution of duty, or a person acting in aid of such an officer" then x.p1 else
  if label = "mode (b): the assault is committed with intent to resist or prevent a lawful arrest or detention" then x.p2 else
  if label = "mode (c): the victim is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or the assault is committed with intent to rescue anything so taken" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_1.statement =
      "Every one commits an offence who assaults a public officer or peace officer engaged in the execution of his duty, or a person acting in aid of such an officer; or assaults a person with intent to resist or prevent the lawful arrest or detention of himself or another person; or assaults a person who is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or with intent to rescue anything taken under lawful process, distress or seizure. The punishment is carried in CC-270-2." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_1.kind with
    | .prohibition => CaLaw.Rules.CcAssaults.rule_CC_270_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_1, lookup] <;> grind

end CC_270_1

namespace CC_270_2

structure Findings where
  hasOffence270 : Bool
  hasIndictment : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_2.statement =
      "Every one who commits an offence under s. 270(1) is guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_2.kind with
    | .penalty => (if x.hasOffence270 then (if x.hasIndictment then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_2.Findings) : Prop :=
  (x.hasOffence270 = true) ∧ ((x.hasIndictment = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_2] <;> grind

end CC_270_2

namespace CC_270_01_1

structure Findings where
  p1 : Bool -- the assault is an assault referred to in s. 270
  p2 : Bool -- and the person carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the assault is an assault referred to in s. 270" then x.p1 else
  if label = "and the person carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_01_1.statement =
      "Everyone commits an offence who, in committing an assault referred to in s. 270, carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant. The punishment is carried in CC-270.01-2." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_01_1.kind with
    | .prohibition => CaLaw.Rules.CcAssaults.rule_CC_270_01_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_01_1, lookup] <;> grind

end CC_270_01_1

namespace CC_270_01_2

structure Findings where
  hasOffence270_01 : Bool
  hasIndictment : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_01_2.statement =
      "Everyone who commits an offence under s. 270.01(1) is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years, or is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_01_2.kind with
    | .penalty => (if x.hasOffence270_01 then (if x.hasIndictment then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_2.Findings) : Prop :=
  (x.hasOffence270_01 = true) ∧ ((x.hasIndictment = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_01_2] <;> grind

end CC_270_01_2

namespace CC_270_02

structure Findings where
  hasAssault270 : Bool
  hasWounds : Bool
  hasMaims : Bool
  hasDisfigures : Bool
  hasEndangersLife : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_02.statement =
      "Everyone who, in committing an assault referred to in s. 270, wounds, maims, disfigures or endangers the life of the complainant commits the aggravated assault of a peace officer under s. 270.02. The punishment is carried in CC-270.02-P. \"Wounds\", \"maims\" and \"disfigures\" carry their ordinary meaning; no statutory definition is encoded, and that is a named gap." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_02.kind with
    | .prohibition => (if x.hasAssault270 then (if (if (if x.hasWounds then true else x.hasMaims) then true else x.hasDisfigures) then true else x.hasEndangersLife) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_02.Findings) : Prop :=
  (x.hasAssault270 = true) ∧ ((x.hasWounds = true) ∨ (x.hasMaims = true) ∨ (x.hasDisfigures = true) ∨ (x.hasEndangersLife = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_02.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_02.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_02] <;> grind

end CC_270_02

namespace CC_270_02_P

structure Findings where
  hasOffence270_02 : Bool
  hasIndictment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_02_P.statement =
      "Everyone who commits the s. 270.02 offence is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_02_P.kind with
    | .penalty => (if x.hasOffence270_02 then x.hasIndictment else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_02_P.Findings) : Prop :=
  (x.hasOffence270_02 = true) ∧ (x.hasIndictment = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_02_P.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_02_P.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_02_P] <;> grind

end CC_270_02_P

namespace CC_270_03

structure Findings where
  hasListedOfficerAssault : Bool
  hasOtherSentenceSameEvent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_03.statement =
      "A sentence imposed on a person for an offence under s. 270(1) or s. 270.01(1) or s. 270.02, committed against a law enforcement officer as defined in s. 445.01(4), shall be served consecutively to any other punishment imposed on the person for an offence arising out of the same event or series of events. The s. 445.01(4) definition of \"law enforcement officer\" is outside this sub-block and is a named gap." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_03.kind with
    | .penalty => (if x.hasListedOfficerAssault then x.hasOtherSentenceSameEvent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_03.Findings) : Prop :=
  (x.hasListedOfficerAssault = true) ∧ (x.hasOtherSentenceSameEvent = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_03.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_03.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_03] <;> grind

end CC_270_03

namespace CC_270_1_1

structure Findings where
  p1 : Bool -- The person takes or tries to take a weapon in the possession of a peace officer
  p2 : Bool -- The officer is executing their duty and does not consent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person takes or tries to take a weapon in the possession of a peace officer" then x.p1 else
  if label = "The officer is executing their duty and does not consent" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_1_1.statement =
      "A person commits an offence by taking or trying to take a weapon from the possession of a peace officer who is executing their duty, without that officer's consent (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_1_1.kind with
    | .prohibition => CaLaw.Rules.CcAssaults.rule_CC_270_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_1_1, lookup] <;> grind

end CC_270_1_1

namespace CC_270_1_2

structure Findings where
  hasDesignedToInjure : Bool
  hasDesignedToKill : Bool
  hasDesignedToIncapacitate : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_1_2.statement =
      "For the purpose of s. 270.1(1), weapon means anything designed to injure, kill or temporarily incapacitate a person." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_1_2.kind with
    | .definition => (if (if x.hasDesignedToInjure then true else x.hasDesignedToKill) then true else x.hasDesignedToIncapacitate)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_2.Findings) : Prop :=
  ((x.hasDesignedToInjure = true) ∨ (x.hasDesignedToKill = true) ∨ (x.hasDesignedToIncapacitate = true))

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_1_2] <;> grind

end CC_270_1_2

namespace CC_270_1_3

structure Findings where
  p1 : Bool -- The person commits the offence in s. 270.1(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the offence in s. 270.1(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAssaults.rule_CC_270_1_3.statement =
      "A person who commits the offence in s. 270.1(1) is liable on indictment to imprisonment for at most five years or is guilty of an offence punishable on summary conviction (prose conditions marked debt)." then
    match CaLaw.Rules.CcAssaults.rule_CC_270_1_3.kind with
    | .penalty => CaLaw.Rules.CcAssaults.rule_CC_270_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAssaults.rule_CC_270_1_3, lookup] <;> grind

end CC_270_1_3

end CaLaw.Semantics.CcAssaultsMeaning

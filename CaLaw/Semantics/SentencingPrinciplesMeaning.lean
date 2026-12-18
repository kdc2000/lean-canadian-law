import CaLaw.Rules.SentencingPrinciples

/-! cc-sentencing-principles. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingPrinciplesMeaning
open CaLaw.Rules

namespace CC_2_ORG

structure Findings where
  hasListedEntity : Bool
  hasCommonPurpose : Bool
  hasOperationalStructure : Bool
  hasHoldsItselfOut : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_2_ORG.statement =
      "In the Criminal Code, “organization” means (a) a public body, body corporate, society, company, firm, partnership, trade union or municipality, or (b) an association of persons that is created for a common purpose, has an operational structure, and holds itself out to the public as an association of persons." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_2_ORG.kind with
    | .definition => (if x.hasListedEntity then true else (if (if x.hasCommonPurpose then x.hasOperationalStructure else false) then x.hasHoldsItselfOut else false))
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_2_ORG.Findings) : Prop :=
  ((x.hasListedEntity = true) ∨ ((x.hasCommonPurpose = true) ∧ (x.hasOperationalStructure = true) ∧ (x.hasHoldsItselfOut = true)))

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_2_ORG.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_2_ORG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_2_ORG] <;> grind

end CC_2_ORG

namespace CC_467_1_CO

structure Findings where
  hasThreeOrMorePersons : Bool
  hasSeriousOffenceObjective : Bool
  hasMaterialBenefit : Bool
  hasRandomImmediateOffenceGroup : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_467_1_CO.statement =
      "In the Criminal Code, “criminal organization” means a group, however organized, that is composed of three or more persons in or outside Canada and has as one of its main purposes or main activities the facilitation or commission of one or more serious offences that, if committed, would likely result in the direct or indirect receipt of a material benefit, including a financial benefit, by the group or by any of the persons who constitute the group. It does not include a group of persons that forms randomly for the immediate commission of a single offence. External gap: 'serious offence' (s. 467.1(1)) is named in the definition's text and is not separately encoded in this slice." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_467_1_CO.kind with
    | .definition => (if (if (if x.hasThreeOrMorePersons then x.hasSeriousOffenceObjective else false) then x.hasMaterialBenefit else false) then (!x.hasRandomImmediateOffenceGroup) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_467_1_CO.Findings) : Prop :=
  (x.hasThreeOrMorePersons = true) ∧ (x.hasSeriousOffenceObjective = true) ∧ (x.hasMaterialBenefit = true) ∧ ¬ (x.hasRandomImmediateOffenceGroup = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_467_1_CO.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_467_1_CO.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_467_1_CO] <;> grind

end CC_467_1_CO

namespace CC_718_01

structure Findings where
  p1 : Bool -- the offence involved the abuse of a person under the age of eighteen years

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offence involved the abuse of a person under the age of eighteen years" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_01.statement =
      "When a court imposes a sentence for an offence that involved the abuse of a person under the age of eighteen years, it shall give primary consideration to the objectives of denunciation and deterrence of such conduct. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_01.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_01.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_01.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_01.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_01.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_01, lookup] <;> grind

end CC_718_01

namespace CC_718_02

structure Findings where
  p1 : Bool -- the sentence is for an offence under subsection 270(1), section 270.01 or 270.02 or paragraph 423.1(1)(b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is for an offence under subsection 270(1), section 270.01 or 270.02 or paragraph 423.1(1)(b)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_02.statement =
      "When a court imposes a sentence for an offence under subsection 270(1), section 270.01 or 270.02 or paragraph 423.1(1)(b) (offences against a peace officer or other justice system participant), the court shall give primary consideration to the objectives of denunciation and deterrence of the conduct that forms the basis of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_02.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_02.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_02.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_02.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_02.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_02, lookup] <;> grind

end CC_718_02

namespace CC_718_03

structure Findings where
  p1 : Bool -- the sentence is for an offence under subsection 445.01(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is for an offence under subsection 445.01(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_03.statement =
      "When a court imposes a sentence for an offence under subsection 445.01(1) (killing or injuring certain animals), the court shall give primary consideration to the objectives of denunciation and deterrence of the conduct that forms the basis of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_03.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_03.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_03.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_03.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_03.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_03, lookup] <;> grind

end CC_718_03

namespace CC_718_04

structure Findings where
  p1 : Bool -- the offence involved the abuse of a person who is vulnerable because of personal circumstances

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offence involved the abuse of a person who is vulnerable because of personal circumstances" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_04.statement =
      "When a court imposes a sentence for an offence that involved the abuse of a person who is vulnerable because of personal circumstances, including because the person is Aboriginal and female, the court shall give primary consideration to the objectives of denunciation and deterrence of the conduct that forms the basis of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_04.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_04.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_04.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_04.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_04.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_04, lookup] <;> grind

end CC_718_04

namespace CC_718_05

structure Findings where
  p1 : Bool -- the sentence is for a second or subsequent offence under subsection 333.1(3)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is for a second or subsequent offence under subsection 333.1(3)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_05.statement =
      "If a court imposes a sentence for a second or subsequent offence under subsection 333.1(3) (motor vehicle theft when violence is used), it shall give primary consideration to the objectives of denunciation and deterrence of the conduct that forms the basis of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_05.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_05.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_05.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_05.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_05.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_05, lookup] <;> grind

end CC_718_05

namespace CC_718_06

structure Findings where
  p1 : Bool -- the sentence is for a second or subsequent offence under section 348

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is for a second or subsequent offence under section 348" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_06.statement =
      "If a court imposes a sentence for a second or subsequent offence under section 348 (breaking and entering), it shall give primary consideration to the objectives of denunciation and deterrence of the conduct that forms the basis of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_06.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_06.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_06.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_06.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_06.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_06, lookup] <;> grind

end CC_718_06

namespace CC_718_07

structure Findings where
  p1 : Bool -- the offence is committed for the benefit of, at the direction of or in association with a criminal organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offence is committed for the benefit of, at the direction of or in association with a criminal organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_07.statement =
      "If a court imposes a sentence for an offence that is committed for the benefit of, at the direction of or in association with a criminal organization, it shall give primary consideration to the objectives of denunciation and deterrence of the conduct that forms the basis of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_07.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_07.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_07.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_07.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_07.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_07, lookup] <;> grind

end CC_718_07

namespace CC_718_1

structure Findings where
  hasSentence : Bool
  hasGravityOfOffence : Bool
  hasResponsibilityOfOffender : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_1.statement =
      "The fundamental principle of sentencing: a sentence must be proportionate to the gravity of the offence and the degree of responsibility of the offender. The duty is carried on the court that imposes the sentence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_1.kind with
    | .duty => (if (if x.hasSentence then x.hasGravityOfOffence else false) then x.hasResponsibilityOfOffender else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_1.Findings) : Prop :=
  (x.hasSentence = true) ∧ (x.hasGravityOfOffence = true) ∧ (x.hasResponsibilityOfOffender = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_1] <;> grind

end CC_718_1

namespace CC_718_2_A

structure Findings where
  hasSentencing : Bool
  hasRelevantAggravation : Bool
  hasRelevantMitigation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A.statement =
      "A court that imposes a sentence shall also take into consideration the principle that a sentence should be increased or reduced to account for any relevant aggravating or mitigating circumstances relating to the offence or the offender. Paragraphs (a)(i) to (viii) deem listed evidence to be aggravating circumstances, without limiting the generality of the principle; those deemings are encoded as the twelve subparagraph rules CC-718.2-A-I through CC-718.2-A-VIII (including CC-718.2-A-II1, CC-718.2-A-II2, CC-718.2-A-III1 and CC-718.2-A-III2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A.kind with
    | .duty => (if x.hasSentencing then (if x.hasRelevantAggravation then true else x.hasRelevantMitigation) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A.Findings) : Prop :=
  (x.hasSentencing = true) ∧ ((x.hasRelevantAggravation = true) ∨ (x.hasRelevantMitigation = true))

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A] <;> grind

end CC_718_2_A

namespace CC_718_2_A_I

structure Findings where
  hasEvidenceOfBiasPrejudiceOrHate : Bool
  hasQualifyingGround : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_I.statement =
      "Evidence that the offence was motivated by bias, prejudice or hate based on race, national or ethnic origin, language, colour, religion, sex, age, mental or physical disability, sexual orientation, or gender identity or expression, or on any other similar factor, shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_I.kind with
    | .definition => (if x.hasEvidenceOfBiasPrejudiceOrHate then x.hasQualifyingGround else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_I.Findings) : Prop :=
  (x.hasEvidenceOfBiasPrejudiceOrHate = true) ∧ (x.hasQualifyingGround = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_I.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_I] <;> grind

end CC_718_2_A_I

namespace CC_718_2_A_II

structure Findings where
  hasEvidenceOfAbuse : Bool
  hasIntimatePartner : Bool
  hasVictimFamily : Bool
  hasOffenderFamily : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II.statement =
      "Evidence that the offender, in committing the offence, abused the offender's intimate partner or a member of the victim or the offender's family shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle. External gap: 'intimate partner' is not encoded in this slice." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II.kind with
    | .definition => (if x.hasEvidenceOfAbuse then (if (if x.hasIntimatePartner then true else x.hasVictimFamily) then true else x.hasOffenderFamily) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II.Findings) : Prop :=
  (x.hasEvidenceOfAbuse = true) ∧ ((x.hasIntimatePartner = true) ∨ (x.hasVictimFamily = true) ∨ (x.hasOffenderFamily = true))

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II] <;> grind

end CC_718_2_A_II

namespace CC_718_2_A_II1

structure Findings where
  hasEvidenceOfAbuse : Bool
  hasVictimUnderEighteen : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II1.statement =
      "Evidence that the offender, in committing the offence, abused a person under the age of eighteen years shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II1.kind with
    | .definition => (if x.hasEvidenceOfAbuse then x.hasVictimUnderEighteen else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II1.Findings) : Prop :=
  (x.hasEvidenceOfAbuse = true) ∧ (x.hasVictimUnderEighteen = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II1] <;> grind

end CC_718_2_A_II1

namespace CC_718_2_A_II2

structure Findings where
  hasEvidenceOfCounsellingOrInvolvingMinor : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II2.statement =
      "Evidence that the offender counselled or otherwise involved a person under the age of 18 years in the commission of the offence shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II2.kind with
    | .definition => x.hasEvidenceOfCounsellingOrInvolvingMinor
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II2.Findings) : Prop :=
  (x.hasEvidenceOfCounsellingOrInvolvingMinor = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_II2] <;> grind

end CC_718_2_A_II2

namespace CC_718_2_A_III

structure Findings where
  hasEvidenceOfBreachOfTrustOrAuthority : Bool
  hasVictimNexus : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III.statement =
      "Evidence that the offender, in committing the offence, abused a position of trust or authority in relation to the victim shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III.kind with
    | .definition => (if x.hasEvidenceOfBreachOfTrustOrAuthority then x.hasVictimNexus else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III.Findings) : Prop :=
  (x.hasEvidenceOfBreachOfTrustOrAuthority = true) ∧ (x.hasVictimNexus = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III] <;> grind

end CC_718_2_A_III

namespace CC_718_2_A_III1

structure Findings where
  hasEvidenceOfSignificantVictimImpact : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III1.statement =
      "Evidence that the offence had a significant impact on the victim, considering their age and other personal circumstances, including their health and financial situation, shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III1.kind with
    | .definition => x.hasEvidenceOfSignificantVictimImpact
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III1.Findings) : Prop :=
  (x.hasEvidenceOfSignificantVictimImpact = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III1] <;> grind

end CC_718_2_A_III1

namespace CC_718_2_A_III2

structure Findings where
  hasOffenceAgainstOnDutyProvider : Bool
  hasHealthServices : Bool
  hasFirstResponse : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III2.statement =
      "Evidence that the offence was committed against a person who, in the performance of their duties and functions, was providing health services, including personal care services, or was providing services as a first responder shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III2.kind with
    | .definition => (if x.hasOffenceAgainstOnDutyProvider then (if x.hasHealthServices then true else x.hasFirstResponse) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III2.Findings) : Prop :=
  (x.hasOffenceAgainstOnDutyProvider = true) ∧ ((x.hasHealthServices = true) ∨ (x.hasFirstResponse = true))

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_III2] <;> grind

end CC_718_2_A_III2

namespace CC_718_2_A_IV

structure Findings where
  hasEvidenceOfOrganizedCrimeNexus : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_IV.statement =
      "Evidence that the offence was committed for the benefit of, at the direction of or in association with a criminal organization shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_IV.kind with
    | .definition => x.hasEvidenceOfOrganizedCrimeNexus
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_IV.Findings) : Prop :=
  (x.hasEvidenceOfOrganizedCrimeNexus = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_IV.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_IV.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_IV] <;> grind

end CC_718_2_A_IV

namespace CC_718_2_A_V

structure Findings where
  hasEvidenceOfTerrorismOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_V.statement =
      "Evidence that the offence was a terrorism offence shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_V.kind with
    | .definition => x.hasEvidenceOfTerrorismOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_V.Findings) : Prop :=
  (x.hasEvidenceOfTerrorismOffence = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_V.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_V.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_V] <;> grind

end CC_718_2_A_V

namespace CC_718_2_A_VI

structure Findings where
  hasOffenceDuringOrderOrRelease : Bool
  hasConditionalSentence : Bool
  hasParole : Bool
  hasStatutoryRelease : Bool
  hasUnescortedTemporaryAbsence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VI.statement =
      "Evidence that the offence was committed while the offender was subject to a conditional sentence order made under section 742.1 or released on parole, statutory release or unescorted temporary absence under the Corrections and Conditional Release Act shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VI.kind with
    | .definition => (if x.hasOffenceDuringOrderOrRelease then (if (if (if x.hasConditionalSentence then true else x.hasParole) then true else x.hasStatutoryRelease) then true else x.hasUnescortedTemporaryAbsence) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VI.Findings) : Prop :=
  (x.hasOffenceDuringOrderOrRelease = true) ∧ ((x.hasConditionalSentence = true) ∨ (x.hasParole = true) ∨ (x.hasStatutoryRelease = true) ∨ (x.hasUnescortedTemporaryAbsence = true))

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VI.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VI.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VI] <;> grind

end CC_718_2_A_VI

namespace CC_718_2_A_VII

structure Findings where
  hasEvidenceOfImpedimentToHealthServices : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VII.statement =
      "Evidence that the commission of the offence had the effect of impeding another person from obtaining health services, including personal care services, shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VII.kind with
    | .definition => x.hasEvidenceOfImpedimentToHealthServices
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VII.Findings) : Prop :=
  (x.hasEvidenceOfImpedimentToHealthServices = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VII.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VII.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VII] <;> grind

end CC_718_2_A_VII

namespace CC_718_2_A_VIII

structure Findings where
  hasViolenceThreatOrAttemptAgainstOther : Bool
  hasSimilarConvictionWithinFiveYears : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VIII.statement =
      "Evidence that the offence was committed with the use of violence, threats or attempts of violence against another person and that the offender has been convicted, within the previous five years, of one or more such offences shall be deemed to be an aggravating circumstance for the s. 718.2(a) principle. The five-year window is carried in this statement and in the quote; no amount is computed." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VIII.kind with
    | .definition => (if x.hasViolenceThreatOrAttemptAgainstOther then x.hasSimilarConvictionWithinFiveYears else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VIII.Findings) : Prop :=
  (x.hasViolenceThreatOrAttemptAgainstOther = true) ∧ (x.hasSimilarConvictionWithinFiveYears = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VIII.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VIII.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_A_VIII] <;> grind

end CC_718_2_A_VIII

namespace CC_718_2_B

structure Findings where
  hasSentencing : Bool
  hasComparableOffenders : Bool
  hasSimilarOffences : Bool
  hasSimilarCircumstances : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_B.statement =
      "A court that imposes a sentence shall also take into consideration the principle that a sentence should be similar to sentences imposed on similar offenders for similar offences committed in similar circumstances (the parity principle)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_B.kind with
    | .duty => (if (if (if x.hasSentencing then x.hasComparableOffenders else false) then x.hasSimilarOffences else false) then x.hasSimilarCircumstances else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_B.Findings) : Prop :=
  (x.hasSentencing = true) ∧ (x.hasComparableOffenders = true) ∧ (x.hasSimilarOffences = true) ∧ (x.hasSimilarCircumstances = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_B] <;> grind

end CC_718_2_B

namespace CC_718_2_C

structure Findings where
  p1 : Bool -- consecutive sentences are imposed

def lookup (x : Findings) (label : String) : Bool :=
  if label = "consecutive sentences are imposed" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_C.statement =
      "A court that imposes a sentence shall also take into consideration the principle that, where consecutive sentences are imposed, the combined sentence should not be unduly long or harsh (the totality principle). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_C.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_C, lookup] <;> grind

end CC_718_2_C

namespace CC_718_2_D

structure Findings where
  p1 : Bool -- less restrictive sanctions may be appropriate in the circumstances

def lookup (x : Findings) (label : String) : Bool :=
  if label = "less restrictive sanctions may be appropriate in the circumstances" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_D.statement =
      "A court that imposes a sentence shall also take into consideration the principle that an offender should not be deprived of liberty, if less restrictive sanctions may be appropriate in the circumstances (restraint in the use of imprisonment). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_D.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_D.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_D, lookup] <;> grind

end CC_718_2_D

namespace CC_718_2_E

structure Findings where
  p1 : Bool -- the sanction is available, other than imprisonment, reasonable in the circumstances and consistent with the harm done to victims or to the community

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sanction is available, other than imprisonment, reasonable in the circumstances and consistent with the harm done to victims or to the community" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_E.statement =
      "A court that imposes a sentence shall also take into consideration the principle that all available sanctions, other than imprisonment, that are reasonable in the circumstances and consistent with the harm done to victims or to the community should be considered for all offenders, with particular attention to the circumstances of Aboriginal offenders. How the circumstances of Aboriginal offenders weigh is settled by case law (the Gladue line) and is not encoded. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_E.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_E.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_E.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_2_E, lookup] <;> grind

end CC_718_2_E

namespace CC_718_201

structure Findings where
  p1 : Bool -- the offence involved the abuse of an intimate partner

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offence involved the abuse of an intimate partner" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_201.statement =
      "A court that imposes a sentence in respect of an offence that involved the abuse of an intimate partner shall consider the increased vulnerability of female persons who are victims, giving particular attention to the circumstances of Aboriginal female victims. External gap: 'intimate partner' is not encoded in this slice. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_201.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_201.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_201.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_201.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_201.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_201, lookup] <;> grind

end CC_718_201

namespace CC_718_21

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21.statement =
      "A court that imposes a sentence on an organization shall also take into consideration the factors in paragraphs 718.21(a) to (j), encoded as CC-718.21-A to CC-718.21-J. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21, lookup] <;> grind

end CC_718_21

namespace CC_718_21_A

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_A.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(a): any advantage realized by the organization as a result of the offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_A.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_A, lookup] <;> grind

end CC_718_21_A

namespace CC_718_21_B

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_B.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(b): the degree of planning involved in carrying out the offence and the duration and complexity of the offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_B.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_B, lookup] <;> grind

end CC_718_21_B

namespace CC_718_21_C

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_C.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(c): whether the organization has attempted to conceal its assets, or convert them, in order to show that it is not able to pay a fine or make restitution." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_C.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_C, lookup] <;> grind

end CC_718_21_C

namespace CC_718_21_D

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_D.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(d): the impact that the sentence would have on the economic viability of the organization and the continued employment of its employees." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_D.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_D.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_D, lookup] <;> grind

end CC_718_21_D

namespace CC_718_21_E

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_E.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(e): the cost to public authorities of the investigation and prosecution of the offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_E.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_E.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_E.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_E, lookup] <;> grind

end CC_718_21_E

namespace CC_718_21_F

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_F.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(f): any regulatory penalty imposed on the organization or one of its representatives in respect of the conduct that formed the basis of the offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_F.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_F.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_F.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_F.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_F.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_F, lookup] <;> grind

end CC_718_21_F

namespace CC_718_21_G

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_G.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(g): whether the organization was — or any of its representatives who were involved in the commission of the offence were — convicted of a similar offence or sanctioned by a regulatory body for similar conduct." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_G.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_G.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_G.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_G.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_G.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_G, lookup] <;> grind

end CC_718_21_G

namespace CC_718_21_H

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_H.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(h): any penalty imposed by the organization on a representative for their role in the commission of the offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_H.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_H.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_H.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_H.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_H.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_H, lookup] <;> grind

end CC_718_21_H

namespace CC_718_21_I

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_I.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(i): any restitution that the organization is ordered to make or any amount that the organization has paid to a victim of the offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_I.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_I.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_I.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_I.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_I, lookup] <;> grind

end CC_718_21_I

namespace CC_718_21_J

structure Findings where
  p1 : Bool -- the sentence is imposed on an organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is imposed on an organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_J.statement =
      "In imposing a sentence on an organization, the court shall also take into consideration the factor in paragraph 718.21(j): any measures that the organization has taken to reduce the likelihood of it committing a subsequent offence." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_J.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_J.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_J.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_J.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_J.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_21_J, lookup] <;> grind

end CC_718_21_J

namespace CC_718_3_1

structure Findings where
  p1 : Bool -- An enactment prescribes different degrees or kinds of punishment for the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An enactment prescribes different degrees or kinds of punishment for the offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_1.statement =
      "Where an enactment prescribes different degrees or kinds of punishment in respect of an offence, the punishment to be imposed is, subject to the limitations prescribed in the enactment, in the discretion of the court that convicts a person who commits the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_1.kind with
    | .power => CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_1, lookup] <;> grind

end CC_718_3_1

namespace CC_718_3_2

structure Findings where
  p1 : Bool -- An enactment prescribes a punishment for the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An enactment prescribes a punishment for the offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_2.statement =
      "Where an enactment prescribes a punishment in respect of an offence, the punishment to be imposed is, subject to the limitations prescribed in the enactment, in the discretion of the court that convicts a person who commits the offence, but no punishment is a minimum punishment unless it is declared to be a minimum punishment. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_2.kind with
    | .power => CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_2, lookup] <;> grind

end CC_718_3_2

namespace CC_718_3_3

structure Findings where
  p1 : Bool -- the accused is convicted of an offence punishable with both fine and imprisonment
  p2 : Bool -- a term of imprisonment in default of payment of the fine is not specified in the enactment that prescribes the punishment to be imposed

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused is convicted of an offence punishable with both fine and imprisonment" then x.p1 else
  if label = "a term of imprisonment in default of payment of the fine is not specified in the enactment that prescribes the punishment to be imposed" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_3.statement =
      "Where an accused is convicted of an offence punishable with both fine and imprisonment and a term of imprisonment in default of payment of the fine is not specified in the enactment that prescribes the punishment, the imprisonment that may be imposed in default of payment shall not exceed the term of imprisonment that is prescribed in respect of the offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_3.kind with
    | .prohibition => CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_3, lookup] <;> grind

end CC_718_3_3

namespace CC_718_3_4

structure Findings where
  p1 : Bool -- Either (a) the court imposes a term of imprisonment and the accused is already subject to an imprisonment sentence at sentencing, or (b) the court imposes terms of imprisonment at the same time for more than one offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Either (a) the court imposes a term of imprisonment and the accused is already subject to an imprisonment sentence at sentencing, or (b) the court imposes terms of imprisonment at the same time for more than one offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_4.statement =
      "The court that sentences an accused shall consider directing that the term of imprisonment that it imposes be served consecutively to a sentence of imprisonment to which the accused is subject at the time of sentencing, and that the terms of imprisonment that it imposes at the same time for more than one offence be served consecutively, including when the offences do not arise out of the same event or series of events, one of the offences was committed while the accused was on judicial interim release (including pending the determination of an appeal), one of the offences was committed while the accused was fleeing from a peace officer, or one of the offences was committed with the use of violence, threats or attempts of violence against another person and the accused has been convicted, within the previous five years, of one or more such offences. External gap: 'peace officer' (s. 2) is not encoded in this slice. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_4.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_4, lookup] <;> grind

end CC_718_3_4

namespace CC_718_3_5

structure Findings where
  hasConsecutiveTermsInquiry : Bool
  hasFineDefaultImprisonment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_5.statement =
      "For the purposes of subsection 718.3(4), a term of imprisonment includes imprisonment that results from the operation of subsection 734(4)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_5.kind with
    | .definition => (if x.hasConsecutiveTermsInquiry then x.hasFineDefaultImprisonment else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_5.Findings) : Prop :=
  (x.hasConsecutiveTermsInquiry = true) ∧ (x.hasFineDefaultImprisonment = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_5] <;> grind

end CC_718_3_5

namespace CC_718_3_6

structure Findings where
  hasConsecutiveTermsInquiry : Bool
  hasListedYouthDisposition : Bool
  hasListedYouthSentence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_6.statement =
      "For the purposes of subsection 718.3(4), a sentence of imprisonment includes a disposition made under paragraph 20(1)(k) or (k.1) of the Young Offenders Act, a youth sentence imposed under paragraph 42(2)(n), (o), (q) or (r) of the Youth Criminal Justice Act, and a sentence that results from the operation of subsection 743.5(1) or (2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_6.kind with
    | .definition => (if x.hasConsecutiveTermsInquiry then (if x.hasListedYouthDisposition then true else x.hasListedYouthSentence) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_6.Findings) : Prop :=
  (x.hasConsecutiveTermsInquiry = true) ∧ ((x.hasListedYouthDisposition = true) ∨ (x.hasListedYouthSentence = true))

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_6.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_6] <;> grind

end CC_718_3_6

namespace CC_718_3_7

structure Findings where
  p1 : Bool -- the court sentences an accused at the same time for more than one sexual offence committed against a child

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court sentences an accused at the same time for more than one sexual offence committed against a child" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_7.statement =
      "When a court sentences an accused at the same time for more than one sexual offence committed against a child, the court shall direct that a sentence of imprisonment it imposes for an offence under section 163.1 be served consecutively to a sentence of imprisonment it imposes for a sexual offence under another section of the Criminal Code committed against a child, and that a sentence of imprisonment it imposes for a sexual offence committed against a child, other than an offence under section 163.1, be served consecutively to a sentence of imprisonment it imposes for a sexual offence committed against another child other than an offence under section 163.1. Subsection 718.3(8) is repealed and carries no rule. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_7.kind with
    | .duty => CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_7.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingPrinciples.rule_CC_718_3_7, lookup] <;> grind

end CC_718_3_7

end CaLaw.Semantics.SentencingPrinciplesMeaning

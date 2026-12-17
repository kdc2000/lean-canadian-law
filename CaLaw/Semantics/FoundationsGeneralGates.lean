import CaLaw.Rules.FoundationsGeneral

/-! Scoped correspondence for cc-foundations-general. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.FoundationsGeneralGates
open CaLaw.Rules

namespace CC_2_AG

structure Findings where
  provincialProceeding : Bool
  federalCarveOut : Bool
  provincialAG : Bool
  provincialSolicitorGeneral : Bool
  lawfulDeputy : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG.statement =
      "In the Criminal Code, “Attorney General” means (a) with respect to proceedings to which this Act applies, the Attorney General or Solicitor General of the province in which those proceedings are taken, including his or her lawful deputy, or, if those proceedings are referred to in subsection 2.3(1), the Attorney General of Canada or the Attorney General or Solicitor General of the province in which those proceedings are taken, including the lawful deputy of any of them; (b) the Attorney General of Canada, including his or her lawful deputy, with respect to Yukon, the Northwest Territories and Nunavut, or proceedings commenced at the instance of the Government of Canada and conducted by or on behalf of that Government in respect of an offence under any Act of Parliament, other than this Act or the Canada Elections Act, or any regulation made under such an Act; and (c) the Director of Public Prosecutions appointed under subsection 3(1) of the Director of Public Prosecutions Act with respect to proceedings in relation to an offence under the Canada Elections Act." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG.kind with
    | .definition => (x.provincialAG || x.provincialSolicitorGeneral || x.lawfulDeputy) && x.provincialProceeding && !x.federalCarveOut
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_AG.Findings) : Prop :=
  (x.provincialProceeding = true) ∧ ¬ (x.federalCarveOut = true) ∧ ((x.provincialAG = true) ∨ (x.provincialSolicitorGeneral = true) ∨ (x.lawfulDeputy = true))

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_AG.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_AG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG] <;> grind

end CC_2_AG

namespace CC_2_CF

structure Findings where
  crownArmedForces : Bool
  raisedByCanada : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_CF.statement =
      "In the Criminal Code, “Canadian Forces” means the armed forces of Her Majesty raised by Canada." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_CF.kind with
    | .definition => x.raisedByCanada && x.crownArmedForces
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_CF.Findings) : Prop :=
  (x.crownArmedForces = true) ∧ (x.raisedByCanada = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_CF.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_CF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_CF] <;> grind

end CC_2_CF

namespace CC_2_CLP

structure Findings where
  conjugalCohabitation : Bool
  continuousYear : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_CLP.statement =
      "In the Criminal Code, “common-law partner”, in relation to an individual, means a person who is cohabiting with the individual in a conjugal relationship, having so cohabited for a period of at least one year." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_CLP.kind with
    | .definition => x.continuousYear && x.conjugalCohabitation
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_CLP.Findings) : Prop :=
  (x.conjugalCohabitation = true) ∧ (x.continuousYear = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_CLP.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_CLP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_CLP] <;> grind

end CC_2_CLP

namespace CC_2_PROP

structure Findings where
  realProperty : Bool
  personalProperty : Bool
  convertedProceeds : Bool
  listedPostalItem : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_PROP.statement =
      "In the Criminal Code, “property” includes (a) real and personal property of every description and deeds and instruments relating to or evidencing the title or right to property, or giving a right to recover or receive money or goods; (b) property originally in the possession or under the control of any person, and any property into or for which it has been converted or exchanged and anything acquired at any time by the conversion or exchange; and (c) any postal card, postage stamp or other stamp issued or prepared for issue under the authority of Parliament or the legislature of a province for the payment to the Crown or a corporate body of any fee, rate or duty, whether or not it is in the possession of the Crown or of any person." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_PROP.kind with
    | .definition => x.listedPostalItem || x.convertedProceeds || x.personalProperty || x.realProperty
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_PROP.Findings) : Prop :=
  (x.realProperty = true) ∨ (x.personalProperty = true) ∨ (x.convertedProceeds = true) ∨ (x.listedPostalItem = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_PROP.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_PROP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_PROP] <;> grind

end CC_2_PROP

namespace CC_2_VICTIM

structure Findings where
  actualOffenceAgainst : Bool
  allegedOffenceAgainst : Bool
  resultingHarm : Bool
  allegedResultingHarm : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_VICTIM.statement =
      "In the Criminal Code, “victim” means a person against whom an offence has been committed, or is alleged to have been committed, who has suffered, or is alleged to have suffered, physical or emotional harm, property damage or economic loss as the result of the commission or alleged commission of the offence; it also includes, for the purposes of sections 672.5, 722 and 745.63, a person who has suffered physical or emotional harm, property damage or economic loss as the result of the commission of an offence against any other person." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_VICTIM.kind with
    | .definition => (x.resultingHarm || x.allegedResultingHarm) && (x.actualOffenceAgainst || x.allegedOffenceAgainst)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_VICTIM.Findings) : Prop :=
  ((x.actualOffenceAgainst = true) ∨ (x.allegedOffenceAgainst = true)) ∧ ((x.resultingHarm = true) ∨ (x.allegedResultingHarm = true))

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_VICTIM.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_VICTIM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_VICTIM] <;> grind

end CC_2_VICTIM

namespace CC_2_VS

structure Findings where
  listedFinancialInstrument : Bool
  listedTitleDocument : Bool
  listedEvidenceOfRight : Bool

/-- Interpret the definition in 2 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_VS.statement =
      "In the Criminal Code, “valuable security” includes (a) an order, exchequer acquittance or other security that entitles or evidences the title of any person to a share or interest in a public stock or fund or in any fund of a body corporate, company or society, or to a deposit in a financial institution; (b) any debenture, deed, bond, bill, note, warrant, order or other security for money or for payment of money; (c) a document of title to lands or goods wherever situated; (d) a stamp or writing that secures or evidences title to or an interest in a chattel personal, or that evidences delivery of a chattel personal; and (e) a release, receipt, discharge or other instrument evidencing payment of money." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_VS.kind with
    | .definition => x.listedEvidenceOfRight || x.listedFinancialInstrument || x.listedTitleDocument
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_VS.Findings) : Prop :=
  (x.listedFinancialInstrument = true) ∨ (x.listedTitleDocument = true) ∨ (x.listedEvidenceOfRight = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_VS.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_VS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_VS] <;> grind

end CC_2_VS

namespace CC_2_1

structure Findings where
  listedFirearmsTerm : Bool
  meaningUnder84_1 : Bool

/-- Interpret the definition in 2.1 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_1.statement =
      "In this Act, the listed firearms terms (ammunition, antique firearm, automatic firearm, cartridge magazine, cross-bow, firearm part, handgun, imitation firearm, prohibited ammunition, prohibited device, prohibited firearm, prohibited weapon, replica firearm, restricted firearm and restricted weapon), and authorization, licence and registration certificate when used in relation to those words and expressions, have the same meaning as in subsection 84(1). A definition by cross-reference: the reference is recorded in this statement, per docs/rule-shape.md; the s. 84(1) definitions themselves are outside this block's scope and are a named gap." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_1.kind with
    | .definition => x.meaningUnder84_1 && x.listedFirearmsTerm
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_1.Findings) : Prop :=
  (x.listedFirearmsTerm = true) ∧ (x.meaningUnder84_1 = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_1] <;> grind

end CC_2_1

namespace CC_2_2_1

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .provisionInListedVictimSections = true) ∧ (x.facts.contains .victimDeadOrIncapable = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_1, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_2_2_1

namespace CC_2_2_2

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .isAccusedInRelationToOffence = true) ∨ (x.facts.contains .foundGuiltyOfOffence = true) ∨ (x.facts.contains .foundNotCriminallyResponsibleMentalDisorder = true) ∨ (x.facts.contains .foundUnfitToStandTrial = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_2, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_2_2_2

namespace CC_2_3_1

structure Findings where
  listedProceeding : Bool
  terrorismProceeding : Bool
  otherEnumeratedProceeding : Bool

/-- Interpret the definition in 2.3(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_1.statement =
      "The proceedings for the purposes of paragraph (a) of the definition Attorney General in section 2 are: (a) proceedings in relation to the listed offences under ss. 7(2.01), (2.3), (2.31), (2.35) or (2.36) or ss. 57, 58, 83.12, 103, 104, 121.1, 380, 382, 382.1, 391, 400, 424.1, 431.1, 467.11 or 467.111, or in relation to any terrorism offence; (b) proceedings in relation to an offence against a member of United Nations personnel or associated personnel under sections 235, 236, 266 to 269, 269.1, 271 to 273, 279 or 279.1; (c) proceedings in relation to an offence referred to in s. 7(3.71), or a paragraph 83.01(1)(a) terrorist activity offence committed outside Canada and deemed committed in Canada under the listed s. 7 subsections; (d) proceedings in relation to an offence whose act or omission is a paragraph 83.01(1)(b) terrorist activity committed outside Canada and deemed committed in Canada under s. 7(3.74) or (3.75); (e) a proceeding in relation to a s. 811 offence arising out of a breach of a recognizance made under s. 810.01 or 810.011, if the Attorney General has given consent to the information referred to in those sections; and (f) proceedings under ss. 83.13, 83.14, 83.222, 83.223 or 83.3. The deemings in paragraphs (c) and (d) are s. 7's deemings, incorporated here by reference; one deeming edge records the paragraph (c) incorporation. External gaps: 'terrorism offence', 'terrorist activity', 'United Nations personnel' and 'associated personnel' are s. 2 terms used here and not encoded in this slice." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_1.kind with
    | .definition => x.otherEnumeratedProceeding || x.terrorismProceeding || x.listedProceeding
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_3_1.Findings) : Prop :=
  (x.listedProceeding = true) ∨ (x.terrorismProceeding = true) ∨ (x.otherEnumeratedProceeding = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_2_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_2_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_1] <;> grind

end CC_2_3_1

namespace CC_2_3_2

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .proceedingArisesFromRelatedConduct = true) ∨ (x.facts.contains .proceedingArisesFromActThatWouldBeOffenceInCanada = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_2, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_2_3_2

namespace CC_2_3_3

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .subjectToDppAct = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_3, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_2_3_3

namespace CC_3

structure Findings where
  provisionReference : Bool
  parentheticalDescription : Bool

/-- Interpret the definition in 3 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_3.statement =
      "Where, in any provision of this Act, a reference to another provision of this Act or a provision of any other Act is followed by words in parenthesis that are or purport to be descriptive of the subject-matter of the provision referred to, the words in parenthesis form no part of the provision in which they occur but shall be deemed to have been inserted for convenience of reference only. A construction rule, carried as a definition under docs/rule-shape.md; the deeming is carried as an override edge." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_3.kind with
    | .definition => x.parentheticalDescription && x.provisionReference
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_3.Findings) : Prop :=
  (x.provisionReference = true) ∧ (x.parentheticalDescription = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_3.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_3] <;> grind

end CC_3

namespace CC_3_1_1

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  ¬ (x.facts.contains .otherwiseProvidedOrOrdered = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_1, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_3_1_1

namespace CC_3_1_2

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  ¬ (x.facts.contains .otherwiseProvidedOrOrdered = true) ∧ (x.facts.contains .doneFromBenchAndReducedToWriting = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_2, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_3_1_2

namespace CC_4_1

structure Findings where
  postalCardOrStamp : Bool
  coveredByPropertyParagraphC : Bool

/-- Interpret the definition in 4(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_1.statement =
      "For the purposes of this Act, a postal card or stamp referred to in paragraph (c) of the definition property in section 2 shall be deemed to be a chattel and to be equal in value to the amount of the postage, rate or duty expressed on its face. The deeming is carried as an override edge, per docs/rule-shape.md." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_1.kind with
    | .definition => x.coveredByPropertyParagraphC && x.postalCardOrStamp
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_1.Findings) : Prop :=
  (x.postalCardOrStamp = true) ∧ (x.coveredByPropertyParagraphC = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_1] <;> grind

end CC_4_1

namespace CC_4_2

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .valueOfValuableSecurityIsMaterial = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_4_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_4_2, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_4_2

namespace CC_4_3

structure Findings where
  personalPossession : Bool
  knowledge : Bool
  custodyByAnother : Bool
  placeForUseOrBenefit : Bool
  jointKnowingConsent : Bool

/-- Interpret the definition in 4(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_3.statement =
      "For the purposes of this Act, (a) a person has anything in possession when he has it in his personal possession or knowingly has it in the actual possession or custody of another person, or has it in any place, whether or not that place belongs to or is occupied by him, for the use or benefit of himself or of another person; and (b) where one of two or more persons, with the knowledge and consent of the rest, has anything in his custody or possession, it shall be deemed to be in the custody and possession of each and all of them. The term 'possession' is defined by this provision itself; the joint-custody deeming is carried as an override edge, per docs/rule-shape.md." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_3.kind with
    | .definition => x.jointKnowingConsent || x.personalPossession || (x.knowledge && x.custodyByAnother) || (x.knowledge && x.placeForUseOrBenefit)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_3.Findings) : Prop :=
  (x.personalPossession = true) ∨ ((x.knowledge = true) ∧ ((x.custodyByAnother = true) ∨ (x.placeForUseOrBenefit = true))) ∨ (x.jointKnowingConsent = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_3.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_3] <;> grind

end CC_4_3

namespace CC_4_4

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .offenceRelatesToSubjectDealtWithInAnotherAct = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_4_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_4_4, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_4_4

namespace CC_4_5

structure Findings where
  penetration : Bool
  moreThanSlight : Bool

/-- Interpret the definition in 4(5) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_5.statement =
      "For the purposes of this Act, sexual intercourse is complete on penetration to even the slightest degree, notwithstanding that seed is not emitted. The term 'sexual intercourse' is defined by this provision itself. The 'notwithstanding' is concessive over a fact (non-emission), not over a provision, and is carried as a fact-based notwithstanding edge, on the precedent of CC-23.1-FGC in cc-parties-defences. Bilingual note: the French text is concessive without the override word ('bien qu'il n'y ait pas émission de semence'); the effect is the same, and the English text is encoded." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_5.kind with
    | .definition => x.penetration
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_5.Findings) : Prop :=
  (x.penetration = true) ∧ ((x.moreThanSlight = true) ∨ ¬ (x.moreThanSlight = true))

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_5.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_5] <;> grind

end CC_4_5

namespace CC_4_6

structure Findings where
  claimedServiceOrNotice : Bool
  swornOral : Bool
  affidavit : Bool
  solemnDeclaration : Bool
  peaceOfficer : Bool
  certifiedWriting : Bool

/-- Interpret the permission in 4(6) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_6.statement =
      "For the purposes of this Act, the service of any document and the giving or sending of any notice may be proved (a) by oral evidence given under oath by, or by the affidavit or solemn declaration of, the person claiming to have served, given or sent it; or (b) in the case of a peace officer, by a statement in writing certifying that the document was served or the notice was given or sent by the peace officer, and such a statement is deemed to be a statement made under oath. The deeming is carried as an override edge, per docs/rule-shape.md. External gap: 'peace officer' is an s. 2 term used here and not encoded in this slice (slated for cc-authority-peace-officers)." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_6.kind with
    | .permission => (x.swornOral || x.affidavit || x.solemnDeclaration || (x.certifiedWriting && x.peaceOfficer)) && x.claimedServiceOrNotice
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_6.Findings) : Prop :=
  (x.claimedServiceOrNotice = true) ∧ ((x.swornOral = true) ∨ (x.affidavit = true) ∨ (x.solemnDeclaration = true) ∨ ((x.peaceOfficer = true) ∧ (x.certifiedWriting = true)))

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_6.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_6] <;> grind

end CC_4_6

namespace CC_4_61

structure Findings where
  documentService : Bool
  conformsToProvincialOffenceLaw : Bool

/-- Interpret the permission in 4(6.1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_61.statement =
      "Despite subsection 4(6), the service of documents may be proved in accordance with the laws of a province relating to offences created by the laws of that province." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_61.kind with
    | .permission => x.conformsToProvincialOffenceLaw && x.documentService
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_61.Findings) : Prop :=
  (x.documentService = true) ∧ (x.conformsToProvincialOffenceLaw = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_61.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_61.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_61] <;> grind

end CC_4_61

namespace CC_4_7

structure Findings where
  apparentSignatory : Bool
  affidavit : Bool
  declaration : Bool
  writtenStatement : Bool
  proofIssue : Bool

/-- Interpret the power in 4(7) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_7.statement =
      "Despite subsections 4(6) and 4(6.1), the court may require the person who appears to have signed an affidavit, a solemn declaration or a statement in accordance with that subsection to appear before it for examination or cross-examination in respect of the issue of proof of service or of the giving or sending of any notice." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_7.kind with
    | .power => x.proofIssue && (x.affidavit || x.declaration || x.writtenStatement) && x.apparentSignatory
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_7.Findings) : Prop :=
  (x.apparentSignatory = true) ∧ ((x.affidavit = true) ∨ (x.declaration = true) ∨ (x.writtenStatement = true)) ∧ (x.proofIssue = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_7.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_7] <;> grind

end CC_4_7

namespace CC_4_8

structure Findings where
  expressCommunication : Bool
  impliedCommunication : Bool
  meansSpecified : Bool

/-- Interpret the definition in 4(8) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_4_8.statement =
      "For greater certainty, for the purposes of this Act, if the elements of an offence contain an explicit or implicit element of communication without specifying the means of communication, the communication may also be made by a means of telecommunication." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_4_8.kind with
    | .definition => !x.meansSpecified && (x.expressCommunication || x.impliedCommunication)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_8.Findings) : Prop :=
  ((x.expressCommunication = true) ∨ (x.impliedCommunication = true)) ∧ ¬ (x.meansSpecified = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_4_8.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_4_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_4_8] <;> grind

end CC_4_8

namespace CC_5

structure Findings where
  lawGovernsCanadianForces : Bool
  proposedCodeDisplacement : Bool

/-- Interpret the saving in 5 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_5.statement =
      "Nothing in this Act affects any law relating to the government of the Canadian Forces. A saving: the provision preserves the Canadian Forces law from this Act, carried with an exception edge naming the preserved law, per docs/rule-shape.md. Bilingual note: the French text preserves laws 'relatives à l'administration des Forces canadiennes' (administration) where the English text says 'relating to the government of the Canadian Forces'; the meaning is shared, and the English text is encoded." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_5.kind with
    | .saving => x.proposedCodeDisplacement && x.lawGovernsCanadianForces
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_5.Findings) : Prop :=
  (x.lawGovernsCanadianForces = true) ∧ (x.proposedCodeDisplacement = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_5.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_5] <;> grind

end CC_5

namespace CC_6_1

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .enactmentCreatesOffenceAndAuthorizesPunishment = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_6_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_6_1, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_6_1

namespace CC_6_1B

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .enactmentCreatesOffenceAndAuthorizesPunishment = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_6_1B x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_6_1B, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_6_1B

namespace CC_6_2

structure Findings where
  outsideCanada : Bool
  parliamentaryException : Bool
  conviction : Bool
  discharge730 : Bool

/-- Interpret the prohibition in 6(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_6_2.statement =
      "Subject to this Act or any other Act of Parliament, no person shall be convicted or discharged under section 730 of an offence committed outside Canada. Bilingual note: the French text reads 'sous réserve des autres dispositions de la présente loi ou de toute autre loi fédérale' (the other provisions of this Act or any other federal Act) where the English text reads 'Subject to this Act or any other Act of Parliament'; the subordinating effect is the same, and the English text is encoded." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_6_2.kind with
    | .prohibition => (x.conviction || x.discharge730) && !x.parliamentaryException && x.outsideCanada
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_6_2.Findings) : Prop :=
  (x.outsideCanada = true) ∧ ¬ (x.parliamentaryException = true) ∧ ((x.conviction = true) ∨ (x.discharge730 = true))

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_6_2] <;> grind

end CC_6_2

namespace CC_6_3

structure Findings where
  federalAct : Bool
  provincialPartXXVIIAct : Bool
  regulationUnderThatProvinceAct : Bool

/-- Interpret the definition in 6(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_6_3.statement =
      "In section 6, “enactment” means (a) an Act of Parliament, or (b) an Act of the legislature of a province that creates an offence to which Part XXVII applies, or any regulation made thereunder. The term is defined by this provision itself, for section 6 only. Bilingual escalation: the French text of paragraph (a) includes a regulation made under a federal Act within 'disposition' ('une loi fédérale ou un règlement d'application de celle-ci'), where the English paragraph (a) names an Act of Parliament only and puts the regulation limb in paragraph (b), for provincial Acts. A federal regulation is an enactment for s. 6 on the French text and not on the English text; the English text is encoded and the divergence is marked pending adjudication." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_6_3.kind with
    | .definition => x.regulationUnderThatProvinceAct || x.provincialPartXXVIIAct || x.federalAct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_6_3.Findings) : Prop :=
  (x.federalAct = true) ∨ (x.provincialPartXXVIIAct = true) ∨ (x.regulationUnderThatProvinceAct = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_6_3.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_6_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_6_3] <;> grind

end CC_6_3

/-- The French text also reaches regulations made under a federal Act.
    This witness describes the discrepancy without choosing a legal resolution. -/
def frenchReading (x : CC_6_3.Findings) (federalRegulation : Bool) : Prop :=
  CC_6_3.reference x ∨ federalRegulation = true

theorem federalRegulationGap :
    frenchReading ⟨false, false, false⟩ true ∧
    CC_6_3.evaluate ⟨false, false, false⟩ = false := by
  simp [frenchReading, CC_6_3.evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_6_3]

namespace CC_10_1

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .summaryContemptInFaceOfCourt = true) ∧ (x.facts.contains .punishmentImposed = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_10_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_10_1, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_10_1

namespace CC_10_2

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .summaryContemptNotInFaceOfCourt = true) ∧ (x.facts.contains .punishmentImposed = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_10_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_10_2, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_10_2

namespace CC_10_3

structure Findings where
  section10Appeal : Bool
  provinceOfProceedings : Bool

/-- Interpret the applicationGate in 10(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_10_3.statement =
      "An appeal under section 10 lies to the court of appeal of the province in which the proceedings take place, and, for the purposes of section 10, the provisions of Part XXI apply, with such modifications as the circumstances require. The provision gates the application of Part XXI to a s. 10 appeal and is carried as an applicationGate, per docs/rule-shape.md, with the gate carried as the exception edge. External gap: 'court of appeal' is an s. 2 term used here and not encoded in this slice." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_10_3.kind with
    | .applicationGate => x.provinceOfProceedings && x.section10Appeal
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_10_3.Findings) : Prop :=
  (x.section10Appeal = true) ∧ (x.provinceOfProceedings = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_10_3.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_10_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_10_3] <;> grind

end CC_10_3

namespace CC_11

structure Findings where
  civilRemedy : Bool
  criminalOffence : Bool
  soleGroundForSuspension : Bool

/-- Interpret the saving in 11 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_11.statement =
      "No civil remedy for an act or omission is suspended or affected by reason that the act or omission is a criminal offence. A saving: the provision preserves the civil remedy from the criminal character of the act, carried with an exception edge naming the preserved remedy, per docs/rule-shape.md." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_11.kind with
    | .saving => x.soleGroundForSuspension && x.criminalOffence && x.civilRemedy
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_11.Findings) : Prop :=
  (x.civilRemedy = true) ∧ (x.criminalOffence = true) ∧ (x.soleGroundForSuspension = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_11.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_11] <;> grind

end CC_11

namespace CC_12

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .offenceUnderMoreThanOneAct = true) ∧ ¬ (x.facts.contains .contraryIntentionAppears = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_12 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_12, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_12

namespace CC_14

structure Findings where
  consentToInflictedDeath : Bool
  maidCarveOut : Bool

/-- Interpret the prohibition in 14 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_14.statement =
      "No person is entitled to consent to have death inflicted on them, and such consent does not affect the criminal responsibility of any person who inflicts death on the person who gave consent." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_14.kind with
    | .prohibition => !x.maidCarveOut && x.consentToInflictedDeath
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_14.Findings) : Prop :=
  (x.consentToInflictedDeath = true) ∧ ¬ (x.maidCarveOut = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_14.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_14.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_14] <;> grind

end CC_14

namespace CC_15

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .actInObedienceToDeFactoSovereignLaws = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_15 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_15, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_15

namespace CC_16_1

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .sufferingFromMentalDisorder = true) ∧ ((x.facts.contains .incapableOfAppreciatingNatureAndQuality = true) ∨ (x.facts.contains .incapableOfKnowingActWasWrong = true))

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_16_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_16_1, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_16_1

namespace CC_16_2

structure Findings where
  exemptionIssue : Bool
  contraryOnBalance : Bool

/-- Interpret the definition in 16(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_16_2.statement =
      "Every person is presumed not to suffer from a mental disorder so as to be exempt from criminal responsibility by virtue of subsection 16(1), until the contrary is proved on the balance of probabilities. The presumption is carried as a definition under the convention in docs/rule-shape.md that the definition kind also carries principle statements; no separate presumption kind exists. 'Mental disorder' is encoded in pilot-cc (CC-2-MD) and relied on, not duplicated." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_16_2.kind with
    | .definition => !x.contraryOnBalance && x.exemptionIssue
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_16_2.Findings) : Prop :=
  (x.exemptionIssue = true) ∧ ¬ (x.contraryOnBalance = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_16_2.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_16_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_16_2] <;> grind

end CC_16_2

namespace CC_16_3

structure Findings where
  disorderExemptionRaised : Bool
  partyRaisesIssue : Bool

/-- Interpret the definition in 16(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_16_3.statement =
      "The burden of proof that an accused was suffering from a mental disorder so as to be exempt from criminal responsibility is on the party that raises the issue. The actor departs from the definition-rule convention ('the Act') because the provision itself assigns the burden to the party that raises the issue. The burden allocation is carried as a definition under the convention in docs/rule-shape.md that the definition kind also carries principle statements; no separate burden kind exists. 'Mental disorder' is encoded in pilot-cc (CC-2-MD) and relied on, not duplicated." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_16_3.kind with
    | .definition => x.partyRaisesIssue && x.disorderExemptionRaised
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_16_3.Findings) : Prop :=
  (x.disorderExemptionRaised = true) ∧ (x.partyRaisesIssue = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_16_3.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_16_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_16_3] <;> grind

end CC_16_3

namespace CC_17

def reference (x : CaLaw.Rules.CcFgCase) : Prop :=
  (x.facts.contains .compulsionByThreatsFromPresentPerson = true) ∧ (x.facts.contains .believesThreatsWillBeCarriedOut = true) ∧ ¬ (x.facts.contains .partyToConspiracyOrAssociationSubjectToCompulsion = true) ∧ ¬ (x.facts.contains .offenceIsExcludedFromS17 = true)

theorem correct (x : CaLaw.Rules.CcFgCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_17 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcFgCond, CaLaw.Rules.FoundationsGeneral.rule_CC_17, evalCcFgCond, ccFgFactHolds] <;> grind

end CC_17

namespace CC_18

structure Findings where
  married : Bool
  offenceCommitted : Bool
  inferenceFromMarriageAlone : Bool

/-- Interpret the definition in 18 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_18.statement =
      "No presumption arises that a married person who commits an offence does so under compulsion by reason only that the offence is committed in the presence of the spouse of that married person. The presumption-negating rule is carried as a definition under the convention in docs/rule-shape.md that the definition kind also carries principle statements; no separate presumption kind exists. External gap: 'spouse' has no s. 2 definition and is not encoded." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_18.kind with
    | .definition => x.inferenceFromMarriageAlone && x.married && x.offenceCommitted
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_18.Findings) : Prop :=
  (x.married = true) ∧ (x.offenceCommitted = true) ∧ (x.inferenceFromMarriageAlone = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_18.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_18.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_18] <;> grind

end CC_18

namespace CC_20

structure Findings where
  codeAuthorised : Bool
  listedInstrument : Bool
  holiday : Bool

/-- Interpret the permission in 20 on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FoundationsGeneral.rule_CC_20.statement =
      "A warrant, summons, appearance notice, undertaking, release order or recognizance that is authorized by this Act may be executed, issued, given or entered into, as the case may be, on a holiday. External gaps: 'holiday' is defined in the Interpretation Act, not in this Act; 'appearance notice', 'release order', 'summons', 'undertaking' and 'recognizance' are s. 2 terms used here and not encoded in this slice." then
    match CaLaw.Rules.FoundationsGeneral.rule_CC_20.kind with
    | .permission => x.holiday && x.listedInstrument && x.codeAuthorised
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FoundationsGeneralGates.CC_20.Findings) : Prop :=
  (x.codeAuthorised = true) ∧ (x.listedInstrument = true) ∧ (x.holiday = true)

theorem correct (x : CaLaw.Semantics.FoundationsGeneralGates.CC_20.Findings) :
    reference x ↔ CaLaw.Semantics.FoundationsGeneralGates.CC_20.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FoundationsGeneral.rule_CC_20] <;> grind

end CC_20

end CaLaw.Semantics.FoundationsGeneralGates

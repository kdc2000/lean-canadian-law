import CaLaw.Rules.TheftRobbery

/-! cc-theft-robbery. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.TheftRobberyMeaning
open CaLaw.Rules

namespace CC_321_BREAK

structure Findings where
  hasBreakPart : Bool
  hasOpenClosure : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_BREAK.statement =
      "In Part IX, 'break' means (a) to break any part, internal or external, or (b) to open any thing that is used or intended to be used to close or to cover an internal or external opening." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_BREAK.kind with
    | .definition => (if x.hasBreakPart then true else x.hasOpenClosure)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_BREAK.Findings) : Prop :=
  ((x.hasBreakPart = true) ∨ (x.hasOpenClosure = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_BREAK.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_BREAK.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_BREAK] <;> grind

end CC_321_BREAK

namespace CC_321_CREDIT_CARD

structure Findings where
  hasCardOrOtherDevice : Bool
  hasIssuedOrDistributed : Bool
  hasQualifyingCreditPurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_CREDIT_CARD.statement =
      "In Part IX, 'credit card' means any card, plate, coupon book or other device issued or otherwise distributed for the purpose of being used (a) on presentation to obtain, on credit, money, goods, services or any other thing of value, or (b) in an automated teller machine, a remote service unit or a similar automated banking device to obtain any of the services offered through the machine, unit or device." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_CREDIT_CARD.kind with
    | .definition => (if (if x.hasCardOrOtherDevice then x.hasIssuedOrDistributed else false) then x.hasQualifyingCreditPurpose else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_CREDIT_CARD.Findings) : Prop :=
  (x.hasCardOrOtherDevice = true) ∧ (x.hasIssuedOrDistributed = true) ∧ (x.hasQualifyingCreditPurpose = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_CREDIT_CARD.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_CREDIT_CARD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_CREDIT_CARD] <;> grind

end CC_321_CREDIT_CARD

namespace CC_321_DOCUMENT

structure Findings where
  hasMarkedMaterial : Bool
  hasCapableOfEvidentiaryUse : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_DOCUMENT.statement =
      "In Part IX, 'document' means any paper, parchment or other material on which is recorded or marked anything that is capable of being read or understood by a person, computer system or other device, and includes a credit card, but does not include trademarks on articles of commerce or inscriptions on stone or metal or other like material." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_DOCUMENT.kind with
    | .definition => (if x.hasMarkedMaterial then x.hasCapableOfEvidentiaryUse else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_DOCUMENT.Findings) : Prop :=
  (x.hasMarkedMaterial = true) ∧ (x.hasCapableOfEvidentiaryUse = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_DOCUMENT.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_DOCUMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_DOCUMENT] <;> grind

end CC_321_DOCUMENT

namespace CC_321_EXCHEQUER_BILL

structure Findings where
  hasListedSecurity : Bool
  hasIssuedOrGuaranteedByCrown : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_EXCHEQUER_BILL.statement =
      "In Part IX, 'exchequer bill' means a bank-note, bond, note, debenture or security that is issued or guaranteed by Her Majesty under the authority of Parliament or the legislature of a province." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_EXCHEQUER_BILL.kind with
    | .definition => (if x.hasListedSecurity then x.hasIssuedOrGuaranteedByCrown else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL.Findings) : Prop :=
  (x.hasListedSecurity = true) ∧ (x.hasIssuedOrGuaranteedByCrown = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_EXCHEQUER_BILL] <;> grind

end CC_321_EXCHEQUER_BILL

namespace CC_321_EXCHEQUER_BILL_PAPER

structure Findings where
  hasPaper : Bool
  hasUsedForExchequerBills : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_EXCHEQUER_BILL_PAPER.statement =
      "In Part IX, 'exchequer bill paper' means paper that is used to manufacture exchequer bills." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_EXCHEQUER_BILL_PAPER.kind with
    | .definition => (if x.hasPaper then x.hasUsedForExchequerBills else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL_PAPER.Findings) : Prop :=
  (x.hasPaper = true) ∧ (x.hasUsedForExchequerBills = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL_PAPER.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL_PAPER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_EXCHEQUER_BILL_PAPER] <;> grind

end CC_321_EXCHEQUER_BILL_PAPER

namespace CC_321_FALSE_DOCUMENT

structure Findings where
  hasDocument : Bool
  hasFalseAttribution : Bool
  hasFalseTimeOrPlace : Bool
  hasUnauthorizedMaterialAlteration : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_FALSE_DOCUMENT.statement =
      "In Part IX, a 'false document' is a document (a) the whole or a material part of which purports to be made by or on behalf of a person who did not make it or authorize it to be made, or who did not in fact exist, (b) that is made by or on behalf of the person who purports to make it but is false in some material particular, or (c) that is made in the name of an existing person, by them or under their authority, with a fraudulent intention that it should pass as being made by a person, real or fictitious, other than the person who makes it or under whose authority it is made." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_FALSE_DOCUMENT.kind with
    | .definition => (if x.hasDocument then (if (if x.hasFalseAttribution then true else x.hasFalseTimeOrPlace) then true else x.hasUnauthorizedMaterialAlteration) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_FALSE_DOCUMENT.Findings) : Prop :=
  (x.hasDocument = true) ∧ ((x.hasFalseAttribution = true) ∨ (x.hasFalseTimeOrPlace = true) ∨ (x.hasUnauthorizedMaterialAlteration = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_FALSE_DOCUMENT.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_FALSE_DOCUMENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_FALSE_DOCUMENT] <;> grind

end CC_321_FALSE_DOCUMENT

namespace CC_321_REVENUE_PAPER

structure Findings where
  hasPaper : Bool
  hasStampLicenceOrPermitUse : Bool
  hasRevenuePurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_321_REVENUE_PAPER.statement =
      "In Part IX, 'revenue paper' means paper that is used to make stamps, licences or permits or for any purpose connected with the public revenue." then
    match CaLaw.Rules.TheftRobbery.rule_CC_321_REVENUE_PAPER.kind with
    | .definition => (if x.hasPaper then (if x.hasStampLicenceOrPermitUse then true else x.hasRevenuePurpose) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_REVENUE_PAPER.Findings) : Prop :=
  (x.hasPaper = true) ∧ ((x.hasStampLicenceOrPermitUse = true) ∨ (x.hasRevenuePurpose = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_321_REVENUE_PAPER.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_321_REVENUE_PAPER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_321_REVENUE_PAPER] <;> grind

end CC_321_REVENUE_PAPER

namespace CC_322_1

structure Findings where
  p1 : Bool -- the taking or conversion is fraudulent and without colour of right
  p2 : Bool -- the thing taken or converted is anything, whether animate or inanimate
  p3 : Bool -- the taking or conversion is with intent to deprive the owner or a person with a special property or interest, temporarily or absolutely, or to pledge or deposit the thing as security, or to part with it under a return condition the person may be unable to perform, or to deal with it so it cannot be restored in its condition at the time it was taken or converted

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the taking or conversion is fraudulent and without colour of right" then x.p1 else
  if label = "the thing taken or converted is anything, whether animate or inanimate" then x.p2 else
  if label = "the taking or conversion is with intent to deprive the owner or a person with a special property or interest, temporarily or absolutely, or to pledge or deposit the thing as security, or to part with it under a return condition the person may be unable to perform, or to deal with it so it cannot be restored in its condition at the time it was taken or converted" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_322_1.statement =
      "Every one commits theft who fraudulently and without colour of right takes, or fraudulently and without colour of right converts to their use or to the use of another person, anything, whether animate or inanimate, with intent (a) to deprive, temporarily or absolutely, the owner of it, or a person who has a special property or interest in it, of the thing or of their property or interest in it; (b) to pledge it or deposit it as security; (c) to part with it under a condition with respect to its return that the person who parts with it may be unable to perform; or (d) to deal with it in such a manner that it cannot be restored in the condition in which it was at the time it was taken or converted. External gaps: 'colour of right' and fraudulent intent are case-law territory. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_322_1.kind with
    | .prohibition => CaLaw.Rules.TheftRobbery.rule_CC_322_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_322_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_322_1, lookup] <;> grind

end CC_322_1

namespace CC_322_2

structure Findings where
  p1 : Bool -- with intent to steal anything, the person moves it or causes it to move or to be moved, or begins to cause it to become movable

def lookup (x : Findings) (label : String) : Bool :=
  if label = "with intent to steal anything, the person moves it or causes it to move or to be moved, or begins to cause it to become movable" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_322_2.statement =
      "A person commits theft when, with intent to steal anything, they move it or cause it to move or to be moved, or begin to cause it to become movable (the time when theft is completed). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_322_2.kind with
    | .definition => CaLaw.Rules.TheftRobbery.rule_CC_322_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_322_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_322_2, lookup] <;> grind

end CC_322_2

namespace CC_322_3

structure Findings where
  hasTakingOrConversion : Bool
  hasSecrecy : Bool
  hasAttemptedConcealment : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_322_3.statement =
      "A taking or conversion of anything may be fraudulent notwithstanding that it is effected without secrecy or attempt at concealment." then
    match CaLaw.Rules.TheftRobbery.rule_CC_322_3.kind with
    | .definition => (if (if x.hasTakingOrConversion then (!x.hasSecrecy) else false) then (!x.hasAttemptedConcealment) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_3.Findings) : Prop :=
  (x.hasTakingOrConversion = true) ∧ ¬ (x.hasSecrecy = true) ∧ ¬ (x.hasAttemptedConcealment = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_322_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_322_3] <;> grind

end CC_322_3

namespace CC_322_4

structure Findings where
  hasConversion : Bool
  hasPurposeOfTakingQuestion : Bool
  hasLawfulPossessionQuestion : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_322_4.statement =
      "For the purposes of the Criminal Code, the question whether anything that is converted is taken for the purpose of conversion, or whether it is, at the time it is converted, in the lawful possession of the person who converts it, is not material." then
    match CaLaw.Rules.TheftRobbery.rule_CC_322_4.kind with
    | .definition => (if x.hasConversion then (if x.hasPurposeOfTakingQuestion then true else x.hasLawfulPossessionQuestion) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_4.Findings) : Prop :=
  (x.hasConversion = true) ∧ ((x.hasPurposeOfTakingQuestion = true) ∨ (x.hasLawfulPossessionQuestion = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_322_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_322_4] <;> grind

end CC_322_4

namespace CC_322_5

structure Findings where
  p1 : Bool -- the person has a wild living creature in captivity

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person has a wild living creature in captivity" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_322_5.statement =
      "For the purposes of s. 322, a person who has a wild living creature in captivity is deemed to have a special property or interest in it while it is in captivity and after it has escaped from captivity. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_322_5.kind with
    | .definition => CaLaw.Rules.TheftRobbery.rule_CC_322_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_322_5.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_322_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_322_5, lookup] <;> grind

end CC_322_5

namespace CC_333_1_1

structure Findings where
  p1 : Bool -- the person commits theft
  p2 : Bool -- the property stolen is a motor vehicle

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits theft" then x.p1 else
  if label = "the property stolen is a motor vehicle" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_333_1_1.statement =
      "Everyone who commits theft is, if the property stolen is a motor vehicle, guilty of an offence and liable (a) on proceedings by way of indictment, to imprisonment for not more than 10 years, and to a minimum punishment of imprisonment for six months in the case of a third or subsequent offence under this subsection; or (b) on summary conviction, to imprisonment for not more than two years less a day. This mixed-unit duration is recorded in prose. External gap: 'motor vehicle' (s. 2, cc-foundations). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_333_1_1.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_333_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_333_1_1, lookup] <;> grind

end CC_333_1_1

namespace CC_333_1_2

structure Findings where
  hasThirdOrSubsequentInquiry : Bool
  hasPriorQualifyingConviction : Bool
  hasIndictment : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_333_1_2.statement =
      "For the purpose of determining whether a convicted person has committed a third or subsequent offence under s. 333.1(1), an offence for which the person was previously convicted is considered to be an earlier offence whether it was prosecuted by indictment or by way of summary conviction proceedings." then
    match CaLaw.Rules.TheftRobbery.rule_CC_333_1_2.kind with
    | .definition => (if (if x.hasThirdOrSubsequentInquiry then x.hasPriorQualifyingConviction else false) then (if x.hasIndictment then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_2.Findings) : Prop :=
  (x.hasThirdOrSubsequentInquiry = true) ∧ (x.hasPriorQualifyingConviction = true) ∧ ((x.hasIndictment = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_333_1_2] <;> grind

end CC_333_1_2

namespace CC_333_1_3

structure Findings where
  p1 : Bool -- the person commits theft of a motor vehicle
  p2 : Bool -- in the commission of the theft, violence against a person is used, threatened or attempted

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits theft of a motor vehicle" then x.p1 else
  if label = "in the commission of the theft, violence against a person is used, threatened or attempted" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_333_1_3.statement =
      "Everyone who commits theft in the commission of which violence against a person is used, threatened or attempted is, if the property stolen is a motor vehicle, guilty of an indictable offence and liable to imprisonment for a term not exceeding 14 years. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_333_1_3.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_333_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_333_1_3, lookup] <;> grind

end CC_333_1_3

namespace CC_333_1_4

structure Findings where
  p1 : Bool -- the person commits theft of a motor vehicle
  p2 : Bool -- the theft is for the benefit of, at the direction of or in association with a criminal organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits theft of a motor vehicle" then x.p1 else
  if label = "the theft is for the benefit of, at the direction of or in association with a criminal organization" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_333_1_4.statement =
      "Everyone who commits theft for the benefit of, at the direction of or in association with a criminal organization is, if the property stolen is a motor vehicle, guilty of an indictable offence and liable to imprisonment for a term not exceeding 14 years. External gap: 'criminal organization' (s. 467.1, outside this block). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_333_1_4.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_333_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_333_1_4, lookup] <;> grind

end CC_333_1_4

namespace CC_334_A

structure Findings where
  p1 : Bool -- the person commits theft
  p2 : Bool -- the property stolen is a testamentary instrument or the value of what is stolen is more than $5,000

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits theft" then x.p1 else
  if label = "the property stolen is a testamentary instrument or the value of what is stolen is more than $5,000" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_334_A.statement =
      "Except where otherwise provided by law, every one who commits theft, if the property stolen is a testamentary instrument or the value of what is stolen is more than $5,000, is guilty of (i) an indictable offence and liable to imprisonment for not more than 10 years, or (ii) an offence punishable on summary conviction. External gap: 'testamentary instrument' (s. 2, cc-foundations). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_334_A.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_334_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_334_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_334_A.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_334_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_334_A, lookup] <;> grind

end CC_334_A

namespace CC_334_B

structure Findings where
  p1 : Bool -- the person commits theft
  p2 : Bool -- the value of what is stolen is not more than $5,000

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits theft" then x.p1 else
  if label = "the value of what is stolen is not more than $5,000" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_334_B.statement =
      "Except where otherwise provided by law, every one who commits theft, if the value of what is stolen is not more than $5,000, is guilty (i) of an indictable offence and liable to imprisonment for a term not exceeding two years, or (ii) of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_334_B.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_334_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_334_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_334_B.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_334_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_334_B, lookup] <;> grind

end CC_334_B

namespace CC_343

structure Findings where
  p1 : Bool -- any one of: (a) the person steals and, to extort what is stolen or to prevent or overcome resistance to the stealing, uses violence or threats of violence to a person or property; (b) the person steals from a person and, at the time of stealing or immediately before or immediately thereafter, wounds, beats, strikes or uses personal violence to that person; (c) the person assaults a person with intent to steal from them; or (d) the person steals from a person while armed with an offensive weapon or imitation of one

def lookup (x : Findings) (label : String) : Bool :=
  if label = "any one of: (a) the person steals and, to extort what is stolen or to prevent or overcome resistance to the stealing, uses violence or threats of violence to a person or property; (b) the person steals from a person and, at the time of stealing or immediately before or immediately thereafter, wounds, beats, strikes or uses personal violence to that person; (c) the person assaults a person with intent to steal from them; or (d) the person steals from a person while armed with an offensive weapon or imitation of one" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_343.statement =
      "Every one commits robbery who (a) steals, and for the purpose of extorting whatever is stolen or to prevent or overcome resistance to the stealing, uses violence or threats of violence to a person or property; (b) steals from any person and, at the time they steal or immediately before or immediately thereafter, wounds, beats, strikes or uses any personal violence to that person; (c) assaults any person with intent to steal from them; or (d) steals from any person while armed with an offensive weapon or imitation thereof. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_343.kind with
    | .prohibition => CaLaw.Rules.TheftRobbery.rule_CC_343.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_343.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_343.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_343.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_343, lookup] <;> grind

end CC_343

namespace CC_344_1

structure Findings where
  p1 : Bool -- the person commits robbery
  p2 : Bool -- for the paragraph (a) minimums: a restricted or prohibited firearm is used, or a firearm is used and the offence is committed for the benefit of, at the direction of, or in association with a criminal organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits robbery" then x.p1 else
  if label = "for the paragraph (a) minimums: a restricted or prohibited firearm is used, or a firearm is used and the offence is committed for the benefit of, at the direction of, or in association with a criminal organization" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_344_1.statement =
      "Every person who commits robbery is guilty of an indictable offence and liable (a) if a restricted firearm or prohibited firearm is used in the commission of the offence or if any firearm is used in the commission of the offence and the offence is committed for the benefit of, at the direction of, or in association with, a criminal organization, to imprisonment for life and to a minimum punishment of imprisonment for (i) five years for a first offence, and (ii) seven years for a second or subsequent offence; or (b) in any other case, to imprisonment for life. External gaps: firearm classes and 'criminal organization' (ss. 2 and 467.1, outside this block). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_344_1.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_344_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_344_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_344_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_344_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_344_1, lookup] <;> grind

end CC_344_1

namespace CC_344_2

structure Findings where
  hasRepeatRobberyInquiry : Bool
  hasListedPriorOffence : Bool
  hasWithinApplicableWindow : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_344_2.statement =
      "In determining, for the purpose of s. 344(1)(a), whether a convicted person has committed a second or subsequent offence, an earlier conviction for an offence under s. 344, under s. 85(1) or (2) or s. 244 or 244.2, or under s. 220, 236, 239, 272 or 273, s. 279(1) or s. 279.1 or 346 where a firearm was used, is considered an earlier offence; however, an earlier offence is not taken into account if 10 years have elapsed between the conviction for it and the conviction for the offence being sentenced, not counting time in custody." then
    match CaLaw.Rules.TheftRobbery.rule_CC_344_2.kind with
    | .definition => (if (if x.hasRepeatRobberyInquiry then x.hasListedPriorOffence else false) then x.hasWithinApplicableWindow else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_344_2.Findings) : Prop :=
  (x.hasRepeatRobberyInquiry = true) ∧ (x.hasListedPriorOffence = true) ∧ (x.hasWithinApplicableWindow = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_344_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_344_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_344_2] <;> grind

end CC_344_2

namespace CC_344_3

structure Findings where
  hasRepeatRobberyInquiry : Bool
  hasSequenceOfConvictions : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_344_3.statement =
      "For the purposes of s. 344(2), the only question to be considered is the sequence of convictions; no consideration is given to the sequence of commission of offences or whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.TheftRobbery.rule_CC_344_3.kind with
    | .definition => (if x.hasRepeatRobberyInquiry then x.hasSequenceOfConvictions else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_344_3.Findings) : Prop :=
  (x.hasRepeatRobberyInquiry = true) ∧ (x.hasSequenceOfConvictions = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_344_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_344_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_344_3] <;> grind

end CC_344_3

namespace CC_346_1

structure Findings where
  p1 : Bool -- without reasonable justification or excuse and with intent to obtain anything
  p2 : Bool -- by threats, accusations, menaces or violence, the person induces or attempts to induce any person to do anything or cause anything to be done

def lookup (x : Findings) (label : String) : Bool :=
  if label = "without reasonable justification or excuse and with intent to obtain anything" then x.p1 else
  if label = "by threats, accusations, menaces or violence, the person induces or attempts to induce any person to do anything or cause anything to be done" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_346_1.statement =
      "Every one commits extortion who, without reasonable justification or excuse and with intent to obtain anything, by threats, accusations, menaces or violence induces or attempts to induce any person, whether or not they are the person threatened, accused or menaced or to whom violence is shown, to do anything or cause anything to be done. External gap: 'reasonable justification or excuse' is case-law territory. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_346_1.kind with
    | .prohibition => CaLaw.Rules.TheftRobbery.rule_CC_346_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_346_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_346_1, lookup] <;> grind

end CC_346_1

namespace CC_346_1_1

structure Findings where
  p1 : Bool -- the person commits extortion
  p2 : Bool -- for the paragraph (a) minimums: a restricted or prohibited firearm is used, or a firearm is used and the offence is committed for the benefit of, at the direction of, or in association with a criminal organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits extortion" then x.p1 else
  if label = "for the paragraph (a) minimums: a restricted or prohibited firearm is used, or a firearm is used and the offence is committed for the benefit of, at the direction of, or in association with a criminal organization" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_346_1_1.statement =
      "Every person who commits extortion is guilty of an indictable offence and liable (a) if a restricted firearm or prohibited firearm is used in the commission of the offence or if any firearm is used in the commission of the offence and the offence is committed for the benefit of, at the direction of, or in association with, a criminal organization, to imprisonment for life and to a minimum punishment of imprisonment for (i) five years for a first offence, and (ii) seven years for a second or subsequent offence; or (b) in any other case, to imprisonment for life. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_346_1_1.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_346_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_346_1_1, lookup] <;> grind

end CC_346_1_1

namespace CC_346_1_2

structure Findings where
  hasRepeatExtortionInquiry : Bool
  hasListedPriorOffence : Bool
  hasWithinApplicableWindow : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_346_1_2.statement =
      "In determining, for the purpose of s. 346(1.1)(a), whether a convicted person has committed a second or subsequent offence, an earlier conviction for an offence under s. 346, under s. 85(1) or (2) or s. 244 or 244.2, or under s. 220, 236, 239, 272 or 273, s. 279(1) or s. 279.1 or 344 where a firearm was used, is considered an earlier offence; however, an earlier offence is not taken into account if 10 years have elapsed between the conviction for it and the conviction for the offence being sentenced, not counting time in custody." then
    match CaLaw.Rules.TheftRobbery.rule_CC_346_1_2.kind with
    | .definition => (if (if x.hasRepeatExtortionInquiry then x.hasListedPriorOffence else false) then x.hasWithinApplicableWindow else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_2.Findings) : Prop :=
  (x.hasRepeatExtortionInquiry = true) ∧ (x.hasListedPriorOffence = true) ∧ (x.hasWithinApplicableWindow = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_346_1_2] <;> grind

end CC_346_1_2

namespace CC_346_1_3

structure Findings where
  hasRepeatExtortionInquiry : Bool
  hasSequenceOfConvictions : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_346_1_3.statement =
      "For the purposes of s. 346(1.2), the only question to be considered is the sequence of convictions; no consideration is given to the sequence of commission of offences or whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.TheftRobbery.rule_CC_346_1_3.kind with
    | .definition => (if x.hasRepeatExtortionInquiry then x.hasSequenceOfConvictions else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_3.Findings) : Prop :=
  (x.hasRepeatExtortionInquiry = true) ∧ (x.hasSequenceOfConvictions = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_346_1_3] <;> grind

end CC_346_1_3

namespace CC_346_1_4

structure Findings where
  p1 : Bool -- a person has been determined by a court to be guilty of an offence under s. 346
  p2 : Bool -- the offence was of a sexual nature or committed for a sexual purpose

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a person has been determined by a court to be guilty of an offence under s. 346" then x.p1 else
  if label = "the offence was of a sexual nature or committed for a sexual purpose" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_346_1_4.statement =
      "If a person has been determined by a court to be guilty of an offence under s. 346, the court that imposes the sentence must consider as an aggravating factor the fact that the offence was of a sexual nature or committed for a sexual purpose. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_346_1_4.kind with
    | .duty => CaLaw.Rules.TheftRobbery.rule_CC_346_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_346_1_4, lookup] <;> grind

end CC_346_1_4

namespace CC_346_2

structure Findings where
  hasExtortionInquiry : Bool
  hasThreatOfCivilProceedings : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_346_2.statement =
      "A threat to institute civil proceedings is not a threat for the purposes of s. 346." then
    match CaLaw.Rules.TheftRobbery.rule_CC_346_2.kind with
    | .saving => (if x.hasExtortionInquiry then x.hasThreatOfCivilProceedings else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_2.Findings) : Prop :=
  (x.hasExtortionInquiry = true) ∧ (x.hasThreatOfCivilProceedings = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_346_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_346_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_346_2] <;> grind

end CC_346_2

namespace CC_348_1

structure Findings where
  p1 : Bool -- any one of: (a) the person breaks and enters a place with intent to commit an indictable offence therein; (b) the person breaks and enters a place and commits an indictable offence therein; or (c) the person breaks out of a place after committing an indictable offence therein or after entering with intent to commit one

def lookup (x : Findings) (label : String) : Bool :=
  if label = "any one of: (a) the person breaks and enters a place with intent to commit an indictable offence therein; (b) the person breaks and enters a place and commits an indictable offence therein; or (c) the person breaks out of a place after committing an indictable offence therein or after entering with intent to commit one" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_348_1.statement =
      "Every one who (a) breaks and enters a place with intent to commit an indictable offence therein, (b) breaks and enters a place and commits an indictable offence therein, or (c) breaks out of a place after committing an indictable offence therein, or after entering the place with intent to commit an indictable offence therein, is guilty of the s. 348(1) offence; the penalties are CC-348-1D and CC-348-1E. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_348_1.kind with
    | .prohibition => CaLaw.Rules.TheftRobbery.rule_CC_348_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_348_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_348_1, lookup] <;> grind

end CC_348_1

namespace CC_348_1D

structure Findings where
  p1 : Bool -- the s. 348(1) offence is committed in relation to a dwelling-house

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the s. 348(1) offence is committed in relation to a dwelling-house" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_348_1D.statement =
      "If the s. 348(1) offence is committed in relation to a dwelling-house, the person is guilty of an indictable offence and liable to imprisonment for life. External gap: 'dwelling-house' (s. 2, cc-foundations). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_348_1D.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_348_1D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_1D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_1D.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_348_1D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_348_1D, lookup] <;> grind

end CC_348_1D

namespace CC_348_1E

structure Findings where
  p1 : Bool -- the s. 348(1) offence is committed in relation to a place other than a dwelling-house

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the s. 348(1) offence is committed in relation to a place other than a dwelling-house" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_348_1E.statement =
      "If the s. 348(1) offence is committed in relation to a place other than a dwelling-house, the person is guilty of an indictable offence and liable to imprisonment for a term not exceeding ten years or of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_348_1E.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_348_1E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_1E.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_1E.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_348_1E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_348_1E, lookup] <;> grind

end CC_348_1E

namespace CC_348_2

structure Findings where
  p1 : Bool -- evidence is led in proceedings under s. 348 that the accused broke and entered, attempted to break and enter, or broke out of a place

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence is led in proceedings under s. 348 that the accused broke and entered, attempted to break and enter, or broke out of a place" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_348_2.statement =
      "For the purposes of proceedings under s. 348, evidence that an accused (a) broke and entered a place or attempted to break and enter a place is, in the absence of evidence to the contrary, proof that they broke and entered or attempted to do so with intent to commit an indictable offence therein; or (b) broke out of a place is, in the absence of any evidence to the contrary, proof that they broke out after committing an indictable offence therein, or after entering with intent to commit an indictable offence therein (evidentiary presumptions). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_348_2.kind with
    | .definition => CaLaw.Rules.TheftRobbery.rule_CC_348_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_348_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_348_2, lookup] <;> grind

end CC_348_2

namespace CC_348_3

structure Findings where
  hasDwelling : Bool
  hasStructureOrPart : Bool
  hasListedTransport : Bool
  hasListedEnclosure : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_348_3.statement =
      "For the purposes of s. 348 and s. 351, 'place' means (a) a dwelling-house; (b) a building or structure or any part thereof, other than a dwelling-house; (c) a railway vehicle, a vessel, an aircraft or a trailer; or (d) a pen or an enclosure in which fur-bearing animals are kept in captivity for breeding or commercial purposes." then
    match CaLaw.Rules.TheftRobbery.rule_CC_348_3.kind with
    | .definition => (if (if (if x.hasDwelling then true else x.hasStructureOrPart) then true else x.hasListedTransport) then true else x.hasListedEnclosure)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_3.Findings) : Prop :=
  ((x.hasDwelling = true) ∨ (x.hasStructureOrPart = true) ∨ (x.hasListedTransport = true) ∨ (x.hasListedEnclosure = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_348_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_348_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_348_3] <;> grind

end CC_348_3

namespace CC_349_1

structure Findings where
  p1 : Bool -- without lawful excuse, the person enters or is in a dwelling-house
  p2 : Bool -- with intent to commit an indictable offence in it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "without lawful excuse, the person enters or is in a dwelling-house" then x.p1 else
  if label = "with intent to commit an indictable offence in it" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_349_1.statement =
      "Every person who, without lawful excuse, enters or is in a dwelling-house with intent to commit an indictable offence in it is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years or of an offence punishable on summary conviction. External gaps: 'dwelling-house' (s. 2) and 'lawful excuse' (case law). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_349_1.kind with
    | .prohibition => CaLaw.Rules.TheftRobbery.rule_CC_349_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_349_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_349_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_349_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_349_1, lookup] <;> grind

end CC_349_1

namespace CC_349_2

structure Findings where
  p1 : Bool -- evidence is led in proceedings under s. 349 that the accused, without lawful excuse, entered or was in a dwelling-house

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence is led in proceedings under s. 349 that the accused, without lawful excuse, entered or was in a dwelling-house" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_349_2.statement =
      "For the purposes of proceedings under s. 349, evidence that an accused, without lawful excuse, entered or was in a dwelling-house is, in the absence of any evidence to the contrary, proof that they entered or were in the dwelling-house with intent to commit an indictable offence therein (evidentiary presumption). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_349_2.kind with
    | .definition => CaLaw.Rules.TheftRobbery.rule_CC_349_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_349_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_349_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_349_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_349_2, lookup] <;> grind

end CC_349_2

namespace CC_350_A

structure Findings where
  hasBodyPartEnters : Bool
  hasQualifyingInstrumentEnters : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_350_A.statement =
      "For the purposes of ss. 348 and 349, a person enters as soon as any part of their body or any part of an instrument that they use is within any thing that is being entered." then
    match CaLaw.Rules.TheftRobbery.rule_CC_350_A.kind with
    | .definition => (if x.hasBodyPartEnters then true else x.hasQualifyingInstrumentEnters)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_350_A.Findings) : Prop :=
  ((x.hasBodyPartEnters = true) ∨ (x.hasQualifyingInstrumentEnters = true))

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_350_A.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_350_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_350_A] <;> grind

end CC_350_A

namespace CC_350_B

structure Findings where
  p1 : Bool -- the person obtained entrance by a threat or an artifice or by collusion with a person within, or entered without lawful justification or excuse by a permanent or temporary opening

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person obtained entrance by a threat or an artifice or by collusion with a person within, or entered without lawful justification or excuse by a permanent or temporary opening" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_350_B.statement =
      "For the purposes of ss. 348 and 349, a person is deemed to have broken and entered if (i) they obtained entrance by a threat or an artifice or by collusion with a person within, or (ii) they entered without lawful justification or excuse by a permanent or temporary opening. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_350_B.kind with
    | .definition => CaLaw.Rules.TheftRobbery.rule_CC_350_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_350_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_350_B.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_350_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_350_B, lookup] <;> grind

end CC_350_B

namespace CC_354_1

structure Findings where
  p1 : Bool -- the person has in their possession property, a thing, or proceeds of property or a thing
  p2 : Bool -- knowing that all or part of it was obtained by or derived directly or indirectly from an indictable offence in Canada, or from an act or omission anywhere that would have been an indictable offence in Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person has in their possession property, a thing, or proceeds of property or a thing" then x.p1 else
  if label = "knowing that all or part of it was obtained by or derived directly or indirectly from an indictable offence in Canada, or from an act or omission anywhere that would have been an indictable offence in Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_354_1.statement =
      "Every one commits an offence who has in their possession any property or thing or any proceeds of any property or thing knowing that all or part of it was obtained by or derived directly or indirectly from (a) the commission in Canada of an offence punishable by indictment; or (b) an act or omission anywhere that, if it had occurred in Canada, would have constituted an offence punishable by indictment. The punishment is CC-355-A and CC-355-B. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_354_1.kind with
    | .prohibition => CaLaw.Rules.TheftRobbery.rule_CC_354_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_354_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_354_1, lookup] <;> grind

end CC_354_1

namespace CC_354_2

structure Findings where
  p1 : Bool -- evidence is led in proceedings under s. 354(1) that the person possesses a motor vehicle, or a part of one, whose vehicle identification number has been wholly or partially removed or obliterated

def lookup (x : Findings) (label : String) : Bool :=
  if label = "evidence is led in proceedings under s. 354(1) that the person possesses a motor vehicle, or a part of one, whose vehicle identification number has been wholly or partially removed or obliterated" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_354_2.statement =
      "In proceedings for an offence under s. 354(1), evidence that a person has in their possession a motor vehicle whose vehicle identification number has been wholly or partially removed or obliterated, or a part of a motor vehicle bearing such a number, is, in the absence of any evidence to the contrary, proof that the motor vehicle or part was obtained by the commission in Canada of an offence punishable by indictment, or by an act or omission anywhere that would have constituted such an offence in Canada (evidentiary presumption). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_354_2.kind with
    | .definition => CaLaw.Rules.TheftRobbery.rule_CC_354_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_354_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_354_2, lookup] <;> grind

end CC_354_2

namespace CC_354_3

structure Findings where
  hasVehicleMark : Bool
  hasIdentificationPurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_354_3.statement =
      "For the purposes of s. 354(2), 'vehicle identification number' means any number or other mark placed on a motor vehicle for the purpose of distinguishing the motor vehicle from other similar motor vehicles." then
    match CaLaw.Rules.TheftRobbery.rule_CC_354_3.kind with
    | .definition => (if x.hasVehicleMark then x.hasIdentificationPurpose else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_3.Findings) : Prop :=
  (x.hasVehicleMark = true) ∧ (x.hasIdentificationPurpose = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_354_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_354_3] <;> grind

end CC_354_3

namespace CC_354_4

structure Findings where
  p1 : Bool -- the possession is by a peace officer, or a person acting under a peace officer's direction, for the purposes of an investigation or otherwise in the execution of the peace officer's duties

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the possession is by a peace officer, or a person acting under a peace officer's direction, for the purposes of an investigation or otherwise in the execution of the peace officer's duties" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_354_4.statement =
      "A peace officer or a person acting under the direction of a peace officer is not guilty of an offence under s. 354 by reason only that they possess property or a thing or the proceeds of property or a thing mentioned in s. 354(1) for the purposes of an investigation or otherwise in the execution of the peace officer's duties. External gap: 'peace officer' (s. 2, cc-authority-peace-officers). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_354_4.kind with
    | .exemption => CaLaw.Rules.TheftRobbery.rule_CC_354_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_354_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_354_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_354_4, lookup] <;> grind

end CC_354_4

namespace CC_355_A

structure Findings where
  p1 : Bool -- the person commits an offence under s. 354
  p2 : Bool -- the subject matter is a testamentary instrument or its value is more than $5,000

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under s. 354" then x.p1 else
  if label = "the subject matter is a testamentary instrument or its value is more than $5,000" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_355_A.statement =
      "Every one who commits an offence under s. 354, if the subject matter of the offence is a testamentary instrument or the value of the subject matter of the offence is more than $5,000, is guilty of (i) an indictable offence and liable to imprisonment for a term of not more than 10 years, or (ii) an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_355_A.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_355_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_355_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_355_A.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_355_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_355_A, lookup] <;> grind

end CC_355_A

namespace CC_355_B

structure Findings where
  p1 : Bool -- the person commits an offence under s. 354
  p2 : Bool -- the value of the subject matter of the offence is not more than $5,000

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under s. 354" then x.p1 else
  if label = "the value of the subject matter of the offence is not more than $5,000" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftRobbery.rule_CC_355_B.statement =
      "Every one who commits an offence under s. 354, if the value of the subject matter of the offence is not more than $5,000, is guilty (i) of an indictable offence and liable to imprisonment for a term not exceeding two years, or (ii) of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.TheftRobbery.rule_CC_355_B.kind with
    | .penalty => CaLaw.Rules.TheftRobbery.rule_CC_355_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftRobberyMeaning.CC_355_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftRobberyMeaning.CC_355_B.Findings) :
    reference x ↔ CaLaw.Semantics.TheftRobberyMeaning.CC_355_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftRobbery.rule_CC_355_B, lookup] <;> grind

end CC_355_B

end CaLaw.Semantics.TheftRobberyMeaning

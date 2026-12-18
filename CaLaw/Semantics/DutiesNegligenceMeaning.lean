import CaLaw.Rules.DutiesNegligence

/-! cc-duties-negligence. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.DutiesNegligenceMeaning
open CaLaw.Rules

namespace CC_214_AOE

structure Findings where
  hasLegalDuty : Bool
  hasWilfulOmission : Bool
  hasLikelyUnprotectedExposure : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DutiesNegligence.rule_CC_214_AOE.statement =
      "In Part VIII, 'abandon or expose' includes (a) a wilful omission to take charge of a child by a person under a legal duty to do so, and (b) dealing with a child in a manner likely to leave the child exposed to risk without protection. The definition is inclusive ('includes'), not exhaustive. External gap: child (the s. 214 definition is repealed). French version: \"prendre soin d’un enfant\" (take care of) for 'take charge of', and \"pouvant l’exposer\" (capable of exposing), arguably a lower threshold than 'likely to'; the English text is encoded." then
    match CaLaw.Rules.DutiesNegligence.rule_CC_214_AOE.kind with
    | .definition => (if (if x.hasLegalDuty then x.hasWilfulOmission else false) then true else x.hasLikelyUnprotectedExposure)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_AOE.Findings) : Prop :=
  (((x.hasLegalDuty = true) ∧ (x.hasWilfulOmission = true)) ∨ (x.hasLikelyUnprotectedExposure = true))

theorem correct (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_AOE.Findings) :
    reference x ↔ CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_AOE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DutiesNegligence.rule_CC_214_AOE] <;> grind

end CC_214_AOE

namespace CC_214_FOM

structure Findings where
  hasMarriageCeremony : Bool
  hasRecognisedAtCelebration : Bool
  hasRecognisedAtTrial : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DutiesNegligence.rule_CC_214_FOM.statement =
      "In Part VIII, 'form of marriage' includes a ceremony of marriage recognized as valid (a) by the law of the place where it was celebrated, or (b) by the law of the place where an accused is tried, even if it is not recognized as valid by the law of the place where it was celebrated. The definition is inclusive. It is used by Part VIII provisions outside this block (ss. 290 to 295, cc-conjugal-marriage)." then
    match CaLaw.Rules.DutiesNegligence.rule_CC_214_FOM.kind with
    | .definition => (if x.hasMarriageCeremony then (if x.hasRecognisedAtCelebration then true else x.hasRecognisedAtTrial) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_FOM.Findings) : Prop :=
  (x.hasMarriageCeremony = true) ∧ ((x.hasRecognisedAtCelebration = true) ∨ (x.hasRecognisedAtTrial = true))

theorem correct (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_FOM.Findings) :
    reference x ↔ CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_FOM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DutiesNegligence.rule_CC_214_FOM] <;> grind

end CC_214_FOM

namespace CC_214_GUARD

structure Findings where
  hasLegalCustodyOrControl : Bool
  hasFactualCustodyOrControl : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DutiesNegligence.rule_CC_214_GUARD.statement =
      "In Part VIII, 'guardian' includes a person who has in law or in fact the custody or control of a child. The definition is inclusive. External gap: child (the s. 214 definition is repealed)." then
    match CaLaw.Rules.DutiesNegligence.rule_CC_214_GUARD.kind with
    | .definition => (if x.hasLegalCustodyOrControl then true else x.hasFactualCustodyOrControl)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_GUARD.Findings) : Prop :=
  ((x.hasLegalCustodyOrControl = true) ∨ (x.hasFactualCustodyOrControl = true))

theorem correct (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_GUARD.Findings) :
    reference x ↔ CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_GUARD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DutiesNegligence.rule_CC_214_GUARD] <;> grind

end CC_214_GUARD

namespace CC_215_1_a

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.childAge < 16)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_1_a, evalCcDnCond] <;> grind

end CC_215_1_a

namespace CC_215_1_b

structure Findings where
  hasSpouse : Bool
  hasCommonLawPartner : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DutiesNegligence.rule_CC_215_1_b.statement =
      "Every one is under a legal duty to provide necessaries of life to their spouse or common-law partner. External gap: common-law partner (s. 2). Case-law gap: what counts as necessaries of life." then
    match CaLaw.Rules.DutiesNegligence.rule_CC_215_1_b.kind with
    | .duty => (if x.hasSpouse then true else x.hasCommonLawPartner)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_1_b.Findings) : Prop :=
  ((x.hasSpouse = true) ∨ (x.hasCommonLawPartner = true))

theorem correct (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DutiesNegligence.rule_CC_215_1_b] <;> grind

end CC_215_1_b

namespace CC_215_1_c

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .personUnderCharge = true) ∧ (x.facts.contains .unableToWithdrawFromCharge = true) ∧ (x.facts.contains .unableToProvideSelfNecessaries = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_1_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_1_c, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_215_1_c

namespace CC_215_2_a

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .dutyUnder215_1aOr1b = true) ∧ (x.facts.contains .failsToPerformDuty = true) ∧ ¬ (x.facts.contains .hasLawfulExcuse = true) ∧ ((x.facts.contains .inDestituteOrNecessitousCircumstances = true) ∨ (x.facts.contains .endangersLife = true) ∨ (x.facts.contains .causesOrLikelyPermanentHealthEndangerment = true))

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_2_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_2_a, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_215_2_a

namespace CC_215_2_b

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .dutyUnder215_1c = true) ∧ (x.facts.contains .failsToPerformDuty = true) ∧ ¬ (x.facts.contains .hasLawfulExcuse = true) ∧ ((x.facts.contains .endangersLife = true) ∨ (x.facts.contains .causesOrLikelyPermanentHealthInjury = true))

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_2_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_2_b, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_215_2_b

namespace CC_215_3

structure Findings where
  hasOffenceUnder215_2 : Bool
  hasIndictmentWithinFiveYears : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DutiesNegligence.rule_CC_215_3.statement =
      "Every one who commits an offence under s. 215(2) is (a) guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or (b) guilty of an offence punishable on summary conviction. External gap: the general summary conviction penalty (s. 787(1))." then
    match CaLaw.Rules.DutiesNegligence.rule_CC_215_3.kind with
    | .penalty => (if x.hasOffenceUnder215_2 then (if x.hasIndictmentWithinFiveYears then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_3.Findings) : Prop :=
  (x.hasOffenceUnder215_2 = true) ∧ ((x.hasIndictmentWithinFiveYears = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_3.Findings) :
    reference x ↔ CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DutiesNegligence.rule_CC_215_3] <;> grind

end CC_215_3

namespace CC_215_4_b

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .proceedingsUnderS215 = true) ∧ (x.facts.contains .evidenceRecognizedChild = true) ∧ ¬ (x.facts.contains .evidenceToTheContrary = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_4_b, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_215_4_b

namespace CC_215_4_c

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .proceedingsUnderS215 = true) ∧ (1 ≤ x.maintenanceFailureMonths) ∧ (x.childAge < 16) ∧ ¬ (x.facts.contains .evidenceToTheContrary = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_4_c, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_215_4_c

namespace CC_215_4_d

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .proceedingsUnderS215 = true) ∧ (x.facts.contains .receivedNecessariesFromPersonWithoutLegalDuty = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_d x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_215_4_d, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_215_4_d

namespace CC_216

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .undertakesMedicalOrLifeEndangeringAct = true) ∧ ¬ (x.facts.contains .isCaseOfNecessity = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_216 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_216, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_216

namespace CC_217

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .undertakesToDoAct = true) ∧ (x.facts.contains .omissionMayBeDangerousToLife = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_217 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_217, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_217

namespace CC_217_1

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .undertakesOrHasAuthorityToDirectWork = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_217_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_217_1, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_217_1

namespace CC_218

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .unlawfullyAbandonsOrExposesChild = true) ∧ (x.childAge < 10) ∧ ((x.facts.contains .endangersLife = true) ∨ (x.facts.contains .causesOrLikelyPermanentHealthInjury = true))

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_218 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_218, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_218

namespace CC_219_1

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .actsOrOmitsLegalDuty = true) ∧ (x.facts.contains .showsWantonOrRecklessDisregardForLifeOrSafety = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_219_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_219_1, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_219_1

namespace CC_219_2

structure Findings where
  hasSection219 : Bool
  hasLegallyImposed : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.DutiesNegligence.rule_CC_219_2.statement =
      "For s. 219, 'duty' means a duty imposed by law." then
    match CaLaw.Rules.DutiesNegligence.rule_CC_219_2.kind with
    | .definition => (if x.hasSection219 then x.hasLegallyImposed else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_219_2.Findings) : Prop :=
  (x.hasSection219 = true) ∧ (x.hasLegallyImposed = true)

theorem correct (x : CaLaw.Semantics.DutiesNegligenceMeaning.CC_219_2.Findings) :
    reference x ↔ CaLaw.Semantics.DutiesNegligenceMeaning.CC_219_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.DutiesNegligence.rule_CC_219_2] <;> grind

end CC_219_2

namespace CC_220

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .causesDeathByCriminalNegligence = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_220, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_220

namespace CC_220_a

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .firearmUsedInOffence = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_220_a, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_220_a

namespace CC_220_b

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  ¬ (x.facts.contains .firearmUsedInOffence = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_220_b, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_220_b

namespace CC_221

def reference (x : CaLaw.Rules.CcDnCase) : Prop :=
  (x.facts.contains .causesBodilyHarmByCriminalNegligence = true)

theorem correct (x : CaLaw.Rules.CcDnCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_221 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcDnCond, CaLaw.Rules.DutiesNegligence.rule_CC_221, evalCcDnCond, ccDnFactHolds] <;> grind

end CC_221

end CaLaw.Semantics.DutiesNegligenceMeaning

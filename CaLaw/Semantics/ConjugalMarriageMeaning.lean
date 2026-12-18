import CaLaw.Rules.ConjugalMarriage

/-! cc-conjugal-marriage. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.ConjugalMarriageMeaning
open CaLaw.Rules

namespace CC_290_1_a_i

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .actTakesPlaceInCanada = true) ∧ (x.facts .personIsMarried = true) ∧ (x.facts .goesThroughFormOfMarriageWithAnotherPerson = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_i x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_i, evalCcCmCond] <;> grind

end CC_290_1_a_i

namespace CC_290_1_a_ii

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .actTakesPlaceInCanada = true) ∧ (x.facts .knowsOtherPersonIsMarried = true) ∧ (x.facts .goesThroughFormOfMarriageWithThatPerson = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_ii x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_ii, evalCcCmCond] <;> grind

end CC_290_1_a_ii

namespace CC_290_1_a_iii

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .actTakesPlaceInCanada = true) ∧ (x.facts .onSameDayOrSimultaneously = true) ∧ (x.facts .goesThroughFormOfMarriageWithMoreThanOnePerson = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_iii x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_iii, evalCcCmCond] <;> grind

end CC_290_1_a_iii

namespace CC_290_1_b

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  ¬ (x.facts .actTakesPlaceInCanada = true) ∧ (x.facts .isCanadianCitizen = true) ∧ (x.facts .isResidentInCanada = true) ∧ (x.facts .leavesCanadaWithIntentToDoS290_1_a = true) ∧ (x.facts .actsPursuantToThatIntent = true) ∧ ((x.facts .personIsMarried = true) ∧ (x.facts .goesThroughFormOfMarriageWithAnotherPerson = true) ∨ (x.facts .knowsOtherPersonIsMarried = true) ∧ (x.facts .goesThroughFormOfMarriageWithThatPerson = true) ∨ (x.facts .onSameDayOrSimultaneously = true) ∧ (x.facts .goesThroughFormOfMarriageWithMoreThanOnePerson = true))

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_b, evalCcCmCond] <;> grind

end CC_290_1_b

namespace CC_290_2_a

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .believesSpouseIsDead = true) ∧ (x.facts .beliefInGoodFaith = true) ∧ (x.facts .beliefOnReasonableGrounds = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_a, evalCcCmCond] <;> grind

end CC_290_2_a

namespace CC_290_2_b

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .spouseContinuouslyAbsentImmediatelyPreceding = true) ∧ ((x.spouseContinuousAbsenceYears ≥ 7)) ∧ ¬ (x.facts .knewSpouseAliveDuringSevenYears = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_b, evalCcCmCond] <;> grind

end CC_290_2_b

namespace CC_290_2_c

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .divorcedFromBondOfFirstMarriage = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_c, evalCcCmCond] <;> grind

end CC_290_2_c

namespace CC_290_2_d

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .formerMarriageDeclaredVoidByCompetentCourt = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_d x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_d, evalCcCmCond] <;> grind

end CC_290_2_d

namespace CC_290_3

structure Findings where
  hasBigamyAlleged : Bool
  hasLocalIncapacityIfUnmarried : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ConjugalMarriage.rule_CC_290_3.statement =
      "Where a person is alleged to have committed bigamy, it is not a defence that the parties would, if unmarried, have been incompetent to contract marriage under the law of the place where the offence is alleged to have been committed. Carried as a definition by convention, as the core has no kind for excluding a defence." then
    match CaLaw.Rules.ConjugalMarriage.rule_CC_290_3.kind with
    | .definition => (if x.hasBigamyAlleged then x.hasLocalIncapacityIfUnmarried else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_3.Findings) : Prop :=
  (x.hasBigamyAlleged = true) ∧ (x.hasLocalIncapacityIfUnmarried = true)

theorem correct (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_3.Findings) :
    reference x ↔ CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ConjugalMarriage.rule_CC_290_3] <;> grind

end CC_290_3

namespace CC_290_4

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  ¬ (x.facts .accusedEstablishesMarriageOrFormInvalid = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_290_4, evalCcCmCond] <;> grind

end CC_290_4

namespace CC_290_5

structure Findings where
  hasBigamyCharge : Bool
  hasOtherwiseValid : Bool
  hasAccusedActOrOmission : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ConjugalMarriage.rule_CC_290_5.statement =
      "No act or omission of an accused charged with bigamy invalidates a marriage or form of marriage that is otherwise valid. Relied on from cc-duties-negligence: form of marriage (s. 214, CC-214-FOM)." then
    match CaLaw.Rules.ConjugalMarriage.rule_CC_290_5.kind with
    | .definition => (if (if x.hasBigamyCharge then x.hasOtherwiseValid else false) then x.hasAccusedActOrOmission else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_5.Findings) : Prop :=
  (x.hasBigamyCharge = true) ∧ (x.hasOtherwiseValid = true) ∧ (x.hasAccusedActOrOmission = true)

theorem correct (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_5.Findings) :
    reference x ↔ CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ConjugalMarriage.rule_CC_290_5] <;> grind

end CC_290_5

namespace CC_291_1

structure Findings where
  hasBigamy : Bool
  hasIndictment : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ConjugalMarriage.rule_CC_291_1.statement =
      "Every person who commits bigamy is guilty of (a) an indictable offence and liable to imprisonment for not more than five years, or (b) an offence punishable on summary conviction. External gap: the general summary conviction penalty (s. 787(1))." then
    match CaLaw.Rules.ConjugalMarriage.rule_CC_291_1.kind with
    | .penalty => (if x.hasBigamy then (if x.hasIndictment then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_291_1.Findings) : Prop :=
  (x.hasBigamy = true) ∧ ((x.hasIndictment = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_291_1.Findings) :
    reference x ↔ CaLaw.Semantics.ConjugalMarriageMeaning.CC_291_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ConjugalMarriage.rule_CC_291_1] <;> grind

end CC_291_1

namespace CC_291_2

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .certificateOfMarriageIssuedUnderAuthorityOfLaw = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_291_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_291_2, evalCcCmCond] <;> grind

end CC_291_2

namespace CC_292_1

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .procuresFeignedMarriageWithAnother = true) ∨ (x.facts .knowinglyAidsInProcuringFeignedMarriageWithAnother = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_292_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_292_1, evalCcCmCond] <;> grind

end CC_292_1

namespace CC_292_2

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .offenceUnderS292 = true) ∧ ((x.witnessCount = 1)) ∧ ¬ (x.facts .oneWitnessCorroboratedInMaterialParticularImplicatingAccused = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_292_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_292_2, evalCcCmCond] <;> grind

end CC_292_2

namespace CC_293_1_a

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .practisesOrEntersIntoPolygamyOrMultiConjugalUnion = true) ∨ (x.facts .agreesOrConsentsToPolygamyOrMultiConjugalUnion = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_a, evalCcCmCond] <;> grind

end CC_293_1_a

namespace CC_293_1_b

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .celebratesAssistsOrPartyToRiteCeremonyContractOrConsent = true) ∧ (x.facts .ritePurportsToSanctionS293_1_aRelationship = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_b, evalCcCmCond] <;> grind

end CC_293_1_b

namespace CC_293_2_EVID

structure Findings where
  hasSection293Charge : Bool
  hasMethodOfEntryProof : Bool
  hasIntercourseProof : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ConjugalMarriage.rule_CC_293_2_EVID.statement =
      "Where an accused is charged under s. 293, no averment or proof of the method by which the alleged relationship was entered into, agreed to or consented to is necessary in the indictment or at trial, nor is proof needed that the persons had or intended to have sexual intercourse. Carried as a definition by convention, as the core has no kind for an evidence rule." then
    match CaLaw.Rules.ConjugalMarriage.rule_CC_293_2_EVID.kind with
    | .definition => (if x.hasSection293Charge then (if x.hasMethodOfEntryProof then true else x.hasIntercourseProof) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_293_2_EVID.Findings) : Prop :=
  (x.hasSection293Charge = true) ∧ ((x.hasMethodOfEntryProof = true) ∨ (x.hasIntercourseProof = true))

theorem correct (x : CaLaw.Semantics.ConjugalMarriageMeaning.CC_293_2_EVID.Findings) :
    reference x ↔ CaLaw.Semantics.ConjugalMarriageMeaning.CC_293_2_EVID.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ConjugalMarriage.rule_CC_293_2_EVID] <;> grind

end CC_293_2_EVID

namespace CC_293_1

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .celebratesAidsOrParticipatesInMarriageRiteOrCeremony = true) ∧ (x.facts .knowsPersonMarryingAgainstTheirWill = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_293_1, evalCcCmCond] <;> grind

end CC_293_1

namespace CC_293_2

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .celebratesAidsOrParticipatesInMarriageRiteOrCeremony = true) ∧ ((x.spouseAgeYears < 16)) ∧ (x.facts .knowsPersonBeingMarriedIsUnder16 = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_293_2, evalCcCmCond] <;> grind

end CC_293_2

namespace CC_294_a

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  ((x.facts .solemnizesMarriage = true) ∨ (x.facts .pretendsToSolemnizeMarriage = true)) ∧ ¬ (x.facts .hasLawfulAuthorityToSolemnizeMarriage = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_294_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_294_a, evalCcCmCond] <;> grind

end CC_294_a

namespace CC_294_b

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .procuresAnotherToSolemnizeMarriage = true) ∧ (x.facts .knowsOtherPersonLacksLawfulAuthorityToSolemnize = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_294_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_294_b, evalCcCmCond] <;> grind

end CC_294_b

namespace CC_295

def reference (x : CaLaw.Rules.CcCmCase) : Prop :=
  (x.facts .hasLawfulAuthorityToSolemnizeMarriage = true) ∧ (x.facts .solemnizesMarriage = true) ∧ (x.facts .knowinglyContravenesFederalOrProvincialMarriageLaw = true)

theorem correct (x : CaLaw.Rules.CcCmCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_295 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcCmCond, CaLaw.Rules.ConjugalMarriage.rule_CC_295, evalCcCmCond] <;> grind

end CC_295

end CaLaw.Semantics.ConjugalMarriageMeaning

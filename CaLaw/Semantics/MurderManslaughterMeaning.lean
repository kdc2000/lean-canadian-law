import CaLaw.Rules.MurderManslaughter

/-! cc-murder-manslaughter. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.MurderManslaughterMeaning
open CaLaw.Rules

namespace CC_229_a_i

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isCulpableHomicide = true) ∧ (x.facts.contains .meansToCauseDeath = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_a_i x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_229_a_i, evalCcMurderCond] <;> grind

end CC_229_a_i

namespace CC_229_a_ii

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isCulpableHomicide = true) ∧ (x.facts.contains .meansToCauseBodilyHarm = true) ∧ (x.facts.contains .knowsBodilyHarmLikelyToCauseDeath = true) ∧ (x.facts.contains .recklessWhetherDeathEnsues = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_a_ii x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_229_a_ii, evalCcMurderCond] <;> grind

end CC_229_a_ii

namespace CC_229_b

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isCulpableHomicide = true) ∧ ((x.facts.contains .meansToCauseDeath = true) ∨ (x.facts.contains .meansToCauseBodilyHarm = true) ∧ (x.facts.contains .knowsBodilyHarmLikelyToCauseDeath = true) ∧ (x.facts.contains .recklessWhetherDeathEnsues = true)) ∧ (x.facts.contains .causesDeathOfAnotherHumanBeingByAccidentOrMistake = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_229_b, evalCcMurderCond] <;> grind

end CC_229_b

namespace CC_229_c

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isCulpableHomicide = true) ∧ (x.facts.contains .actsForUnlawfulObject = true) ∧ (x.facts.contains .doesAnythingKnownLikelyToCauseDeath = true) ∧ (x.facts.contains .therebyCausesDeathOfHumanBeing = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_c x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_229_c, evalCcMurderCond] <;> grind

end CC_229_c

namespace CC_231_1

structure Findings where
  hasMurder : Bool
  hasFirstDegree : Bool
  hasSecondDegree : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_231_1.statement =
      "Murder is classified as either first degree murder or second degree murder." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_231_1.kind with
    | .definition => (if x.hasMurder then (if x.hasFirstDegree then true else x.hasSecondDegree) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_231_1.Findings) : Prop :=
  (x.hasMurder = true) ∧ ((x.hasFirstDegree = true) ∨ (x.hasSecondDegree = true))

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_231_1.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_231_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_231_1] <;> grind

end CC_231_1

namespace CC_231_2

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ (x.facts.contains .isPlannedAndDeliberate = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_2, evalCcMurderCond] <;> grind

end CC_231_2

namespace CC_231_3

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ (x.facts.contains .committedUnderArrangementForMoneyOrValueToPassOrPromised = true) ∧ ((x.facts.contains .considerationForCausingOrAssistingDeath = true) ∨ (x.facts.contains .considerationForCounsellingActCausingOrAssistingDeath = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_3, evalCcMurderCond] <;> grind

end CC_231_3

namespace CC_231_4

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ (((x.facts.contains .victimIsPeaceOrPublicPeaceOfficer = true) ∨ (x.facts.contains .victimIsPrisonOfficerOrPermanentEmployee = true)) ∧ (x.facts.contains .victimActingInCourseOfDuties = true) ∨ (x.facts.contains .victimWorkingInPrisonWithAuthorityPermission = true) ∧ (x.facts.contains .victimActingInCourseOfPrisonWork = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_4, evalCcMurderCond] <;> grind

end CC_231_4

namespace CC_231_5

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ ((x.facts.contains .whileCommittingOrAttemptingS76Hijacking = true) ∨ (x.facts.contains .whileCommittingOrAttemptingS271SexualAssault = true) ∨ (x.facts.contains .whileCommittingOrAttemptingS272WeaponOrHarmSexualAssault = true) ∨ (x.facts.contains .whileCommittingOrAttemptingS273AggravatedSexualAssault = true) ∨ (x.facts.contains .whileCommittingOrAttemptingS279KidnappingConfinement = true) ∨ (x.facts.contains .whileCommittingOrAttemptingS279_1HostageTaking = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_5 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_5, evalCcMurderCond] <;> grind

end CC_231_5

namespace CC_231_5_1

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ ((x.facts.contains .victimIsIntimatePartner = true) ∧ (x.facts.contains .coerciveOrControllingConductPatternWithSafetyThreatIntent = true) ∨ (x.facts.contains .controlsDirectsOrInfluencesMovementsWithIntentToExploitS279_04 = true) ∨ (x.facts.contains .whileCommittingOrAttemptingSexualOffenceOrForSexualPurpose = true) ∨ (x.facts.contains .motivatedByHateOnListedGround = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_5_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_5_1, evalCcMurderCond] <;> grind

end CC_231_5_1

namespace CC_231_6

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ (x.facts.contains .whileCommittingOrAttemptingS264CriminalHarassment = true) ∧ (x.facts.contains .intentToCauseFearForVictimOrKnownPersonsSafety = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_6, evalCcMurderCond] <;> grind

end CC_231_6

namespace CC_231_6_01

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ (x.facts.contains .whileCommittingOrAttemptingFederalIndictableOffence = true) ∧ (x.facts.contains .offenceActOrOmissionConstitutesTerroristActivity = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_01 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_6_01, evalCcMurderCond] <;> grind

end CC_231_6_01

namespace CC_231_6_1

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ ((x.facts.contains .deathCausedForBenefitDirectionOrAssociationWithCriminalOrg = true) ∨ (x.facts.contains .whileCommittingOrAttemptingFederalIndictableOffence = true) ∧ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_6_1, evalCcMurderCond] <;> grind

end CC_231_6_1

namespace CC_231_6_2

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ (x.facts.contains .whileCommittingOrAttemptingS423_1Intimidation = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_6_2, evalCcMurderCond] <;> grind

end CC_231_6_2

namespace CC_231_7

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isMurder = true) ∧ ¬ (x.facts.contains .isFirstDegreeMurder = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_7 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_231_7, evalCcMurderCond] <;> grind

end CC_231_7

namespace CC_232_1

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .culpableHomicideWouldOtherwiseBeMurder = true) ∧ (x.facts.contains .committedInHeatOfPassionCausedBySuddenProvocation = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_232_1, evalCcMurderCond] <;> grind

end CC_232_1

namespace CC_232_2

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .victimConductConstitutesCriminalCodeIndictableOffence = true) ∧ ((x.victimOffenceMaxYears ≥ 5)) ∧ (x.facts.contains .sufficientToDepriveOrdinaryPersonOfSelfControl = true) ∧ (x.facts.contains .accusedActedOnSuddenBeforePassionCooled = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_232_2, evalCcMurderCond] <;> grind

end CC_232_2

namespace CC_232_3

structure Findings where
  hasVictimProvocationQuestion : Bool
  hasLossOfSelfControlQuestion : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_232_3.statement =
      "For s. 232, whether the victim's conduct amounted to provocation under s. 232(2), and whether the accused was deprived of the power of self-control by the provocation alleged, are questions of fact." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_232_3.kind with
    | .definition => (if x.hasVictimProvocationQuestion then true else x.hasLossOfSelfControlQuestion)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_232_3.Findings) : Prop :=
  ((x.hasVictimProvocationQuestion = true) ∨ (x.hasLossOfSelfControlQuestion = true))

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_232_3.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_232_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_232_3] <;> grind

end CC_232_3

namespace CC_232_3_NOPROV

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .victimHadLegalRightToDoAct = true) ∨ (x.facts.contains .accusedIncitedVictimToProvideExcuseForDeathOrBodilyHarm = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_3_NOPROV x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_232_3_NOPROV, evalCcMurderCond] <;> grind

end CC_232_3_NOPROV

namespace CC_232_4

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .culpableHomicideWouldOtherwiseBeMurder = true) ∧ (x.facts.contains .committedByPersonBeingArrestedIllegally = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_232_4, evalCcMurderCond] <;> grind

end CC_232_4

namespace CC_233

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .femaleCausesDeathOfNewlyBornChildByWilfulActOrOmission = true) ∧ (x.facts.contains .notFullyRecoveredFromEffectsOfGivingBirth = true) ∧ ((x.facts.contains .mindDisturbedByReasonOfBirthEffects = true) ∨ (x.facts.contains .mindDisturbedByReasonOfLactationConsequentOnBirth = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_233 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_233, evalCcMurderCond] <;> grind

end CC_233

namespace CC_234

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .isCulpableHomicide = true) ∧ ¬ (x.facts.contains .isMurder = true) ∧ ¬ (x.facts.contains .isInfanticide = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_234 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_234, evalCcMurderCond] <;> grind

end CC_234

namespace CC_235_2

structure Findings where
  hasPartXXIII : Bool
  hasLifeSentence235 : Bool
  hasFirstDegree : Bool
  hasSecondDegree : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_235_2.statement =
      "For Part XXIII (sentencing), the sentence of imprisonment for life prescribed by s. 235 for first or second degree murder is a minimum punishment. Section 235(1) itself is encoded in pilot-cc (CC-235-1) and is not duplicated here." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_235_2.kind with
    | .definition => (if (if x.hasPartXXIII then x.hasLifeSentence235 else false) then (if x.hasFirstDegree then true else x.hasSecondDegree) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_235_2.Findings) : Prop :=
  (x.hasPartXXIII = true) ∧ (x.hasLifeSentence235 = true) ∧ ((x.hasFirstDegree = true) ∨ (x.hasSecondDegree = true))

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_235_2.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_235_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_235_2] <;> grind

end CC_235_2

namespace CC_236_1

structure Findings where
  hasManslaughter : Bool
  hasIndictableRoute : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_236_1.statement =
      "Every person who commits manslaughter is guilty of an indictable offence; the penalty tiers are in paragraphs 236(1)(a) and (b), encoded separately." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_236_1.kind with
    | .prohibition => (if x.hasManslaughter then x.hasIndictableRoute else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_236_1.Findings) : Prop :=
  (x.hasManslaughter = true) ∧ (x.hasIndictableRoute = true)

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_236_1.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_236_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_236_1] <;> grind

end CC_236_1

namespace CC_236_1_a

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .anyFirearmUsed = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_1_a x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_236_1_a, evalCcMurderCond] <;> grind

end CC_236_1_a

namespace CC_236_1_b

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  ¬ (x.facts.contains .anyFirearmUsed = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_236_1_b, evalCcMurderCond] <;> grind

end CC_236_1_b

namespace CC_236_2

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .committedManslaughter = true) ∧ ((x.facts.contains .victimIsIntimatePartner = true) ∧ (x.facts.contains .coerciveOrControllingConductPatternWithSafetyThreatIntent = true) ∨ (x.facts.contains .controlsDirectsOrInfluencesMovementsWithIntentToExploitS279_04 = true) ∨ (x.facts.contains .whileCommittingOrAttemptingSexualOffenceOrForSexualPurpose = true) ∨ (x.facts.contains .motivatedByHateOnListedGround = true))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_236_2, evalCcMurderCond] <;> grind

end CC_236_2

namespace CC_237

structure Findings where
  hasInfanticide : Bool
  hasIndictmentWithinFiveYears : Bool
  hasSummary : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_237.statement =
      "Every female person who commits infanticide is (a) guilty of an indictable offence and liable to imprisonment for not more than five years, or (b) guilty of an offence punishable on summary conviction. External gap: the general summary conviction penalty (s. 787(1))." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_237.kind with
    | .penalty => (if x.hasInfanticide then (if x.hasIndictmentWithinFiveYears then true else x.hasSummary) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_237.Findings) : Prop :=
  (x.hasInfanticide = true) ∧ ((x.hasIndictmentWithinFiveYears = true) ∨ (x.hasSummary = true))

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_237.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_237.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_237] <;> grind

end CC_237

namespace CC_238_1

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .causesDeathInActOfBirthOfChildNotYetHumanBeing = true) ∧ (x.facts.contains .mannerWouldBeMurderIfChildWereHumanBeing = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_238_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_238_1, evalCcMurderCond] <;> grind

end CC_238_1

namespace CC_238_2

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .causesDeathByMeansInGoodFaithConsideredNecessaryToPreserveMotherLife = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_238_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_238_2, evalCcMurderCond] <;> grind

end CC_238_2

namespace CC_239_1

structure Findings where
  hasAttemptedMurder : Bool
  hasIndictableRoute : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_239_1.statement =
      "Every person who attempts by any means to commit murder is guilty of an indictable offence; the penalty tiers are in paragraphs 239(1)(a), (a.1) and (b), encoded separately. Relied on from cc-parties-defences: attempt (s. 24). Case-law gap: the mental element of attempted murder is the intent to kill; the states of mind in s. 229(a)(ii), (b) and (c) are not encoded as sufficient for an attempt." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_239_1.kind with
    | .prohibition => (if x.hasAttemptedMurder then x.hasIndictableRoute else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_239_1.Findings) : Prop :=
  (x.hasAttemptedMurder = true) ∧ (x.hasIndictableRoute = true)

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_239_1.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_239_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_239_1] <;> grind

end CC_239_1

namespace CC_239_1_a_i

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  ((x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∨ (x.facts.contains .anyFirearmUsed = true) ∧ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true)) ∧ ¬ (x.facts.contains .isSecondOrSubsequentOffenceUnderS239_2 = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_i x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_i, evalCcMurderCond] <;> grind

end CC_239_1_a_i

namespace CC_239_1_a_ii

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  ((x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∨ (x.facts.contains .anyFirearmUsed = true) ∧ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true)) ∧ (x.facts.contains .isSecondOrSubsequentOffenceUnderS239_2 = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_ii x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_ii, evalCcMurderCond] <;> grind

end CC_239_1_a_ii

namespace CC_239_1_a_1

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .anyFirearmUsed = true) ∧ ¬ (x.facts.contains .restrictedOrProhibitedFirearmUsed = true) ∧ ¬ (x.facts.contains .committedForBenefitDirectionOrAssociationWithCriminalOrg = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_1, evalCcMurderCond] <;> grind

end CC_239_1_a_1

namespace CC_239_1_b

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  ¬ (x.facts.contains .anyFirearmUsed = true) ∧ ¬ (x.facts.contains .restrictedOrProhibitedFirearmUsed = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_b x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_239_1_b, evalCcMurderCond] <;> grind

end CC_239_1_b

namespace CC_239_2

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  (x.facts.contains .earlierConvictionUnderS239 = true) ∨ (x.facts.contains .earlierConvictionUnderS85_1_2_Or_S244_Or_S244_2 = true) ∨ (x.facts.contains .earlierConvictionUnderS220_236_272_273_279_1_Or_279pt1_344_Or_346 = true) ∧ (x.facts.contains .firearmUsedInEarlierPredicateOffence = true)

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_239_2, evalCcMurderCond] <;> grind

end CC_239_2

namespace CC_239_2_LAPSE

def reference (x : CaLaw.Rules.CcMurderCase) : Prop :=
  ((x.yearsElapsedNonCustody ≥ 10))

theorem correct (x : CaLaw.Rules.CcMurderCase) :
    reference x ↔ CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_2_LAPSE x = true := by
  simp [reference, CaLaw.Rules.evalRuleCcMurderCond, CaLaw.Rules.MurderManslaughter.rule_CC_239_2_LAPSE, evalCcMurderCond] <;> grind

end CC_239_2_LAPSE

namespace CC_239_3

structure Findings where
  hasRepeatAttemptInquiry : Bool
  hasConvictionSequenceMet : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_239_3.statement =
      "For s. 239(2), the only question is the sequence of convictions; no consideration is given to the sequence in which the offences were committed, or to whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_239_3.kind with
    | .definition => (if x.hasRepeatAttemptInquiry then x.hasConvictionSequenceMet else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_239_3.Findings) : Prop :=
  (x.hasRepeatAttemptInquiry = true) ∧ (x.hasConvictionSequenceMet = true)

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_239_3.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_239_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_239_3] <;> grind

end CC_239_3

namespace CC_240

structure Findings where
  hasAccessoryAfterFact : Bool
  hasMurder : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.MurderManslaughter.rule_CC_240.statement =
      "Every one who is an accessory after the fact to murder is guilty of an indictable offence and liable to imprisonment for life. Relied on from cc-parties-defences: accessory after the fact (s. 23(1))." then
    match CaLaw.Rules.MurderManslaughter.rule_CC_240.kind with
    | .penalty => (if x.hasAccessoryAfterFact then x.hasMurder else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_240.Findings) : Prop :=
  (x.hasAccessoryAfterFact = true) ∧ (x.hasMurder = true)

theorem correct (x : CaLaw.Semantics.MurderManslaughterMeaning.CC_240.Findings) :
    reference x ↔ CaLaw.Semantics.MurderManslaughterMeaning.CC_240.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.MurderManslaughter.rule_CC_240] <;> grind

end CC_240

end CaLaw.Semantics.MurderManslaughterMeaning

import CaLaw.Rules.HomicideCausation

/-! Scoped correspondence for cc-homicide-causation. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.HomicideCausationGates
open CaLaw.Rules

namespace CC_222_2

structure Findings where
  causedDeath : Bool
  proposedCulpable : Bool
  culpabilityFound : Bool

/-- Interpret the definition in 222(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HomicideCausation.rule_CC_222_2.statement =
      "Homicide is classified as either culpable or not culpable." then
    match CaLaw.Rules.HomicideCausation.rule_CC_222_2.kind with
    | .definition => x.causedDeath && (x.proposedCulpable == x.culpabilityFound)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HomicideCausationGates.CC_222_2.Findings) : Prop :=
  x.causedDeath = true ∧ x.proposedCulpable = x.culpabilityFound

theorem correct (x : CaLaw.Semantics.HomicideCausationGates.CC_222_2.Findings) :
    reference x ↔ CaLaw.Semantics.HomicideCausationGates.CC_222_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HomicideCausation.rule_CC_222_2] <;> grind

end CC_222_2

namespace CC_222_3

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .causesDeathOfHumanBeing = true) ∧ ¬ (x.facts.contains .homicideIsCulpable = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_222_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_222_3, evalHomicideCond, homicideFactHolds] <;> grind

end CC_222_3

namespace CC_222_4

structure Findings where
  culpable : Bool
  murder : Bool
  infanticide : Bool

/-- Interpret the definition in 222(4) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HomicideCausation.rule_CC_222_4.statement =
      "Culpable homicide is murder, manslaughter, or infanticide. External gaps: murder, manslaughter, and infanticide (ss. 229, 233, 234; proposed cc-murder-manslaughter)." then
    match CaLaw.Rules.HomicideCausation.rule_CC_222_4.kind with
    | .definition => x.culpable && !(x.murder || x.infanticide)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HomicideCausationGates.CC_222_4.Findings) : Prop :=
  (x.culpable = true) ∧ ¬ (x.murder = true) ∧ ¬ (x.infanticide = true)

theorem correct (x : CaLaw.Semantics.HomicideCausationGates.CC_222_4.Findings) :
    reference x ↔ CaLaw.Semantics.HomicideCausationGates.CC_222_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HomicideCausation.rule_CC_222_4] <;> grind

end CC_222_4

namespace CC_223_1

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .childCompletelyProceededLivingFromMother = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_223_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_223_1, evalHomicideCond, homicideFactHolds] <;> grind

end CC_223_1

namespace CC_223_2

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .causesPreOrDuringBirthInjuryToChild = true) ∧ (x.facts.contains .childDiesAfterBecomingHumanBeingFromInjury = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_223_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_223_2, evalHomicideCond, homicideFactHolds] <;> grind

end CC_223_2

namespace CC_224

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .actOrOmissionResultsInDeathOfHumanBeing = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_224 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_224, evalHomicideCond, homicideFactHolds] <;> grind

end CC_224

namespace CC_225

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .causesDangerousBodilyInjury = true) ∧ (x.facts.contains .deathResultsFromBodilyInjury = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_225 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_225, evalHomicideCond, homicideFactHolds] <;> grind

end CC_225

namespace CC_226

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .causesBodilyInjury = true) ∧ (x.facts.contains .deathResultsFromBodilyInjury = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_226 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_226, evalHomicideCond, homicideFactHolds] <;> grind

end CC_226

namespace CC_227_1

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  ((x.facts.contains .isMedicalPractitioner = true) ∨ (x.facts.contains .isNursePractitioner = true)) ∧ (x.facts.contains .providesMaidInAccordanceWithS241_2 = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_1 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_227_1, evalHomicideCond, homicideFactHolds] <;> grind

end CC_227_1

namespace CC_227_2

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .aidsPractitionerProvidingMaidUnderS241_2 = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_2 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_227_2, evalHomicideCond, homicideFactHolds] <;> grind

end CC_227_2

namespace CC_227_3

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .invokesS227_1Or2Exemption = true) ∧ ((x.facts.contains .allExemptionFactsTrue = true) ∨ (x.facts.contains .hasReasonableMistakenBeliefOfExemptionFact = true))

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_3 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_227_3, evalHomicideCond, homicideFactHolds] <;> grind

end CC_227_3

namespace CC_227_4

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .consentsToMaidProvidedUnderS241_2 = true)

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_4 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_227_4, evalHomicideCond, homicideFactHolds] <;> grind

end CC_227_4

namespace CC_227_5_MAID

structure Findings where
  section227Context : Bool
  maidUnder241_1 : Bool

/-- Interpret the definition in 227(5) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HomicideCausation.rule_CC_227_5_MAID.statement =
      "In section 227, 'medical assistance in dying' has the same meaning as in section 241.1 (outside this block, proposed cc-maid-suicide-organs)." then
    match CaLaw.Rules.HomicideCausation.rule_CC_227_5_MAID.kind with
    | .definition => x.maidUnder241_1 && x.section227Context
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HomicideCausationGates.CC_227_5_MAID.Findings) : Prop :=
  (x.section227Context = true) ∧ (x.maidUnder241_1 = true)

theorem correct (x : CaLaw.Semantics.HomicideCausationGates.CC_227_5_MAID.Findings) :
    reference x ↔ CaLaw.Semantics.HomicideCausationGates.CC_227_5_MAID.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HomicideCausation.rule_CC_227_5_MAID] <;> grind

end CC_227_5_MAID

namespace CC_227_5_MP

structure Findings where
  section227Context : Bool
  physicianUnder241_1 : Bool

/-- Interpret the definition in 227(5) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HomicideCausation.rule_CC_227_5_MP.statement =
      "In section 227, 'medical practitioner' has the same meaning as in section 241.1 (outside this block, proposed cc-maid-suicide-organs)." then
    match CaLaw.Rules.HomicideCausation.rule_CC_227_5_MP.kind with
    | .definition => x.physicianUnder241_1 && x.section227Context
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HomicideCausationGates.CC_227_5_MP.Findings) : Prop :=
  (x.section227Context = true) ∧ (x.physicianUnder241_1 = true)

theorem correct (x : CaLaw.Semantics.HomicideCausationGates.CC_227_5_MP.Findings) :
    reference x ↔ CaLaw.Semantics.HomicideCausationGates.CC_227_5_MP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HomicideCausation.rule_CC_227_5_MP] <;> grind

end CC_227_5_MP

namespace CC_227_5_NP

structure Findings where
  section227Context : Bool
  nursePractitionerUnder241_1 : Bool

/-- Interpret the definition in 227(5) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HomicideCausation.rule_CC_227_5_NP.statement =
      "In section 227, 'nurse practitioner' has the same meaning as in section 241.1 (outside this block, proposed cc-maid-suicide-organs)." then
    match CaLaw.Rules.HomicideCausation.rule_CC_227_5_NP.kind with
    | .definition => x.nursePractitionerUnder241_1 && x.section227Context
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HomicideCausationGates.CC_227_5_NP.Findings) : Prop :=
  (x.section227Context = true) ∧ (x.nursePractitionerUnder241_1 = true)

theorem correct (x : CaLaw.Semantics.HomicideCausationGates.CC_227_5_NP.Findings) :
    reference x ↔ CaLaw.Semantics.HomicideCausationGates.CC_227_5_NP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HomicideCausation.rule_CC_227_5_NP] <;> grind

end CC_227_5_NP

namespace CC_228

def reference (x : CaLaw.Rules.HomicideCase) : Prop :=
  (x.facts.contains .causesDeathOfHumanBeing = true) ∧ ((x.facts.contains .byInfluenceOnMindAlone = true) ∨ (x.facts.contains .byDisorderOrDiseaseFromMindAlone = true)) ∧ ¬ ((x.facts.contains .byWilfullyFrightening = true) ∧ (x.facts.contains .victimIsChildOrSickPerson = true))

theorem correct (x : CaLaw.Rules.HomicideCase) :
    reference x ↔ CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_228 x = true := by
  simp [reference, CaLaw.Rules.evalRuleHomicideCond, CaLaw.Rules.HomicideCausation.rule_CC_228, evalHomicideCond, homicideFactHolds] <;> grind

end CC_228

open CaLaw.Rules.HomicideCausation in
example : evalRuleHomicideCond rule_CC_228
    ⟨[.causesDeathOfHumanBeing, .byInfluenceOnMindAlone, .byWilfullyFrightening,
      .victimIsChildOrSickPerson]⟩ = false := by decide
open CaLaw.Rules.HomicideCausation in
example : evalRuleHomicideCond rule_CC_228
    ⟨[.causesDeathOfHumanBeing, .byInfluenceOnMindAlone]⟩ = true := by decide

end CaLaw.Semantics.HomicideCausationGates

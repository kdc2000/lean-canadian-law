import CaLaw.Rules.ExtraordinaryRemediesEntry

/-!
# Criminal Code Part XXVI entry provisions, sections 774 to 776

The six generated records in this block carry their conditions as prose.
Each evaluator below reads the record's kind and its condition list, and
looks up one typed finding for every condition text. The references are
written from the bilingual statute text and do not mention the record.
A reworded or added condition leaves a finding missing, and the
correspondence proof then fails.
-/

set_option maxRecDepth 16384

namespace CaLaw.Semantics.ExtraordinaryRemedies

open CaLaw.Rules CaLaw.Rules.ExtraordinaryRemediesEntry

/-- Every condition the record lists needs a finding, and each finding must
    be true. A condition with no finding fails. -/
def conditionsHold (rule : Rule) (finding : String → Option Bool) : Bool :=
  rule.conditions.all fun condition => finding condition == some true

/-! ## Section 774: the proceedings the Part names -/

namespace Scope

inductive Route where
  | certiorari
  | habeasCorpus
  | mandamus
  | procedendo
  | prohibition
  | other
  deriving DecidableEq

structure Findings where
  criminalMatter : Bool
  route : Route

def listedRoutes : List Route :=
  [.certiorari, .habeasCorpus, .mandamus, .procedendo, .prohibition]

def finding (findings : Findings) (condition : String) : Option Bool :=
  if condition = "The proceeding is in a criminal matter and uses one of the five listed routes." then
    some (findings.criminalMatter && listedRoutes.contains findings.route)
  else none

/-- Whether the proceeding is one that section 774 names. -/
def withinPart (findings : Findings) : Bool :=
  match rule_CC_774.kind with
  | .definition => conditionsHold rule_CC_774 (finding findings)
  | _ => false

def reference (findings : Findings) : Prop :=
  findings.criminalMatter = true ∧
    (findings.route = .certiorari ∨ findings.route = .habeasCorpus ∨
      findings.route = .mandamus ∨ findings.route = .procedendo ∨
      findings.route = .prohibition)

theorem correct (findings : Findings) :
    reference findings ↔ withinPart findings = true := by
  rcases findings with ⟨criminal, route⟩
  cases criminal <;> cases route <;>
    simp [reference, withinPart, conditionsHold, finding, listedRoutes, rule_CC_774]

example : withinPart ⟨true, .habeasCorpus⟩ = true := by decide
example : withinPart ⟨true, .procedendo⟩ = true := by decide
example : withinPart ⟨true, .other⟩ = false := by decide
example : withinPart ⟨false, .certiorari⟩ = false := by decide

end Scope

/-! ## Section 774.1: appearance in person on habeas corpus -/

namespace Appearance

/-- The English text speaks of the subject of a writ. The French text speaks
    of the person for whom an application for a writ was presented. Each
    trigger is a separate finding. -/
structure Findings where
  subjectOfWrit : Bool
  applicationPresented : Bool
  otherProvisionAllowsAbsence : Bool

inductive Outcome where
  | mustAppearInPerson
  | yieldsToOtherProvision
  | reserved
  | notTriggered
  deriving DecidableEq

def finding (findings : Findings) (condition : String) : Option Bool :=
  if condition = "The person is the subject of a writ of habeas corpus within the English wording and a person in respect of whom an application for that writ was submitted within the French wording. Cases turning on the different triggers are reserved." then
    some (findings.subjectOfWrit && findings.applicationPresented)
  else none

/-- Whether the record gives the duty priority over the rest of the Act. -/
def prevailsOverAct : Bool :=
  rule_CC_774_dot_1.overrides.any fun edge =>
    edge.kind == .notwithstanding && edge.target == "any other provision of this Act"

def appearance (findings : Findings) : Outcome :=
  match rule_CC_774_dot_1.kind with
  | .duty =>
    if conditionsHold rule_CC_774_dot_1 (finding findings) then
      if findings.otherProvisionAllowsAbsence && !prevailsOverAct then .yieldsToOtherProvision
      else .mustAppearInPerson
    else if findings.subjectOfWrit || findings.applicationPresented then .reserved
    else .notTriggered
  | _ => .notTriggered

/-- Both language versions impose the duty when both triggers are met, and
    neither does when neither is met. A case that only one version reaches
    is left open. Another provision of the Act never displaces the duty. -/
def reference (findings : Findings) : Outcome :=
  match findings.subjectOfWrit, findings.applicationPresented with
  | true, true => .mustAppearInPerson
  | false, false => .notTriggered
  | _, _ => .reserved

theorem appearance_eq_reference (findings : Findings) :
    appearance findings = reference findings := by
  rcases findings with ⟨writ, application, other⟩
  cases writ <;> cases application <;> cases other <;>
    simp [appearance, reference, conditionsHold, finding, prevailsOverAct, rule_CC_774_dot_1]

def outcomeMatches (q : Findings × Outcome) : Prop :=
  appearance q.1 = q.2

theorem outcomeMatches_iff (q : Findings × Outcome) :
    reference q.1 = q.2 ↔ outcomeMatches q := by
  simp [outcomeMatches, appearance_eq_reference]

/-- The duty does not depend on what another provision of the Act allows. -/
theorem despite_other_provision (writ application other : Bool) :
    appearance ⟨writ, application, other⟩ = appearance ⟨writ, application, false⟩ := by
  simp [appearance_eq_reference, reference]

example : appearance ⟨true, true, true⟩ = .mustAppearInPerson := by decide
example : appearance ⟨false, true, false⟩ = .reserved := by decide
example : appearance ⟨true, false, false⟩ = .reserved := by decide
example : appearance ⟨false, false, true⟩ = .notTriggered := by decide

end Appearance

/-! ## Section 775: further detention without deciding legality -/

namespace Detention

inductive Custody where
  | charged
  | convicted
  | otherCause
  | notInCustody
  deriving DecidableEq

structure Findings where
  partApplies : Bool
  competentForum : Bool
  custody : Custody
  legalityQuestion : Bool

def finding (findings : Findings) (condition : String) : Option Bool :=
  if condition = "A proceeding to which Part XXVI applies has been instituted before a competent judge or court." then
    some (findings.partApplies && findings.competentForum)
  else if condition = "The proceeding was brought by or in respect of a person in custody because they are charged with or convicted of an offence." then
    some ([Custody.charged, Custody.convicted].contains findings.custody)
  else if condition = "The proceeding seeks a determination of the legality of the person's imprisonment." then
    some findings.legalityQuestion
  else none

/-- Whether the judge or court may order further detention without
    determining the legality of the imprisonment. -/
def mayOrderFurtherDetention (findings : Findings) : Bool :=
  match rule_CC_775_DETENTION.kind with
  | .power => conditionsHold rule_CC_775_DETENTION (finding findings)
  | _ => false

def reference (findings : Findings) : Prop :=
  findings.partApplies = true ∧ findings.competentForum = true ∧
    (findings.custody = .charged ∨ findings.custody = .convicted) ∧
    findings.legalityQuestion = true

theorem correct (findings : Findings) :
    reference findings ↔ mayOrderFurtherDetention findings = true := by
  rcases findings with ⟨applies, forum, custody, legality⟩
  cases applies <;> cases forum <;> cases custody <;> cases legality <;>
    simp [reference, mayOrderFurtherDetention, conditionsHold, finding, rule_CC_775_DETENTION]

example : mayOrderFurtherDetention ⟨true, true, .charged, true⟩ = true := by decide
example : mayOrderFurtherDetention ⟨true, true, .convicted, true⟩ = true := by decide
example : mayOrderFurtherDetention ⟨true, true, .otherCause, true⟩ = false := by decide
example : mayOrderFurtherDetention ⟨true, false, .charged, true⟩ = false := by decide
example : mayOrderFurtherDetention ⟨true, true, .convicted, false⟩ = false := by decide

end Detention

/-! ## Section 775: the accompanying direction -/

namespace Direction

inductive Recipient where
  | warrantAuthority
  | otherJudicialOfficer
  | notJudicialOfficer
  deriving DecidableEq

/-- `proceeding` holds the three findings shared with the detention power. -/
structure Findings where
  proceeding : Detention.Findings
  accompaniesDetentionOrder : Bool
  recipient : Recipient
  bestFurthersEnds : Bool

def finding (findings : Findings) (condition : String) : Option Bool :=
  if condition = "The direction accompanies exercise of the interim detention power without deciding legality of the imprisonment." then
    some findings.accompaniesDetentionOrder
  else if condition = "The recipient is the judge, justice or provincial court judge under whose warrant the person is in custody, or another judge, justice or provincial court judge." then
    some ([Recipient.warrantAuthority, Recipient.otherJudicialOfficer].contains findings.recipient)
  else if condition = "The directing judge or court considers that the directed proceeding, evidence or act will best further the ends of justice." then
    some findings.bestFurthersEnds
  else Detention.finding findings.proceeding condition

/-- Whether the judge or court may give the direction. -/
def mayDirect (findings : Findings) : Bool :=
  match rule_CC_775_DIRECTION.kind with
  | .power => conditionsHold rule_CC_775_DIRECTION (finding findings)
  | _ => false

def reference (findings : Findings) : Prop :=
  Detention.reference findings.proceeding ∧
    findings.accompaniesDetentionOrder = true ∧
    (findings.recipient = .warrantAuthority ∨ findings.recipient = .otherJudicialOfficer) ∧
    findings.bestFurthersEnds = true

theorem correct (findings : Findings) :
    reference findings ↔ mayDirect findings = true := by
  rcases findings with ⟨⟨applies, forum, custody, legality⟩, accompanies, recipient, best⟩
  cases custody <;> cases recipient <;>
    simp [reference, Detention.reference, mayDirect, conditionsHold, finding,
      Detention.finding, rule_CC_775_DIRECTION, and_assoc]

/-- A direction is available only where the detention power is. -/
theorem detention_available (findings : Findings) (h : mayDirect findings = true) :
    Detention.mayOrderFurtherDetention findings.proceeding = true :=
  (Detention.correct findings.proceeding).mp ((correct findings).mpr h).1

example : mayDirect ⟨⟨true, true, .charged, true⟩, true, .warrantAuthority, true⟩ = true := by decide
example : mayDirect ⟨⟨true, true, .convicted, true⟩, true, .otherJudicialOfficer, true⟩ = true := by decide
example : mayDirect ⟨⟨true, true, .charged, true⟩, false, .warrantAuthority, true⟩ = false := by decide
example : mayDirect ⟨⟨true, true, .charged, true⟩, true, .notJudicialOfficer, true⟩ = false := by decide
example : mayDirect ⟨⟨true, true, .charged, true⟩, true, .warrantAuthority, false⟩ = false := by decide
example : mayDirect ⟨⟨true, true, .otherCause, true⟩, true, .warrantAuthority, true⟩ = false := by decide

end Direction

/-! ## Section 776(a): an appeal was taken -/

namespace AppealTaken

inductive Appeal where
  | notTaken
  | takenNotConcluded
  | takenConcluded
  deriving DecidableEq

structure Findings where
  appeal : Appeal

def finding (findings : Findings) (condition : String) : Option Bool :=
  if condition = "An appeal of the conviction or order sought to be removed by certiorari was taken, regardless of whether it reached a conclusion." then
    some ([Appeal.takenNotConcluded, Appeal.takenConcluded].contains findings.appeal)
  else none

/-- Whether paragraph (a) bars removal of the conviction or order. -/
def barsRemoval (findings : Findings) : Bool :=
  match rule_CC_776_a.kind with
  | .prohibition => conditionsHold rule_CC_776_a (finding findings)
  | _ => false

def reference (findings : Findings) : Prop :=
  findings.appeal = .takenNotConcluded ∨ findings.appeal = .takenConcluded

theorem correct (findings : Findings) :
    reference findings ↔ barsRemoval findings = true := by
  rcases findings with ⟨appeal⟩
  cases appeal <;>
    simp [reference, barsRemoval, conditionsHold, finding, rule_CC_776_a]

/-- The bar is the same whether or not the appeal reached a conclusion. -/
theorem conclusion_irrelevant :
    barsRemoval ⟨.takenNotConcluded⟩ = barsRemoval ⟨.takenConcluded⟩ := by decide

example : barsRemoval ⟨.takenNotConcluded⟩ = true := by decide
example : barsRemoval ⟨.takenConcluded⟩ = true := by decide
example : barsRemoval ⟨.notTaken⟩ = false := by decide

end AppealTaken

/-! ## Section 776(b): an available appeal was not taken -/

namespace AppealNotTaken

structure Findings where
  appeared : Bool
  pleaded : Bool
  meritsTried : Bool
  appealAvailable : Bool
  defendantAppealed : Bool

def finding (findings : Findings) (condition : String) : Option Bool :=
  if condition = "The defendant appeared and pleaded." then
    some (findings.appeared && findings.pleaded)
  else if condition = "The merits were tried." then
    some findings.meritsTried
  else if condition = "An appeal might have been taken from the conviction or order sought to be removed by certiorari." then
    some findings.appealAvailable
  else if condition = "The defendant did not appeal that conviction or order." then
    some (!findings.defendantAppealed)
  else none

/-- Whether paragraph (b) bars removal of the conviction or order. -/
def barsRemoval (findings : Findings) : Bool :=
  match rule_CC_776_b.kind with
  | .prohibition => conditionsHold rule_CC_776_b (finding findings)
  | _ => false

def reference (findings : Findings) : Prop :=
  findings.appeared = true ∧ findings.pleaded = true ∧ findings.meritsTried = true ∧
    findings.appealAvailable = true ∧ findings.defendantAppealed = false

theorem correct (findings : Findings) :
    reference findings ↔ barsRemoval findings = true := by
  rcases findings with ⟨appeared, pleaded, merits, available, appealed⟩
  cases appeared <;> cases pleaded <;> cases merits <;> cases available <;> cases appealed <;>
    simp [reference, barsRemoval, conditionsHold, finding, rule_CC_776_b]

example : barsRemoval ⟨true, true, true, true, false⟩ = true := by decide
example : barsRemoval ⟨true, true, true, true, true⟩ = false := by decide
example : barsRemoval ⟨true, false, true, true, false⟩ = false := by decide
example : barsRemoval ⟨true, true, false, true, false⟩ = false := by decide
example : barsRemoval ⟨true, true, true, false, false⟩ = false := by decide
example : barsRemoval ⟨false, true, true, true, false⟩ = false := by decide

end AppealNotTaken

end CaLaw.Semantics.ExtraordinaryRemedies

import CaLaw.Rules.RecordsProduction

/-! cc-records-production. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.RecordsProductionMeaning
open CaLaw.Rules

namespace r_CC_278_1_REC

structure Findings where
  hasPersonalInformation : Bool
  hasReasonablePrivacyExpectation : Bool
  hasExcludedInvestigativeRecord : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_1_REC.statement =
      "Defines 'record' for ss. 278.11 to 278.36 as any form of record containing personal information for which there is a reasonable expectation of privacy (including medical, education, employment, child welfare, adoption, social services records, personal journals and diaries, and records protected by federal or provincial legislation), excluding records made by persons responsible for the investigation or prosecution of the offence." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_1_REC.kind with
    | .definition => (if (if x.hasPersonalInformation then x.hasReasonablePrivacyExpectation else false) then (!x.hasExcludedInvestigativeRecord) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_REC.Findings) : Prop :=
  (x.hasPersonalInformation = true) ∧ (x.hasReasonablePrivacyExpectation = true) ∧ ¬ (x.hasExcludedInvestigativeRecord = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_REC.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_REC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_1_REC] <;> grind

end r_CC_278_1_REC

namespace r_CC_278_1_TREC

structure Findings where
  hasRecord : Bool
  hasTherapeuticPurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_1_TREC.statement =
      "Defines 'therapeutic record' for ss. 278.11 to 278.36 as any form of record, regardless of its contents, produced in the course of psychiatric treatment or any therapy or counselling provided by a health care professional entitled under provincial or foreign law to provide it." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_1_TREC.kind with
    | .definition => (if x.hasRecord then x.hasTherapeuticPurpose else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_TREC.Findings) : Prop :=
  (x.hasRecord = true) ∧ (x.hasTherapeuticPurpose = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_TREC.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_TREC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_1_TREC] <;> grind

end r_CC_278_1_TREC

namespace r_CC_278_11_1

structure Findings where
  p1 : Bool -- The proceedings are in respect of a listed sexual offence under paragraph 278.11(1)(a) or a historical equivalent under paragraph 278.11(1)(b), or two or more offences at least one of which is such an offence
  p2 : Bool -- The record or therapeutic record relates to a complainant or a witness and is in the possession or control of a third party

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are in respect of a listed sexual offence under paragraph 278.11(1)(a) or a historical equivalent under paragraph 278.11(1)(b), or two or more offences at least one of which is such an offence" then x.p1 else
  if label = "The record or therapeutic record relates to a complainant or a witness and is in the possession or control of a third party" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_11_1.statement =
      "Except in accordance with ss. 278.12 to 278.19, no record or therapeutic record relating to a complainant or witness in the possession or control of a third party shall be produced to an accused in proceedings for listed sexual offences (or historical equivalents)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_11_1.kind with
    | .prohibition => CaLaw.Rules.RecordsProduction.r_CC_278_11_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_11_1, lookup] <;> grind

end r_CC_278_11_1

namespace r_CC_278_11_2

structure Findings where
  hasProsecutor : Bool
  hasAccused : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_11_2.statement =
      "Defines 'third party' in s. 278.11(1) as a person other than the prosecutor or the accused." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_11_2.kind with
    | .definition => (if (!x.hasProsecutor) then (!x.hasAccused) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_2.Findings) : Prop :=
  ¬ (x.hasProsecutor = true) ∧ ¬ (x.hasAccused = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_11_2] <;> grind

end r_CC_278_11_2

namespace r_CC_278_12_1

structure Findings where
  p1 : Bool -- The accused seeks production of a record or therapeutic record referred to in section 278.11

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused seeks production of a record or therapeutic record referred to in section 278.11" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_1.statement =
      "An accused seeking production of a third-party record or therapeutic record under s. 278.11 must apply to the trial judge." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_1.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_12_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_1, lookup] <;> grind

end r_CC_278_12_1

namespace r_CC_278_12_2

structure Findings where
  hasThirdPartyApplication : Bool
  hasOtherProceeding : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_2.statement =
      "For greater certainty, an application under s. 278.12(1) must not be made to a judge, provincial court judge, or justice presiding at any other proceedings, including a preliminary inquiry." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_2.kind with
    | .prohibition => (if x.hasThirdPartyApplication then x.hasOtherProceeding else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_2.Findings) : Prop :=
  (x.hasThirdPartyApplication = true) ∧ (x.hasOtherProceeding = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_2] <;> grind

end r_CC_278_12_2

namespace r_CC_278_12_3

structure Findings where
  hasThirdPartyApplication : Bool
  hasWritten : Bool
  hasRequiredParticulars : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_3.statement =
      "The application must be in writing and set out: (a) particulars identifying the record or therapeutic record and the holder's name; (b) for a record, grounds establishing likely relevance to a trial issue or witness competence; and (c) for a therapeutic record, grounds establishing it contains evidence that could raise a reasonable doubt as to guilt." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_3.kind with
    | .duty => (if (if x.hasThirdPartyApplication then x.hasWritten else false) then x.hasRequiredParticulars else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_3.Findings) : Prop :=
  (x.hasThirdPartyApplication = true) ∧ (x.hasWritten = true) ∧ (x.hasRequiredParticulars = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_3] <;> grind

end r_CC_278_12_3

namespace r_CC_278_12_4

structure Findings where
  hasListedAssertions : Bool
  hasFurtherGrounds : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_4.statement =
      "Any one or more of the 11 listed assertions in paragraphs (a) to (k) (existence of record, therapy received, relation to incident, prior inconsistent statement, credibility, reliability based merely on therapy, other sexual abuse allegations, sexual activity, recent complaint, sexual reputation, or temporal proximity) are not sufficient on their own to meet the likely-relevance or reasonable-doubt thresholds." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_4.kind with
    | .applicationGate => (if x.hasListedAssertions then (!x.hasFurtherGrounds) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_4.Findings) : Prop :=
  (x.hasListedAssertions = true) ∧ ¬ (x.hasFurtherGrounds = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_4] <;> grind

end r_CC_278_12_4

namespace r_CC_278_12_5

structure Findings where
  hasThirdPartyApplication : Bool
  hasRequiredServiceRecipient : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_5.statement =
      "The accused shall serve the application on the prosecutor, record holder, complainant or witness, and any other known person to whom the record relates at least 60 days before the s. 278.13(1) hearing (or shorter interval allowed by the judge in the interests of justice), and simultaneously serve a Part XXII Form 16.1 subpoena on the record holder." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_5.kind with
    | .duty => (if x.hasThirdPartyApplication then x.hasRequiredServiceRecipient else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_5.Findings) : Prop :=
  (x.hasThirdPartyApplication = true) ∧ (x.hasRequiredServiceRecipient = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_5] <;> grind

end r_CC_278_12_5

namespace r_CC_278_12_6

structure Findings where
  hasThirdPartyApplication : Bool
  hasAdditionalServiceOrder : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_6.statement =
      "The judge may at any time order that the application be served on any person to whom the judge considers the record or therapeutic record may relate." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_6.kind with
    | .power => (if x.hasThirdPartyApplication then x.hasAdditionalServiceOrder else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_6.Findings) : Prop :=
  (x.hasThirdPartyApplication = true) ∧ (x.hasAdditionalServiceOrder = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_6.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_6] <;> grind

end r_CC_278_12_6

namespace r_CC_278_12_7

structure Findings where
  p1 : Bool -- The accused personally serves the application or a subpoena on the complainant

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused personally serves the application or a subpoena on the complainant" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_12_7.statement =
      "The service requirement under s. 278.12(5) is not fulfilled if the accused personally serves the application or a subpoena on the complainant." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_12_7.kind with
    | .applicationGate => CaLaw.Rules.RecordsProduction.r_CC_278_12_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_7.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_12_7, lookup] <;> grind

end r_CC_278_12_7

namespace r_CC_278_13_1

structure Findings where
  hasProductionReviewDecision : Bool
  hasInCamera : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_13_1.statement =
      "The judge shall hold an in camera hearing to determine whether to order the record holder to produce the record or therapeutic record to the court for judicial review." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_13_1.kind with
    | .duty => (if x.hasProductionReviewDecision then x.hasInCamera else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_1.Findings) : Prop :=
  (x.hasProductionReviewDecision = true) ∧ (x.hasInCamera = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_13_1] <;> grind

end r_CC_278_13_1

namespace r_CC_278_13_2

structure Findings where
  hasHolder : Bool
  hasComplainant : Bool
  hasWitness : Bool
  hasAffectedPerson : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_13_2.statement =
      "The record holder, complainant or witness, and any other person to whom the record relates may appear and make submissions at the hearing, and are not compellable as witnesses at the hearing." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_13_2.kind with
    | .permission => (if (if (if x.hasHolder then true else x.hasComplainant) then true else x.hasWitness) then true else x.hasAffectedPerson)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_2.Findings) : Prop :=
  ((x.hasHolder = true) ∨ (x.hasComplainant = true) ∨ (x.hasWitness = true) ∨ (x.hasAffectedPerson = true))

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_13_2] <;> grind

end r_CC_278_13_2

namespace r_CC_278_13_3

structure Findings where
  p1 : Bool -- The person referred to in subsection 278.13(2) participates in the hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person referred to in subsection 278.13(2) participates in the hearing" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_13_3.statement =
      "The judge shall, as soon as feasible, inform any person referred to in s. 278.13(2) who participates in the hearing of their right to be represented by counsel." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_13_3.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_13_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_13_3, lookup] <;> grind

end r_CC_278_13_3

namespace r_CC_278_13_4

structure Findings where
  hasCoveredParticipant : Bool
  hasHearingParticipation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_13_4.statement =
      "An order for costs must not be made against a person referred to in s. 278.13(2) in respect of their participation in the hearing." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_13_4.kind with
    | .prohibition => (if x.hasCoveredParticipant then x.hasHearingParticipation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_4.Findings) : Prop :=
  (x.hasCoveredParticipant = true) ∧ (x.hasHearingParticipation = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_13_4] <;> grind

end r_CC_278_13_4

namespace r_CC_278_14_1

structure Findings where
  p1 : Bool -- The hearing under section 278.13 has been held
  p2 : Bool -- The application was made in accordance with subsections 278.12(2) to (6)
  p3 : Bool -- The accused established likely relevance (for a record) or evidence that could raise a reasonable doubt as to guilt (for a therapeutic record)
  p4 : Bool -- Production of all or part of the record or therapeutic record is necessary in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The hearing under section 278.13 has been held" then x.p1 else
  if label = "The application was made in accordance with subsections 278.12(2) to (6)" then x.p2 else
  if label = "The accused established likely relevance (for a record) or evidence that could raise a reasonable doubt as to guilt (for a therapeutic record)" then x.p3 else
  if label = "Production of all or part of the record or therapeutic record is necessary in the interests of justice" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_14_1.statement =
      "After the s. 278.13 hearing, the judge may order the holder to produce all or part of the record or therapeutic record to the court for review if satisfied that (a) the application complied with ss. 278.12(2) to (6), (b) likely relevance (for a record) or evidence that could raise a reasonable doubt (for a therapeutic record) is established, and (c) production is necessary in the interests of justice." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_14_1.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_14_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_14_1, lookup] <;> grind

end r_CC_278_14_1

namespace r_CC_278_14_2

structure Findings where
  hasReviewProductionDecision : Bool
  hasRelevantStatutoryFactors : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_14_2.statement =
      "In deciding whether to order production for review, the judge shall weigh salutary and deleterious effects on the accused's right to full answer and defence and on the privacy, personal security, and equality rights of the complainant, witness, or related persons, taking into account the 8 factors in paragraphs (a) to (h)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_14_2.kind with
    | .duty => (if x.hasReviewProductionDecision then x.hasRelevantStatutoryFactors else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_2.Findings) : Prop :=
  (x.hasReviewProductionDecision = true) ∧ (x.hasRelevantStatutoryFactors = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_14_2] <;> grind

end r_CC_278_14_2

namespace r_CC_278_15_1

structure Findings where
  p1 : Bool -- The judge has ordered production of the record or therapeutic record, or part of it, for review

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge has ordered production of the record or therapeutic record, or part of it, for review" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_15_1.statement =
      "If production for review is ordered, the judge shall review the record or therapeutic record (or part) in the absence of the parties to determine whether it should be produced to the accused." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_15_1.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_15_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_15_1, lookup] <;> grind

end r_CC_278_15_1

namespace r_CC_278_15_2

structure Findings where
  p1 : Bool -- The judge considers that an in camera hearing will assist in making the determination

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge considers that an in camera hearing will assist in making the determination" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_15_2.statement =
      "The judge may hold an in camera hearing if the judge considers that it will assist in making the determination under s. 278.15(1)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_15_2.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_15_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_15_2, lookup] <;> grind

end r_CC_278_15_2

namespace r_CC_278_15_3

structure Findings where
  hasSecondHearing : Bool
  hasParticipationProtections : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_15_3.statement =
      "Subsections 278.13(2) to (4) (standing, non-compellability, right to counsel notice, and bar on costs) apply to a hearing under s. 278.15(2)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_15_3.kind with
    | .applicationGate => (if x.hasSecondHearing then x.hasParticipationProtections else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_3.Findings) : Prop :=
  (x.hasSecondHearing = true) ∧ (x.hasParticipationProtections = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_15_3] <;> grind

end r_CC_278_15_3

namespace r_CC_278_16_1

structure Findings where
  p1 : Bool -- The record, or part of it, is likely relevant to an issue at trial or to the competence of a witness to testify
  p2 : Bool -- Its production is necessary in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The record, or part of it, is likely relevant to an issue at trial or to the competence of a witness to testify" then x.p1 else
  if label = "Its production is necessary in the interests of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_1.statement =
      "If satisfied that a record (or part) is likely relevant to a trial issue or witness competence and its production is necessary in the interests of justice, the judge may order it produced to the accused, subject to any conditions imposed under s. 278.16(4)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_1.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_16_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_1, lookup] <;> grind

end r_CC_278_16_1

namespace r_CC_278_16_2

structure Findings where
  p1 : Bool -- The therapeutic record, or part of it, contains evidence that is likely to raise a reasonable doubt as to the accused's guilt
  p2 : Bool -- The evidence is not available from any other source

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The therapeutic record, or part of it, contains evidence that is likely to raise a reasonable doubt as to the accused's guilt" then x.p1 else
  if label = "The evidence is not available from any other source" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_2.statement =
      "If satisfied that a therapeutic record (or part) contains evidence likely to raise a reasonable doubt as to the accused's guilt and not available from any other source, the judge may order it produced to the accused, subject to any conditions imposed under s. 278.16(4)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_2.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_16_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_2, lookup] <;> grind

end r_CC_278_16_2

namespace r_CC_278_16_3

structure Findings where
  hasAccusedProductionDecision : Bool
  hasRelevantStatutoryFactors : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_3.statement =
      "In deciding whether to order production to the accused, the judge shall weigh salutary and deleterious effects on full answer and defence and on privacy, personal security, and equality rights, and take into account the factors in ss. 278.14(2)(a) to (h)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_3.kind with
    | .duty => (if x.hasAccusedProductionDecision then x.hasRelevantStatutoryFactors else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_3.Findings) : Prop :=
  (x.hasAccusedProductionDecision = true) ∧ (x.hasRelevantStatutoryFactors = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_3] <;> grind

end r_CC_278_16_3

namespace r_CC_278_16_4

structure Findings where
  p1 : Bool -- The judge orders production of the record or therapeutic record, or part of it, to the accused

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge orders production of the record or therapeutic record, or part of it, to the accused" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_4.statement =
      "When ordering production to the accused, the judge may impose conditions (including editing, copy instead of original, non-disclosure, viewing only at court offices, copy restrictions, and severing identifying details under paragraphs (a) to (f)) to protect the interests of justice and privacy, personal security, and equality interests." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_4.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_16_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_4, lookup] <;> grind

end r_CC_278_16_4

namespace r_CC_278_16_5

structure Findings where
  p1 : Bool -- The judge orders production of the record or therapeutic record, or part of it, to the accused
  p2 : Bool -- The judge does not determine that providing a copy to the prosecutor is not in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge orders production of the record or therapeutic record, or part of it, to the accused" then x.p1 else
  if label = "The judge does not determine that providing a copy to the prosecutor is not in the interests of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_5.statement =
      "When ordering production to the accused, the judge shall direct that a copy be provided to the prosecutor unless the judge determines it is not in the interests of justice to do so." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_5.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_16_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_5, lookup] <;> grind

end r_CC_278_16_5

namespace r_CC_278_16_6

structure Findings where
  hasProducedUnder278_16 : Bool
  hasProposedOtherProceeding : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_6.statement =
      "A record or therapeutic record (or part) produced to the accused under an order under s. 278.16(1) must not be used in any other proceedings." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_6.kind with
    | .prohibition => (if x.hasProducedUnder278_16 then x.hasProposedOtherProceeding else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_6.Findings) : Prop :=
  (x.hasProducedUnder278_16 = true) ∧ (x.hasProposedOtherProceeding = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_6.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_6] <;> grind

end r_CC_278_16_6

namespace r_CC_278_16_7

structure Findings where
  p1 : Bool -- The judge refuses to order production of the record or therapeutic record, or part of it, to the accused
  p2 : Bool -- No court orders otherwise

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge refuses to order production of the record or therapeutic record, or part of it, to the accused" then x.p1 else
  if label = "No court orders otherwise" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_16_7.statement =
      "If the judge refuses production to the accused, the record or therapeutic record (or part) must, unless a court orders otherwise, be kept in a sealed package by the court until the later of the end of the appeal period and completion of any appeal, and then returned to the person lawfully entitled to possession or control." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_16_7.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_16_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_7.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_7.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_16_7, lookup] <;> grind

end r_CC_278_16_7

namespace r_CC_278_17_1

structure Findings where
  hasOrderProduction : Bool
  hasRefuseProduction : Bool
  hasReasonsRequiredAtStage : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_17_1.statement =
      "The judge shall provide reasons for ordering or refusing to order production of a record or therapeutic record (or part) under s. 278.14(1) or s. 278.16(1) or (2)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_17_1.kind with
    | .duty => (if (if x.hasOrderProduction then true else x.hasRefuseProduction) then x.hasReasonsRequiredAtStage else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_1.Findings) : Prop :=
  ((x.hasOrderProduction = true) ∨ (x.hasRefuseProduction = true)) ∧ (x.hasReasonsRequiredAtStage = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_17_1] <;> grind

end r_CC_278_17_1

namespace r_CC_278_17_2

structure Findings where
  hasProductionReasons : Bool
  hasEnteredOrWritten : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_17_2.statement =
      "Reasons provided under s. 278.17(1) must be entered in the record of the proceedings or, if the proceedings are not recorded, provided in writing." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_17_2.kind with
    | .duty => (if x.hasProductionReasons then x.hasEnteredOrWritten else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_2.Findings) : Prop :=
  (x.hasProductionReasons = true) ∧ (x.hasEnteredOrWritten = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_17_2] <;> grind

end r_CC_278_17_2

namespace r_CC_278_18_1

structure Findings where
  hasApplicationOrProtectedEvidence : Bool
  hasDissemination : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_18_1.statement =
      "No person shall publish in any document, or broadcast or transmit in any way: (a) contents of a s. 278.12(1) application; (b) evidence, information, or submissions at a s. 278.13(1) or 278.15(2) hearing; or (c) the judge's determination under s. 278.14(1) or 278.16(1)/(2) and s. 278.17 reasons, unless the judge orders publication after considering interests of justice and privacy." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_18_1.kind with
    | .prohibition => (if x.hasApplicationOrProtectedEvidence then x.hasDissemination else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1.Findings) : Prop :=
  (x.hasApplicationOrProtectedEvidence = true) ∧ (x.hasDissemination = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_18_1] <;> grind

end r_CC_278_18_1

namespace r_CC_278_18_1_1

structure Findings where
  hasJusticeAdministrationWithoutCommunityAim : Bool
  hasLawfulPersonalDisclosure : Bool
  hasOtherListedException : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_18_1_1.statement =
      "The publication ban in s. 278.18(1) does not apply to disclosures: (a) in the course of the administration of justice not aimed at making the information known in the community; (b) by a complainant or witness about themselves without intentionally or recklessly identifying another protected person; or (c) by a complainant or witness not aimed at making the information known to the public (including to legal/health professionals or persons in a relationship of trust)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_18_1_1.kind with
    | .exemption => (if (if x.hasJusticeAdministrationWithoutCommunityAim then true else x.hasLawfulPersonalDisclosure) then true else x.hasOtherListedException)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1_1.Findings) : Prop :=
  ((x.hasJusticeAdministrationWithoutCommunityAim = true) ∨ (x.hasLawfulPersonalDisclosure = true) ∨ (x.hasOtherListedException = true))

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_18_1_1] <;> grind

end r_CC_278_18_1_1

namespace r_CC_278_18_2

structure Findings where
  p1 : Bool -- The person contravenes subsection 278.18(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes subsection 278.18(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_18_2.statement =
      "Every person who contravenes the publication ban in s. 278.18(1) is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_18_2.kind with
    | .penalty => CaLaw.Rules.RecordsProduction.r_CC_278_18_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_18_2, lookup] <;> grind

end r_CC_278_18_2

namespace r_CC_278_19

structure Findings where
  hasAppeal675Or676 : Bool
  hasProductionDecision : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_19.statement =
      "For the purposes of appeals under ss. 675 and 676, a determination to make or refuse a production order under s. 278.14(1) or s. 278.16(1) or (2) is deemed to be a question of law." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_19.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasProductionDecision else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_19.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasProductionDecision = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_19.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_19.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_19] <;> grind

end r_CC_278_19

namespace r_CC_278_2_1

structure Findings where
  p1 : Bool -- The proceedings are in respect of a listed sexual offence under paragraph 278.2(1)(a) or a historical equivalent under paragraph 278.2(1)(b), or two or more offences at least one of which is such an offence
  p2 : Bool -- The record or therapeutic record relates to a complainant or a witness and is in the possession or control of the prosecutor

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are in respect of a listed sexual offence under paragraph 278.2(1)(a) or a historical equivalent under paragraph 278.2(1)(b), or two or more offences at least one of which is such an offence" then x.p1 else
  if label = "The record or therapeutic record relates to a complainant or a witness and is in the possession or control of the prosecutor" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_2_1.statement =
      "Except in accordance with ss. 278.21 to 278.28, no record or therapeutic record relating to a complainant or witness in the possession or control of the prosecutor shall be produced to an accused in proceedings for listed sexual offences (or historical equivalents)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_2_1.kind with
    | .prohibition => CaLaw.Rules.RecordsProduction.r_CC_278_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_2_1, lookup] <;> grind

end r_CC_278_2_1

namespace r_CC_278_2_2

structure Findings where
  hasIntendsToAdduce : Bool
  hasDirectlyRelatedRecord : Bool
  hasOtherPermittedCategory : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_2_2.statement =
      "The prosecutor may produce to the accused: (a) a record (or part) the prosecutor intends to adduce or that directly relates to the subject-matter activity of the charge; (b) a record or therapeutic record (or part) if the complainant or witness agrees to disclosure; and (c) any communication between the accused and the complainant." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_2_2.kind with
    | .permission => (if (if x.hasIntendsToAdduce then true else x.hasDirectlyRelatedRecord) then true else x.hasOtherPermittedCategory)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_2.Findings) : Prop :=
  ((x.hasIntendsToAdduce = true) ∨ (x.hasDirectlyRelatedRecord = true) ∨ (x.hasOtherPermittedCategory = true))

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_2_2] <;> grind

end r_CC_278_2_2

namespace r_CC_278_2_3

structure Findings where
  p1 : Bool -- A record or therapeutic record to which section 278.2 applies is in the possession or control of the prosecutor

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A record or therapeutic record to which section 278.2 applies is in the possession or control of the prosecutor" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_2_3.statement =
      "Subject to s. 278.2(2), if a record or therapeutic record to which s. 278.2 applies is in the prosecutor's possession or control, the prosecutor shall notify the accused of that fact without disclosing its contents." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_2_3.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_2_3, lookup] <;> grind

end r_CC_278_2_3

namespace r_CC_278_2_4

structure Findings where
  hasProsecutorProduced : Bool
  hasAdmissibilityRegime : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_2_4.statement =
      "Production by the prosecutor under s. 278.2(2) does not affect the application of the admissibility regime in ss. 278.29 to 278.38 (encoded in sibling block cc-records-admissibility)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_2_4.kind with
    | .saving => (if x.hasProsecutorProduced then x.hasAdmissibilityRegime else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_4.Findings) : Prop :=
  (x.hasProsecutorProduced = true) ∧ (x.hasAdmissibilityRegime = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_2_4] <;> grind

end r_CC_278_2_4

namespace r_CC_278_21_1

structure Findings where
  p1 : Bool -- The accused seeks production of a record or therapeutic record referred to in subsection 278.2(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused seeks production of a record or therapeutic record referred to in subsection 278.2(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_1.statement =
      "An accused seeking production of a prosecutor-possessed record or therapeutic record under s. 278.2(1) must apply to the trial judge." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_1.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_21_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_1, lookup] <;> grind

end r_CC_278_21_1

namespace r_CC_278_21_2

structure Findings where
  hasProsecutorRecordApplication : Bool
  hasOtherProceeding : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_2.statement =
      "For greater certainty, an application under s. 278.21(1) must not be made to a judge, provincial court judge, or justice presiding at any other proceedings, including a preliminary inquiry." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_2.kind with
    | .prohibition => (if x.hasProsecutorRecordApplication then x.hasOtherProceeding else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_2.Findings) : Prop :=
  (x.hasProsecutorRecordApplication = true) ∧ (x.hasOtherProceeding = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_2] <;> grind

end r_CC_278_21_2

namespace r_CC_278_21_3

structure Findings where
  hasProsecutorRecordApplication : Bool
  hasWritten : Bool
  hasRequiredParticulars : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_3.statement =
      "The application must be in writing and set out: (a) particulars identifying the record or therapeutic record; (b) for a record, grounds establishing likely relevance to a trial issue or witness competence; and (c) for a therapeutic record, grounds establishing it contains evidence that could raise a reasonable doubt as to guilt." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_3.kind with
    | .duty => (if (if x.hasProsecutorRecordApplication then x.hasWritten else false) then x.hasRequiredParticulars else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_3.Findings) : Prop :=
  (x.hasProsecutorRecordApplication = true) ∧ (x.hasWritten = true) ∧ (x.hasRequiredParticulars = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_3] <;> grind

end r_CC_278_21_3

namespace r_CC_278_21_4

structure Findings where
  hasListedAssertions : Bool
  hasFurtherGrounds : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_4.statement =
      "Any one or more of the 11 listed assertions in paragraphs (a) to (k) are not sufficient on their own to establish that the record is likely relevant or that the therapeutic record contains evidence that could raise a reasonable doubt as to guilt." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_4.kind with
    | .applicationGate => (if x.hasListedAssertions then (!x.hasFurtherGrounds) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_4.Findings) : Prop :=
  (x.hasListedAssertions = true) ∧ ¬ (x.hasFurtherGrounds = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_4] <;> grind

end r_CC_278_21_4

namespace r_CC_278_21_5

structure Findings where
  hasProsecutorRecordApplication : Bool
  hasRequiredServiceRecipient : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_5.statement =
      "The accused shall serve the application on the prosecutor, complainant or witness, and any other known person to whom the record relates at least 60 days before the s. 278.22(1) hearing or within any shorter interval the judge allows in the interests of justice." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_5.kind with
    | .duty => (if x.hasProsecutorRecordApplication then x.hasRequiredServiceRecipient else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_5.Findings) : Prop :=
  (x.hasProsecutorRecordApplication = true) ∧ (x.hasRequiredServiceRecipient = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_5] <;> grind

end r_CC_278_21_5

namespace r_CC_278_21_6

structure Findings where
  hasProsecutorRecordApplication : Bool
  hasAdditionalServiceOrder : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_6.statement =
      "The judge may at any time order that the application be served on any person to whom the judge considers the record or therapeutic record may relate." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_6.kind with
    | .power => (if x.hasProsecutorRecordApplication then x.hasAdditionalServiceOrder else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_6.Findings) : Prop :=
  (x.hasProsecutorRecordApplication = true) ∧ (x.hasAdditionalServiceOrder = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_6.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_6] <;> grind

end r_CC_278_21_6

namespace r_CC_278_21_7

structure Findings where
  p1 : Bool -- The accused personally serves the application on the complainant

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused personally serves the application on the complainant" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_21_7.statement =
      "The service requirement under s. 278.21(5) is not fulfilled if the accused personally serves the application on the complainant." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_21_7.kind with
    | .applicationGate => CaLaw.Rules.RecordsProduction.r_CC_278_21_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_7.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_21_7, lookup] <;> grind

end r_CC_278_21_7

namespace r_CC_278_22_1

structure Findings where
  hasProsecutorProductionReview : Bool
  hasInCamera : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_22_1.statement =
      "The judge shall hold an in camera hearing to determine whether to order the prosecutor to produce the record or therapeutic record to the court for review by the judge." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_22_1.kind with
    | .duty => (if x.hasProsecutorProductionReview then x.hasInCamera else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_1.Findings) : Prop :=
  (x.hasProsecutorProductionReview = true) ∧ (x.hasInCamera = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_22_1] <;> grind

end r_CC_278_22_1

namespace r_CC_278_22_2

structure Findings where
  hasComplainant : Bool
  hasWitness : Bool
  hasAffectedPerson : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_22_2.statement =
      "The complainant or witness and any other person to whom the record relates may appear and make submissions at the hearing, and are not compellable as witnesses at the hearing." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_22_2.kind with
    | .permission => (if (if x.hasComplainant then true else x.hasWitness) then true else x.hasAffectedPerson)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_2.Findings) : Prop :=
  ((x.hasComplainant = true) ∨ (x.hasWitness = true) ∨ (x.hasAffectedPerson = true))

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_22_2] <;> grind

end r_CC_278_22_2

namespace r_CC_278_22_3

structure Findings where
  p1 : Bool -- The person referred to in subsection 278.22(2) participates in the hearing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person referred to in subsection 278.22(2) participates in the hearing" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_22_3.statement =
      "The judge shall, as soon as feasible, inform any person referred to in s. 278.22(2) who participates in the hearing of their right to be represented by counsel." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_22_3.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_22_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_22_3, lookup] <;> grind

end r_CC_278_22_3

namespace r_CC_278_22_4

structure Findings where
  hasCoveredParticipant : Bool
  hasHearingParticipation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_22_4.statement =
      "An order for costs must not be made against a person referred to in s. 278.22(2) in respect of their participation in the hearing." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_22_4.kind with
    | .prohibition => (if x.hasCoveredParticipant then x.hasHearingParticipation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_4.Findings) : Prop :=
  (x.hasCoveredParticipant = true) ∧ (x.hasHearingParticipation = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_22_4] <;> grind

end r_CC_278_22_4

namespace r_CC_278_23_1

structure Findings where
  p1 : Bool -- The hearing under section 278.22 has been held
  p2 : Bool -- The application was made in accordance with subsections 278.21(2) to (6)
  p3 : Bool -- The accused established likely relevance (for a record) or evidence that could raise a reasonable doubt as to guilt (for a therapeutic record)
  p4 : Bool -- Production of all or part of the record or therapeutic record is necessary in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The hearing under section 278.22 has been held" then x.p1 else
  if label = "The application was made in accordance with subsections 278.21(2) to (6)" then x.p2 else
  if label = "The accused established likely relevance (for a record) or evidence that could raise a reasonable doubt as to guilt (for a therapeutic record)" then x.p3 else
  if label = "Production of all or part of the record or therapeutic record is necessary in the interests of justice" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_23_1.statement =
      "After the s. 278.22 hearing, the judge may order the prosecutor to produce all or part of the record or therapeutic record to the court for review if satisfied that (a) the application complied with ss. 278.21(2) to (6), (b) likely relevance (for a record) or evidence that could raise a reasonable doubt (for a therapeutic record) is established, and (c) production is necessary in the interests of justice." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_23_1.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_23_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_23_1, lookup] <;> grind

end r_CC_278_23_1

namespace r_CC_278_23_2

structure Findings where
  hasProsecutorReviewDecision : Bool
  hasRelevantFactors : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_23_2.statement =
      "In deciding whether to order production for review, the judge shall weigh salutary and deleterious effects on full answer and defence and on privacy, personal security, and equality rights, taking into account the 8 factors in paragraphs (a) to (h)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_23_2.kind with
    | .duty => (if x.hasProsecutorReviewDecision then x.hasRelevantFactors else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_2.Findings) : Prop :=
  (x.hasProsecutorReviewDecision = true) ∧ (x.hasRelevantFactors = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_23_2] <;> grind

end r_CC_278_23_2

namespace r_CC_278_24_1

structure Findings where
  p1 : Bool -- The judge has ordered production of the record or therapeutic record, or part of it, for review

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge has ordered production of the record or therapeutic record, or part of it, for review" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_24_1.statement =
      "If production for review is ordered, the judge shall review the record or therapeutic record (or part) in the absence of the parties to determine whether it should be produced to the accused." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_24_1.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_24_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_24_1, lookup] <;> grind

end r_CC_278_24_1

namespace r_CC_278_24_2

structure Findings where
  p1 : Bool -- The judge considers that an in camera hearing will assist in making the determination

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge considers that an in camera hearing will assist in making the determination" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_24_2.statement =
      "The judge may hold an in camera hearing if the judge considers that it will assist in making the determination under s. 278.24(1)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_24_2.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_24_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_24_2, lookup] <;> grind

end r_CC_278_24_2

namespace r_CC_278_24_3

structure Findings where
  hasSecondHearing : Bool
  hasParticipationProtections : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_24_3.statement =
      "Subsections 278.22(2) to (4) (standing, non-compellability, right to counsel notice, and bar on costs) apply to a hearing under s. 278.24(2)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_24_3.kind with
    | .applicationGate => (if x.hasSecondHearing then x.hasParticipationProtections else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_3.Findings) : Prop :=
  (x.hasSecondHearing = true) ∧ (x.hasParticipationProtections = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_24_3] <;> grind

end r_CC_278_24_3

namespace r_CC_278_25_1

structure Findings where
  p1 : Bool -- The record, or part of it, is likely relevant to an issue at trial or to the competence of a witness to testify
  p2 : Bool -- Its production is necessary in the interests of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The record, or part of it, is likely relevant to an issue at trial or to the competence of a witness to testify" then x.p1 else
  if label = "Its production is necessary in the interests of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_25_1.statement =
      "If satisfied that a record (or part) is likely relevant to a trial issue or witness competence and its production is necessary in the interests of justice, the judge may order it produced to the accused, subject to any conditions imposed under s. 278.25(4)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_25_1.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_25_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_25_1, lookup] <;> grind

end r_CC_278_25_1

namespace r_CC_278_25_2

structure Findings where
  p1 : Bool -- The therapeutic record, or part of it, contains evidence that is likely to raise a reasonable doubt as to the accused's guilt
  p2 : Bool -- The evidence is not available from any other source

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The therapeutic record, or part of it, contains evidence that is likely to raise a reasonable doubt as to the accused's guilt" then x.p1 else
  if label = "The evidence is not available from any other source" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_25_2.statement =
      "If satisfied that a therapeutic record (or part) contains evidence likely to raise a reasonable doubt as to the accused's guilt and not available from any other source, the judge may order it produced to the accused, subject to any conditions imposed under s. 278.25(4)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_25_2.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_25_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_25_2, lookup] <;> grind

end r_CC_278_25_2

namespace r_CC_278_25_3

structure Findings where
  hasProductionToAccused : Bool
  hasRelevantFactors : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_25_3.statement =
      "In deciding whether to order production to the accused, the judge shall weigh salutary and deleterious effects on full answer and defence and on privacy, personal security, and equality rights, and take into account the factors in ss. 278.23(2)(a) to (h)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_25_3.kind with
    | .duty => (if x.hasProductionToAccused then x.hasRelevantFactors else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_3.Findings) : Prop :=
  (x.hasProductionToAccused = true) ∧ (x.hasRelevantFactors = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_25_3] <;> grind

end r_CC_278_25_3

namespace r_CC_278_25_4

structure Findings where
  p1 : Bool -- The judge orders production of the record or therapeutic record, or part of it, to the accused

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge orders production of the record or therapeutic record, or part of it, to the accused" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_25_4.statement =
      "When ordering production to the accused, the judge may impose conditions (including editing, copy instead of original, non-disclosure, viewing only at court offices, copy restrictions, and severing identifying details under paragraphs (a) to (f)) to protect the interests of justice and privacy, personal security, and equality interests." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_25_4.kind with
    | .power => CaLaw.Rules.RecordsProduction.r_CC_278_25_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_25_4, lookup] <;> grind

end r_CC_278_25_4

namespace r_CC_278_25_5

structure Findings where
  hasProducedUnder278_25 : Bool
  hasProposedOtherProceeding : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_25_5.statement =
      "A record or therapeutic record (or part) produced to the accused under an order under s. 278.25(1) must not be used in any other proceedings." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_25_5.kind with
    | .prohibition => (if x.hasProducedUnder278_25 then x.hasProposedOtherProceeding else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_5.Findings) : Prop :=
  (x.hasProducedUnder278_25 = true) ∧ (x.hasProposedOtherProceeding = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_25_5] <;> grind

end r_CC_278_25_5

namespace r_CC_278_25_6

structure Findings where
  p1 : Bool -- The judge refuses to order production of the record or therapeutic record, or part of it, to the accused
  p2 : Bool -- No court orders otherwise

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge refuses to order production of the record or therapeutic record, or part of it, to the accused" then x.p1 else
  if label = "No court orders otherwise" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_25_6.statement =
      "If the judge refuses production to the accused, the record or therapeutic record (or part) must, unless a court orders otherwise, be kept in a sealed package by the court until the later of the end of the appeal period and completion of any appeal, and then returned to the prosecutor or the person lawfully entitled to possession or control." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_25_6.kind with
    | .duty => CaLaw.Rules.RecordsProduction.r_CC_278_25_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_6.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_25_6, lookup] <;> grind

end r_CC_278_25_6

namespace r_CC_278_26_1

structure Findings where
  hasOrderProduction : Bool
  hasRefuseProduction : Bool
  hasReasonsRequiredAtStage : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_26_1.statement =
      "The judge shall provide reasons for ordering or refusing to order production of a record or therapeutic record (or part) under s. 278.23(1) or s. 278.25(1) or (2)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_26_1.kind with
    | .duty => (if (if x.hasOrderProduction then true else x.hasRefuseProduction) then x.hasReasonsRequiredAtStage else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_1.Findings) : Prop :=
  ((x.hasOrderProduction = true) ∨ (x.hasRefuseProduction = true)) ∧ (x.hasReasonsRequiredAtStage = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_26_1] <;> grind

end r_CC_278_26_1

namespace r_CC_278_26_2

structure Findings where
  hasProductionReasons : Bool
  hasEnteredOrWritten : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_26_2.statement =
      "Reasons provided under s. 278.26(1) must be entered in the record of the proceedings or, if the proceedings are not recorded, provided in writing." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_26_2.kind with
    | .duty => (if x.hasProductionReasons then x.hasEnteredOrWritten else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_2.Findings) : Prop :=
  (x.hasProductionReasons = true) ∧ (x.hasEnteredOrWritten = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_26_2] <;> grind

end r_CC_278_26_2

namespace r_CC_278_27_1

structure Findings where
  hasProtectedContent : Bool
  hasDissemination : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_27_1.statement =
      "No person shall publish in any document, or broadcast or transmit in any way: (a) contents of a s. 278.21(1) application; (b) evidence, information, or submissions at a s. 278.22(1) or 278.24(2) hearing; or (c) the judge's determination under s. 278.23(1) or 278.25(1)/(2) and s. 278.26 reasons, unless the judge orders publication after considering interests of justice and privacy." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_27_1.kind with
    | .prohibition => (if x.hasProtectedContent then x.hasDissemination else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1.Findings) : Prop :=
  (x.hasProtectedContent = true) ∧ (x.hasDissemination = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_27_1] <;> grind

end r_CC_278_27_1

namespace r_CC_278_27_1_1

structure Findings where
  hasJusticeAdministrationWithoutCommunityAim : Bool
  hasLawfulPersonalDisclosure : Bool
  hasOtherListedException : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_27_1_1.statement =
      "The publication ban in s. 278.27(1) does not apply to disclosures: (a) in the course of the administration of justice not aimed at making the information known in the community; (b) by a complainant or witness about themselves without intentionally or recklessly identifying another protected person; or (c) by a complainant or witness not aimed at making the information known to the public (including to legal/health professionals or persons in a relationship of trust)." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_27_1_1.kind with
    | .exemption => (if (if x.hasJusticeAdministrationWithoutCommunityAim then true else x.hasLawfulPersonalDisclosure) then true else x.hasOtherListedException)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1_1.Findings) : Prop :=
  ((x.hasJusticeAdministrationWithoutCommunityAim = true) ∨ (x.hasLawfulPersonalDisclosure = true) ∨ (x.hasOtherListedException = true))

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_27_1_1] <;> grind

end r_CC_278_27_1_1

namespace r_CC_278_27_2

structure Findings where
  p1 : Bool -- The person contravenes subsection 278.27(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes subsection 278.27(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_27_2.statement =
      "Every person who contravenes the publication ban in s. 278.27(1) is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_27_2.kind with
    | .penalty => CaLaw.Rules.RecordsProduction.r_CC_278_27_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_27_2, lookup] <;> grind

end r_CC_278_27_2

namespace r_CC_278_28

structure Findings where
  hasAppeal675Or676 : Bool
  hasProductionDecision : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecordsProduction.r_CC_278_28.statement =
      "For the purposes of appeals under ss. 675 and 676, a determination to make or refuse a production order under s. 278.23(1) or s. 278.25(1) or (2) is deemed to be a question of law." then
    match CaLaw.Rules.RecordsProduction.r_CC_278_28.kind with
    | .definition => (if x.hasAppeal675Or676 then x.hasProductionDecision else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_28.Findings) : Prop :=
  (x.hasAppeal675Or676 = true) ∧ (x.hasProductionDecision = true)

theorem correct (x : CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_28.Findings) :
    reference x ↔ CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_28.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecordsProduction.r_CC_278_28] <;> grind

end r_CC_278_28

end CaLaw.Semantics.RecordsProductionMeaning

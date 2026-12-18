import CaLaw.Rules.SentencingProofOrders

/-! cc-sentencing-procedure-proof-orders. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingProofOrdersMeaning
open CaLaw.Rules

namespace CC_727_1

structure Findings where
  p1 : Bool -- The offender is convicted of an offence eligible for greater punishment by reason of previous convictions.
  p2 : Bool -- Neither subsection (3) nor subsection (4) displaces the notice requirement.
  p3 : Bool -- The prosecutor has not satisfied the court that the offender received the specified notice before pleading.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is convicted of an offence eligible for greater punishment by reason of previous convictions." then x.p1 else
  if label = "Neither subsection (3) nor subsection (4) displaces the notice requirement." then x.p2 else
  if label = "The prosecutor has not satisfied the court that the offender received the specified notice before pleading." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_1.statement =
      "Subject to subsections (3) and (4), do not impose greater punishment due to previous convictions unless the prosecutor satisfies the court that the offender was notified before pleading that a greater punishment would be sought on that ground." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_1.kind with
    | .prohibition => CaLaw.Rules.SentencingProofOrders.rule_CC_727_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_1, lookup] <;> grind

end CC_727_1

namespace CC_727_2_ASK

structure Findings where
  p1 : Bool -- The offender is convicted of an offence eligible for greater punishment by reason of previous convictions.
  p2 : Bool -- The prosecutor applies.
  p3 : Bool -- The court is satisfied that subsection (1) notice was given.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is convicted of an offence eligible for greater punishment by reason of previous convictions." then x.p1 else
  if label = "The prosecutor applies." then x.p2 else
  if label = "The court is satisfied that subsection (1) notice was given." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_ASK.statement =
      "Ask whether the offender was previously convicted when the prosecutor applies and the court is satisfied that the notice in subsection (1) was given." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_ASK.kind with
    | .duty => CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_ASK.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_ASK.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_ASK.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_ASK.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_ASK, lookup] <;> grind

end CC_727_2_ASK

namespace CC_727_2_EVIDENCE

structure Findings where
  p1 : Bool -- The offender is convicted of an offence eligible for greater punishment by reason of previous convictions.
  p2 : Bool -- The prosecutor applied and the court was satisfied with notice under subsection (1).
  p3 : Bool -- The offender does not admit any previous convictions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is convicted of an offence eligible for greater punishment by reason of previous convictions." then x.p1 else
  if label = "The prosecutor applied and the court was satisfied with notice under subsection (1)." then x.p2 else
  if label = "The offender does not admit any previous convictions." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_EVIDENCE.statement =
      "Evidence of previous convictions may be adduced if the offender does not admit any previous convictions in this procedure." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_EVIDENCE.kind with
    | .permission => CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_EVIDENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_EVIDENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_EVIDENCE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_EVIDENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_2_EVIDENCE, lookup] <;> grind

end CC_727_2_EVIDENCE

namespace CC_727_3_INQUIRE

structure Findings where
  p1 : Bool -- A summary conviction court actually holds a trial under s. 803(2) and convicts the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A summary conviction court actually holds a trial under s. 803(2) and convicts the offender." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INQUIRE.statement =
      "The summary conviction court referred to in s. 785 may make inquiries and hear evidence concerning the offender's previous convictions whether or not notice of an increased punishment was given." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INQUIRE.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INQUIRE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INQUIRE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INQUIRE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INQUIRE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INQUIRE, lookup] <;> grind

end CC_727_3_INQUIRE

namespace CC_727_3_INCREASE

structure Findings where
  p1 : Bool -- A summary conviction court actually holds a trial under s. 803(2) and convicts the offender.
  p2 : Bool -- A previous conviction is proved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A summary conviction court actually holds a trial under s. 803(2) and convicts the offender." then x.p1 else
  if label = "A previous conviction is proved." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INCREASE.statement =
      "The summary conviction court referred to in s. 785 may impose greater punishment by reason of a previous conviction that is proved, even without prior notice." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INCREASE.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INCREASE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INCREASE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INCREASE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INCREASE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_3_INCREASE, lookup] <;> grind

end CC_727_3_INCREASE

namespace CC_727_4_INQUIRE

structure Findings where
  p1 : Bool -- The court proceeds under s. 623 with a trial of an organization that has neither appeared nor pleaded.
  p2 : Bool -- The English text expressly requires conviction of the organization.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court proceeds under s. 623 with a trial of an organization that has neither appeared nor pleaded." then x.p1 else
  if label = "The English text expressly requires conviction of the organization." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INQUIRE.statement =
      "Under the English wording, the court may inquire into the organization's previous convictions and hear evidence even without notice of increased punishment. The French text expressly requires prior inquiry before an increase and leaves evidence-taking implicit." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INQUIRE.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INQUIRE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INQUIRE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INQUIRE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INQUIRE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INQUIRE, lookup] <;> grind

end CC_727_4_INQUIRE

namespace CC_727_4_INCREASE

structure Findings where
  p1 : Bool -- The court proceeds under s. 623 with a trial of an organization that has neither appeared nor pleaded.
  p2 : Bool -- Under the English wording, the organization was convicted and a previous conviction was proved.
  p3 : Bool -- Under the French wording, the court has first inquired into the previous convictions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court proceeds under s. 623 with a trial of an organization that has neither appeared nor pleaded." then x.p1 else
  if label = "Under the English wording, the organization was convicted and a previous conviction was proved." then x.p2 else
  if label = "Under the French wording, the court has first inquired into the previous convictions." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INCREASE.statement =
      "The court may impose greater punishment because of the organization's prior conviction despite lack of notice. English expressly requires conviction in the trial and proof of a previous conviction. French expressly requires a prior inquiry concerning the previous convictions." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INCREASE.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INCREASE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INCREASE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INCREASE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INCREASE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_4_INCREASE, lookup] <;> grind

end CC_727_4_INCREASE

namespace CC_727_5

structure Findings where
  p1 : Bool -- The person is referred to in s. 745(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is referred to in s. 745(b)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_727_5.statement =
      "Section 727 does not apply to a person referred to in paragraph 745(b)." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_727_5.kind with
    | .applicationGate => CaLaw.Rules.SentencingProofOrders.rule_CC_727_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_727_5, lookup] <;> grind

end CC_727_5

namespace CC_728_VALID

structure Findings where
  p1 : Bool -- One sentence was passed on a guilty verdict for at least two counts of an indictment.
  p2 : Bool -- At least one count would justify that sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "One sentence was passed on a guilty verdict for at least two counts of an indictment." then x.p1 else
  if label = "At least one count would justify that sentence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_728_VALID.statement =
      "A single sentence on a guilty verdict on two or more counts of an indictment is valid if any one count would justify the sentence." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_728_VALID.kind with
    | .definition => CaLaw.Rules.SentencingProofOrders.rule_CC_728_VALID.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_728_VALID.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_728_VALID.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_728_VALID.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_728_VALID, lookup] <;> grind

end CC_728_VALID

namespace CC_729_1_ADMIT

structure Findings where
  p1 : Bool -- Either: The proceeding is a prosecution for breach of a probation condition requiring the accused to refrain from possessing or using drugs. Or: The proceeding is a hearing into breach of a conditional sentence condition requiring the offender to refrain from possessing or using drugs.
  p2 : Bool -- The certificate apparently bears the analyst's signature and states that the signing analyst analyzed or examined a substance and states the result.
  p3 : Bool -- The notice and copy requirements in subsection (3) have been met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Either: The proceeding is a prosecution for breach of a probation condition requiring the accused to refrain from possessing or using drugs. Or: The proceeding is a hearing into breach of a conditional sentence condition requiring the offender to refrain from possessing or using drugs." then x.p1 else
  if label = "The certificate apparently bears the analyst's signature and states that the signing analyst analyzed or examined a substance and states the result." then x.p2 else
  if label = "The notice and copy requirements in subsection (3) have been met." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_ADMIT.statement =
      "A certificate apparently signed by an analyst is admissible, subject to subsection (3), if it states that the signing analyst analyzed or examined a substance and states the result. The English probation limb refers to the accused and the conditional-sentence limb to the offender. The French text uses délinquant for the common condition." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_ADMIT.kind with
    | .permission => CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_ADMIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_ADMIT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_ADMIT.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_ADMIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_ADMIT, lookup] <;> grind

end CC_729_1_ADMIT

namespace CC_729_1_PROOF

structure Findings where
  p1 : Bool -- Either: The proceeding is a prosecution for breach of a probation condition requiring the accused to refrain from possessing or using drugs. Or: The proceeding is a hearing into breach of a conditional sentence condition requiring the offender to refrain from possessing or using drugs.
  p2 : Bool -- The certificate satisfies subsection (1) and the subsection (3) notice and copy requirements.
  p3 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Either: The proceeding is a prosecution for breach of a probation condition requiring the accused to refrain from possessing or using drugs. Or: The proceeding is a hearing into breach of a conditional sentence condition requiring the offender to refrain from possessing or using drugs." then x.p1 else
  if label = "The certificate satisfies subsection (1) and the subsection (3) notice and copy requirements." then x.p2 else
  if label = "There is no evidence to the contrary." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_PROOF.statement =
      "An admitted certificate is proof of its contents absent contrary evidence without proof of the signature or the apparent signer's official character." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_PROOF.kind with
    | .definition => CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_PROOF.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_PROOF.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_PROOF.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_PROOF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_PROOF, lookup] <;> grind

end CC_729_1_PROOF

namespace CC_729_2

structure Findings where
  hasSection729 : Bool
  hasDesignatedAnalyst : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2.statement =
      "For s. 729 only, analyst means a person designated as an analyst under the Controlled Drugs and Substances Act or the Cannabis Act." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2.kind with
    | .definition => (if x.hasSection729 then x.hasDesignatedAnalyst else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2.Findings) : Prop :=
  (x.hasSection729 = true) ∧ (x.hasDesignatedAnalyst = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2] <;> grind

end CC_729_2

namespace CC_729_3

structure Findings where
  p1 : Bool -- The producing party gave the adverse party reasonable notice before the trial or hearing. The French text identifies it as notice of intent to produce the certificate.
  p2 : Bool -- The producing party gave the adverse party a copy of the certificate before that trial or hearing.
  p3 : Bool -- The French text places the notice and copy within a reasonable time before the trial or hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The producing party gave the adverse party reasonable notice before the trial or hearing. The French text identifies it as notice of intent to produce the certificate." then x.p1 else
  if label = "The producing party gave the adverse party a copy of the certificate before that trial or hearing." then x.p2 else
  if label = "The French text places the notice and copy within a reasonable time before the trial or hearing." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_3.statement =
      "A certificate may be admitted only if the intending producer gave the adverse party reasonable notice of that intent and a copy before the applicable trial or hearing. French expressly gives a reasonable period before the proceeding for both items." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_3.kind with
    | .applicationGate => CaLaw.Rules.SentencingProofOrders.rule_CC_729_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_3, lookup] <;> grind

end CC_729_3

namespace CC_729_6

structure Findings where
  p1 : Bool -- A certificate of the analyst is produced against the party.
  p2 : Bool -- The court grants leave.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A certificate of the analyst is produced against the party." then x.p1 else
  if label = "The court grants leave." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_6.statement =
      "With leave of the court, require the analyst's attendance for cross-examination." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_6.kind with
    | .permission => CaLaw.Rules.SentencingProofOrders.rule_CC_729_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_6.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_6, lookup] <;> grind

end CC_729_6

namespace CC_729_1_1_ADMIT

structure Findings where
  p1 : Bool -- The proceeding is a prosecution for the accused’s breach of a probation abstinence condition or a hearing on the offender’s breach of a conditional sentence abstinence condition. The condition concerns consumption of drugs, alcohol or another intoxicating substance.
  p2 : Bool -- The certificate apparently bears the analyst's signature and states that the analyst analyzed a sample of a bodily substance and gives the result.
  p3 : Bool -- The notice and copy requirements in subsection (3) have been met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is a prosecution for the accused’s breach of a probation abstinence condition or a hearing on the offender’s breach of a conditional sentence abstinence condition. The condition concerns consumption of drugs, alcohol or another intoxicating substance." then x.p1 else
  if label = "The certificate apparently bears the analyst's signature and states that the analyst analyzed a sample of a bodily substance and gives the result." then x.p2 else
  if label = "The notice and copy requirements in subsection (3) have been met." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_ADMIT.statement =
      "Subject to subsection (3), a certificate apparently signed by an analyst is admissible if it states that the analyst analyzed a sample of a bodily substance and states the result. English refers to the accused in the probation branch and the offender in the conditional-sentence branch. French uses délinquant." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_ADMIT.kind with
    | .permission => CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_ADMIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_ADMIT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_ADMIT.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_ADMIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_ADMIT, lookup] <;> grind

end CC_729_1_1_ADMIT

namespace CC_729_1_1_PROOF

structure Findings where
  p1 : Bool -- The proceeding is a prosecution for the accused’s breach of a probation abstinence condition or a hearing on the offender’s breach of a conditional sentence abstinence condition. The condition concerns consumption of drugs, alcohol or another intoxicating substance.
  p2 : Bool -- The certificate satisfies subsection (1) and the subsection (3) notice and copy requirements.
  p3 : Bool -- There is no evidence to the contrary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is a prosecution for the accused’s breach of a probation abstinence condition or a hearing on the offender’s breach of a conditional sentence abstinence condition. The condition concerns consumption of drugs, alcohol or another intoxicating substance." then x.p1 else
  if label = "The certificate satisfies subsection (1) and the subsection (3) notice and copy requirements." then x.p2 else
  if label = "There is no evidence to the contrary." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_PROOF.statement =
      "An admitted bodily-substance analysis certificate is proof of its contents absent contrary evidence without proof of the signature or the apparent signer's official character." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_PROOF.kind with
    | .definition => CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_PROOF.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_PROOF.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_PROOF.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_PROOF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_1_PROOF, lookup] <;> grind

end CC_729_1_1_PROOF

namespace CC_729_1_2

structure Findings where
  hasSection729_1 : Bool
  hasAnalystUnder320_11 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_2.statement =
      "For s. 729.1, analyst has the meaning in s. 320.11. It includes a person designated or a member of a class designated by the Attorney General under s. 320.4(b)(ii) or (c). S.C. 2018, c. 21, s. 38 deems analysts designated under former s. 254(1) immediately before the changeover to be designated under both provisions." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_2.kind with
    | .definition => (if x.hasSection729_1 then x.hasAnalystUnder320_11 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_2.Findings) : Prop :=
  (x.hasSection729_1 = true) ∧ (x.hasAnalystUnder320_11 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_2] <;> grind

end CC_729_1_2

namespace CC_729_1_3

structure Findings where
  p1 : Bool -- The producing party gave the adverse party reasonable notice before the trial or hearing. The French text identifies it as notice of intent to produce the certificate.
  p2 : Bool -- The producing party gave the adverse party a copy of the certificate before that trial or hearing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The producing party gave the adverse party reasonable notice before the trial or hearing. The French text identifies it as notice of intent to produce the certificate." then x.p1 else
  if label = "The producing party gave the adverse party a copy of the certificate before that trial or hearing." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_3.statement =
      "A certificate may be admitted only if the intending producer gave the adverse party reasonable notice of that intent and a copy before the applicable trial or hearing." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_3.kind with
    | .applicationGate => CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_3, lookup] <;> grind

end CC_729_1_3

namespace CC_729_1_4

structure Findings where
  p1 : Bool -- A certificate of the analyst is produced against the party.
  p2 : Bool -- The court grants leave.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A certificate of the analyst is produced against the party." then x.p1 else
  if label = "The court grants leave." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_4.statement =
      "With leave of the court, require the analyst's attendance for cross-examination." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_4.kind with
    | .permission => CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_1_4, lookup] <;> grind

end CC_729_1_4

namespace CC_729_2_1

structure Findings where
  p1 : Bool -- The qualifying offence was committed on or after July 18, 2026 (S.C. 2026, c. 19, ss. 96, 114 and 205).
  p2 : Bool -- The offender is convicted or receives a discharge under s. 730 on conditions in a probation order.
  p3 : Bool -- The offence is of a sexual nature, committed for a sexual purpose, related to criminal harassment or trafficking in persons, or committed against the offender's intimate partner.
  p4 : Bool -- The order identifies each protected person. Contact exceptions depend on specified conditions the court considers necessary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The qualifying offence was committed on or after July 18, 2026 (S.C. 2026, c. 19, ss. 96, 114 and 205)." then x.p1 else
  if label = "The offender is convicted or receives a discharge under s. 730 on conditions in a probation order." then x.p2 else
  if label = "The offence is of a sexual nature, committed for a sexual purpose, related to criminal harassment or trafficking in persons, or committed against the offender's intimate partner." then x.p3 else
  if label = "The order identifies each protected person. Contact exceptions depend on specified conditions the court considers necessary." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_1.statement =
      "The court may order the offender to have no contact, including communication by any means, with any identified victim, witness or other person except under conditions specified in the order that the court considers necessary. The intimate-partner branch uses the Code s. 2 definition." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_1.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_1, lookup] <;> grind

end CC_729_2_1

namespace CC_729_2_2

structure Findings where
  p1 : Bool -- The court makes an order under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes an order under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_2.statement =
      "Set the prohibition for life or for any shorter duration the court considers desirable." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_2.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_2, lookup] <;> grind

end CC_729_2_2

namespace CC_729_2_3_APPEAR

structure Findings where
  p1 : Bool -- A person identified in the order or the prosecutor applies to vary it.
  p2 : Bool -- The court has jurisdiction under subsection (4).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A person identified in the order or the prosecutor applies to vary it." then x.p1 else
  if label = "The court has jurisdiction under subsection (4)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_APPEAR.statement =
      "On an application, the court may require the offender to appear before it at any time. French places its equivalent of ‘at any time’ before the application language." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_APPEAR.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_APPEAR.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_APPEAR.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_APPEAR.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_APPEAR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_APPEAR, lookup] <;> grind

end CC_729_2_3_APPEAR

namespace CC_729_2_3_VARY

structure Findings where
  p1 : Bool -- A person identified in the order or the prosecutor applies to vary it.
  p2 : Bool -- The court has jurisdiction under subsection (4).
  p3 : Bool -- The court heard the parties.
  p4 : Bool -- The court considers variation desirable because circumstances changed after the conditions were prescribed.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A person identified in the order or the prosecutor applies to vary it." then x.p1 else
  if label = "The court has jurisdiction under subsection (4)." then x.p2 else
  if label = "The court heard the parties." then x.p3 else
  if label = "The court considers variation desirable because circumstances changed after the conditions were prescribed." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_VARY.statement =
      "The court may vary the order after hearing the parties if it considers variation desirable because circumstances changed after the conditions were prescribed. The French time phrase precedes the application and both powers. The English time phrase is attached to the power to require appearance." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_VARY.kind with
    | .power => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_VARY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_VARY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_VARY.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_VARY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_3_VARY, lookup] <;> grind

end CC_729_2_3_VARY

namespace CC_729_2_4A

structure Findings where
  p1 : Bool -- The order was made under subsection (1).
  p2 : Bool -- The alternative court is available only if the issuing court cannot act.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order was made under subsection (1)." then x.p1 else
  if label = "The alternative court is available only if the issuing court cannot act." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4A.statement =
      "Apply to the court that made the order. If it is for any reason unable to act, apply to another court of equivalent jurisdiction in the same province. The French text states the same fora as the competent courts." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4A.kind with
    | .duty => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4A, lookup] <;> grind

end CC_729_2_4A

namespace CC_729_2_4B

structure Findings where
  p1 : Bool -- An order was made under NDA s. 203.73(1).
  p2 : Bool -- The Chief Military Judge lacks jurisdiction to receive the application under NDA s. 203.73(4).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order was made under NDA s. 203.73(1)." then x.p1 else
  if label = "The Chief Military Judge lacks jurisdiction to receive the application under NDA s. 203.73(4)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4B.statement =
      "Apply to a superior court of criminal jurisdiction within the Code s. 2 definition if the order was made under NDA s. 203.73(1) and the Chief Military Judge lacks jurisdiction under NDA s. 203.73(4). French frames this as identifying the competent court." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4B.kind with
    | .duty => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_4B, lookup] <;> grind

end CC_729_2_4B

namespace CC_729_2_5A

structure Findings where
  p1 : Bool -- The person fails without lawful excuse to comply with an order made under s. 729.2(1).
  p2 : Bool -- The offence proceeds by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person fails without lawful excuse to comply with an order made under s. 729.2(1)." then x.p1 else
  if label = "The offence proceeds by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5A.statement =
      "Failure to comply without lawful excuse is an indictable offence under this branch and carries a maximum of two years' imprisonment." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5A.kind with
    | .penalty => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5A, lookup] <;> grind

end CC_729_2_5A

namespace CC_729_2_5B

structure Findings where
  p1 : Bool -- The person fails without lawful excuse to comply with an order made under s. 729.2(1).
  p2 : Bool -- The offence proceeds by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person fails without lawful excuse to comply with an order made under s. 729.2(1)." then x.p1 else
  if label = "The offence proceeds by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5B.statement =
      "Failure to comply without lawful excuse is an offence punishable on summary conviction under this branch. The general summary penalty is governed separately." then
    match CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5B.kind with
    | .penalty => CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProofOrders.rule_CC_729_2_5B, lookup] <;> grind

end CC_729_2_5B

end CaLaw.Semantics.SentencingProofOrdersMeaning

import CaLaw.Rules.SentencingProcedureCommencement

/-! cc-sentencing-procedure-commencement. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingProcedureCommencementMeaning
open CaLaw.Rules

namespace CC_716_ACCUSED

structure Findings where
  hasPartXXIII : Bool
  hasDefendant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_ACCUSED.statement =
      "For Part XXIII, accused includes a defendant." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_ACCUSED.kind with
    | .definition => (if x.hasPartXXIII then x.hasDefendant else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_ACCUSED.Findings) : Prop :=
  (x.hasPartXXIII = true) ∧ (x.hasDefendant = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_ACCUSED.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_ACCUSED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_ACCUSED] <;> grind

end CC_716_ACCUSED

namespace CC_716_COURT

structure Findings where
  hasPartXXIII : Bool
  hasSuperiorCriminalCourt : Bool
  hasCriminalJurisdictionCourt : Bool
  hasProvincialCourtJudge : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_COURT.statement =
      "For Part XXIII, court means a superior court of criminal jurisdiction, a court of criminal jurisdiction, a justice or provincial court judge acting as a summary conviction court under Part XXVII, or a court hearing an appeal. The Code s. 2 definitions of the two criminal courts, justice and provincial court judge are outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_COURT.kind with
    | .definition => (if x.hasPartXXIII then (if (if x.hasSuperiorCriminalCourt then true else x.hasCriminalJurisdictionCourt) then true else x.hasProvincialCourtJudge) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_COURT.Findings) : Prop :=
  (x.hasPartXXIII = true) ∧ ((x.hasSuperiorCriminalCourt = true) ∨ (x.hasCriminalJurisdictionCourt = true) ∨ (x.hasProvincialCourtJudge = true))

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_COURT] <;> grind

end CC_716_COURT

namespace CC_716_FINE

structure Findings where
  hasPartXXIII : Bool
  hasPecuniaryPenalty : Bool
  hasOtherIncludedAmount : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_FINE.statement =
      "For Part XXIII, fine includes a pecuniary penalty or other sum of money and excludes restitution." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_FINE.kind with
    | .definition => (if x.hasPartXXIII then (if x.hasPecuniaryPenalty then true else x.hasOtherIncludedAmount) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_FINE.Findings) : Prop :=
  (x.hasPartXXIII = true) ∧ ((x.hasPecuniaryPenalty = true) ∨ (x.hasOtherIncludedAmount = true))

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_FINE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_FINE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_FINE] <;> grind

end CC_716_FINE

namespace CC_716_MANDAT

structure Findings where
  hasPartXXIII : Bool
  hasFrenchCommittalWarrantTerm : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_MANDAT.statement =
      "In the French text of Part XXIII, mandat d’incarcération includes mandat de dépôt. The French version alone supplies this express definition." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_MANDAT.kind with
    | .definition => (if x.hasPartXXIII then x.hasFrenchCommittalWarrantTerm else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_MANDAT.Findings) : Prop :=
  (x.hasPartXXIII = true) ∧ (x.hasFrenchCommittalWarrantTerm = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_MANDAT.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_MANDAT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_716_MANDAT] <;> grind

end CC_716_MANDAT

namespace CC_718_4_1

structure Findings where
  p1 : Bool -- The court is imposing sentence for an offence with a specified minimum term of imprisonment.
  p2 : Bool -- The specified minimum would amount to cruel and unusual punishment for the offender in the circumstances.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is imposing sentence for an offence with a specified minimum term of imprisonment." then x.p1 else
  if label = "The specified minimum would amount to cruel and unusual punishment for the offender in the circumstances." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_1.statement =
      "A sentencing court must impose a term shorter than the specified statutory minimum when the minimum would constitute cruel and unusual punishment for that offender in the circumstances. The assessment depends on case law outside this slice. The English text expressly says a specified term; the French text refers to minimum imprisonment and both exclude life under subsection (2). The s. 2 offender definition is outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_1.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_1, lookup] <;> grind

end CC_718_4_1

namespace CC_718_4_2

structure Findings where
  p1 : Bool -- The offence carries a minimum punishment of imprisonment for life.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offence carries a minimum punishment of imprisonment for life." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_2.statement =
      "The shorter-term rule in subsection (1) does not apply when the offence carries a minimum punishment of life imprisonment." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_2.kind with
    | .applicationGate => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_2, lookup] <;> grind

end CC_718_4_2

namespace CC_718_4_3

structure Findings where
  hasShorterTermInquiry : Bool
  hasListedSaving : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_3.statement =
      "The shorter-term rule leaves section 320.23, the specific treatment-program provision, operative." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_3.kind with
    | .saving => (if x.hasShorterTermInquiry then x.hasListedSaving else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_3.Findings) : Prop :=
  (x.hasShorterTermInquiry = true) ∧ (x.hasListedSaving = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_3] <;> grind

end CC_718_4_3

namespace CC_718_4_4

structure Findings where
  p1 : Bool -- The court imposes a shorter term in the subsection 718.4(1) context; the French words do not expressly cite subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court imposes a shorter term in the subsection 718.4(1) context; the French words do not expressly cite subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_4.statement =
      "A court imposing the shorter term under subsection (1) must put its reasons in the record. The French text describes a sentence below the minimum without expressly citing subsection (1); the surrounding section supplies the same shorter-term context." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_4.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_4, lookup] <;> grind

end CC_718_4_4

namespace CC_718_4_5

structure Findings where
  p1 : Bool -- A shorter term was imposed under subsection 718.4(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A shorter term was imposed under subsection 718.4(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_5.statement =
      "For Part XXIII, a shorter term imposed under subsection (1) is a minimum term of imprisonment." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_5.kind with
    | .definition => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_718_4_5, lookup] <;> grind

end CC_718_4_5

namespace CC_719_1

structure Findings where
  p1 : Bool -- No relevant enactment otherwise provides for commencement.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "No relevant enactment otherwise provides for commencement." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_1.statement =
      "A sentence starts when it is imposed, subject to a relevant enactment that provides a different start." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_1.kind with
    | .definition => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_1, lookup] <;> grind

end CC_719_1

namespace CC_719_2

structure Findings where
  p1 : Bool -- The person has been convicted and a term of imprisonment was imposed.
  p2 : Bool -- During the period the person was unlawfully at large or lawfully at large on interim release granted under the Criminal Code.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person has been convicted and a term of imprisonment was imposed." then x.p1 else
  if label = "During the period the person was unlawfully at large or lawfully at large on interim release granted under the Criminal Code." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_2.statement =
      "Time unlawfully at large or lawfully at large on interim release granted under the Criminal Code does not count toward the convicted person's term of imprisonment." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_2.kind with
    | .prohibition => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_2, lookup] <;> grind

end CC_719_2

namespace CC_719_3A

structure Findings where
  p1 : Bool -- The court is determining sentence for a person convicted of the offence.
  p2 : Bool -- The person spent the time in custody as a result of that offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining sentence for a person convicted of the offence." then x.p1 else
  if label = "The person spent the time in custody as a result of that offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3A.statement =
      "In determining the sentence, the court may credit time the convicted person spent in custody as a result of the offence, within the statutory ceiling." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3A.kind with
    | .power => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3A, lookup] <;> grind

end CC_719_3A

namespace CC_719_3B

structure Findings where
  p1 : Bool -- The court is determining sentence for a person convicted of the offence.
  p2 : Bool -- The court grants credit for custody resulting from that offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is determining sentence for a person convicted of the offence." then x.p1 else
  if label = "The court grants credit for custody resulting from that offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3B.statement =
      "The sentencing court must limit eligible credit to at most one day per day spent in custody as a result of the offence. The formula gives the ceiling, in days. It leaves the court's actual award and any rounding outside the expression." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3B.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3B, lookup] <;> grind

end CC_719_3B

namespace CC_719_3_1

structure Findings where
  p1 : Bool -- The credit concerns custody resulting from the offence under subsection 719(3).
  p2 : Bool -- The circumstances justify the higher ceiling.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The credit concerns custody resulting from the offence under subsection 719(3)." then x.p1 else
  if label = "The circumstances justify the higher ceiling." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_1.statement =
      "Where the circumstances justify it, the ceiling rises to one and one-half days per day in custody. The formula gives the ceiling, in days. The actual award, rounding and the judicial assessment of justification remain outside the expression." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_1.kind with
    | .definition => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_1, lookup] <;> grind

end CC_719_3_1

namespace CC_719_3_2

structure Findings where
  p1 : Bool -- The court grants custody credit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court grants custody credit." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_2.statement =
      "The court must give reasons for any credit granted and have them entered in the record." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_2.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_2, lookup] <;> grind

end CC_719_3_2

namespace CC_719_3_3

structure Findings where
  hasSentence : Bool
  hasCreditForPreSentenceCustody : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_3.statement =
      "The court must have the offence, custody time, term before credit, time credited if any, and sentence imposed entered both in the record and on the warrant of committal." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_3.kind with
    | .duty => (if x.hasSentence then x.hasCreditForPreSentenceCustody else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_3.Findings) : Prop :=
  (x.hasSentence = true) ∧ (x.hasCreditForPreSentenceCustody = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_3] <;> grind

end CC_719_3_3

namespace CC_719_3_4

structure Findings where
  p1 : Bool -- The court failed to comply with subsection 719(3.2) or 719(3.3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court failed to comply with subsection 719(3.2) or 719(3.3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_4.statement =
      "Failure to comply with the subsection (3.2) reasons or subsection (3.3) recording requirement leaves the sentence’s validity unaffected." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_4.kind with
    | .saving => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_3_4, lookup] <;> grind

end CC_719_3_4

namespace CC_719_4

structure Findings where
  p1 : Bool -- A trial or appeal court imposed a term of imprisonment.
  p2 : Bool -- The convicted person is arrested and taken into custody under the sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A trial or appeal court imposed a term of imprisonment." then x.p1 else
  if label = "The convicted person is arrested and taken into custody under the sentence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_4.statement =
      "For imprisonment imposed at trial or on appeal, the term begins or is deemed resumed, as applicable, on the day the convicted person is arrested and taken into custody under the sentence." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_4.kind with
    | .definition => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_4, lookup] <;> grind

end CC_719_4

namespace CC_719_5

structure Findings where
  p1 : Bool -- The sentence imposed is a fine with a term of imprisonment in default of payment.
  p2 : Bool -- The time falls before the day of execution of the warrant of committal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sentence imposed is a fine with a term of imprisonment in default of payment." then x.p1 else
  if label = "The time falls before the day of execution of the warrant of committal." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_5.statement =
      "If a fine carries imprisonment in default of payment, time before the day of execution of the warrant of committal does not count toward that imprisonment. The subsection does not resolve counting within the execution day." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_5.kind with
    | .prohibition => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_5, lookup] <;> grind

end CC_719_5

namespace CC_719_6

structure Findings where
  hasSection719 : Bool
  hasLeaveToAppealApplication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_6.statement =
      "For section 719, an application for leave to appeal is an appeal." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_6.kind with
    | .definition => (if x.hasSection719 then x.hasLeaveToAppealApplication else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_6.Findings) : Prop :=
  (x.hasSection719 = true) ∧ (x.hasLeaveToAppealApplication = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_6.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_719_6] <;> grind

end CC_719_6

namespace CC_720_1

structure Findings where
  p1 : Bool -- An offender has been found guilty.
  p2 : Bool -- Conduct the proceedings as soon as practicable after that finding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offender has been found guilty." then x.p1 else
  if label = "Conduct the proceedings as soon as practicable after that finding." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_1.statement =
      "The court must conduct proceedings to determine the appropriate sentence as soon as practicable after a finding of guilt. The s. 2 offender definition is outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_1.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_1, lookup] <;> grind

end CC_720_1

namespace CC_720_2

structure Findings where
  p1 : Bool -- The Attorney General and the offender consent.
  p2 : Bool -- The court considers the interests of justice and of any victim of the offence.
  p3 : Bool -- The delay enables court-supervised participation in either a provincially approved treatment program or a provincially approved restorative justice process as defined in s. 715.44.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Attorney General and the offender consent." then x.p1 else
  if label = "The court considers the interests of justice and of any victim of the offence." then x.p2 else
  if label = "The delay enables court-supervised participation in either a provincially approved treatment program or a provincially approved restorative justice process as defined in s. 715.44." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_2.statement =
      "With both consents and after considering the interests of justice and of any victim, the court may delay sentencing so the offender can participate under court supervision in a provincially approved treatment program, such as addiction treatment or domestic violence counselling, or in a provincially approved restorative justice process. The s. 2 offender and s. 715.44 restorative justice process definitions are outside this slice. This version applies from July 18, 2026, including to any matter or proceeding ongoing on that day under S.C. 2026, c. 19, s. 111(2)." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_2.kind with
    | .power => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_720_2, lookup] <;> grind

end CC_720_2

namespace CC_721_1

structure Findings where
  p1 : Bool -- The accused is not an organization and has pleaded guilty or been found guilty of an offence.
  p2 : Bool -- The court requires the report.
  p3 : Bool -- Any applicable regulations under subsection 721(2) govern.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is not an organization and has pleaded guilty or been found guilty of an offence." then x.p1 else
  if label = "The court requires the report." then x.p2 else
  if label = "Any applicable regulations under subsection 721(2) govern." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_1.statement =
      "The probation officer must prepare and file a written report relating to the accused with the court to assist with sentencing or a discharge decision under section 730, subject to regulations under subsection (2)." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_1.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_1, lookup] <;> grind

end CC_721_1

namespace CC_721_2

structure Findings where
  hasProvincialExecutive : Bool
  hasPreSentenceReportMatter : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_2.statement =
      "A provincial lieutenant governor in council may regulate which types of offences the court may require a report for, and the form and content of the report." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_2.kind with
    | .power => (if x.hasProvincialExecutive then x.hasPreSentenceReportMatter else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_2.Findings) : Prop :=
  (x.hasProvincialExecutive = true) ∧ (x.hasPreSentenceReportMatter = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_2] <;> grind

end CC_721_2

namespace CC_721_3A

structure Findings where
  p1 : Bool -- The information is possible to include.
  p2 : Bool -- The court has not otherwise specified.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is possible to include." then x.p1 else
  if label = "The court has not otherwise specified." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3A.statement =
      "The report must include the offender's age, maturity, character, behaviour and willingness to make amends, wherever possible and unless the court specifies otherwise. English lists attitude separately from behaviour; French lists comportement without a separate item. The s. 2 offender definition is outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3A.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3A, lookup] <;> grind

end CC_721_3A

namespace CC_721_3B

structure Findings where
  p1 : Bool -- The information is possible to include and the court has not otherwise specified.
  p2 : Bool -- The history is subject to subsection 119(2) of the Youth Criminal Justice Act.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is possible to include and the court has not otherwise specified." then x.p1 else
  if label = "The history is subject to subsection 119(2) of the Youth Criminal Justice Act." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3B.statement =
      "The report must include the offender's prior Young Offenders Act dispositions, Youth Criminal Justice Act sentences and findings of guilt under the Code or any other Act of Parliament, wherever possible and unless the court specifies otherwise. This reporting duty is subject to Youth Criminal Justice Act subsection 119(2). The s. 2 offender definition is outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3B.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3B, lookup] <;> grind

end CC_721_3B

namespace CC_721_3C

structure Findings where
  p1 : Bool -- The information is possible to include.
  p2 : Bool -- The court has not otherwise specified.
  p3 : Bool -- The measure or process was used to deal with the offender.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The information is possible to include." then x.p1 else
  if label = "The court has not otherwise specified." then x.p2 else
  if label = "The measure or process was used to deal with the offender." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3C.statement =
      "The report must include the history of alternative measures or restorative justice processes actually used in dealing with the offender, wherever possible and unless the court specifies otherwise. English asks for the offender's response; French asks for their effects on the offender. The s. 2 offender and s. 715.44 definitions are outside this slice. The amendment applies from July 18, 2026, including to any matter or proceeding ongoing at commencement under S.C. 2026, c. 19, s. 111(2). Under subsection 111(1), a measure used under former ss. 717 to 717.4 in respect of a person alleged to have committed an offence is deemed, on or after July 18, to be an alternative measure as defined in s. 715.44." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3C.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3C, lookup] <;> grind

end CC_721_3C

namespace CC_721_3D

structure Findings where
  p1 : Bool -- A regulation under subsection 721(2) requires the matter.
  p2 : Bool -- The information is possible to include and the court has not otherwise specified.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A regulation under subsection 721(2) requires the matter." then x.p1 else
  if label = "The information is possible to include and the court has not otherwise specified." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3D.statement =
      "The report must include any matter required by a subsection (2) regulation, wherever possible and unless the court specifies otherwise." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3D.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3D.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_3D, lookup] <;> grind

end CC_721_3D

namespace CC_721_4

structure Findings where
  p1 : Bool -- The court requires inclusion after hearing both the prosecutor and the offender.
  p2 : Bool -- No contrary regulation under subsection 721(2) prevents inclusion.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court requires inclusion after hearing both the prosecutor and the offender." then x.p1 else
  if label = "No contrary regulation under subsection 721(2) prevents inclusion." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_4.statement =
      "The report must also include any other matter the court requires after hearing argument from the prosecutor and the offender, subject to any contrary regulation under subsection (2). The French text is generally subject to the regulations under subsection (2); both texts give the regulations priority where they affect inclusion. The s. 2 definitions of prosecutor and offender are outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_4.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_4, lookup] <;> grind

end CC_721_4

namespace CC_721_5

structure Findings where
  p1 : Bool -- The report has been filed and both deliveries occur as soon as practicable after filing.
  p2 : Bool -- Follow the court’s direction as between the offender and their counsel; delivery to the prosecutor does not depend on that direction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The report has been filed and both deliveries occur as soon as practicable after filing." then x.p1 else
  if label = "Follow the court’s direction as between the offender and their counsel; delivery to the prosecutor does not depend on that direction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_5.statement =
      "As soon as practicable after filing, the clerk must give a copy to the prosecutor and must give a copy to the offender or the offender's counsel, with the court directing the choice between those two recipients. The s. 2 prosecutor and offender definitions are outside this slice." then
    match CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_5.kind with
    | .duty => CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingProcedureCommencement.rule_CC_721_5, lookup] <;> grind

end CC_721_5

end CaLaw.Semantics.SentencingProcedureCommencementMeaning

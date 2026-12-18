import CaLaw.Rules.SentencingDischarge

/-! cc-sentencing-dispositions-discharge. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingDischargeMeaning
open CaLaw.Rules

namespace r_CC_730_1

structure Findings where
  p1 : Bool -- The accused is not an organization and pleads guilty to or is found guilty of the offence.
  p2 : Bool -- The common modeled case is an offence with no prescribed minimum that is not punishable by imprisonment for fourteen years or for life. Where only one of those negatives holds, the narrower English and the literal French or differ, and the rule gives no conclusion.
  p3 : Bool -- The court considers discharge in the accused's best interests and consistent with the public interest in the sense that it is not contrary to that interest.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is not an organization and pleads guilty to or is found guilty of the offence." then x.p1 else
  if label = "The common modeled case is an offence with no prescribed minimum that is not punishable by imprisonment for fourteen years or for life. Where only one of those negatives holds, the narrower English and the literal French or differ, and the rule gives no conclusion." then x.p2 else
  if label = "The court considers discharge in the accused's best interests and consistent with the public interest in the sense that it is not contrary to that interest." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_1.statement =
      "The court may discharge the accused by order, absolutely or subject to the conditions of a probation order under s. 731(2), instead of entering a conviction. Bilingual gap: the French describes an offence with no statutory minimum or an offence not punishable by fourteen years or life. The English requires both negative eligibility descriptions to hold. Cases where only one French eligibility limb is met remain open for shared-meaning adjudication." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_1.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_730_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_1, lookup] <;> grind

end r_CC_730_1

namespace r_CC_730_2

structure Findings where
  p1 : Bool -- The accused has not been taken into custody or was released from custody under a provision of Part XVI.
  p2 : Bool -- The accused pleads guilty or is found guilty and has not been convicted.
  p3 : Bool -- Continuation lasts until disposition under s. 730(1), subject to Part XVI and the instrument's own terms.
  p4 : Bool -- At the plea or finding, the court, judge or justice does not order custody pending the s. 730(1) disposition.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused has not been taken into custody or was released from custody under a provision of Part XVI." then x.p1 else
  if label = "The accused pleads guilty or is found guilty and has not been convicted." then x.p2 else
  if label = "Continuation lasts until disposition under s. 730(1), subject to Part XVI and the instrument's own terms." then x.p3 else
  if label = "At the plea or finding, the court, judge or justice does not order custody pending the s. 730(1) disposition." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_2.statement =
      "The appearance notice, summons, undertaking or release order issued to, given or entered into by the accused continues in force until disposition under s. 730(1). Part XVI and the instrument's own terms govern the continuation. If the court, judge or justice orders the accused into custody pending that disposition at the time of the plea or finding, the instrument does not continue under this subsection." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_2.kind with
    | .applicationGate => CaLaw.Rules.SentencingDischarge.r_CC_730_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_2, lookup] <;> grind

end r_CC_730_2

namespace r_CC_730_3

structure Findings where
  p1 : Bool -- A court directs under s. 730(1) that the offender be discharged of the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A court directs under s. 730(1) that the offender be discharged of the offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_3.statement =
      "An offender discharged under s. 730(1) is treated as having no conviction for that offence, subject to the special appeal and autrefois convict rules in paragraphs (a) to (c)." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_3.kind with
    | .definition => CaLaw.Rules.SentencingDischarge.r_CC_730_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_3, lookup] <;> grind

end r_CC_730_3

namespace r_CC_730_3A

structure Findings where
  p1 : Bool -- The offender is discharged of the offence under s. 730(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is discharged of the offence under s. 730(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_3A.statement =
      "The offender may appeal the determination of guilt treating it as a conviction for the offence." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_3A.kind with
    | .permission => CaLaw.Rules.SentencingDischarge.r_CC_730_3A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_3A, lookup] <;> grind

end r_CC_730_3A

namespace r_CC_730_3B

structure Findings where
  p1 : Bool -- The court discharges the offender under s. 730(1) instead of entering a conviction.
  p2 : Bool -- The informant and the informant's agent have this route only in summary conviction proceedings.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court discharges the offender under s. 730(1) instead of entering a conviction." then x.p1 else
  if label = "The informant and the informant's agent have this route only in summary conviction proceedings." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_3B.statement =
      "An authorized appellant may appeal the court's decision to withhold conviction, treating that decision as an acquittal judgment or verdict for the offence or a dismissal of the information against the offender." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_3B.kind with
    | .permission => CaLaw.Rules.SentencingDischarge.r_CC_730_3B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_3B, lookup] <;> grind

end r_CC_730_3B

namespace r_CC_730_3C

structure Findings where
  p1 : Bool -- The offender is discharged under s. 730(1), and the later charge relates to the same offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is discharged under s. 730(1), and the later charge relates to the same offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_3C.statement =
      "The discharged offender may plead autrefois convict against a subsequent charge relating to the discharged offence." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_3C.kind with
    | .permission => CaLaw.Rules.SentencingDischarge.r_CC_730_3C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3C.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_3C, lookup] <;> grind

end r_CC_730_3C

namespace r_CC_730_4A

structure Findings where
  p1 : Bool -- The offender is bound by a probation order made when the offender was directed to be discharged under s. 730.
  p2 : Bool -- The offender is convicted of an offence, including an offence under s. 733.1.
  p3 : Bool -- The original court acts at a time when it could act under s. 732.2(5): on the narrower reading the appeal period has expired and the offender has not appealed, or a conviction appeal has been dismissed, or the offender has notified the convicting court in writing of the election not to appeal or the abandonment of the appeal.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is bound by a probation order made when the offender was directed to be discharged under s. 730." then x.p1 else
  if label = "The offender is convicted of an offence, including an offence under s. 733.1." then x.p2 else
  if label = "The original court acts at a time when it could act under s. 732.2(5): on the narrower reading the appeal period has expired and the offender has not appealed, or a conviction appeal has been dismissed, or the offender has notified the convicting court in writing of the election not to appeal or the abandonment of the appeal." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_4A.statement =
      "The original court may revoke the discharge, convict the offender of the discharged offence and impose any sentence that could have been imposed had the offender been convicted at the time of discharge. It may act in addition to or instead of its authority under s. 732.2(5). Bilingual gap: s. 732.2(5)(a) connects expiry and no appeal with and in English and ou in French. The disputed one-limb situations are withheld." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_4A.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_730_4A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_4A, lookup] <;> grind

end r_CC_730_4A

namespace r_CC_730_4B

structure Findings where
  p1 : Bool -- The conviction is entered under s. 730(4).
  p2 : Bool -- An appeal was taken from the order directing the discharge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The conviction is entered under s. 730(4)." then x.p1 else
  if label = "An appeal was taken from the order directing the discharge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_730_4B.statement =
      "An appeal from the conviction entered under s. 730(4) does not lie if the original discharge order was appealed." then
    match CaLaw.Rules.SentencingDischarge.r_CC_730_4B.kind with
    | .prohibition => CaLaw.Rules.SentencingDischarge.r_CC_730_4B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_730_4B, lookup] <;> grind

end r_CC_730_4B

namespace r_CC_731_1A

structure Findings where
  p1 : Bool -- The offender is convicted of an offence with no minimum punishment prescribed by law.
  p2 : Bool -- The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is convicted of an offence with no minimum punishment prescribed by law." then x.p1 else
  if label = "The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_731_1A.statement =
      "The court may suspend the passing of sentence and direct release on the conditions set in a probation order." then
    match CaLaw.Rules.SentencingDischarge.r_CC_731_1A.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_731_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_731_1A, lookup] <;> grind

end r_CC_731_1A

namespace r_CC_731_1B

structure Findings where
  p1 : Bool -- The offender is convicted of an offence.
  p2 : Bool -- The court imposes a fine or sentences the offender to imprisonment for a term of at most two years.
  p3 : Bool -- The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is convicted of an offence." then x.p1 else
  if label = "The court imposes a fine or sentences the offender to imprisonment for a term of at most two years." then x.p2 else
  if label = "The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_731_1B.statement =
      "The court may, in addition to imposing a fine or a term of imprisonment of no more than two years, direct the offender to comply with the conditions set in a probation order." then
    match CaLaw.Rules.SentencingDischarge.r_CC_731_1B.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_731_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_731_1B, lookup] <;> grind

end r_CC_731_1B

namespace r_CC_731_2

structure Findings where
  p1 : Bool -- The court discharges the accused under s. 730(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court discharges the accused under s. 730(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_731_2.statement =
      "The court may make a probation order when it discharges the accused under s. 730(1)." then
    match CaLaw.Rules.SentencingDischarge.r_CC_731_2.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_731_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_731_2, lookup] <;> grind

end r_CC_731_2

namespace r_CC_731_1_1

structure Findings where
  p1 : Bool -- Before the court makes the probation order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Before the court makes the probation order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_731_1_1.statement =
      "Before making a probation order the court must consider whether s. 109 or s. 110 applies." then
    match CaLaw.Rules.SentencingDischarge.r_CC_731_1_1.kind with
    | .duty => CaLaw.Rules.SentencingDischarge.r_CC_731_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_731_1_1, lookup] <;> grind

end r_CC_731_1_1

namespace r_CC_731_1_2

structure Findings where
  p1 : Bool -- The probation order contains a condition referred to in s. 732.1(3)(d).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The probation order contains a condition referred to in s. 732.1(3)(d)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_731_1_2.statement =
      "A probation condition under s. 732.1(3)(d) does not affect the operation of ss. 109 and 110." then
    match CaLaw.Rules.SentencingDischarge.r_CC_731_1_2.kind with
    | .saving => CaLaw.Rules.SentencingDischarge.r_CC_731_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_731_1_2, lookup] <;> grind

end r_CC_731_1_2

namespace r_CC_732_1A

structure Findings where
  p1 : Bool -- The court imposes imprisonment of at most ninety days on an offender convicted of an offence, whether for fine default or otherwise.
  p2 : Bool -- The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character, and expressly describes the court as the one that convicts and sentences.
  p3 : Bool -- The court has regard to the availability of appropriate accommodation to ensure compliance with the sentence. The French refers to an establishment suitable for serving the sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court imposes imprisonment of at most ninety days on an offender convicted of an offence, whether for fine default or otherwise." then x.p1 else
  if label = "The court has regard to the age and character of the offender, the nature of the offence and the circumstances of its commission. The French uses réputation where the English uses character, and expressly describes the court as the one that convicts and sentences." then x.p2 else
  if label = "The court has regard to the availability of appropriate accommodation to ensure compliance with the sentence. The French refers to an establishment suitable for serving the sentence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_732_1A.statement =
      "The court may order the sentence to be served intermittently at the times specified in the order." then
    match CaLaw.Rules.SentencingDischarge.r_CC_732_1A.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_732_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1A.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_732_1A, lookup] <;> grind

end r_CC_732_1A

namespace r_CC_732_1B

structure Findings where
  p1 : Bool -- The court imposes imprisonment of at most ninety days on an offender convicted of an offence, whether for fine default or otherwise.
  p2 : Bool -- The court has regard to the age and character of the offender, the nature of the offence, the circumstances of its commission and the availability of appropriate accommodation. The French uses réputation for character, describes accommodation suitable for serving the sentence, and expressly describes the court as the one that convicts and sentences.
  p3 : Bool -- Two alternatives govern the timing. The interim limb applies when the offender is outside confinement during service. The English post-completion limb applies on release after completion if the court orders compliance. The French adds compliance on leaving prison without that express qualification; disputed post-completion cases are withheld.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court imposes imprisonment of at most ninety days on an offender convicted of an offence, whether for fine default or otherwise." then x.p1 else
  if label = "The court has regard to the age and character of the offender, the nature of the offence, the circumstances of its commission and the availability of appropriate accommodation. The French uses réputation for character, describes accommodation suitable for serving the sentence, and expressly describes the court as the one that convicts and sentences." then x.p2 else
  if label = "Two alternatives govern the timing. The interim limb applies when the offender is outside confinement during service. The English post-completion limb applies on release after completion if the court orders compliance. The French adds compliance on leaving prison without that express qualification; disputed post-completion cases are withheld." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_732_1B.statement =
      "The court may require the offender to comply with the conditions in a probation order during periods outside confinement while the intermittent sentence is being served. The English also allows compliance on release after completion if the court so orders. The French refers to the conditions in the order without repeating ‘probation’ and requires compliance on leaving prison without the express English qualification. The order terminology and disputed post-completion cases remain bilingual gaps." then
    match CaLaw.Rules.SentencingDischarge.r_CC_732_1B.kind with
    | .power => CaLaw.Rules.SentencingDischarge.r_CC_732_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1B.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_732_1B, lookup] <;> grind

end r_CC_732_1B

namespace r_CC_732_2

structure Findings where
  p1 : Bool -- The English describes an offender ordered to serve intermittently. The French describes an offender already serving intermittently. An application made before the offender begins serving the intermittent sentence presents a bilingual gap.
  p2 : Bool -- The offender gives notice to the prosecutor.
  p3 : Bool -- The application is made to the court that imposed the sentence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The English describes an offender ordered to serve intermittently. The French describes an offender already serving intermittently. An application made before the offender begins serving the intermittent sentence presents a bilingual gap." then x.p1 else
  if label = "The offender gives notice to the prosecutor." then x.p2 else
  if label = "The application is made to the court that imposed the sentence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_732_2.statement =
      "The offender may apply to the court that imposed the sentence for leave to serve the sentence on consecutive days. The English describes an offender ordered to serve intermittently, while the French describes an offender already serving the sentence. Applicability to a pre-service request is a bilingual gap." then
    match CaLaw.Rules.SentencingDischarge.r_CC_732_2.kind with
    | .permission => CaLaw.Rules.SentencingDischarge.r_CC_732_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_732_2, lookup] <;> grind

end r_CC_732_2

namespace r_CC_732_3

structure Findings where
  p1 : Bool -- The court imposes a sentence of imprisonment, and the person is subject to an intermittent sentence for another offence. The French requires that the person be already serving it; the pre-service case is withheld.
  p2 : Bool -- The court does not order otherwise.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court imposes a sentence of imprisonment, and the person is subject to an intermittent sentence for another offence. The French requires that the person be already serving it; the pre-service case is withheld." then x.p1 else
  if label = "The court does not order otherwise." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingDischarge.r_CC_732_3.statement =
      "The unexpired portion of the intermittent sentence is to be served on consecutive days unless the court directs otherwise. The English speaks of being subject to the intermittent sentence, while the French speaks of already serving it. Applicability before service begins is a bilingual gap." then
    match CaLaw.Rules.SentencingDischarge.r_CC_732_3.kind with
    | .duty => CaLaw.Rules.SentencingDischarge.r_CC_732_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingDischarge.r_CC_732_3, lookup] <;> grind

end r_CC_732_3

end CaLaw.Semantics.SentencingDischargeMeaning

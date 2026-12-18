import CaLaw.Rules.CcJuryIndictmentPreferral

/-! cc-jury-indictment-preferral. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcJuryIndictmentPreferralMeaning
open CaLaw.Rules

namespace CC_574_1

structure Findings where
  p1 : Bool -- The person has been ordered to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person has been ordered to stand trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1.statement =
      "Subject to subsection (3), the prosecutor may prefer an indictment against a person ordered to stand trial. The available charges are those in paragraph (a) or (b), whether or not the charges were in one information. Read the independently authorized direct-indictment routes in section 577 separately." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1, lookup] <;> grind

end CC_574_1

namespace CC_574_1_a

structure Findings where
  p1 : Bool -- The person has been ordered to stand trial.
  p2 : Bool -- The charge is one on which the person was ordered to stand trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person has been ordered to stand trial." then x.p1 else
  if label = "The charge is one on which the person was ordered to stand trial." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_a.statement =
      "Under subsection (1), the prosecutor may include any charge on which the person was ordered to stand trial." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_a.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_a, lookup] <;> grind

end CC_574_1_a

namespace CC_574_1_b

structure Findings where
  p1 : Bool -- The person has been ordered to stand trial.
  p2 : Bool -- The preliminary inquiry evidence disclosed facts founding this charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person has been ordered to stand trial." then x.p1 else
  if label = "The preliminary inquiry evidence disclosed facts founding this charge." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_b.statement =
      "Under subsection (1), the prosecutor may include a charge founded on facts disclosed by evidence taken on the preliminary inquiry, in addition to or in substitution for a charge on which the person was ordered to stand trial." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_b.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_b, lookup] <;> grind

end CC_574_1_b

namespace CC_574_1_1

structure Findings where
  p1 : Bool -- The English condition is that the person did not request a preliminary inquiry into the charge under subsection 536(4) or 536.1(3) or was not entitled to request one. The French addresses the request or entitlement of the parties. Apply the two texts with the incorporated inquiry provisions.
  p2 : Bool -- The person has made an election, re-election or deemed election on the information or informations.
  p3 : Bool -- The charge was set out in the information or informations or is an included charge.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The English condition is that the person did not request a preliminary inquiry into the charge under subsection 536(4) or 536.1(3) or was not entitled to request one. The French addresses the request or entitlement of the parties. Apply the two texts with the incorporated inquiry provisions." then x.p1 else
  if label = "The person has made an election, re-election or deemed election on the information or informations." then x.p2 else
  if label = "The charge was set out in the information or informations or is an included charge." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_1.statement =
      "Subject to subsection (3), the prosecutor may prefer an indictment for a charge set out in one or more informations, or an included charge, after the person has elected, re-elected or been deemed to elect on those informations, under the no-request or no-entitlement condition. The English describes the person's lack of a request or entitlement under subsection 536(4) or 536.1(3). The French describes neither party having requested or having the right to request. Reserve outcomes turning on an inquiry request or entitlement of the other party." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_1.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_1, lookup] <;> grind

end CC_574_1_1

namespace CC_574_1_2

structure Findings where
  p1 : Bool -- An indictment may be preferred under each of subsections (1) and (1.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An indictment may be preferred under each of subsections (1) and (1.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_2.statement =
      "If the available preferrals include charges under both subsections (1) and (1.1), the prosecutor may combine one or more subsection (1) charges and one or more subsection (1.1) charges, including included charges, in one indictment. Subsection (3) governs private non-intervened preferral on this route." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_2.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_1_2, lookup] <;> grind

end CC_574_1_2

namespace CC_574_2

structure Findings where
  p1 : Bool -- An indictment is preferred under subsection (1), (1.1) or (1.2).
  p2 : Bool -- The added charge is outside those subsections and the accused consents to its inclusion.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An indictment is preferred under subsection (1), (1.1) or (1.2)." then x.p1 else
  if label = "The added charge is outside those subsections and the accused consents to its inclusion." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2.statement =
      "An indictment preferred under any of subsections (1) to (1.2) may include a charge outside those subsections with the accused's consent. The added offence may be dealt with, tried, determined and punished as though the accused had been ordered to stand trial on it. The distinct subsection 478(3) rule applies where the offence was committed wholly in another province." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2.kind with
    | .permission => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2, lookup] <;> grind

end CC_574_2

namespace CC_574_2_OTHER_PROVINCE

structure Findings where
  p1 : Bool -- The additional charge falls within the consent and preferral predicate of subsection 574(2).
  p2 : Bool -- The offence was committed wholly in a province other than the operative forum province, with the English appearance and French trial wording reserved where material.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The additional charge falls within the consent and preferral predicate of subsection 574(2)." then x.p1 else
  if label = "The offence was committed wholly in a province other than the operative forum province, with the English appearance and French trial wording reserved where material." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2_OTHER_PROVINCE.statement =
      "Subsection 478(3) applies to the otherwise eligible additional charge where the offence was committed wholly in a province other than the one in which the accused is before the court. The French refers to the province where the trial occurs. Reserve outcomes depending on that forum distinction. The incorporated procedure retains its own consent, guilty plea, jurisdiction and offence conditions." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2_OTHER_PROVINCE.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2_OTHER_PROVINCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2_OTHER_PROVINCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2_OTHER_PROVINCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2_OTHER_PROVINCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_2_OTHER_PROVINCE, lookup] <;> grind

end CC_574_2_OTHER_PROVINCE

namespace CC_574_3

structure Findings where
  p1 : Bool -- A prosecutor other than the Attorney General conducts the prosecution and the Attorney General does not intervene.
  p2 : Bool -- The contemplated preferral before a court is under subsection (1), (1.1) or (1.2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A prosecutor other than the Attorney General conducts the prosecution and the Attorney General does not intervene." then x.p1 else
  if label = "The contemplated preferral before a court is under subsection (1), (1.1) or (1.2)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_3.statement =
      "For a prosecution conducted by a prosecutor other than the Attorney General in which the Attorney General does not intervene, preferral before a court under any of subsections (1) to (1.2) requires a written order. The English names a judge of that court. The French names the court or a judge of that court. Reserve outcomes turning on that issuer difference." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_3.kind with
    | .prohibition => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_574_3, lookup] <;> grind

end CC_574_3

namespace CC_576_1

structure Findings where
  hasIndictment : Bool
  hasProposedPreferral : Bool
  hasAuthorizedUnderCode : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_1.statement =
      "An indictment may be preferred only as provided in the Criminal Code." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_1.kind with
    | .prohibition => (if (if x.hasIndictment then x.hasProposedPreferral else false) then x.hasAuthorizedUnderCode else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_1.Findings) : Prop :=
  (x.hasIndictment = true) ∧ (x.hasProposedPreferral = true) ∧ (x.hasAuthorizedUnderCode = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_1] <;> grind

end CC_576_1

namespace CC_576_2_CRIMINAL_INFORMATION

structure Findings where
  hasHistoricalCriminalInformation : Bool
  hasLaying : Bool
  hasGranting : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_2_CRIMINAL_INFORMATION.statement =
      "A criminal information may not be laid or granted. The provision's other prohibition concerns bills of indictment before a grand jury. The French expressly names the historical criminal information instrument." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_2_CRIMINAL_INFORMATION.kind with
    | .prohibition => (if x.hasHistoricalCriminalInformation then (if x.hasLaying then true else x.hasGranting) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_CRIMINAL_INFORMATION.Findings) : Prop :=
  (x.hasHistoricalCriminalInformation = true) ∧ ((x.hasLaying = true) ∨ (x.hasGranting = true))

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_CRIMINAL_INFORMATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_CRIMINAL_INFORMATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_2_CRIMINAL_INFORMATION] <;> grind

end CC_576_2_CRIMINAL_INFORMATION

namespace CC_576_2_GRAND_JURY

structure Findings where
  hasBillOfIndictment : Bool
  hasPreferralBeforeGrandJury : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_2_GRAND_JURY.statement =
      "A bill of indictment may not be preferred before a grand jury." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_2_GRAND_JURY.kind with
    | .prohibition => (if x.hasBillOfIndictment then x.hasPreferralBeforeGrandJury else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_GRAND_JURY.Findings) : Prop :=
  (x.hasBillOfIndictment = true) ∧ (x.hasPreferralBeforeGrandJury = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_GRAND_JURY.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_GRAND_JURY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_2_GRAND_JURY] <;> grind

end CC_576_2_GRAND_JURY

namespace CC_576_3

structure Findings where
  hasTrialOnCoronersInquisition : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_3.statement =
      "No person may be tried on a coroner's inquisition." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_3.kind with
    | .prohibition => x.hasTrialOnCoronersInquisition
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_3.Findings) : Prop :=
  (x.hasTrialOnCoronersInquisition = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_576_3] <;> grind

end CC_576_3

namespace CC_577

structure Findings where
  p1 : Bool -- The authorization in paragraph (a) or (b) for this prosecution is met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The authorization in paragraph (a) or (b) for this prosecution is met." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577.statement =
      "Despite section 574, an indictment may be preferred upon the applicable authorization under paragraph (a) or (b). This power extends to an accused who lacked an opportunity to request a preliminary inquiry, an inquiry that began and was unfinished, or an inquiry that was held and resulted in discharge. The three examples are nonexclusive." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577, lookup] <;> grind

end CC_577

namespace CC_577_a

structure Findings where
  p1 : Bool -- The Attorney General conducts the prosecution or intervenes in it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Attorney General conducts the prosecution or intervenes in it." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_a.statement =
      "For section 577, in a prosecution conducted by or intervened in by the Attorney General, the personal written consent of the Attorney General or Deputy Attorney General must be filed in court." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_a.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_a, lookup] <;> grind

end CC_577_a

namespace CC_577_b

structure Findings where
  p1 : Bool -- The Attorney General neither conducts the prosecution nor intervenes in it.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Attorney General neither conducts the prosecution nor intervenes in it." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_b.statement =
      "For section 577, in the other prosecutions outside paragraph (a), a judge of the court must order the direct preferral." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_b.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_577_b, lookup] <;> grind

end CC_577_b

namespace CC_578_1

structure Findings where
  p1 : Bool -- Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court.
  p2 : Bool -- The court considers compelling attendance necessary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court." then x.p1 else
  if label = "The court considers compelling attendance necessary." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1.statement =
      "After notice of recommencement under subsection 579(2) or filing the indictment with the court where proceedings commence or recommence, that court may, if it considers it necessary, issue a summons under paragraph (a) or arrest warrant under paragraph (b) for the accused or defendant. The purpose is to compel attendance before that court to answer the charge described in the indictment." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1, lookup] <;> grind

end CC_578_1

namespace CC_578_1_a

structure Findings where
  p1 : Bool -- Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court.
  p2 : Bool -- The court considers compelling attendance necessary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court." then x.p1 else
  if label = "The court considers compelling attendance necessary." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_a.statement =
      "If the subsection (1) prerequisites are met, the court may issue a summons to the accused or defendant to compel attendance to answer the indictment charge." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_a.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_a, lookup] <;> grind

end CC_578_1_a

namespace CC_578_1_b

structure Findings where
  p1 : Bool -- Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court.
  p2 : Bool -- The court considers compelling attendance necessary.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court." then x.p1 else
  if label = "The court considers compelling attendance necessary." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_b.statement =
      "If the subsection (1) prerequisites are met, the court may issue an arrest warrant for the accused or defendant to compel attendance to answer the indictment charge." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_b.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_1_b, lookup] <;> grind

end CC_578_1_b

namespace CC_578_2

structure Findings where
  p1 : Bool -- A summons or warrant is issued under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A summons or warrant is issued under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_2.statement =
      "When a summons or warrant is issued under subsection (1), Part XVI applies with the modifications the circumstances require." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_2.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_578_2, lookup] <;> grind

end CC_578_2

namespace CC_579_1

structure Findings where
  p1 : Bool -- Proceedings relating to an accused or defendant have commenced and judgment has not been given.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings relating to an accused or defendant have commenced and judgment has not been given." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1.statement =
      "For the December 18, 2019 text in force at the source pin, the Attorney General or counsel instructed for that purpose may, after proceedings relating to an accused or defendant commence and before judgment, direct the clerk or other proper court officer to enter a stay by the Attorney General's or counsel's direction, as applicable. The separate preclearance stay in section 579.001 has its own predicates." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1, lookup] <;> grind

end CC_579_1

namespace CC_579_1_ENTRY

structure Findings where
  p1 : Bool -- The Attorney General or instructed counsel issues the subsection (1) direction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Attorney General or instructed counsel issues the subsection (1) direction." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_ENTRY.statement =
      "The clerk or other proper court officer must make the stay entry when so directed under this subsection. The French expressly specifies immediate entry." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_ENTRY.kind with
    | .duty => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_ENTRY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_ENTRY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_ENTRY.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_ENTRY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_ENTRY, lookup] <;> grind

end CC_579_1_ENTRY

namespace CC_579_1_EFFECT

structure Findings where
  p1 : Bool -- The stay direction under subsection (1) is entered on the record.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The stay direction under subsection (1) is entered on the record." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_EFFECT.statement =
      "Upon the subsection (1) entry, the proceedings stay and any undertaking or release order relating to those proceedings is vacated." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_EFFECT.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_EFFECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_EFFECT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_EFFECT.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_EFFECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_EFFECT, lookup] <;> grind

end CC_579_1_EFFECT

namespace CC_579_2

structure Findings where
  p1 : Bool -- The proceedings were stayed under subsection (1).
  p2 : Bool -- The Attorney General or instructed counsel gives the specified clerk notice within one year after the stay entry or before expiry of the time for commencing the proceedings, whichever is earlier.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings were stayed under subsection (1)." then x.p1 else
  if label = "The Attorney General or instructed counsel gives the specified clerk notice within one year after the stay entry or before expiry of the time for commencing the proceedings, whichever is earlier." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2.statement =
      "Proceedings stayed under subsection (1) may be recommenced through notice from the Attorney General or counsel instructed for that purpose to the clerk of the court that entered the stay. No new information or indictment is required. The governing deadline is the earlier of the one-year post-entry limit and expiry of the original time within which proceedings could have commenced." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2.kind with
    | .permission => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2, lookup] <;> grind

end CC_579_2

namespace CC_579_2_LATE_NOTICE

structure Findings where
  p1 : Bool -- The proceedings were stayed under subsection (1).
  p2 : Bool -- The earlier applicable notice limit passes with no notice under subsection (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings were stayed under subsection (1)." then x.p1 else
  if label = "The earlier applicable notice limit passes with no notice under subsection (2)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2_LATE_NOTICE.statement =
      "Proceedings stayed under subsection (1) are deemed never to have commenced if no subsection (2) notice is given within one year after entry or before expiry of the time in which they could have commenced, whichever occurs earlier. This is the general stay deadline." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2_LATE_NOTICE.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2_LATE_NOTICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2_LATE_NOTICE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2_LATE_NOTICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2_LATE_NOTICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_2_LATE_NOTICE, lookup] <;> grind

end CC_579_2_LATE_NOTICE

namespace CC_579_001_1

structure Findings where
  p1 : Bool -- The proceedings concern an act or omission of a preclearance officer as defined in section 5 of the Preclearance Act, 2016 and have commenced but judgment has not been given.
  p2 : Bool -- The United States government gave Article X(14) notice exercising primary criminal jurisdiction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings concern an act or omission of a preclearance officer as defined in section 5 of the Preclearance Act, 2016 and have commenced but judgment has not been given." then x.p1 else
  if label = "The United States government gave Article X(14) notice exercising primary criminal jurisdiction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_1.statement =
      "After proceedings relating to an act or omission of a preclearance officer within section 5 of the Preclearance Act, 2016 commence and before judgment, the Attorney General or instructed counsel must direct the clerk or other proper court officer to record a stay by the Attorney General's direction if the United States government supplied Article X(14) notice of exercising primary criminal jurisdiction." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_1.kind with
    | .duty => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_1, lookup] <;> grind

end CC_579_001_1

namespace CC_579_001_2

structure Findings where
  p1 : Bool -- A stay entry is directed under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A stay entry is directed under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2.statement =
      "The clerk or other court officer must enter the subsection (1) stay immediately upon that direction." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2.kind with
    | .duty => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2, lookup] <;> grind

end CC_579_001_2

namespace CC_579_001_2_EFFECT

structure Findings where
  p1 : Bool -- The clerk or other proper court officer enters the stay directed under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The clerk or other proper court officer enters the stay directed under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2_EFFECT.statement =
      "On entry of the preclearance stay, the proceedings are stayed and any recognizance relating to them is vacated." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2_EFFECT.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2_EFFECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2_EFFECT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2_EFFECT.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2_EFFECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_2_EFFECT, lookup] <;> grind

end CC_579_001_2_EFFECT

namespace CC_579_001_3

structure Findings where
  p1 : Bool -- A stay was entered under section 579.001.
  p2 : Bool -- The Attorney General or instructed counsel gives the clerk or other court officer notice of a paragraph (a) or (b) event on or before the first anniversary of the stay entry.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A stay was entered under section 579.001." then x.p1 else
  if label = "The Attorney General or instructed counsel gives the clerk or other court officer notice of a paragraph (a) or (b) event on or before the first anniversary of the stay entry." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3.statement =
      "Proceedings stayed under section 579.001 may recommence without a new information or indictment if the Attorney General or instructed counsel notifies the clerk or other court officer of an event in paragraph (a) or (b). Subsection (4) gives the inclusive first-anniversary notice limit." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3.kind with
    | .permission => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3, lookup] <;> grind

end CC_579_001_3

namespace CC_579_001_3_a

structure Findings where
  p1 : Bool -- The United States government has given Article X(15) notice of waiver.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The United States government has given Article X(15) notice of waiver." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_a.statement =
      "The first notice route under subsection (3) concerns notice of waiver from the United States government under Article X(15) of the Agreement." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_a.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_a, lookup] <;> grind

end CC_579_001_3_a

namespace CC_579_001_3_b

structure Findings where
  p1 : Bool -- The United States government has declined or is unable to prosecute the accused.
  p2 : Bool -- The accused has returned to Canada.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The United States government has declined or is unable to prosecute the accused." then x.p1 else
  if label = "The accused has returned to Canada." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_b.statement =
      "The alternate notice route under subsection (3) requires both that the United States government has declined or is unable to prosecute the accused and that the accused has returned to Canada." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_b.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_3_b, lookup] <;> grind

end CC_579_001_3_b

namespace CC_579_001_4

structure Findings where
  p1 : Bool -- A preclearance stay was entered.
  p2 : Bool -- No subsection (3) notice was given on or before the first anniversary of its entry.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A preclearance stay was entered." then x.p1 else
  if label = "No subsection (3) notice was given on or before the first anniversary of its entry." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_4.statement =
      "If the Attorney General or counsel does not give subsection (3) notice on or before the first anniversary of the stay entry, the proceedings are deemed never to have commenced." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_4.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_4, lookup] <;> grind

end CC_579_001_4

namespace CC_579_001_5

structure Findings where
  p1 : Bool -- The term Agreement is used in section 579.001.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The term Agreement is used in section 579.001." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_5.statement =
      "For section 579.001, Agreement means the Canadian and United States governments' Agreement on Land, Rail, Marine, and Air Transport Preclearance, done in Washington on March 16, 2015." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_5.kind with
    | .definition => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_001_5, lookup] <;> grind

end CC_579_001_5

namespace CC_579_01

structure Findings where
  p1 : Bool -- The Attorney General intervenes and does not stay the proceedings under section 579.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Attorney General intervenes and does not stay the proceedings under section 579." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_01.statement =
      "An Attorney General who intervenes and does not stay the proceedings under section 579 may, without conducting them, call witnesses, examine and cross-examine witnesses, submit evidence and make submissions. The French uses a disjunctive join before the evidence and submissions phrase. Reserve an outcome turning on that enumeration." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_01.kind with
    | .permission => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_01.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_01.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_01.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_01.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_01, lookup] <;> grind

end CC_579_01

namespace CC_579_1_1

structure Findings where
  p1 : Bool -- The proceeding concerns an offence for which the identified federal authority has the power to commence or conduct a proceeding.
  p2 : Bool -- The proceedings were not instituted by an Attorney General.
  p3 : Bool -- Judgment has not been rendered.
  p4 : Bool -- The provincial Attorney General where proceedings were taken has not intervened.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding concerns an offence for which the identified federal authority has the power to commence or conduct a proceeding." then x.p1 else
  if label = "The proceedings were not instituted by an Attorney General." then x.p2 else
  if label = "Judgment has not been rendered." then x.p3 else
  if label = "The provincial Attorney General where proceedings were taken has not intervened." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_1.statement =
      "The Attorney General of Canada, Director of Public Prosecutions appointed under subsection 3(1) of the Director of Public Prosecutions Act, or counsel instructed for that purpose may intervene only when all four conditions are met. The power relates to an offence for which the identified authority may commence or conduct proceedings. A general statutory power to prosecute is the French wording for this condition." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_1.kind with
    | .power => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_1, lookup] <;> grind

end CC_579_1_1

namespace CC_579_1_2

structure Findings where
  p1 : Bool -- The Attorney General of Canada or the Director of Public Prosecutions intervenes under section 579.1.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Attorney General of Canada or the Director of Public Prosecutions intervenes under section 579.1." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_2.statement =
      "Sections 579 and 579.01 apply with the adaptations the circumstances require to proceedings in which the Attorney General of Canada or Director of Public Prosecutions intervenes under this section." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_2.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_579_1_2, lookup] <;> grind

end CC_579_1_2

namespace CC_580

structure Findings where
  p1 : Bool -- The indictment is on paper in Form 4, with the French written-form wording reserved where material.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The indictment is on paper in Form 4, with the French written-form wording reserved where material." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_580.statement =
      "An indictment on paper in Form 4 is sufficient on the face of section 580. The French describes an indictment in writing according to Form 4. Reserve any case turning on the paper/writing distinction or an alternative sufficiency route such as the general forms rule in subsection 849(1)." then
    match CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_580.kind with
    | .applicationGate => CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_580.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_580.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_580.Findings) :
    reference x ↔ CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_580.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcJuryIndictmentPreferral.rule_CC_580, lookup] <;> grind

end CC_580

end CaLaw.Semantics.CcJuryIndictmentPreferralMeaning

import CaLaw.Rules.FalsePretences

/-! cc-false-pretences. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.FalsePretencesMeaning
open CaLaw.Rules

namespace CC_361_1

structure Findings where
  hasPastOrPresentRepresentation : Bool
  hasKnownFalse : Bool
  hasFraudulentInducement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_361_1.statement =
      "A false pretence is a representation of present or past fact in words or otherwise, known by its maker to be false and made with fraudulent intent to induce the recipient to act on it." then
    match CaLaw.Rules.FalsePretences.rule_CC_361_1.kind with
    | .definition => (if (if x.hasPastOrPresentRepresentation then x.hasKnownFalse else false) then x.hasFraudulentInducement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_361_1.Findings) : Prop :=
  (x.hasPastOrPresentRepresentation = true) ∧ (x.hasKnownFalse = true) ∧ (x.hasFraudulentInducement = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_361_1.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_361_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_361_1] <;> grind

end CC_361_1

namespace CC_361_2

structure Findings where
  p1 : Bool -- The representation is exaggerated praise or depreciation concerning quality.
  p2 : Bool -- The exaggeration does not amount to fraudulent misrepresentation of fact.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The representation is exaggerated praise or depreciation concerning quality." then x.p1 else
  if label = "The exaggeration does not amount to fraudulent misrepresentation of fact." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_361_2.statement =
      "Exaggerated praise or depreciation of the quality of anything qualifies as a false pretence only if it amounts to fraudulent misrepresentation of fact." then
    match CaLaw.Rules.FalsePretences.rule_CC_361_2.kind with
    | .applicationGate => CaLaw.Rules.FalsePretences.rule_CC_361_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_361_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_361_2.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_361_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_361_2, lookup] <;> grind

end CC_361_2

namespace CC_361_3

structure Findings where
  p1 : Bool -- Subsection (2) is engaged.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Subsection (2) is engaged." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_361_3.statement =
      "For subsection (2), whether praise or depreciation amounts to fraudulent misrepresentation of fact is a question of fact." then
    match CaLaw.Rules.FalsePretences.rule_CC_361_3.kind with
    | .definition => CaLaw.Rules.FalsePretences.rule_CC_361_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_361_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_361_3.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_361_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_361_3, lookup] <;> grind

end CC_361_3

namespace CC_362_1A

structure Findings where
  p1 : Bool -- The thing is capable of being stolen under the Code. Section 322 is the general theft provision.
  p2 : Bool -- The false pretence operates directly or through a contract obtained by false pretence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The thing is capable of being stolen under the Code. Section 322 is the general theft provision." then x.p1 else
  if label = "The false pretence operates directly or through a contract obtained by false pretence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_1A.statement =
      "It is an offence to obtain anything in respect of which theft may be committed, or cause its delivery to another, by false pretence directly or through a contract obtained by false pretence." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_1A.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_362_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1A.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_1A, lookup] <;> grind

end CC_362_1A

namespace CC_362_1B

structure Findings where
  p1 : Bool -- The actor obtains credit by false pretence or fraud.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The actor obtains credit by false pretence or fraud." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_1B.statement =
      "It is an offence to obtain credit by false pretence or by fraud." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_1B.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_362_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1B.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_1B, lookup] <;> grind

end CC_362_1B

namespace CC_362_1C

structure Findings where
  p1 : Bool -- The writing is false and concerns the financial condition, means or ability to pay of the actor or of a person or organization the actor is interested in or acts for.
  p2 : Bool -- The actor knowingly makes or causes the false writing to be made, directly or indirectly, intending reliance.
  p3 : Bool -- The actor’s purpose is to procure, in any form, one of the six listed outcomes for themself or the person or organization whose finances the statement concerns: delivery of personal property; payment of money; making of a loan; grant or extension of credit; discount of an account receivable; making, accepting, discounting or endorsing of a bill of exchange, cheque, draft or promissory note.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The writing is false and concerns the financial condition, means or ability to pay of the actor or of a person or organization the actor is interested in or acts for." then x.p1 else
  if label = "The actor knowingly makes or causes the false writing to be made, directly or indirectly, intending reliance." then x.p2 else
  if label = "The actor’s purpose is to procure, in any form, one of the six listed outcomes for themself or the person or organization whose finances the statement concerns: delivery of personal property; payment of money; making of a loan; grant or extension of credit; discount of an account receivable; making, accepting, discounting or endorsing of a bill of exchange, cheque, draft or promissory note." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_1C.statement =
      "It is an offence knowingly to make or cause to be made, directly or indirectly, a false written financial statement with intent that it be relied upon for any of the six listed procurement purposes." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_1C.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_362_1C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1C.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_1C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_1C, lookup] <;> grind

end CC_362_1C

namespace CC_362_1D

structure Findings where
  p1 : Bool -- The writing is false and concerns the financial condition, means or ability to pay of the actor or of a person or organization the actor is interested in or acts for.
  p2 : Bool -- The actor knows the false writing was made and actually procures a listed outcome on its faith for themself or the person or organization concerned.
  p3 : Bool -- The thing actually procured is one of the six in paragraph (c): delivery of personal property; payment of money; making of a loan; grant or extension of credit; discount of an account receivable; making, accepting, discounting or endorsing of a bill of exchange, cheque, draft or promissory note.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The writing is false and concerns the financial condition, means or ability to pay of the actor or of a person or organization the actor is interested in or acts for." then x.p1 else
  if label = "The actor knows the false writing was made and actually procures a listed outcome on its faith for themself or the person or organization concerned." then x.p2 else
  if label = "The thing actually procured is one of the six in paragraph (c): delivery of personal property; payment of money; making of a loan; grant or extension of credit; discount of an account receivable; making, accepting, discounting or endorsing of a bill of exchange, cheque, draft or promissory note." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_1D.statement =
      "It is an offence to procure any of the six listed benefits on the faith of a false written financial statement, knowing the statement has been made and is false." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_1D.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_362_1D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_1D.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_1D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_1D, lookup] <;> grind

end CC_362_1D

namespace CC_362_2A_I

structure Findings where
  p1 : Bool -- The accused committed the offence in paragraph 362(1)(a).
  p2 : Bool -- The property obtained is a testamentary instrument within section 2 or what was obtained exceeds $5,000.
  p3 : Bool -- The offence proceeds by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed the offence in paragraph 362(1)(a)." then x.p1 else
  if label = "The property obtained is a testamentary instrument within section 2 or what was obtained exceeds $5,000." then x.p2 else
  if label = "The offence proceeds by indictment." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_2A_I.statement =
      "On indictment the maximum is ten years’ imprisonment under this branch." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_2A_I.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_362_2A_I.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_I.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_I.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_2A_I, lookup] <;> grind

end CC_362_2A_I

namespace CC_362_2A_II

structure Findings where
  p1 : Bool -- The accused committed the offence in paragraph 362(1)(a).
  p2 : Bool -- The property obtained is a testamentary instrument within section 2 or what was obtained exceeds $5,000.
  p3 : Bool -- The offence proceeds by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed the offence in paragraph 362(1)(a)." then x.p1 else
  if label = "The property obtained is a testamentary instrument within section 2 or what was obtained exceeds $5,000." then x.p2 else
  if label = "The offence proceeds by summary conviction." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_2A_II.statement =
      "The offence may proceed by summary conviction under this branch. The general summary penalty under subsection 787(1) is outside the slice." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_2A_II.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_362_2A_II.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_II.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_II.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_II.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_2A_II, lookup] <;> grind

end CC_362_2A_II

namespace CC_362_2B_I

structure Findings where
  p1 : Bool -- The accused committed the offence in paragraph 362(1)(a).
  p2 : Bool -- The value of what was obtained is at most $5,000.
  p3 : Bool -- The offence proceeds by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed the offence in paragraph 362(1)(a)." then x.p1 else
  if label = "The value of what was obtained is at most $5,000." then x.p2 else
  if label = "The offence proceeds by indictment." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_2B_I.statement =
      "On indictment the express maximum in this branch is two years’ imprisonment. The text supplies no express priority for a testamentary instrument that also meets the low-value language." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_2B_I.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_362_2B_I.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_I.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_I.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_2B_I, lookup] <;> grind

end CC_362_2B_I

namespace CC_362_2B_II

structure Findings where
  p1 : Bool -- The accused committed the offence in paragraph 362(1)(a).
  p2 : Bool -- The value of what was obtained is at most $5,000.
  p3 : Bool -- The offence proceeds by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed the offence in paragraph 362(1)(a)." then x.p1 else
  if label = "The value of what was obtained is at most $5,000." then x.p2 else
  if label = "The offence proceeds by summary conviction." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_2B_II.statement =
      "The offence may proceed by summary conviction under this branch. The general summary penalty under subsection 787(1) is outside the slice." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_2B_II.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_362_2B_II.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_II.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_II.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_II.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_2B_II, lookup] <;> grind

end CC_362_2B_II

namespace CC_362_3A

structure Findings where
  p1 : Bool -- The accused committed an offence under paragraph 362(1)(b), (c) or (d).
  p2 : Bool -- The offence proceeds by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed an offence under paragraph 362(1)(b), (c) or (d)." then x.p1 else
  if label = "The offence proceeds by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_3A.statement =
      "On indictment the maximum is ten years’ imprisonment." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_3A.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_362_3A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_3A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_3A.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_3A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_3A, lookup] <;> grind

end CC_362_3A

namespace CC_362_3B

structure Findings where
  p1 : Bool -- The accused committed an offence under paragraph 362(1)(b), (c) or (d).
  p2 : Bool -- The offence proceeds by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed an offence under paragraph 362(1)(b), (c) or (d)." then x.p1 else
  if label = "The offence proceeds by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_3B.statement =
      "The offence may proceed by summary conviction. The general summary penalty under subsection 787(1) is outside the slice." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_3B.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_362_3B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_3B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_3B.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_3B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_3B, lookup] <;> grind

end CC_362_3B

namespace CC_362_4

structure Findings where
  p1 : Bool -- The proceeding is under paragraph 362(1)(a).
  p2 : Bool -- The evidence in that proceeding shows the accused obtained a thing by the qualifying cheque.
  p3 : Bool -- On presentation for payment within a reasonable time, the cheque was dishonoured for no or insufficient funds on deposit to the accused’s credit at the drawee bank or other institution.
  p4 : Bool -- The court is not satisfied on the evidence that at issuance the accused reasonably believed it would be honoured if presented within a reasonable time after issuance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is under paragraph 362(1)(a)." then x.p1 else
  if label = "The evidence in that proceeding shows the accused obtained a thing by the qualifying cheque." then x.p2 else
  if label = "On presentation for payment within a reasonable time, the cheque was dishonoured for no or insufficient funds on deposit to the accused’s credit at the drawee bank or other institution." then x.p3 else
  if label = "The court is not satisfied on the evidence that at issuance the accused reasonably believed it would be honoured if presented within a reasonable time after issuance." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_4.statement =
      "Presume the accused obtained the thing by false pretence when the cheque conditions are satisfied, subject to the statutory rebuttal." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_4.kind with
    | .definition => CaLaw.Rules.FalsePretences.rule_CC_362_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_4.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_4, lookup] <;> grind

end CC_362_4

namespace CC_362_5

structure Findings where
  p1 : Bool -- The definition is applied in section 362.
  p2 : Bool -- For the extension, the bill is drawn on an institution that makes a business practice of honouring bills of exchange drawn on it by its depositors.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied in section 362." then x.p1 else
  if label = "For the extension, the bill is drawn on an institution that makes a business practice of honouring bills of exchange drawn on it by its depositors." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_362_5.statement =
      "For section 362, cheque includes its ordinary meaning and a bill of exchange drawn on an institution whose business practice is to honour bills of exchange drawn on it by its depositors. English also mentions a practice confined to particular kinds of bills, while French uses 'de tout genre'. The particular-kind-only case is reserved." then
    match CaLaw.Rules.FalsePretences.rule_CC_362_5.kind with
    | .definition => CaLaw.Rules.FalsePretences.rule_CC_362_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_362_5.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_362_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_362_5, lookup] <;> grind

end CC_362_5

namespace CC_363_A

structure Findings where
  p1 : Bool -- The actor intended to defraud or injure another person and caused or induced someone by false pretence.
  p2 : Bool -- The act concerns the whole or part of a valuable security.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The actor intended to defraud or injure another person and caused or induced someone by false pretence." then x.p1 else
  if label = "The act concerns the whole or part of a valuable security." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_363_A.statement =
      "It is an offence, with intent to defraud or injure another person, to use false pretence to cause or induce someone to execute, make, accept, endorse or destroy the whole or any part of a valuable security." then
    match CaLaw.Rules.FalsePretences.rule_CC_363_A.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_363_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_A.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_363_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_363_A, lookup] <;> grind

end CC_363_A

namespace CC_363_B

structure Findings where
  p1 : Bool -- The actor intended to defraud or injure another person and caused or induced someone by false pretence.
  p2 : Bool -- The name or seal is put on paper or parchment for the purpose of enabling the paper or parchment later to become, be converted into, be used as or be dealt with as a valuable security.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The actor intended to defraud or injure another person and caused or induced someone by false pretence." then x.p1 else
  if label = "The name or seal is put on paper or parchment for the purpose of enabling the paper or parchment later to become, be converted into, be used as or be dealt with as a valuable security." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_363_B.statement =
      "It is an offence, with intent to defraud or injure another person, to use false pretence to cause or induce someone to write, impress or affix a name or seal on paper or parchment so that it may later be made or converted into, used as, or dealt with as valuable security." then
    match CaLaw.Rules.FalsePretences.rule_CC_363_B.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_363_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_B.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_363_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_363_B, lookup] <;> grind

end CC_363_B

namespace CC_363_I

structure Findings where
  p1 : Bool -- With intent to defraud or injure another person, the actor causes or induces someone by false pretence to do an act in paragraph (a) or (b).
  p2 : Bool -- The offence proceeds by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "With intent to defraud or injure another person, the actor causes or induces someone by false pretence to do an act in paragraph (a) or (b)." then x.p1 else
  if label = "The offence proceeds by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_363_I.statement =
      "On indictment the maximum is five years’ imprisonment." then
    match CaLaw.Rules.FalsePretences.rule_CC_363_I.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_363_I.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_I.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_I.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_363_I.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_363_I, lookup] <;> grind

end CC_363_I

namespace CC_363_S

structure Findings where
  p1 : Bool -- With intent to defraud or injure another person, the actor causes or induces someone by false pretence to do an act in paragraph (a) or (b).
  p2 : Bool -- The offence proceeds by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "With intent to defraud or injure another person, the actor causes or induces someone by false pretence to do an act in paragraph (a) or (b)." then x.p1 else
  if label = "The offence proceeds by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_363_S.statement =
      "The offence may proceed by summary conviction. The general summary penalty under subsection 787(1) is outside the slice." then
    match CaLaw.Rules.FalsePretences.rule_CC_363_S.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_363_S.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_S.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_363_S.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_363_S.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_363_S, lookup] <;> grind

end CC_363_S

namespace CC_364_1_OFF

structure Findings where
  p1 : Bool -- The food, beverage or accommodation was obtained at a place in the business of providing the relevant item.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The food, beverage or accommodation was obtained at a place in the business of providing the relevant item." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_364_1_OFF.statement =
      "It is an offence to fraudulently obtain food, a beverage or accommodation at a place in the business of providing the relevant item. Food, beverages and accommodation are covered. French uses 'd’autres commodités' for the third category. Any application to amenities beyond accommodation is reserved." then
    match CaLaw.Rules.FalsePretences.rule_CC_364_1_OFF.kind with
    | .prohibition => CaLaw.Rules.FalsePretences.rule_CC_364_1_OFF.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_OFF.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_OFF.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_OFF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_364_1_OFF, lookup] <;> grind

end CC_364_1_OFF

namespace CC_364_1_S

structure Findings where
  p1 : Bool -- The accused committed the offence under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused committed the offence under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_364_1_S.statement =
      "The offence under subsection (1) is punishable on summary conviction. The general summary penalty under subsection 787(1) is outside the slice." then
    match CaLaw.Rules.FalsePretences.rule_CC_364_1_S.kind with
    | .penalty => CaLaw.Rules.FalsePretences.rule_CC_364_1_S.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_S.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_S.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_S.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_364_1_S, lookup] <;> grind

end CC_364_1_S

namespace CC_364_2

structure Findings where
  p1 : Bool -- In proceedings under this section, the evidence shows the accused obtained food, a beverage or accommodation at a business providing it and did not pay for it.
  p2 : Bool -- The evidence also shows at least one of these circumstances: feigned possession of baggage, false or pretended baggage, surreptitious removal or attempted removal of the accused’s baggage or a material part of it, absconding or leaving those premises surreptitiously, knowingly making a false statement to get credit or time to pay, or offering a worthless cheque, draft or security in payment for the food, beverage or accommodation obtained.
  p3 : Bool -- No contrary evidence exists.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "In proceedings under this section, the evidence shows the accused obtained food, a beverage or accommodation at a business providing it and did not pay for it." then x.p1 else
  if label = "The evidence also shows at least one of these circumstances: feigned possession of baggage, false or pretended baggage, surreptitious removal or attempted removal of the accused’s baggage or a material part of it, absconding or leaving those premises surreptitiously, knowingly making a false statement to get credit or time to pay, or offering a worthless cheque, draft or security in payment for the food, beverage or accommodation obtained." then x.p2 else
  if label = "No contrary evidence exists." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_364_2.statement =
      "Proof of nonpayment and at least one listed circumstance is proof of fraud in the absence of any contrary evidence. Food, beverages and accommodation are covered. French uses 'd’autres commodités' for the third category. Any application to amenities beyond accommodation is reserved." then
    match CaLaw.Rules.FalsePretences.rule_CC_364_2.kind with
    | .definition => CaLaw.Rules.FalsePretences.rule_CC_364_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_2.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_364_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_364_2, lookup] <;> grind

end CC_364_2

namespace CC_364_3

structure Findings where
  p1 : Bool -- The definition is applied in section 364.
  p2 : Bool -- For the extension, the bill is drawn on an institution that makes a business practice of honouring bills of exchange drawn on it by its depositors.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is applied in section 364." then x.p1 else
  if label = "For the extension, the bill is drawn on an institution that makes a business practice of honouring bills of exchange drawn on it by its depositors." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.FalsePretences.rule_CC_364_3.statement =
      "For section 364, cheque includes its ordinary meaning and a bill of exchange drawn on an institution whose business practice is to honour bills of exchange drawn on it by its depositors. English also mentions a practice confined to particular kinds of bills, while French uses 'de tout genre'. The particular-kind-only case is reserved." then
    match CaLaw.Rules.FalsePretences.rule_CC_364_3.kind with
    | .definition => CaLaw.Rules.FalsePretences.rule_CC_364_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.FalsePretencesMeaning.CC_364_3.Findings) :
    reference x ↔ CaLaw.Semantics.FalsePretencesMeaning.CC_364_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.FalsePretences.rule_CC_364_3, lookup] <;> grind

end CC_364_3

end CaLaw.Semantics.FalsePretencesMeaning

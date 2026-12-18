import CaLaw.Rules.CcMischiefGeneral

/-! cc-mischief-general. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMischiefGeneralMeaning
open CaLaw.Rules

namespace CC_428

structure Findings where
  p1 : Bool -- The issue arises under Part XI of the Criminal Code.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue arises under Part XI of the Criminal Code." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_428.statement =
      "For Part XI, property means corporeal real or personal property." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_428.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_428.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_428.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_428.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_428.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_428, lookup] <;> grind

end CC_428

namespace CC_429_1

structure Findings where
  p1 : Bool -- The issue arises under Part XI of the Criminal Code.
  p2 : Bool -- The person causes the event by an act or by omitting an act they have a duty to perform.
  p3 : Bool -- The person knows the act or omission will probably cause the event and is reckless whether it occurs.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The issue arises under Part XI of the Criminal Code." then x.p1 else
  if label = "The person causes the event by an act or by omitting an act they have a duty to perform." then x.p2 else
  if label = "The person knows the act or omission will probably cause the event and is reckless whether it occurs." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_429_1.statement =
      "For Part XI, deem the person to have wilfully caused the event when the person causes it by acting, or by omitting an act they have a duty to perform, knowing that the act or omission will probably cause it and being reckless whether it occurs." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_429_1.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_429_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_429_1, lookup] <;> grind

end CC_429_1

namespace CC_429_2

structure Findings where
  p1 : Bool -- The alleged offence is under sections 430 to 446.
  p2 : Bool -- The person acted with legal justification, legal excuse or colour of right.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The alleged offence is under sections 430 to 446." then x.p1 else
  if label = "The person acted with legal justification, legal excuse or colour of right." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_429_2.statement =
      "Do not convict a person of an offence under sections 430 to 446 if they acted with legal justification, legal excuse or colour of right. Sections 447 and 447.1 lie outside that statutory range." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_429_2.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_429_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_429_2, lookup] <;> grind

end CC_429_2

namespace CC_429_3_a

structure Findings where
  p1 : Bool -- The provision in issue makes it an offence to destroy or damage something.
  p2 : Bool -- The person caused the destruction or damage.
  p3 : Bool -- The person has a partial interest in the thing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The provision in issue makes it an offence to destroy or damage something." then x.p1 else
  if label = "The person caused the destruction or damage." then x.p2 else
  if label = "The person has a partial interest in the thing." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_a.statement =
      "A partial interest in something destroyed or damaged does not prevent guilt of an offence of destruction or damage if the person caused that destruction or damage. The underlying offence supplies the remaining elements." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_a.kind with
    | .applicationGate => CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_a, lookup] <;> grind

end CC_429_3_a

namespace CC_429_3_b

structure Findings where
  p1 : Bool -- The provision in issue makes it an offence to destroy or damage something.
  p2 : Bool -- The person caused the destruction or damage.
  p3 : Bool -- The person has a total interest in the thing and acted with intent to defraud.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The provision in issue makes it an offence to destroy or damage something." then x.p1 else
  if label = "The person caused the destruction or damage." then x.p2 else
  if label = "The person has a total interest in the thing and acted with intent to defraud." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_b.statement =
      "A total interest in something destroyed or damaged does not prevent guilt of an offence of destruction or damage if the person caused it with intent to defraud. The underlying offence supplies the remaining elements." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_b.kind with
    | .applicationGate => CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_429_3_b, lookup] <;> grind

end CC_429_3_b

namespace CC_430_1_a

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The person destroys or damages property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The person destroys or damages property." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_a.statement =
      "Wilfully destroying or damaging property constitutes mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_a.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_a, lookup] <;> grind

end CC_430_1_a

namespace CC_430_1_b

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The person renders property dangerous, useless, inoperative or ineffective.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The person renders property dangerous, useless, inoperative or ineffective." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_b.statement =
      "Wilfully rendering property dangerous, useless, inoperative or ineffective constitutes mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_b.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_b, lookup] <;> grind

end CC_430_1_b

namespace CC_430_1_c

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The person obstructs, interrupts or interferes with a lawful use, enjoyment or operation of property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The person obstructs, interrupts or interferes with a lawful use, enjoyment or operation of property." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_c.statement =
      "Wilfully obstructing, interrupting or interfering with the lawful use, enjoyment or operation of property constitutes mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_c.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_c, lookup] <;> grind

end CC_430_1_c

namespace CC_430_1_d

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The actor obstructs, interrupts or interferes with a person in that person’s lawful use, enjoyment or operation of the property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The actor obstructs, interrupts or interferes with a person in that person’s lawful use, enjoyment or operation of the property." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_d.statement =
      "Wilfully obstructing, interrupting or interfering with someone in their lawful use, enjoyment or operation of property constitutes mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_d.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_d, lookup] <;> grind

end CC_430_1_d

namespace CC_430_1_dot_1_a

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The person destroys or alters computer data.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The person destroys or alters computer data." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_a.statement =
      "Wilful destruction or alteration of computer data constitutes mischief in relation to computer data." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_a.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_a, lookup] <;> grind

end CC_430_1_dot_1_a

namespace CC_430_1_dot_1_b

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The person renders computer data meaningless, useless or ineffective.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The person renders computer data meaningless, useless or ineffective." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_b.statement =
      "Wilfully rendering computer data meaningless, useless or ineffective constitutes mischief in relation to computer data." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_b.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_b, lookup] <;> grind

end CC_430_1_dot_1_b

namespace CC_430_1_dot_1_c

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The actor obstructs, interrupts or interferes with a lawful use of the computer data.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The actor obstructs, interrupts or interferes with a lawful use of the computer data." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_c.statement =
      "Wilfully obstructing, interrupting or interfering with lawful use of computer data constitutes mischief in relation to computer data." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_c.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_c, lookup] <;> grind

end CC_430_1_dot_1_c

namespace CC_430_1_dot_1_d

structure Findings where
  p1 : Bool -- The person acts wilfully.
  p2 : Bool -- The actor obstructs, interrupts or interferes with the affected person’s lawful data use, or denies access to computer data that the affected person is entitled to access.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts wilfully." then x.p1 else
  if label = "The actor obstructs, interrupts or interferes with the affected person’s lawful data use, or denies access to computer data that the affected person is entitled to access." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_d.statement =
      "It is mischief in relation to computer data to wilfully obstruct, interrupt or interfere with a person’s lawful use of computer data or to wilfully deny access to data to a person entitled to that access." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_d.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_1_dot_1_d, lookup] <;> grind

end CC_430_1_dot_1_d

namespace CC_430_2

structure Findings where
  p1 : Bool -- The person commits mischief that causes actual danger to life.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits mischief that causes actual danger to life." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_2.statement =
      "Mischief causing actual danger to life is an indictable offence punishable by imprisonment up to life." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_2.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_2, lookup] <;> grind

end CC_430_2

namespace CC_430_3_a

structure Findings where
  p1 : Bool -- The mischief concerns a testamentary instrument or property worth more than $5,000.
  p2 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a testamentary instrument or property worth more than $5,000." then x.p1 else
  if label = "The offence is prosecuted by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_a.statement =
      "Mischief concerning a testamentary instrument or property worth more than $5,000 is punishable on indictment by imprisonment up to ten years." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_a.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_a, lookup] <;> grind

end CC_430_3_a

namespace CC_430_3_b

structure Findings where
  p1 : Bool -- The mischief concerns a testamentary instrument or property worth more than $5,000.
  p2 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a testamentary instrument or property worth more than $5,000." then x.p1 else
  if label = "The offence is prosecuted by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_b.statement =
      "Mischief concerning a testamentary instrument or property worth more than $5,000 may be prosecuted as a summary conviction offence." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_3_b, lookup] <;> grind

end CC_430_3_b

namespace CC_430_4_a

structure Findings where
  p1 : Bool -- The mischief concerns property that is not a testamentary instrument and is worth $5,000 or less.
  p2 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns property that is not a testamentary instrument and is worth $5,000 or less." then x.p1 else
  if label = "The offence is prosecuted by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_a.statement =
      "Mischief concerning property outside subsection (3) is punishable on indictment by imprisonment up to two years." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_a.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_a, lookup] <;> grind

end CC_430_4_a

namespace CC_430_4_b

structure Findings where
  p1 : Bool -- The mischief concerns property that is not a testamentary instrument and is worth $5,000 or less.
  p2 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns property that is not a testamentary instrument and is worth $5,000 or less." then x.p1 else
  if label = "The offence is prosecuted by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_b.statement =
      "Mischief concerning property outside subsection (3) may be prosecuted as a summary conviction offence." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_b, lookup] <;> grind

end CC_430_4_b

namespace CC_430_4_dot_1_a

structure Findings where
  p1 : Bool -- The mischief concerns property described in one of paragraphs 430(4.101)(a) to (d).
  p2 : Bool -- The mischief is motivated by bias, prejudice or hate based on colour, race, religion, national or ethnic origin, age, sex, sexual orientation, gender identity or expression, or mental or physical disability.
  p3 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns property described in one of paragraphs 430(4.101)(a) to (d)." then x.p1 else
  if label = "The mischief is motivated by bias, prejudice or hate based on colour, race, religion, national or ethnic origin, age, sex, sexual orientation, gender identity or expression, or mental or physical disability." then x.p2 else
  if label = "The offence is prosecuted by indictment." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_a.statement =
      "Mischief motivated by a listed form of bias, prejudice or hate and concerning property defined in subsection (4.101) is punishable on indictment by imprisonment up to ten years. English lists bias, prejudice or hate, while French lists préjugés ou haine. Cases turning on that wording difference are reserved." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_a.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_a, lookup] <;> grind

end CC_430_4_dot_1_a

namespace CC_430_4_dot_1_b

structure Findings where
  p1 : Bool -- The mischief concerns property described in one of paragraphs 430(4.101)(a) to (d).
  p2 : Bool -- The mischief is motivated by bias, prejudice or hate based on colour, race, religion, national or ethnic origin, age, sex, sexual orientation, gender identity or expression, or mental or physical disability.
  p3 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns property described in one of paragraphs 430(4.101)(a) to (d)." then x.p1 else
  if label = "The mischief is motivated by bias, prejudice or hate based on colour, race, religion, national or ethnic origin, age, sex, sexual orientation, gender identity or expression, or mental or physical disability." then x.p2 else
  if label = "The offence is prosecuted by summary conviction." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_b.statement =
      "Mischief motivated by a listed form of bias, prejudice or hate and concerning property defined in subsection (4.101) may be prosecuted as a summary conviction offence. English lists bias, prejudice or hate, while French lists préjugés ou haine. Cases turning on that wording difference are reserved." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_1_b, lookup] <;> grind

end CC_430_4_dot_1_b

namespace CC_430_4_dot_101

structure Findings where
  p1 : Bool -- The property definition is being applied to subsection 430(4.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The property definition is being applied to subsection 430(4.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101.statement =
      "Property for subsection (4.1) means a category listed in paragraphs (a) to (d), which separately define religious worship and cemetery property, educational property, activity or event property and seniors’ residences." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101, lookup] <;> grind

end CC_430_4_dot_101

namespace CC_430_4_dot_101_a

structure Findings where
  p1 : Bool -- The property definition is being applied to subsection 430(4.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The property definition is being applied to subsection 430(4.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_a.statement =
      "The subsection (4.1) definition includes a building, structure or part primarily used for religious worship, an object associated with that worship located in or on the grounds of such a building or structure, or a cemetery." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_a.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_a, lookup] <;> grind

end CC_430_4_dot_101_a

namespace CC_430_4_dot_101_b

structure Findings where
  p1 : Bool -- The property definition is being applied to subsection 430(4.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The property definition is being applied to subsection 430(4.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_b.statement =
      "The subsection (4.1) definition includes a building, structure or part primarily used by an identifiable group under subsection 318(4) as an educational institution, or an associated object located in that building or structure or on its grounds." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_b.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_b, lookup] <;> grind

end CC_430_4_dot_101_b

namespace CC_430_4_dot_101_c

structure Findings where
  p1 : Bool -- The property definition is being applied to subsection 430(4.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The property definition is being applied to subsection 430(4.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_c.statement =
      "The subsection (4.1) definition includes a building, structure or part primarily used by an identifiable group under subsection 318(4) for administrative, social, cultural or sports activities or events, or an associated object located in or on the grounds of that building or structure. French frames the activity or event as held by the group. Cases turning on that wording difference are reserved." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_c.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_c, lookup] <;> grind

end CC_430_4_dot_101_c

namespace CC_430_4_dot_101_d

structure Findings where
  p1 : Bool -- The property definition is being applied to subsection 430(4.1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The property definition is being applied to subsection 430(4.1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_d.statement =
      "The subsection (4.1) definition includes a building, structure or part primarily used by an identifiable group under subsection 318(4) as a residence for seniors or an associated object located in that building or structure or on its grounds." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_d.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_101_d, lookup] <;> grind

end CC_430_4_dot_101_d

namespace CC_430_4_dot_11

structure Findings where
  p1 : Bool -- The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11.statement =
      "The specific monument-mischief sentencing rule applies to a building or structure, or part of it, primarily serving as a monument to people who died as a consequence of war, to an associated object in or on the premises, or to a cemetery. The rule supplies both indictment and summary conviction routes." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11.kind with
    | .applicationGate => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11, lookup] <;> grind

end CC_430_4_dot_11

namespace CC_430_4_dot_11_a_i

structure Findings where
  p1 : Bool -- The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery.
  p2 : Bool -- This is a first offence under subsection (4.11).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery." then x.p1 else
  if label = "This is a first offence under subsection (4.11)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_i.statement =
      "On indictment or summary conviction, the enacted minimum for a first offence under subsection (4.11) is a $1,000 fine." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_i.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_i, lookup] <;> grind

end CC_430_4_dot_11_a_i

namespace CC_430_4_dot_11_a_ii

structure Findings where
  p1 : Bool -- The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery.
  p2 : Bool -- This is a second offence under subsection (4.11).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery." then x.p1 else
  if label = "This is a second offence under subsection (4.11)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_ii.statement =
      "On indictment or summary conviction, the enacted minimum for a second offence under subsection (4.11) is fourteen days of imprisonment." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_ii.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_ii, lookup] <;> grind

end CC_430_4_dot_11_a_ii

namespace CC_430_4_dot_11_a_iii

structure Findings where
  p1 : Bool -- The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery.
  p2 : Bool -- This is a third or subsequent offence under subsection (4.11).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery." then x.p1 else
  if label = "This is a third or subsequent offence under subsection (4.11)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_iii.statement =
      "On indictment or summary conviction, the enacted minimum for each subsequent offence under subsection (4.11) is thirty days of imprisonment." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_iii.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_iii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_iii.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_a_iii, lookup] <;> grind

end CC_430_4_dot_11_a_iii

namespace CC_430_4_dot_11_b

structure Findings where
  p1 : Bool -- The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery.
  p2 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery." then x.p1 else
  if label = "The offence is prosecuted by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_b.statement =
      "The indictable maximum under subsection (4.11) is ten years of imprisonment." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_b, lookup] <;> grind

end CC_430_4_dot_11_b

namespace CC_430_4_dot_11_c

structure Findings where
  p1 : Bool -- The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery.
  p2 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns a building or structure, or part of it, primarily serving as a monument to people who died because of a war, including a war memorial or cenotaph, an associated commemorative object in or on the grounds of that building or structure, or a cemetery." then x.p1 else
  if label = "The offence is prosecuted by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_c.statement =
      "The summary conviction maximum under subsection (4.11) is two years less a day of imprisonment." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_c.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_11_c, lookup] <;> grind

end CC_430_4_dot_11_c

namespace CC_430_4_dot_2_a

structure Findings where
  p1 : Bool -- The mischief concerns cultural property as defined by Article 1 of the 1954 Hague Convention in the schedule to the Cultural Property Export and Import Act.
  p2 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns cultural property as defined by Article 1 of the 1954 Hague Convention in the schedule to the Cultural Property Export and Import Act." then x.p1 else
  if label = "The offence is prosecuted by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_a.statement =
      "Mischief relating to cultural property as defined by Article 1 of the 1954 Hague Convention is punishable on indictment by imprisonment up to ten years." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_a.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_a, lookup] <;> grind

end CC_430_4_dot_2_a

namespace CC_430_4_dot_2_b

structure Findings where
  p1 : Bool -- The mischief concerns cultural property as defined by Article 1 of the 1954 Hague Convention in the schedule to the Cultural Property Export and Import Act.
  p2 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns cultural property as defined by Article 1 of the 1954 Hague Convention in the schedule to the Cultural Property Export and Import Act." then x.p1 else
  if label = "The offence is prosecuted by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_b.statement =
      "Mischief relating to cultural property as defined by Article 1 of the 1954 Hague Convention may be prosecuted as a summary conviction offence." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_4_dot_2_b, lookup] <;> grind

end CC_430_4_dot_2_b

namespace CC_430_5_a

structure Findings where
  p1 : Bool -- The mischief concerns computer data within subsection 430(8).
  p2 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns computer data within subsection 430(8)." then x.p1 else
  if label = "The offence is prosecuted by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_a.statement =
      "Mischief in relation to computer data is punishable on indictment by imprisonment up to ten years." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_a.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_a, lookup] <;> grind

end CC_430_5_a

namespace CC_430_5_b

structure Findings where
  p1 : Bool -- The mischief concerns computer data within subsection 430(8).
  p2 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mischief concerns computer data within subsection 430(8)." then x.p1 else
  if label = "The offence is prosecuted by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_b.statement =
      "Mischief in relation to computer data may be prosecuted as a summary conviction offence." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_b, lookup] <;> grind

end CC_430_5_b

namespace CC_430_5_dot_1

structure Findings where
  p1 : Bool -- The person wilfully acts or wilfully omits an act they have a duty to perform, and the act or omission is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person wilfully acts or wilfully omits an act they have a duty to perform, and the act or omission is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1.statement =
      "It is an offence to wilfully do an act or wilfully omit a required act when it is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data. English uses ‘likely’ and French uses ‘susceptible de’. Cases turning on a difference in degree of likelihood are reserved." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1.kind with
    | .prohibition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1, lookup] <;> grind

end CC_430_5_dot_1

namespace CC_430_5_dot_1_a

structure Findings where
  p1 : Bool -- The person wilfully acts or wilfully omits an act they have a duty to perform, and the act or omission is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data.
  p2 : Bool -- The offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person wilfully acts or wilfully omits an act they have a duty to perform, and the act or omission is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data." then x.p1 else
  if label = "The offence is prosecuted by indictment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_a.statement =
      "The offence based on the likelihood of mischief under subsection (5.1) is punishable on indictment by imprisonment up to five years." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_a.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_a, lookup] <;> grind

end CC_430_5_dot_1_a

namespace CC_430_5_dot_1_b

structure Findings where
  p1 : Bool -- The person wilfully acts or wilfully omits an act they have a duty to perform, and the act or omission is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data.
  p2 : Bool -- The offence is prosecuted by summary conviction.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person wilfully acts or wilfully omits an act they have a duty to perform, and the act or omission is likely to constitute mischief causing actual danger to life, or mischief in relation to property or computer data." then x.p1 else
  if label = "The offence is prosecuted by summary conviction." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_b.statement =
      "The offence based on the likelihood of mischief under subsection (5.1) may be prosecuted as a summary conviction offence." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_b.kind with
    | .penalty => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_5_dot_1_b, lookup] <;> grind

end CC_430_5_dot_1_b

namespace CC_430_6

structure Findings where
  p1 : Bool -- The sole basis asserted for mischief is a work stoppage within one of paragraphs (a) to (c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole basis asserted for mischief is a work stoppage within one of paragraphs (a) to (c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6.statement =
      "The occurrence of a work stoppage within any one of paragraphs (a) to (c) does not by itself constitute mischief under section 430." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6.kind with
    | .saving => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6, lookup] <;> grind

end CC_430_6

namespace CC_430_6_a

structure Findings where
  p1 : Bool -- The sole basis is stopping work because the worker and employer could not agree on a matter relating to the worker’s employment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole basis is stopping work because the worker and employer could not agree on a matter relating to the worker’s employment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_a.statement =
      "A work stoppage resulting from the worker and employer failing to agree on a matter relating to the worker’s employment comes within the exclusion when it is the sole basis asserted for mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_a.kind with
    | .applicationGate => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_a, lookup] <;> grind

end CC_430_6_a

namespace CC_430_6_b

structure Findings where
  p1 : Bool -- The sole basis is stopping work because the employer and the bargaining agent acting for the worker could not agree on a matter relating to the worker’s employment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole basis is stopping work because the employer and the bargaining agent acting for the worker could not agree on a matter relating to the worker’s employment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_b.statement =
      "A work stoppage resulting from the employer and the bargaining agent acting for the worker failing to agree on a matter relating to the worker’s employment comes within the exclusion when it is the sole basis asserted for mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_b.kind with
    | .applicationGate => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_b, lookup] <;> grind

end CC_430_6_b

namespace CC_430_6_c

structure Findings where
  p1 : Bool -- The sole basis is stopping work as a result of participation in the named collective action for the reasonable protection of those workers or employees.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole basis is stopping work as a result of participation in the named collective action for the reasonable protection of those workers or employees." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_c.statement =
      "A work stoppage resulting from the worker’s participation in a combination of workers or employees for their reasonable protection as workers or employees comes within the exclusion when it is the sole basis asserted for mischief." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_c.kind with
    | .applicationGate => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_6_c, lookup] <;> grind

end CC_430_6_c

namespace CC_430_7

structure Findings where
  p1 : Bool -- The sole asserted basis is being at, near or approaching a dwelling-house or other place solely to obtain or communicate information.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The sole asserted basis is being at, near or approaching a dwelling-house or other place solely to obtain or communicate information." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_7.statement =
      "Being at or near or approaching a dwelling-house or other place solely to obtain or communicate information does not itself constitute mischief under section 430. Dwelling-house takes its meaning from section 2. English says ‘attends at’ and French says ‘se trouve’. Cases turning on that difference are reserved." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_7.kind with
    | .saving => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_7, lookup] <;> grind

end CC_430_7

namespace CC_430_8

structure Findings where
  p1 : Bool -- The definition is used for section 430.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 430." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMischiefGeneral.rule_CC_430_8.statement =
      "For section 430, computer data takes the meaning assigned in subsection 342.1(2)." then
    match CaLaw.Rules.CcMischiefGeneral.rule_CC_430_8.kind with
    | .definition => CaLaw.Rules.CcMischiefGeneral.rule_CC_430_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMischiefGeneral.rule_CC_430_8, lookup] <;> grind

end CC_430_8

end CaLaw.Semantics.CcMischiefGeneralMeaning

import CaLaw.Rules.RecognizancesDefaultEnforcement

/-! cc-recognizances-default-enforcement. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning
open CaLaw.Rules

namespace CC_770_1

structure Findings where
  p1 : Bool -- The proceedings are ones to which the Criminal Code applies.
  p2 : Bool -- A person subject to an undertaking, release order or recognizance has failed to comply with a condition of it.
  p3 : Bool -- The court, provincial court judge or justice has knowledge of the facts.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are ones to which the Criminal Code applies." then x.p1 else
  if label = "A person subject to an undertaking, release order or recognizance has failed to comply with a condition of it." then x.p2 else
  if label = "The court, provincial court judge or justice has knowledge of the facts." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_1.statement =
      "Endorse or cause to be endorsed a Form 33 certificate on the defaulted undertaking, release order or recognizance, setting out the nature of the default, its reason if known, whether it defeated or delayed the ends of justice, and the names and addresses of the principal and sureties." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_1.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_1, lookup] <;> grind

end CC_770_1

namespace CC_770_2_SEND

structure Findings where
  p1 : Bool -- An undertaking, release order or recognizance has been endorsed with the default certificate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An undertaking, release order or recognizance has been endorsed with the default certificate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_SEND.statement =
      "Send the endorsed undertaking, release order or recognizance to the clerk of the court." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_SEND.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_SEND.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_SEND.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_SEND.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_SEND.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_SEND, lookup] <;> grind

end CC_770_2_SEND

namespace CC_770_2_KEEP

structure Findings where
  p1 : Bool -- An undertaking, release order or recognizance has been endorsed with the default certificate.
  p2 : Bool -- The clerk of the court has received the endorsed instrument.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An undertaking, release order or recognizance has been endorsed with the default certificate." then x.p1 else
  if label = "The clerk of the court has received the endorsed instrument." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_KEEP.statement =
      "Keep the endorsed undertaking, release order or recognizance with the court's records." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_KEEP.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_KEEP.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_KEEP.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_KEEP.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_KEEP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_2_KEEP, lookup] <;> grind

end CC_770_2_KEEP

namespace CC_770_3

structure Findings where
  p1 : Bool -- An undertaking, release order or recognizance has been endorsed with the default certificate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An undertaking, release order or recognizance has been endorsed with the default certificate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_3.statement =
      "An endorsed certificate has evidentiary effect for the default it identifies." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_3.kind with
    | .definition => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_3, lookup] <;> grind

end CC_770_3

namespace CC_770_4

structure Findings where
  p1 : Bool -- The proceedings are governed by section 770.
  p2 : Bool -- The principal or a surety deposited money as security for performance of a condition of the defaulted instrument.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceedings are governed by section 770." then x.p1 else
  if label = "The principal or a surety deposited money as security for performance of a condition of the defaulted instrument." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_4.statement =
      "Send the security money with the defaulted undertaking, release order or recognizance to the clerk of the court for handling under Part XXV." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_4.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_770_4, lookup] <;> grind

end CC_770_4

namespace CC_771_1_a

structure Findings where
  p1 : Bool -- An undertaking, release order or recognizance has been endorsed with the default certificate.
  p2 : Bool -- The clerk of the court has received the endorsed instrument.
  p3 : Bool -- The court clerk, Attorney General or counsel acting on the Attorney General's behalf requests the hearing. The additional English counsel’s-behalf wording is reserved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An undertaking, release order or recognizance has been endorsed with the default certificate." then x.p1 else
  if label = "The clerk of the court has received the endorsed instrument." then x.p2 else
  if label = "The court clerk, Attorney General or counsel acting on the Attorney General's behalf requests the hearing. The additional English counsel’s-behalf wording is reserved." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_a.statement =
      "On a qualifying request, fix the time and place of the application hearing for forfeiture of the amount set out in the instrument. English refers to counsel acting on the Attorney General’s or counsel’s behalf; French refers to counsel acting on the Attorney General’s behalf. A request turning solely on the additional English wording is reserved." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_a.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_a, lookup] <;> grind

end CC_771_1_a

namespace CC_771_1_b

structure Findings where
  p1 : Bool -- An undertaking, release order or recognizance has been endorsed with the default certificate.
  p2 : Bool -- The clerk of the court has received the endorsed instrument.
  p3 : Bool -- The judge has fixed the hearing under subsection 771(1)(a).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An undertaking, release order or recognizance has been endorsed with the default certificate." then x.p1 else
  if label = "The clerk of the court has received the endorsed instrument." then x.p2 else
  if label = "The judge has fixed the hearing under subsection 771(1)(a)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_b.statement =
      "Not less than 10 days before the time fixed for the hearing, send by registered mail or have served, as the court directs or court rules prescribe, a notice to each principal and surety at the certificate address. The notice requires appearance at the judge's fixed time and place to show cause why the amount should not be forfeited." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_b.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_1_b, lookup] <;> grind

end CC_771_1_b

namespace CC_771_2

structure Findings where
  p1 : Bool -- The requirements of subsection 771(1) have been complied with.
  p2 : Bool -- The judge has given the parties an opportunity to be heard.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The requirements of subsection 771(1) have been complied with." then x.p1 else
  if label = "The judge has given the parties an opportunity to be heard." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_2.statement =
      "The judge may grant or refuse the application and make any order about forfeiture of the amount the judge considers proper." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_2.kind with
    | .power => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_2, lookup] <;> grind

end CC_771_2

namespace CC_771_3

structure Findings where
  p1 : Bool -- The judge ordered forfeiture of the amount set out in the undertaking, release order or recognizance.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge ordered forfeiture of the amount set out in the undertaking, release order or recognizance." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3.statement =
      "Forfeiture makes the principal and their sureties judgment debtors of the Crown, each for the amount the judge orders that person to pay." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3.kind with
    | .definition => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3, lookup] <;> grind

end CC_771_3

namespace CC_771_3_dot_1_FILE

structure Findings where
  p1 : Bool -- An order was made under subsection 771(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order was made under subsection 771(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_FILE.statement =
      "The order made under subsection 771(2) may be filed with the clerk of the superior court." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_FILE.kind with
    | .permission => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_FILE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_FILE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_FILE.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_FILE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_FILE, lookup] <;> grind

end CC_771_3_dot_1_FILE

namespace CC_771_3_dot_1_ISSUE

structure Findings where
  p1 : Bool -- An order under subsection 771(2) has been filed with the clerk of the superior court.
  p2 : Bool -- The proposed writ is not barred by subsection 771(4) for the person who deposited money.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order under subsection 771(2) has been filed with the clerk of the superior court." then x.p1 else
  if label = "The proposed writ is not barred by subsection 771(4) for the person who deposited money." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_ISSUE.statement =
      "On filing, issue a writ of fieri facias in Form 34, subject to the deposit bar in subsection 771(4)." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_ISSUE.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_ISSUE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_ISSUE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_ISSUE.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_ISSUE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_ISSUE, lookup] <;> grind

end CC_771_3_dot_1_ISSUE

namespace CC_771_3_dot_1_DELIVER

structure Findings where
  p1 : Bool -- An order under subsection 771(2) has been filed with the clerk of the superior court.
  p2 : Bool -- The writ has been issued under subsection 771(3.1).
  p3 : Bool -- The principal or any surety resides, carries on business or has property in the territorial division.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order under subsection 771(2) has been filed with the clerk of the superior court." then x.p1 else
  if label = "The writ has been issued under subsection 771(3.1)." then x.p2 else
  if label = "The principal or any surety resides, carries on business or has property in the territorial division." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_DELIVER.statement =
      "Deliver the issued Form 34 writ to the sheriff in each territorial division where the principal or any surety resides, carries on business or has property." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_DELIVER.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_DELIVER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_DELIVER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_DELIVER.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_DELIVER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_3_dot_1_DELIVER, lookup] <;> grind

end CC_771_3_dot_1_DELIVER

namespace CC_771_4_NO_WRIT

structure Findings where
  p1 : Bool -- The person against whom the forfeiture order was made has made a deposit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person against whom the forfeiture order was made has made a deposit." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_NO_WRIT.statement =
      "A writ of fieri facias may not be issued against the forfeiture debtor who made the deposit." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_NO_WRIT.kind with
    | .prohibition => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_NO_WRIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_NO_WRIT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_NO_WRIT.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_NO_WRIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_NO_WRIT, lookup] <;> grind

end CC_771_4_NO_WRIT

namespace CC_771_4_TRANSFER

structure Findings where
  p1 : Bool -- The person against whom the forfeiture order was made has made a deposit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person against whom the forfeiture order was made has made a deposit." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_TRANSFER.statement =
      "Transfer the deposit amount to the person legally entitled to receive it." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_TRANSFER.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_TRANSFER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_TRANSFER.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_TRANSFER.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_TRANSFER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_771_4_TRANSFER, lookup] <;> grind

end CC_771_4_TRANSFER

namespace CC_772_1

structure Findings where
  p1 : Bool -- A writ of fieri facias issued under section 771 was delivered to the sheriff.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A writ of fieri facias issued under section 771 was delivered to the sheriff." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_1.statement =
      "Execute the writ and deal with its proceeds in the same manner as the sheriff is authorized to execute and deal with proceeds of civil writs of fieri facias issued out of the province's superior courts." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_1.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_1, lookup] <;> grind

end CC_772_1

namespace CC_772_2

structure Findings where
  p1 : Bool -- Section 772 applies.
  p2 : Bool -- The costs are for execution or incidental proceedings and are fixed under the applicable civil tariff as the judge may direct.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Section 772 applies." then x.p1 else
  if label = "The costs are for execution or incidental proceedings and are fixed under the applicable civil tariff as the judge may direct." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_2.statement =
      "The Crown is entitled to execution costs and incidental-proceeding costs fixed by an applicable Superior Court civil tariff in Quebec or an applicable civil tariff of the province's superior court elsewhere, as the judge may direct." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_2.kind with
    | .permission => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_772_2, lookup] <;> grind

end CC_772_2

namespace CC_773_1

structure Findings where
  p1 : Bool -- A writ of fieri facias has been issued under Part XXV.
  p2 : Bool -- The sheriff's return includes a certificate showing that sufficient goods and chattels, lands and tenements cannot be found to satisfy the writ, or that execution proceeds are insufficient.
  p3 : Bool -- The Attorney General or counsel acting on the Attorney General's behalf applied.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A writ of fieri facias has been issued under Part XXV." then x.p1 else
  if label = "The sheriff's return includes a certificate showing that sufficient goods and chattels, lands and tenements cannot be found to satisfy the writ, or that execution proceeds are insufficient." then x.p2 else
  if label = "The Attorney General or counsel acting on the Attorney General's behalf applied." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_1.statement =
      "The judge may fix the time and place for the sureties to show cause why a warrant of committal should not issue." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_1.kind with
    | .power => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_1.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_1, lookup] <;> grind

end CC_773_1

namespace CC_773_2

structure Findings where
  p1 : Bool -- The hearing was fixed under subsection 773(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The hearing was fixed under subsection 773(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_2.statement =
      "Give the sureties at least seven clear days’ notice of the time and place fixed under subsection 773(1)." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_2.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_2.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_2, lookup] <;> grind

end CC_773_2

namespace CC_773_3

structure Findings where
  p1 : Bool -- The judge is holding the hearing fixed under subsection 773(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge is holding the hearing fixed under subsection 773(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3.statement =
      "Inquire into the circumstances of the case." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3.kind with
    | .duty => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3, lookup] <;> grind

end CC_773_3

namespace CC_773_3_a

structure Findings where
  p1 : Bool -- The judge is holding the hearing fixed under subsection 773(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge is holding the hearing fixed under subsection 773(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_a.statement =
      "The judge may in their discretion discharge the amount for which the surety is liable." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_a.kind with
    | .power => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_a, lookup] <;> grind

end CC_773_3_a

namespace CC_773_3_b

structure Findings where
  p1 : Bool -- The judge is holding the hearing fixed under subsection 773(1).
  p2 : Bool -- The judge considers the order proper in the circumstances.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The judge is holding the hearing fixed under subsection 773(1)." then x.p1 else
  if label = "The judge considers the order proper in the circumstances." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_b.statement =
      "The judge may in their discretion make the order that they consider proper in the circumstances with respect to the surety and the surety's imprisonment and issue a warrant of committal in Form 27." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_b.kind with
    | .power => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_3_b, lookup] <;> grind

end CC_773_3_b

namespace CC_773_4

structure Findings where
  p1 : Bool -- A warrant of committal issued under section 773 in respect of that person.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A warrant of committal issued under section 773 in respect of that person." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_4.statement =
      "The warrant authorizes the sheriff to take the named person into custody and confine them in a prison in the territorial division where the writ was issued or in the prison nearest the court. Confinement under the warrant ends at the earlier of satisfaction and expiry of the imprisonment period fixed by the judge." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_4.kind with
    | .power => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_4.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_4, lookup] <;> grind

end CC_773_4

namespace CC_773_5

structure Findings where
  p1 : Bool -- Subsection 734.4(2) applies. The definition is limited to sections 771 and 773.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Subsection 734.4(2) applies. The definition is limited to sections 771 and 773." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_5.statement =
      "In sections 771 and 773, Attorney General means the Attorney General of Canada where subsection 734.4(2) applies." then
    match CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_5.kind with
    | .definition => CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_5.Findings) :
    reference x ↔ CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.RecognizancesDefaultEnforcement.rule_CC_773_5, lookup] <;> grind

end CC_773_5

end CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning

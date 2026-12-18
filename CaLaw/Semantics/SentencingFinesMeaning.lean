import CaLaw.Rules.SentencingFines

/-! cc-sentencing-dispositions-fines. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingFinesMeaning
open CaLaw.Rules

namespace CC_734_1_a

structure Findings where
  p1 : Bool -- the court convicts a person, other than an organization, of an offence
  p2 : Bool -- the punishment for the offence does not include a minimum term of imprisonment

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court convicts a person, other than an organization, of an offence" then x.p1 else
  if label = "the punishment for the offence does not include a minimum term of imprisonment" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_1_a.statement =
      "A court that convicts a person, other than an organization, of an offence may fine the offender by making an order under s. 734.1, in addition to or in lieu of any other sanction that the court is authorized to impose, if the punishment for the offence does not include a minimum term of imprisonment." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_1_a.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_1_a, lookup] <;> grind

end CC_734_1_a

namespace CC_734_1_b

structure Findings where
  p1 : Bool -- the court convicts a person, other than an organization, of an offence
  p2 : Bool -- the punishment for the offence includes a minimum term of imprisonment

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court convicts a person, other than an organization, of an offence" then x.p1 else
  if label = "the punishment for the offence includes a minimum term of imprisonment" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_1_b.statement =
      "A court that convicts a person, other than an organization, of an offence whose punishment includes a minimum term of imprisonment may fine the offender by making an order under s. 734.1, in addition to any other sanction that the court is required or authorized to impose." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_1_b.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_1_b, lookup] <;> grind

end CC_734_1_b

namespace CC_734_2

structure Findings where
  p1 : Bool -- the court proposes to fine an offender under s. 734
  p2 : Bool -- the punishment for the offence does not include a minimum fine
  p3 : Bool -- the fine is not imposed in lieu of a forfeiture order
  p4 : Bool -- the court is not satisfied that the offender is able to pay the fine or discharge it under s. 736

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court proposes to fine an offender under s. 734" then x.p1 else
  if label = "the punishment for the offence does not include a minimum fine" then x.p2 else
  if label = "the fine is not imposed in lieu of a forfeiture order" then x.p3 else
  if label = "the court is not satisfied that the offender is able to pay the fine or discharge it under s. 736" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_2.statement =
      "A court may fine an offender under s. 734 only if it is satisfied that the offender is able to pay the fine or discharge it under s. 736, except when the punishment for the offence includes a minimum fine or the fine is imposed in lieu of a forfeiture order." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_2.kind with
    | .prohibition => CaLaw.Rules.SentencingFines.rule_CC_734_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_2, lookup] <;> grind

end CC_734_2

namespace CC_734_3

structure Findings where
  hasFine : Bool
  hasDeadlineReached : Bool
  hasPaidInFull : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_3.statement =
      "For the purposes of s. 734 and ss. 734.1 to 737, a person is in default of payment of a fine if the fine has not been paid in full by the time set out in the order made under s. 734.1." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_3.kind with
    | .definition => (if (if x.hasFine then x.hasDeadlineReached else false) then (!x.hasPaidInFull) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_3.Findings) : Prop :=
  (x.hasFine = true) ∧ (x.hasDeadlineReached = true) ∧ ¬ (x.hasPaidInFull = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_3] <;> grind

end CC_734_3

namespace CC_734_4

structure Findings where
  p1 : Bool -- the offender is fined under s. 734

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is fined under s. 734" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4.statement =
      "Where an offender is fined under s. 734, a term of imprisonment, determined in accordance with s. 734(5), is deemed to be imposed in default of payment of the fine." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4, lookup] <;> grind

end CC_734_4

namespace CC_734_5

structure Findings where
  p1 : Bool -- the offender is fined under s. 734 and a term of imprisonment is deemed imposed in default of payment under s. 734(4)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is fined under s. 734 and a term of imprisonment is deemed imposed in default of payment under s. 734(4)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_5.statement =
      "The term of imprisonment in default of payment under s. 734(4) is the lesser of (a) the number of days that corresponds to a fraction, rounded down to the nearest whole number, whose numerator is the unpaid amount of the fine plus the costs and charges of committing and conveying the defaulter to prison (calculated under regulations made under s. 734(7)) and whose denominator is eight times the provincial minimum hourly wage, at the time of default, in the province in which the fine was imposed, and (b) the maximum term of imprisonment that the court could itself impose on conviction or, if the punishment for the offence does not include a term of imprisonment, five years for an indictable offence or two years less a day for a summary conviction offence." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_5.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_5, lookup] <;> grind

end CC_734_5

namespace CC_734_6

structure Findings where
  p1 : Bool -- a fine is imposed under s. 734
  p2 : Bool -- the moneys were found in the possession of the offender at the time of the arrest of the offender
  p3 : Bool -- the court is satisfied that ownership of or right to possession of those moneys is not disputed by claimants other than the offender

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a fine is imposed under s. 734" then x.p1 else
  if label = "the moneys were found in the possession of the offender at the time of the arrest of the offender" then x.p2 else
  if label = "the court is satisfied that ownership of or right to possession of those moneys is not disputed by claimants other than the offender" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_6.statement =
      "The court making the order may direct that all or any part of a fine imposed under s. 734 be taken out of moneys found in the possession of the offender at the time of the arrest, if it is satisfied that ownership of or right to possession of those moneys is not disputed by claimants other than the offender." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_6.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_6, lookup] <;> grind

end CC_734_6

namespace CC_734_7

structure Findings where
  hasProvincialExecutive : Bool
  hasCostsOfCommittalAndConveyance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_7.statement =
      "The lieutenant governor in council of a province may make regulations respecting the calculation of the costs and charges referred to in s. 734(5)(a)(i) and in s. 734.8(1)(b)." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_7.kind with
    | .power => (if x.hasProvincialExecutive then x.hasCostsOfCommittalAndConveyance else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7.Findings) : Prop :=
  (x.hasProvincialExecutive = true) ∧ (x.hasCostsOfCommittalAndConveyance = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_7] <;> grind

end CC_734_7

namespace CC_734_8

structure Findings where
  p1 : Bool -- the fine is imposed under an Act of Parliament

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the fine is imposed under an Act of Parliament" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8.statement =
      "Section 734, ss. 734.1 to 734.8 and s. 736 apply to a fine imposed under any Act of Parliament." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8.kind with
    | .applicationGate => CaLaw.Rules.SentencingFines.rule_CC_734_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8, lookup] <;> grind

end CC_734_8

namespace CC_734_8_EXC

structure Findings where
  p1 : Bool -- the fine is imposed under an Act of Parliament other than the Criminal Code
  p2 : Bool -- the term of imprisonment in default of payment provided for in that Act or regulation is calculated by a different method, or is specified either as a minimum or a maximum

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the fine is imposed under an Act of Parliament other than the Criminal Code" then x.p1 else
  if label = "the term of imprisonment in default of payment provided for in that Act or regulation is calculated by a different method, or is specified either as a minimum or a maximum" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_EXC.statement =
      "Subsections 734(4) and (5) do not apply to a fine imposed under another Act of Parliament if the term of imprisonment in default of payment of the fine provided for in that Act or regulation is (a) calculated by a different method or (b) specified, either as a minimum or a maximum." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_EXC.kind with
    | .exemption => CaLaw.Rules.SentencingFines.rule_CC_734_8_EXC.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_EXC.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_EXC.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_EXC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_EXC, lookup] <;> grind

end CC_734_8_EXC

namespace CC_734_1

structure Findings where
  p1 : Bool -- the court fines an offender under s. 734

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court fines an offender under s. 734" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_1.statement =
      "A court that fines an offender under s. 734 must do so by making an order that clearly sets out (a) the amount of the fine, (b) the manner in which it is to be paid, (c) the time or times by which the fine, or any portion of it, must be paid, and (d) any other terms respecting payment that the court deems appropriate." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_1.kind with
    | .duty => CaLaw.Rules.SentencingFines.rule_CC_734_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_1, lookup] <;> grind

end CC_734_1

namespace CC_734_2_1

structure Findings where
  p1 : Bool -- the court makes an order under s. 734.1

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court makes an order under s. 734.1" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_2_1.statement =
      "A court that makes an order under s. 734.1 must (a) cause a copy of the order to be given to the offender, (b) explain the substance of ss. 734 to 734.8 and 736 to the offender, (c) cause an explanation to be given to the offender of the procedure for applying under s. 734.3 for a change to the optional conditions and of any available fine option programs referred to in s. 736 and the procedure to apply for admission to them, and (d) take reasonable measures to ensure that the offender understands the order and the explanations." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_2_1.kind with
    | .duty => CaLaw.Rules.SentencingFines.rule_CC_734_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_2_1, lookup] <;> grind

end CC_734_2_1

namespace CC_734_2_2

structure Findings where
  p1 : Bool -- the court fails to comply with s. 734.2(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court fails to comply with s. 734.2(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_2_2.statement =
      "A failure to comply with s. 734.2(1) does not affect the validity of the order." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_2_2.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_2_2, lookup] <;> grind

end CC_734_2_2

namespace CC_734_3_CHANGE

structure Findings where
  p1 : Bool -- an application is made by or on behalf of the offender
  p2 : Bool -- the term to be changed is not the amount of the fine

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an application is made by or on behalf of the offender" then x.p1 else
  if label = "the term to be changed is not the amount of the fine" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_3_CHANGE.statement =
      "A court that makes an order under s. 734.1, or a person designated by that court by name or by title of office, may, on application by or on behalf of the offender, change any term of the order except the amount of the fine, subject to any rules made by the court under s. 482 or 482.1." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_3_CHANGE.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_3_CHANGE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_CHANGE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_CHANGE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_CHANGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_3_CHANGE, lookup] <;> grind

end CC_734_3_CHANGE

namespace CC_734_3_READ

structure Findings where
  p1 : Bool -- the reference to an order is in s. 734, 734.1, 734.2, 734.3 or 734.6
  p2 : Bool -- the order has been changed under s. 734.3

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the reference to an order is in s. 734, 734.1, 734.2, 734.3 or 734.6" then x.p1 else
  if label = "the order has been changed under s. 734.3" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_3_READ.statement =
      "A reference in ss. 734, 734.1, 734.2, 734.3 and 734.6 to an order is read as including a reference to the order as changed under s. 734.3." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_3_READ.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_3_READ.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_READ.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_READ.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_READ.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_3_READ, lookup] <;> grind

end CC_734_3_READ

namespace CC_734_4_1_BELONG

structure Findings where
  p1 : Bool -- a fine or forfeiture is imposed, or an amount set out in an undertaking, release order or recognizance is forfeited
  p2 : Bool -- no provision, other than s. 734.4, is made by law for the application of the proceeds

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a fine or forfeiture is imposed, or an amount set out in an undertaking, release order or recognizance is forfeited" then x.p1 else
  if label = "no provision, other than s. 734.4, is made by law for the application of the proceeds" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4_1_BELONG.statement =
      "If a fine or forfeiture is imposed, or an amount set out in an undertaking, release order or recognizance is forfeited, and no provision other than s. 734.4 is made by law for the application of the proceeds, the proceeds belong to Her Majesty in right of the province in which the fine or forfeiture was imposed or the amount was forfeited." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4_1_BELONG.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_4_1_BELONG.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_BELONG.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_BELONG.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_BELONG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4_1_BELONG, lookup] <;> grind

end CC_734_4_1_BELONG

namespace CC_734_4_1_PAY

structure Findings where
  p1 : Bool -- the proceeds belong to Her Majesty in right of the province under s. 734.4(1)
  p2 : Bool -- the person receives the proceeds

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceeds belong to Her Majesty in right of the province under s. 734.4(1)" then x.p1 else
  if label = "the person receives the proceeds" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4_1_PAY.statement =
      "The person who receives proceeds that belong to Her Majesty in right of a province under s. 734.4(1) must pay them to the treasurer of that province." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4_1_PAY.kind with
    | .duty => CaLaw.Rules.SentencingFines.rule_CC_734_4_1_PAY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_PAY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_PAY.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_PAY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4_1_PAY, lookup] <;> grind

end CC_734_4_1_PAY

namespace CC_734_4_2_BELONG

structure Findings where
  p1 : Bool -- a fine or forfeiture is imposed, or an amount set out in an undertaking, release order or recognizance is forfeited, and no provision, other than s. 734.4, is made by law for the application of the proceeds
  p2 : Bool -- the fine or forfeiture is imposed in respect of a contravention of a revenue law of Canada, a breach of duty or malfeasance in office by an officer or employee of the Government of Canada, or proceedings instituted at the instance of the Government of Canada in which that government bears the costs of prosecution; or the amount set out in an undertaking, release order or recognizance is forfeited in connection with proceedings mentioned in s. 734.4(2)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a fine or forfeiture is imposed, or an amount set out in an undertaking, release order or recognizance is forfeited, and no provision, other than s. 734.4, is made by law for the application of the proceeds" then x.p1 else
  if label = "the fine or forfeiture is imposed in respect of a contravention of a revenue law of Canada, a breach of duty or malfeasance in office by an officer or employee of the Government of Canada, or proceedings instituted at the instance of the Government of Canada in which that government bears the costs of prosecution; or the amount set out in an undertaking, release order or recognizance is forfeited in connection with proceedings mentioned in s. 734.4(2)(a)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4_2_BELONG.statement =
      "The proceeds described in s. 734.4(1) belong to Her Majesty in right of Canada if (a) the fine or forfeiture is imposed (i) in respect of a contravention of a revenue law of Canada, (ii) in respect of a breach of duty or malfeasance in office by an officer or employee of the Government of Canada, or (iii) in respect of any proceedings instituted at the instance of the Government of Canada in which that government bears the costs of prosecution, or (b) an amount set out in an undertaking, release order or recognizance is forfeited in connection with proceedings mentioned in para. (a)." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4_2_BELONG.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_4_2_BELONG.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_BELONG.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_BELONG.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_BELONG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4_2_BELONG, lookup] <;> grind

end CC_734_4_2_BELONG

namespace CC_734_4_2_PAY

structure Findings where
  p1 : Bool -- the proceeds belong to Her Majesty in right of Canada under s. 734.4(2)
  p2 : Bool -- the person receives the proceeds

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceeds belong to Her Majesty in right of Canada under s. 734.4(2)" then x.p1 else
  if label = "the person receives the proceeds" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4_2_PAY.statement =
      "The person who receives proceeds that belong to Her Majesty in right of Canada under s. 734.4(2) must pay them to the Receiver General." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4_2_PAY.kind with
    | .duty => CaLaw.Rules.SentencingFines.rule_CC_734_4_2_PAY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_PAY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_PAY.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_PAY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4_2_PAY, lookup] <;> grind

end CC_734_4_2_PAY

namespace CC_734_4_3_a

structure Findings where
  p1 : Bool -- a provincial, municipal or local authority bears, in whole or in part, the expense of administering the law under which the fine or forfeiture is imposed or under which the proceedings are taken
  p2 : Bool -- the proceeds belong to Her Majesty in right of the province

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a provincial, municipal or local authority bears, in whole or in part, the expense of administering the law under which the fine or forfeiture is imposed or under which the proceedings are taken" then x.p1 else
  if label = "the proceeds belong to Her Majesty in right of the province" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4_3_a.statement =
      "If a provincial, municipal or local authority bears, in whole or in part, the expense of administering the law under which a fine or forfeiture is imposed, or under which proceedings are taken in which an amount set out in an undertaking, release order or recognizance is forfeited, the lieutenant governor in council of a province may direct that the proceeds that belong to Her Majesty in right of the province be paid to that authority." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4_3_a.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_4_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4_3_a, lookup] <;> grind

end CC_734_4_3_a

namespace CC_734_4_3_b

structure Findings where
  p1 : Bool -- a provincial, municipal or local authority bears, in whole or in part, the expense of administering the law under which the fine or forfeiture is imposed or under which the proceedings are taken
  p2 : Bool -- the proceeds belong to Her Majesty in right of Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a provincial, municipal or local authority bears, in whole or in part, the expense of administering the law under which the fine or forfeiture is imposed or under which the proceedings are taken" then x.p1 else
  if label = "the proceeds belong to Her Majesty in right of Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_4_3_b.statement =
      "If a provincial, municipal or local authority bears, in whole or in part, the expense of administering the law under which a fine or forfeiture is imposed, or under which proceedings are taken in which an amount set out in an undertaking, release order or recognizance is forfeited, the Governor in Council may direct that the proceeds that belong to Her Majesty in right of Canada be paid to that authority." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_4_3_b.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_4_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_4_3_b, lookup] <;> grind

end CC_734_4_3_b

namespace CC_734_5_a

structure Findings where
  p1 : Bool -- the offender is in default of payment of a fine
  p2 : Bool -- the proceeds of the fine belong to Her Majesty in right of a province by virtue of s. 734.4(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is in default of payment of a fine" then x.p1 else
  if label = "the proceeds of the fine belong to Her Majesty in right of a province by virtue of s. 734.4(1)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_5_a.statement =
      "If an offender is in default of payment of a fine whose proceeds belong to Her Majesty in right of a province under s. 734.4(1), the person responsible, by or under an Act of the legislature of the province, for issuing, renewing or suspending a licence, permit or other similar instrument in relation to the offender may refuse to issue or renew, or may suspend, the licence, permit or other instrument until the fine is paid in full, proof of which lies on the offender." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_5_a.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_5_a, lookup] <;> grind

end CC_734_5_a

namespace CC_734_5_b

structure Findings where
  p1 : Bool -- the offender is in default of payment of a fine
  p2 : Bool -- the proceeds of the fine belong to Her Majesty in right of Canada by virtue of s. 734.4(2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is in default of payment of a fine" then x.p1 else
  if label = "the proceeds of the fine belong to Her Majesty in right of Canada by virtue of s. 734.4(2)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_5_b.statement =
      "If an offender is in default of payment of a fine whose proceeds belong to Her Majesty in right of Canada under s. 734.4(2), the person responsible, by or under an Act of Parliament, for issuing or renewing a licence, permit or other similar instrument in relation to the offender may refuse to issue or renew, or may suspend, the licence, permit or other instrument until the fine is paid in full, proof of which lies on the offender." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_5_b.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_5_b, lookup] <;> grind

end CC_734_5_b

namespace CC_734_5_c

structure Findings where
  p1 : Bool -- the offender is in default of payment of a fine
  p2 : Bool -- the proceeds of the fine belong to His Majesty in right of Canada by virtue of s. 734.4(2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is in default of payment of a fine" then x.p1 else
  if label = "the proceeds of the fine belong to His Majesty in right of Canada by virtue of s. 734.4(2)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_5_c.statement =
      "If an offender is in default of payment of a fine whose proceeds belong to His Majesty in right of Canada under s. 734.4(2), the person responsible, by or under an Act of the legislature of a province, for issuing, renewing or suspending a licence, permit or other similar instrument in relation to the offender may refuse to issue or renew, or may suspend, the licence, permit or other instrument until the fine is paid in full, proof of which lies on the offender." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_5_c.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_5_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_c.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_5_c, lookup] <;> grind

end CC_734_5_c

namespace CC_734_6_1_c

structure Findings where
  p1 : Bool -- the offender is in default of payment of a fine, or a forfeiture imposed by law is not paid as required by the order imposing it
  p2 : Bool -- the proceeds of the fine or forfeiture belong to the province

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is in default of payment of a fine, or a forfeiture imposed by law is not paid as required by the order imposing it" then x.p1 else
  if label = "the proceeds of the fine or forfeiture belong to the province" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_6_1_c.statement =
      "Where an offender is in default of payment of a fine, or a forfeiture imposed by law is not paid as required by the order imposing it, then, in addition to any other method provided by law for recovering the fine or forfeiture, the Attorney General of the province to whom the proceeds belong may, by filing the order, enter as a judgment the amount of the fine or forfeiture, and costs, if any, in any civil court in Canada that has jurisdiction to enter a judgment for that amount." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_6_1_c.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_6_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_6_1_c, lookup] <;> grind

end CC_734_6_1_c

namespace CC_734_6_1_d

structure Findings where
  p1 : Bool -- the offender is in default of payment of a fine, or a forfeiture imposed by law is not paid as required by the order imposing it
  p2 : Bool -- the proceeds of the fine or forfeiture belong to Her Majesty in right of Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is in default of payment of a fine, or a forfeiture imposed by law is not paid as required by the order imposing it" then x.p1 else
  if label = "the proceeds of the fine or forfeiture belong to Her Majesty in right of Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_6_1_d.statement =
      "Where an offender is in default of payment of a fine, or a forfeiture imposed by law is not paid as required by the order imposing it, and the proceeds belong to Her Majesty in right of Canada, then, in addition to any other method provided by law for recovering the fine or forfeiture, the Attorney General of Canada may, by filing the order, enter as a judgment the amount of the fine or forfeiture, and costs, if any, in any civil court in Canada that has jurisdiction to enter a judgment for that amount." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_6_1_d.kind with
    | .power => CaLaw.Rules.SentencingFines.rule_CC_734_6_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_6_1_d, lookup] <;> grind

end CC_734_6_1_d

namespace CC_734_6_2

structure Findings where
  p1 : Bool -- the order is entered as a judgment under s. 734.6

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the order is entered as a judgment under s. 734.6" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_6_2.statement =
      "An order entered as a judgment under s. 734.6 is enforceable in the same manner as if it were a judgment obtained by the Attorney General of the province or the Attorney General of Canada, as the case may be, in civil proceedings." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_6_2.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_6_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_6_2, lookup] <;> grind

end CC_734_6_2

namespace CC_734_7_1

structure Findings where
  p1 : Bool -- time has been allowed for payment of the fine
  p2 : Bool -- the time allowed for payment of the fine in full has not expired, or the court is not satisfied that the mechanisms provided by ss. 734.5 and 734.6 are not appropriate in the circumstances and is not satisfied that the offender has, without reasonable excuse, refused to pay the fine or discharge it under s. 736

def lookup (x : Findings) (label : String) : Bool :=
  if label = "time has been allowed for payment of the fine" then x.p1 else
  if label = "the time allowed for payment of the fine in full has not expired, or the court is not satisfied that the mechanisms provided by ss. 734.5 and 734.6 are not appropriate in the circumstances and is not satisfied that the offender has, without reasonable excuse, refused to pay the fine or discharge it under s. 736" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_7_1.statement =
      "Where time has been allowed for payment of a fine, the court must not issue a warrant of committal in default of payment of the fine (a) until the time allowed for payment of the fine in full has expired, and (b) unless the court is satisfied that the mechanisms provided by ss. 734.5 and 734.6 are not appropriate in the circumstances, or that the offender has, without reasonable excuse, refused to pay the fine or discharge it under s. 736." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_7_1.kind with
    | .prohibition => CaLaw.Rules.SentencingFines.rule_CC_734_7_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_7_1, lookup] <;> grind

end CC_734_7_1

namespace CC_734_7_2

structure Findings where
  p1 : Bool -- no time has been allowed for payment of the fine
  p2 : Bool -- a warrant committing the offender to prison for default of payment of the fine is issued

def lookup (x : Findings) (label : String) : Bool :=
  if label = "no time has been allowed for payment of the fine" then x.p1 else
  if label = "a warrant committing the offender to prison for default of payment of the fine is issued" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_7_2.statement =
      "Where no time has been allowed for payment of a fine and a warrant committing the offender to prison for default of payment is issued, the court must state in the warrant the reason for immediate committal." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_7_2.kind with
    | .duty => CaLaw.Rules.SentencingFines.rule_CC_734_7_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_7_2, lookup] <;> grind

end CC_734_7_2

namespace CC_734_7_2_1

structure Findings where
  p1 : Bool -- a warrant of committal referred to in s. 734.7(1) or (2) is issued

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a warrant of committal referred to in s. 734.7(1) or (2) is issued" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_7_2_1.statement =
      "The period of imprisonment in default of payment of the fine must be specified in a warrant of committal referred to in s. 734.7(1) or (2)." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_7_2_1.kind with
    | .duty => CaLaw.Rules.SentencingFines.rule_CC_734_7_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_7_2_1, lookup] <;> grind

end CC_734_7_2_1

namespace CC_734_7_3

structure Findings where
  p1 : Bool -- the proceedings are under s. 734.7(1)(b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under s. 734.7(1)(b)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_7_3.statement =
      "The provisions of Parts XVI and XVIII with respect to compelling the appearance of an accused before a justice apply, with such modifications as the circumstances require, to proceedings under s. 734.7(1)(b)." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_7_3.kind with
    | .applicationGate => CaLaw.Rules.SentencingFines.rule_CC_734_7_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_7_3, lookup] <;> grind

end CC_734_7_3

namespace CC_734_7_4

structure Findings where
  p1 : Bool -- the offender is imprisoned for default of payment of the fine

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is imprisoned for default of payment of the fine" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_7_4.statement =
      "The imprisonment of an offender for default of payment of a fine terminates the operation of ss. 734.5 and 734.6 in relation to that fine." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_7_4.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_7_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_7_4, lookup] <;> grind

end CC_734_7_4

namespace CC_734_8_1

structure Findings where
  hasFineComponent : Bool
  hasRegulatedCommittalCostsComponent : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_1.statement =
      "In s. 734.8, penalty means the aggregate of (a) the fine and (b) the costs and charges of committing and conveying the defaulter to prison, calculated in accordance with regulations made under s. 734(7) (variables fine and committalCosts)." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_1.kind with
    | .definition => (if x.hasFineComponent then x.hasRegulatedCommittalCostsComponent else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_1.Findings) : Prop :=
  (x.hasFineComponent = true) ∧ (x.hasRegulatedCommittalCostsComponent = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_1] <;> grind

end CC_734_8_1

namespace CC_734_8_2

structure Findings where
  p1 : Bool -- a part of the penalty is paid, before or after the execution of a warrant of committal

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a part of the penalty is paid, before or after the execution of a warrant of committal" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_2.statement =
      "On payment of a part of the penalty, whether made before or after the execution of a warrant of committal, the term of imprisonment in default of payment of a fine is reduced by the number of days that bears the same proportion to the number of days in the term as the part paid bears to the total penalty." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_2.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_8_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_2, lookup] <;> grind

end CC_734_8_2

namespace CC_734_8_3_a

structure Findings where
  p1 : Bool -- the amount offered in part payment of a penalty would be accepted after the execution of a warrant of committal
  p2 : Bool -- the amount is not sufficient to secure a reduction of sentence of one day or a whole number multiple of one day

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the amount offered in part payment of a penalty would be accepted after the execution of a warrant of committal" then x.p1 else
  if label = "the amount is not sufficient to secure a reduction of sentence of one day or a whole number multiple of one day" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_3_a.statement =
      "No amount offered in part payment of a penalty may be accepted after the execution of a warrant of committal unless it is sufficient to secure a reduction of sentence of one day, or a whole number multiple of one day." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_3_a.kind with
    | .prohibition => CaLaw.Rules.SentencingFines.rule_CC_734_8_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_3_a, lookup] <;> grind

end CC_734_8_3_a

namespace CC_734_8_3_b

structure Findings where
  p1 : Bool -- the part payment would be accepted after the execution of a warrant of committal
  p2 : Bool -- a fee is payable in respect of the warrant or its execution and has not been paid

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the part payment would be accepted after the execution of a warrant of committal" then x.p1 else
  if label = "a fee is payable in respect of the warrant or its execution and has not been paid" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_3_b.statement =
      "After the execution of a warrant of committal, no part payment of a penalty may be accepted until any fee that is payable in respect of the warrant or its execution has been paid." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_3_b.kind with
    | .prohibition => CaLaw.Rules.SentencingFines.rule_CC_734_8_3_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_3_b, lookup] <;> grind

end CC_734_8_3_b

namespace CC_734_8_4

structure Findings where
  p1 : Bool -- the payment is made under s. 734.8
  p2 : Bool -- payment to the person who has lawful custody of the prisoner is available only if the offender is imprisoned

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the payment is made under s. 734.8" then x.p1 else
  if label = "payment to the person who has lawful custody of the prisoner is available only if the offender is imprisoned" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_4.statement =
      "Payment under s. 734.8 may be made to the person that the Attorney General directs or, if the offender is imprisoned, to the person who has lawful custody of the prisoner or to any other person that the Attorney General directs." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_4.kind with
    | .permission => CaLaw.Rules.SentencingFines.rule_CC_734_8_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_4, lookup] <;> grind

end CC_734_8_4

namespace CC_734_8_5

structure Findings where
  p1 : Bool -- a payment is made under s. 734.8

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a payment is made under s. 734.8" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingFines.rule_CC_734_8_5.statement =
      "A payment under s. 734.8 is applied first to the payment in full of costs and charges, then to the payment in full of any victim surcharge imposed under s. 737, and then to payment of any part of the fine that remains unpaid." then
    match CaLaw.Rules.SentencingFines.rule_CC_734_8_5.kind with
    | .definition => CaLaw.Rules.SentencingFines.rule_CC_734_8_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingFines.rule_CC_734_8_5, lookup] <;> grind

end CC_734_8_5

end CaLaw.Semantics.SentencingFinesMeaning

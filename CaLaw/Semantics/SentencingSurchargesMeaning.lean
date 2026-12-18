import CaLaw.Rules.SentencingSurcharges

/-! cc-sentencing-dispositions-surcharges. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.SentencingSurchargesMeaning
open CaLaw.Rules

namespace CC_735_1_a

structure Findings where
  p1 : Bool -- the organization is convicted of an offence
  p2 : Bool -- the offence is an indictable offence
  p3 : Bool -- no other provision of law provides otherwise

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the organization is convicted of an offence" then x.p1 else
  if label = "the offence is an indictable offence" then x.p2 else
  if label = "no other provision of law provides otherwise" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_a.statement =
      "An organization that is convicted of an indictable offence is liable, in lieu of any imprisonment that is prescribed as punishment for that offence, to be fined in an amount that is in the discretion of the court, except where otherwise provided by law." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_a.kind with
    | .penalty => CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_a, lookup] <;> grind

end CC_735_1_a

namespace CC_735_1_b

structure Findings where
  p1 : Bool -- the organization is convicted of an offence
  p2 : Bool -- the offence is a summary conviction offence
  p3 : Bool -- no other provision of law provides otherwise

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the organization is convicted of an offence" then x.p1 else
  if label = "the offence is a summary conviction offence" then x.p2 else
  if label = "no other provision of law provides otherwise" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_b.statement =
      "An organization that is convicted of a summary conviction offence is liable, in lieu of any imprisonment that is prescribed as punishment for that offence, to be fined in an amount not exceeding one hundred thousand dollars, except where otherwise provided by law." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_b.kind with
    | .penalty => CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_b, lookup] <;> grind

end CC_735_1_b

namespace CC_735_1_1

structure Findings where
  p1 : Bool -- the court imposes a fine under s. 735(1) or under any other Act of Parliament

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court imposes a fine under s. 735(1) or under any other Act of Parliament" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_1.statement =
      "A court that imposes a fine under s. 735(1) or under any other Act of Parliament must make an order that clearly sets out (a) the amount of the fine, (b) the manner in which it is to be paid, (c) the time or times by which the fine, or any portion of it, must be paid, and (d) any other terms respecting payment that the court deems appropriate." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_1.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_735_1_1, lookup] <;> grind

end CC_735_1_1

namespace CC_735_2

structure Findings where
  p1 : Bool -- an organization fails to pay the fine in accordance with the terms of the order

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an organization fails to pay the fine in accordance with the terms of the order" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_735_2.statement =
      "Section 734.6 (civil enforcement by filing the order) applies, with any modifications that are required, when an organization fails to pay the fine in accordance with the terms of the order." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_735_2.kind with
    | .applicationGate => CaLaw.Rules.SentencingSurcharges.rule_CC_735_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_735_2, lookup] <;> grind

end CC_735_2

namespace CC_736_1_a

structure Findings where
  p1 : Bool -- the offender is fined under s. 734
  p2 : Bool -- the program is established by the lieutenant governor in council of the province in which the fine was imposed
  p3 : Bool -- the credits are earned for work performed during a period not greater than two years
  p4 : Bool -- the offender is admissible to the program

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is fined under s. 734" then x.p1 else
  if label = "the program is established by the lieutenant governor in council of the province in which the fine was imposed" then x.p2 else
  if label = "the credits are earned for work performed during a period not greater than two years" then x.p3 else
  if label = "the offender is admissible to the program" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_a.statement =
      "An offender who is fined under s. 734 may, whether or not the offender is serving a term of imprisonment imposed in default of payment of the fine, discharge the fine in whole or in part by earning credits for work performed during a period not greater than two years in a program established for that purpose by the lieutenant governor in council of the province in which the fine was imposed, if the offender is admissible to such a program." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_a.kind with
    | .permission => CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_a, lookup] <;> grind

end CC_736_1_a

namespace CC_736_1_b

structure Findings where
  p1 : Bool -- the offender is fined under s. 734
  p2 : Bool -- the program is established by the lieutenant governor in council of the province in which the offender resides
  p3 : Bool -- the credits are earned for work performed during a period not greater than two years
  p4 : Bool -- an appropriate agreement is in effect between the government of that province and the government of the province in which the fine was imposed
  p5 : Bool -- the offender is admissible to the program

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is fined under s. 734" then x.p1 else
  if label = "the program is established by the lieutenant governor in council of the province in which the offender resides" then x.p2 else
  if label = "the credits are earned for work performed during a period not greater than two years" then x.p3 else
  if label = "an appropriate agreement is in effect between the government of that province and the government of the province in which the fine was imposed" then x.p4 else
  if label = "the offender is admissible to the program" then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_b.statement =
      "An offender who is fined under s. 734 may, whether or not the offender is serving a term of imprisonment imposed in default of payment of the fine, discharge the fine in whole or in part by earning credits for work performed during a period not greater than two years in a program established for that purpose by the lieutenant governor in council of the province in which the offender resides, where an appropriate agreement is in effect between the government of that province and the government of the province in which the fine was imposed, if the offender is admissible to such a program." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_b.kind with
    | .permission => CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_736_1_b, lookup] <;> grind

end CC_736_1_b

namespace CC_736_2_RATE

structure Findings where
  hasFineOptionProgram : Bool
  hasRateForCredits : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_736_2_RATE.statement =
      "A program referred to in s. 736(1) must determine the rate at which credits are earned." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_736_2_RATE.kind with
    | .duty => (if x.hasFineOptionProgram then x.hasRateForCredits else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_RATE.Findings) : Prop :=
  (x.hasFineOptionProgram = true) ∧ (x.hasRateForCredits = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_RATE.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_RATE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_736_2_RATE] <;> grind

end CC_736_2_RATE

namespace CC_736_2_OTHER

structure Findings where
  hasFineOptionProgram : Bool
  hasAdministrationMatter : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_736_2_OTHER.statement =
      "A program referred to in s. 736(1) may provide for the manner of crediting any amounts earned against the fine and any other matters necessary for or incidental to carrying out the program." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_736_2_OTHER.kind with
    | .permission => (if x.hasFineOptionProgram then x.hasAdministrationMatter else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_OTHER.Findings) : Prop :=
  (x.hasFineOptionProgram = true) ∧ (x.hasAdministrationMatter = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_OTHER.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_OTHER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_736_2_OTHER] <;> grind

end CC_736_2_OTHER

namespace CC_736_3

structure Findings where
  p1 : Bool -- the credits are earned for work performed as provided by s. 736(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the credits are earned for work performed as provided by s. 736(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_736_3.statement =
      "Credits earned for work performed as provided by s. 736(1) are deemed, for the purposes of the Criminal Code, to be payment in respect of a fine." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_736_3.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_736_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_736_3, lookup] <;> grind

end CC_736_3

namespace CC_736_4

structure Findings where
  p1 : Bool -- the proceeds of the fine belong to Her Majesty in right of Canada by virtue of s. 734.4(2)
  p2 : Bool -- an appropriate agreement is in effect between the government of the province and the Government of Canada
  p3 : Bool -- the offender is admissible to the program and earns the credits for work performed during a period not greater than two years, as s. 736(1) provides

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceeds of the fine belong to Her Majesty in right of Canada by virtue of s. 734.4(2)" then x.p1 else
  if label = "an appropriate agreement is in effect between the government of the province and the Government of Canada" then x.p2 else
  if label = "the offender is admissible to the program and earns the credits for work performed during a period not greater than two years, as s. 736(1) provides" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_736_4.statement =
      "Where, by virtue of s. 734.4(2), the proceeds of a fine belong to Her Majesty in right of Canada, the offender may discharge the fine in whole or in part in a fine option program of a province under s. 736(1), where an appropriate agreement is in effect between the government of the province and the Government of Canada." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_736_4.kind with
    | .permission => CaLaw.Rules.SentencingSurcharges.rule_CC_736_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_736_4, lookup] <;> grind

end CC_736_4

namespace CC_737_1

structure Findings where
  p1 : Bool -- the offender is convicted, or discharged under s. 730, of an offence under the Criminal Code, the Controlled Drugs and Substances Act or the Cannabis Act

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is convicted, or discharged under s. 730, of an offence under the Criminal Code, the Controlled Drugs and Substances Act or the Cannabis Act" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1.statement =
      "An offender who is convicted, or discharged under s. 730, of an offence under the Criminal Code, the Controlled Drugs and Substances Act or the Cannabis Act must pay a victim surcharge for each offence, in addition to any other punishment imposed on the offender." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1, lookup] <;> grind

end CC_737_1

namespace CC_737_2_a

structure Findings where
  p1 : Bool -- a fine is imposed on the offender for the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a fine is imposed on the offender for the offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_a.statement =
      "The amount of the victim surcharge in respect of an offence for which a fine is imposed on the offender is 30% of that fine (variable fineImposed: the fine imposed on the offender for the offence)." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_a.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_a, lookup] <;> grind

end CC_737_2_a

namespace CC_737_2_b_i

structure Findings where
  p1 : Bool -- no fine is imposed on the offender for the offence
  p2 : Bool -- the offence is punishable by summary conviction

def lookup (x : Findings) (label : String) : Bool :=
  if label = "no fine is imposed on the offender for the offence" then x.p1 else
  if label = "the offence is punishable by summary conviction" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_i.statement =
      "If no fine is imposed on the offender for an offence punishable by summary conviction, the amount of the victim surcharge in respect of that offence is $100." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_i.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_i.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_i, lookup] <;> grind

end CC_737_2_b_i

namespace CC_737_2_b_ii

structure Findings where
  p1 : Bool -- no fine is imposed on the offender for the offence
  p2 : Bool -- the offence is punishable by indictment

def lookup (x : Findings) (label : String) : Bool :=
  if label = "no fine is imposed on the offender for the offence" then x.p1 else
  if label = "the offence is punishable by indictment" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_ii.statement =
      "If no fine is imposed on the offender for an offence punishable by indictment, the amount of the victim surcharge in respect of that offence is $200." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_ii.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_ii.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_b_ii, lookup] <;> grind

end CC_737_2_b_ii

namespace CC_737_2_1

structure Findings where
  p1 : Bool -- the offender applies, or the court acts on its own motion
  p2 : Bool -- the court is satisfied that the victim surcharge would cause undue hardship to the offender, or that it would not cause undue hardship but would be disproportionate to the gravity of the offence or the degree of responsibility of the offender

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender applies, or the court acts on its own motion" then x.p1 else
  if label = "the court is satisfied that the victim surcharge would cause undue hardship to the offender, or that it would not cause undue hardship but would be disproportionate to the gravity of the offence or the degree of responsibility of the offender" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_1.statement =
      "Despite s. 737(1), the court may, on application of the offender or on its own motion, order an offender to pay no victim surcharge, or to pay a reduced amount, if it is satisfied that the victim surcharge (a) would cause undue hardship to the offender, or (b) would not cause undue hardship to the offender but would be disproportionate to the gravity of the offence or the degree of responsibility of the offender." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_1.kind with
    | .power => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_1, lookup] <;> grind

end CC_737_2_1

namespace CC_737_2_2

structure Findings where
  p1 : Bool -- for the purposes of s. 737(2.1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "for the purposes of s. 737(2.1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_2.statement =
      "For the purposes of s. 737(2.1), undue hardship means the offender is unable to pay a victim surcharge on account of the offender's precarious financial circumstances, including because of their unemployment, homelessness, lack of assets or significant financial obligations towards their dependants." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_2.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_2, lookup] <;> grind

end CC_737_2_2

namespace CC_737_2_3

structure Findings where
  p1 : Bool -- for the purposes of s. 737(2.2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "for the purposes of s. 737(2.2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_3.statement =
      "For the purposes of s. 737(2.2), the imprisonment of the offender alone does not constitute undue hardship." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_3.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_3, lookup] <;> grind

end CC_737_2_3

namespace CC_737_2_4

structure Findings where
  p1 : Bool -- the court makes an order under s. 737(2.1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court makes an order under s. 737(2.1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_4.statement =
      "When the court makes an order under s. 737(2.1), it must state its reasons in the record of the proceedings." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_4.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_2_4, lookup] <;> grind

end CC_737_2_4

namespace CC_737_3

structure Findings where
  p1 : Bool -- the court considers it appropriate in the circumstances
  p2 : Bool -- the court is satisfied that the offender is able to pay the higher amount

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court considers it appropriate in the circumstances" then x.p1 else
  if label = "the court is satisfied that the offender is able to pay the higher amount" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_3.statement =
      "The court may order an offender to pay a victim surcharge in an amount exceeding that set out in s. 737(2) if it considers it appropriate in the circumstances and is satisfied that the offender is able to pay the higher amount." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_3.kind with
    | .power => CaLaw.Rules.SentencingSurcharges.rule_CC_737_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_3, lookup] <;> grind

end CC_737_3

namespace CC_737_4

structure Findings where
  p1 : Bool -- a victim surcharge is imposed in respect of an offence
  p2 : Bool -- the reasonable-time rule applies only if the lieutenant governor in council of the province has established no time

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a victim surcharge is imposed in respect of an offence" then x.p1 else
  if label = "the reasonable-time rule applies only if the lieutenant governor in council of the province has established no time" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_4.statement =
      "The victim surcharge imposed in respect of an offence is payable within the time established by the lieutenant governor in council of the province in which it is imposed or, if no time has been so established, within a reasonable time after its imposition." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_4.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_4.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_4, lookup] <;> grind

end CC_737_4

namespace CC_737_5

structure Findings where
  hasVictimSurcharge : Bool
  hasVictimAssistancePurpose : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_5.statement =
      "A victim surcharge must be applied for the purposes of providing such assistance to victims of offences as the lieutenant governor in council of the province in which the surcharge is imposed may direct from time to time." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_5.kind with
    | .duty => (if x.hasVictimSurcharge then x.hasVictimAssistancePurpose else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5.Findings) : Prop :=
  (x.hasVictimSurcharge = true) ∧ (x.hasVictimAssistancePurpose = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_5] <;> grind

end CC_737_5

namespace CC_737_5_DIRECT

structure Findings where
  hasProvincialExecutive : Bool
  hasSurchargeInProvince : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_5_DIRECT.statement =
      "The lieutenant governor in council of the province in which a victim surcharge is imposed may direct from time to time the assistance to victims of offences for which the surcharge is applied." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_5_DIRECT.kind with
    | .power => (if x.hasProvincialExecutive then x.hasSurchargeInProvince else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5_DIRECT.Findings) : Prop :=
  (x.hasProvincialExecutive = true) ∧ (x.hasSurchargeInProvince = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5_DIRECT.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5_DIRECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_5_DIRECT] <;> grind

end CC_737_5_DIRECT

namespace CC_737_6

structure Findings where
  p1 : Bool -- a victim surcharge is imposed on the offender

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a victim surcharge is imposed on the offender" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_6.statement =
      "The court must cause to be given to the offender a written notice setting out (a) the amount of the victim surcharge, (b) the manner in which it is to be paid, (c) the time by which it must be paid, and (d) the procedure for applying for a change in any terms referred to in paras. (b) and (c) in accordance with s. 734.3." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_6.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_6.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_6, lookup] <;> grind

end CC_737_6

namespace CC_737_7

structure Findings where
  p1 : Bool -- a victim surcharge is imposed under s. 737

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a victim surcharge is imposed under s. 737" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_7.statement =
      "Subsections 734(3) to (7) and ss. 734.3, 734.5, 734.7, 734.8 and 736 apply, with any modifications that the circumstances require, in respect of a victim surcharge imposed under s. 737." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_7.kind with
    | .applicationGate => CaLaw.Rules.SentencingSurcharges.rule_CC_737_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_7, lookup] <;> grind

end CC_737_7

namespace CC_737_7_a

structure Findings where
  p1 : Bool -- the provision is applied in respect of a victim surcharge under s. 737(7)
  p2 : Bool -- the reference is not in s. 734.8(5)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the provision is applied in respect of a victim surcharge under s. 737(7)" then x.p1 else
  if label = "the reference is not in s. 734.8(5)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_a.statement =
      "In applying ss. 734(3) to (7), 734.3, 734.5, 734.7, 734.8 and 736 to a victim surcharge, a reference in any of those provisions to fine, other than in s. 734.8(5), is read as a reference to victim surcharge." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_a.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_a, lookup] <;> grind

end CC_737_7_a

namespace CC_737_7_b

structure Findings where
  p1 : Bool -- the provision is applied in respect of a victim surcharge under s. 737(7)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the provision is applied in respect of a victim surcharge under s. 737(7)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_b.statement =
      "In applying ss. 734(3) to (7), 734.3, 734.5, 734.7, 734.8 and 736 to a victim surcharge, the notice provided under s. 737(6) is deemed to be an order made under s. 734.1." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_b.kind with
    | .definition => CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_7_b, lookup] <;> grind

end CC_737_7_b

namespace CC_737_8

structure Findings where
  p1 : Bool -- the offender is sentenced for an offence under the Criminal Code, the Controlled Drugs and Substances Act or the Cannabis Act
  p2 : Bool -- the offence was committed after the day on which s. 737(2.1) to (2.4) came into force

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is sentenced for an offence under the Criminal Code, the Controlled Drugs and Substances Act or the Cannabis Act" then x.p1 else
  if label = "the offence was committed after the day on which s. 737(2.1) to (2.4) came into force" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_8.statement =
      "Subsections 737(2.1) to (2.4) apply to any offender who is sentenced for an offence under the Criminal Code, the Controlled Drugs and Substances Act or the Cannabis Act that was committed after the day on which those subsections come into force." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_8.kind with
    | .applicationGate => CaLaw.Rules.SentencingSurcharges.rule_CC_737_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_8.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_8, lookup] <;> grind

end CC_737_8

namespace CC_737_1_1

structure Findings where
  p1 : Bool -- the offender is convicted, or discharged under s. 730, of an offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the offender is convicted, or discharged under s. 730, of an offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_1.statement =
      "If an offender is convicted or is discharged under s. 730 of an offence, the court that sentences or discharges the offender must, in addition to any other measure imposed on the offender, consider making a restitution order under s. 738 or 739." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_1.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_1, lookup] <;> grind

end CC_737_1_1

namespace CC_737_1_2

structure Findings where
  p1 : Bool -- there is a finding of guilt
  p2 : Bool -- the sentence has not yet been imposed

def lookup (x : Findings) (label : String) : Bool :=
  if label = "there is a finding of guilt" then x.p1 else
  if label = "the sentence has not yet been imposed" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_2.statement =
      "As soon as feasible after a finding of guilt and in any event before imposing the sentence, the court must inquire of the prosecutor if reasonable steps have been taken to provide the victims with an opportunity to indicate whether they are seeking restitution for their losses and damages, the amount of which must be readily ascertainable." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_2.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_2, lookup] <;> grind

end CC_737_1_2

namespace CC_737_1_3

structure Findings where
  p1 : Bool -- the prosecutor applies, or the court acts on its own motion
  p2 : Bool -- the court is satisfied that the adjournment would not interfere with the proper administration of justice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the prosecutor applies, or the court acts on its own motion" then x.p1 else
  if label = "the court is satisfied that the adjournment would not interfere with the proper administration of justice" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_3.statement =
      "On application of the prosecutor or on its own motion, the court may adjourn the proceedings to permit the victims to indicate whether they are seeking restitution or to establish their losses and damages, if it is satisfied that the adjournment would not interfere with the proper administration of justice." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_3.kind with
    | .power => CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_3, lookup] <;> grind

end CC_737_1_3

namespace CC_737_1_4_a

structure Findings where
  hasVictimOrOtherPerson : Bool
  hasIndicationOfRestitutionInterest : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_a.statement =
      "Victims and other persons may indicate whether they are seeking restitution by completing Form 34.1 in Part XXVIII or a form approved for that purpose by the lieutenant governor in council of the province in which the court is exercising its jurisdiction, or by using any other method approved by the court." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_a.kind with
    | .permission => (if x.hasVictimOrOtherPerson then x.hasIndicationOfRestitutionInterest else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_a.Findings) : Prop :=
  (x.hasVictimOrOtherPerson = true) ∧ (x.hasIndicationOfRestitutionInterest = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_a.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_a] <;> grind

end CC_737_1_4_a

namespace CC_737_1_4_b

structure Findings where
  p1 : Bool -- the victim or other person is seeking restitution

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the victim or other person is seeking restitution" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_b.statement =
      "Victims and other persons who are seeking restitution must establish their losses and damages, the amount of which must be readily ascertainable, in the same manner (Form 34.1, a provincially approved form, or a method approved by the court)." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_b.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_b.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_4_b, lookup] <;> grind

end CC_737_1_4_b

namespace CC_737_1_5

structure Findings where
  p1 : Bool -- a victim seeks restitution
  p2 : Bool -- the court does not make a restitution order

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a victim seeks restitution" then x.p1 else
  if label = "the court does not make a restitution order" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_5.statement =
      "If a victim seeks restitution and the court does not make a restitution order, the court must include in the record a statement of its reasons for not doing so." then
    match CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_5.kind with
    | .duty => CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.SentencingSurcharges.rule_CC_737_1_5, lookup] <;> grind

end CC_737_1_5

end CaLaw.Semantics.SentencingSurchargesMeaning

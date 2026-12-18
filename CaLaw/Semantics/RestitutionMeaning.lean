import CaLaw.Rules.Restitution

/-! cc-sentencing-dispositions-restitution. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.RestitutionMeaning
open CaLaw.Rules

namespace CC_738_1

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them.
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- The requirements of an applicable paragraph of s. 738(1) are met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "The requirements of an applicable paragraph of s. 738(1) are met." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_1.statement =
      "On application of the Attorney General or on its own motion, the court may order the offender to make restitution to another person under the applicable paragraph in addition to any other measure." then
    match CaLaw.Rules.Restitution.rule_CC_738_1.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_1, lookup] <;> grind

end CC_738_1

namespace CC_738_1_A

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them.
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest.
  p4 : Bool -- The person's property was damaged, lost or destroyed.
  p5 : Bool -- Use zero returned value if there is no returned part; otherwise value that part on its return date.
  p6 : Bool -- The amount must be readily ascertainable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest." then x.p3 else
  if label = "The person's property was damaged, lost or destroyed." then x.p4 else
  if label = "Use zero returned value if there is no returned part; otherwise value that part on its return date." then x.p5 else
  if label = "The amount must be readily ascertainable." then x.p6 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_1_A.statement =
      "For damage to, loss of or destruction of property, the court may order payment to its affected person up to the replacement value on the order date less the value, on the return date, of the part returned to them. The formula is the raw monetary ceiling, and a negative ceiling supplies no positive award." then
    match CaLaw.Rules.Restitution.rule_CC_738_1_A.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_1_A, lookup] <;> grind

end CC_738_1_A

namespace CC_738_1_B

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them.
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest.
  p4 : Bool -- A person sustained bodily or psychological harm and incurred pecuniary damage because of that harm.
  p5 : Bool -- The amount must be readily ascertainable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest." then x.p3 else
  if label = "A person sustained bodily or psychological harm and incurred pecuniary damage because of that harm." then x.p4 else
  if label = "The amount must be readily ascertainable." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_1_B.statement =
      "For bodily or psychological harm, the court may order payment to the harmed person up to all pecuniary damages incurred because of the harm. The English examples include loss of income or support; the French nonexclusive example is loss of income." then
    match CaLaw.Rules.Restitution.rule_CC_738_1_B.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_1_B, lookup] <;> grind

end CC_738_1_B

namespace CC_738_1_C

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them.
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- This rule carries the psychological- and bodily-harm wording in force from July 18, 2026.
  p4 : Bool -- Bodily or psychological harm, or a threat of such harm, affected the offender's intimate partner, child or another person.
  p5 : Bool -- The affected partner, child or other person was a member of the offender's household at the relevant time.
  p6 : Bool -- The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest.
  p7 : Bool -- The person incurred the listed actual and reasonable expenses as a result of moving out of the household.
  p8 : Bool -- French expressly attributes the harm or threat to the offender and refers to expenses incurred to live elsewhere temporarily.
  p9 : Bool -- The amount must be readily ascertainable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "This rule carries the psychological- and bodily-harm wording in force from July 18, 2026." then x.p3 else
  if label = "Bodily or psychological harm, or a threat of such harm, affected the offender's intimate partner, child or another person." then x.p4 else
  if label = "The affected partner, child or other person was a member of the offender's household at the relevant time." then x.p5 else
  if label = "The harm or loss resulted from commission of the offence, the offender's arrest, or attempted arrest." then x.p6 else
  if label = "The person incurred the listed actual and reasonable expenses as a result of moving out of the household." then x.p7 else
  if label = "French expressly attributes the harm or threat to the offender and refers to expenses incurred to live elsewhere temporarily." then x.p8 else
  if label = "The amount must be readily ascertainable." then x.p9 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_1_C.statement =
      "The court may order payment to the affected household member independently of awards under paragraphs (a) and (b), up to actual and reasonable temporary housing, food, child care and transportation expenses incurred from moving out of the offender's household. French expressly attributes the harm or threat to the offender and describes expenses to live elsewhere temporarily." then
    match CaLaw.Rules.Restitution.rule_CC_738_1_C.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true) ∧ (x.p7 = true) ∧ (x.p8 = true) ∧ (x.p9 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_1_C, lookup] <;> grind

end CC_738_1_C

namespace CC_738_1_D

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them.
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- The offence was under s. 402.2 or 403.
  p4 : Bool -- As a result of the offence, the person incurred reasonable expenses to re-establish their identity.
  p5 : Bool -- The amount must be readily ascertainable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "The offence was under s. 402.2 or 403." then x.p3 else
  if label = "As a result of the offence, the person incurred reasonable expenses to re-establish their identity." then x.p4 else
  if label = "The amount must be readily ascertainable." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_1_D.statement =
      "For an offence under s. 402.2 or 403 the court may order payment to the person up to their reasonable expenses of re-establishing their identity, including replacing identity documents and correcting credit history and rating." then
    match CaLaw.Rules.Restitution.rule_CC_738_1_D.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_1_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_D.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_1_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_1_D, lookup] <;> grind

end CC_738_1_D

namespace CC_738_1_E

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them.
  p2 : Bool -- The Attorney General applies or the court acts on its own motion.
  p3 : Bool -- The offence was under s. 162.1(1).
  p4 : Bool -- As a result of the offence, the person incurred reasonable expenses of the specified removal.
  p5 : Bool -- The amount must be readily ascertainable.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence, and this is the court sentencing or discharging them." then x.p1 else
  if label = "The Attorney General applies or the court acts on its own motion." then x.p2 else
  if label = "The offence was under s. 162.1(1)." then x.p3 else
  if label = "As a result of the offence, the person incurred reasonable expenses of the specified removal." then x.p4 else
  if label = "The amount must be readily ascertainable." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_1_E.statement =
      "For an offence under s. 162.1(1) the court may order payment to the person up to their reasonable expenses of removing the intimate image from the Internet or another digital network." then
    match CaLaw.Rules.Restitution.rule_CC_738_1_E.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_1_E.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_E.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_1_E.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_1_E.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_1_E, lookup] <;> grind

end CC_738_1_E

namespace CC_738_2

structure Findings where
  p1 : Bool -- The regulation concerns enforcement terms included as optional conditions of either kind of order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The regulation concerns enforcement terms included as optional conditions of either kind of order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_738_2.statement =
      "The lieutenant governor in council may make regulations precluding inclusion of enforcement of a restitution order as an optional condition of probation or conditional sentence orders." then
    match CaLaw.Rules.Restitution.rule_CC_738_2.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_738_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_738_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_738_2.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_738_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_738_2, lookup] <;> grind

end CC_738_2

namespace CC_739

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence.
  p2 : Bool -- The property was obtained as a result of the commission of the offence.
  p3 : Bool -- The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved.
  p4 : Bool -- The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin.
  p5 : Bool -- Paragraph (a) or (b) governs the proposed recipient.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence." then x.p1 else
  if label = "The property was obtained as a result of the commission of the offence." then x.p2 else
  if label = "The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved." then x.p3 else
  if label = "The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin." then x.p4 else
  if label = "Paragraph (a) or (b) governs the proposed recipient." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739.statement =
      "If offence property has been returned under the lawful-owner or lawful-possession criterion, the court may order the offender to pay restitution to the good-faith transferee or secured lender specified in paragraph (a) or (b), within that branch's limit." then
    match CaLaw.Rules.Restitution.rule_CC_739.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739, lookup] <;> grind

end CC_739

namespace CC_739_A

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence.
  p2 : Bool -- The property was obtained as a result of the commission of the offence.
  p3 : Bool -- The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved.
  p4 : Bool -- The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin.
  p5 : Bool -- The property was conveyed or transferred to the recipient for valuable consideration.
  p6 : Bool -- French expressly requires that the offender made the transfer.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence." then x.p1 else
  if label = "The property was obtained as a result of the commission of the offence." then x.p2 else
  if label = "The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved." then x.p3 else
  if label = "The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin." then x.p4 else
  if label = "The property was conveyed or transferred to the recipient for valuable consideration." then x.p5 else
  if label = "French expressly requires that the offender made the transfer." then x.p6 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_A.statement =
      "The court may order the offender to pay a good-faith transferee without notice an amount no greater than consideration for the offence property. English says the property has been conveyed or transferred; French expressly identifies the offender as the transferor." then
    match CaLaw.Rules.Restitution.rule_CC_739_A.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true) ∧ (x.p6 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_A.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_A, lookup] <;> grind

end CC_739_A

namespace CC_739_B

structure Findings where
  p1 : Bool -- The offender was convicted or discharged under s. 730 of an offence.
  p2 : Bool -- The property was obtained as a result of the commission of the offence.
  p3 : Bool -- The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved.
  p4 : Bool -- The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin.
  p5 : Bool -- The offender borrowed money from the recipient on the security of the offence property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender was convicted or discharged under s. 730 of an offence." then x.p1 else
  if label = "The property was obtained as a result of the commission of the offence." then x.p2 else
  if label = "The property was returned to its lawful owner, or to a recipient satisfying the applicable lawful-possession wording at the time of the offence. English specifies a person who had lawful possession; French specifies a person who had the right to lawful possession. A person meeting both descriptions satisfies both texts. Cases meeting only one description are reserved." then x.p3 else
  if label = "The proposed recipient acted in good faith and without notice. French specifically refers to lack of knowledge of the property's criminal origin." then x.p4 else
  if label = "The offender borrowed money from the recipient on the security of the offence property." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_B.statement =
      "The court may order payment to a good-faith lender without notice up to the total loan balance outstanding." then
    match CaLaw.Rules.Restitution.rule_CC_739_B.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_B.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_B, lookup] <;> grind

end CC_739_B

namespace CC_739_1

structure Findings where
  p1 : Bool -- A restitution order under s. 738 or 739 is under consideration.
  p2 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A restitution order under s. 738 or 739 is under consideration." then x.p1 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_1.statement =
      "The court remains able to make a restitution order under s. 738 or 739 notwithstanding the offender's financial means or ability to pay. The respective restitution tests still govern." then
    match CaLaw.Rules.Restitution.rule_CC_739_1.kind with
    | .saving => CaLaw.Rules.Restitution.rule_CC_739_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_1.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_1, lookup] <;> grind

end CC_739_1

namespace CC_739_2_FULL

structure Findings where
  p1 : Bool -- The court is making an order under s. 738 or 739.
  p2 : Bool -- The court does not consider instalments appropriate.
  p3 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is making an order under s. 738 or 739." then x.p1 else
  if label = "The court does not consider instalments appropriate." then x.p2 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_2_FULL.statement =
      "Specify the day by which the offender must pay the full amount in the restitution order unless the court considers that instalments should be used." then
    match CaLaw.Rules.Restitution.rule_CC_739_2_FULL.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_739_2_FULL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_2_FULL.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_2_FULL.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_2_FULL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_2_FULL, lookup] <;> grind

end CC_739_2_FULL

namespace CC_739_2_PERIODIC

structure Findings where
  p1 : Bool -- The court is making an order under s. 738 or 739.
  p2 : Bool -- The court considers that the amount should be paid in instalments.
  p3 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is making an order under s. 738 or 739." then x.p1 else
  if label = "The court considers that the amount should be paid in instalments." then x.p2 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_2_PERIODIC.statement =
      "When the court considers that instalments should be used, require the offender to pay in instalments under the periodic payment scheme the court sets out in the order." then
    match CaLaw.Rules.Restitution.rule_CC_739_2_PERIODIC.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_739_2_PERIODIC.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_2_PERIODIC.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_2_PERIODIC.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_2_PERIODIC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_2_PERIODIC, lookup] <;> grind

end CC_739_2_PERIODIC

namespace CC_739_3_MULTIPLE

structure Findings where
  p1 : Bool -- The court is making an order under s. 738 or 739.
  p2 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is making an order under s. 738 or 739." then x.p1 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_3_MULTIPLE.statement =
      "A restitution order may be made for more than one person." then
    match CaLaw.Rules.Restitution.rule_CC_739_3_MULTIPLE.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739_3_MULTIPLE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_3_MULTIPLE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_3_MULTIPLE.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_3_MULTIPLE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_3_MULTIPLE, lookup] <;> grind

end CC_739_3_MULTIPLE

namespace CC_739_3_AMOUNTS

structure Findings where
  p1 : Bool -- The court is making an order under s. 738 or 739.
  p2 : Bool -- The order is made in respect of more than one person.
  p3 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is making an order under s. 738 or 739." then x.p1 else
  if label = "The order is made in respect of more than one person." then x.p2 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_3_AMOUNTS.statement =
      "Specify the amount payable to each person." then
    match CaLaw.Rules.Restitution.rule_CC_739_3_AMOUNTS.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_739_3_AMOUNTS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_3_AMOUNTS.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_3_AMOUNTS.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_3_AMOUNTS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_3_AMOUNTS, lookup] <;> grind

end CC_739_3_AMOUNTS

namespace CC_739_3_PRIORITY

structure Findings where
  p1 : Bool -- The court is making an order under s. 738 or 739.
  p2 : Bool -- The order is made in respect of more than one person.
  p3 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is making an order under s. 738 or 739." then x.p1 else
  if label = "The order is made in respect of more than one person." then x.p2 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_3_PRIORITY.statement =
      "The order may specify the order of priority in which the persons are to be paid." then
    match CaLaw.Rules.Restitution.rule_CC_739_3_PRIORITY.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739_3_PRIORITY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_3_PRIORITY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_3_PRIORITY.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_3_PRIORITY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_3_PRIORITY, lookup] <;> grind

end CC_739_3_PRIORITY

namespace CC_739_4_1_ORDER

structure Findings where
  p1 : Bool -- The person in whose favour an order under s. 738 or 739 would be made requests public-authority routing.
  p2 : Bool -- The authority is designated for this purpose.
  p3 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person in whose favour an order under s. 738 or 739 would be made requests public-authority routing." then x.p1 else
  if label = "The authority is designated for this purpose." then x.p2 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_4_1_ORDER.statement =
      "The court may make the restitution order in favour of a designated public authority rather than the person who could otherwise receive it, when that person requests this routing. Subsection (1) refers to designation by regulations; the designation power in subsection (2) is by order." then
    match CaLaw.Rules.Restitution.rule_CC_739_4_1_ORDER.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739_4_1_ORDER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ORDER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ORDER.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ORDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_4_1_ORDER, lookup] <;> grind

end CC_739_4_1_ORDER

namespace CC_739_4_1_ENFORCE

structure Findings where
  p1 : Bool -- The court made the restitution order in favour of a designated public authority at the request of the person in whose favour the order would otherwise be made.
  p2 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court made the restitution order in favour of a designated public authority at the request of the person in whose favour the order would otherwise be made." then x.p1 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_4_1_ENFORCE.statement =
      "The public authority is responsible for enforcing the restitution order made in its favour." then
    match CaLaw.Rules.Restitution.rule_CC_739_4_1_ENFORCE.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_739_4_1_ENFORCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ENFORCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ENFORCE.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ENFORCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_4_1_ENFORCE, lookup] <;> grind

end CC_739_4_1_ENFORCE

namespace CC_739_4_1_REMIT

structure Findings where
  p1 : Bool -- The court made the restitution order in favour of a designated public authority at the request of the person in whose favour the order would otherwise be made.
  p2 : Bool -- The public authority has received amounts under the order.
  p3 : Bool -- The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court made the restitution order in favour of a designated public authority at the request of the person in whose favour the order would otherwise be made." then x.p1 else
  if label = "The public authority has received amounts under the order." then x.p2 else
  if label = "The conduct was engaged in on or after July 23, 2015 under S.C. 2015, c. 13, ss. 44 and 60(1)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_4_1_REMIT.statement =
      "Remit every amount received under the order to the person who requested public-authority routing." then
    match CaLaw.Rules.Restitution.rule_CC_739_4_1_REMIT.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_739_4_1_REMIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_REMIT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_REMIT.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_REMIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_4_1_REMIT, lookup] <;> grind

end CC_739_4_1_REMIT

namespace CC_739_4_2

structure Findings where
  p1 : Bool -- The designation is for the purposes of s. 739.4(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The designation is for the purposes of s. 739.4(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_739_4_2.statement =
      "Designate any person or body as a public authority for subsection (1) by order. The July 23, 2015 conduct cutoff under S.C. 2015, c. 13, s. 44 limits the use of the designation in a case; the designation itself is general." then
    match CaLaw.Rules.Restitution.rule_CC_739_4_2.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_739_4_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_739_4_2.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_739_4_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_739_4_2, lookup] <;> grind

end CC_739_4_2

namespace CC_740_A_FIRST

structure Findings where
  p1 : Bool -- The court finds a restitution order under s. 738 or 739 applicable and appropriate.
  p2 : Bool -- Forfeiture under this or another Act of Parliament may be ordered for the same property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court finds a restitution order under s. 738 or 739 applicable and appropriate." then x.p1 else
  if label = "Forfeiture under this or another Act of Parliament may be ordered for the same property." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_740_A_FIRST.statement =
      "Make the restitution order before considering whether and to what extent forfeiture of the same property is appropriate." then
    match CaLaw.Rules.Restitution.rule_CC_740_A_FIRST.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_740_A_FIRST.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_740_A_FIRST.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_740_A_FIRST.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_740_A_FIRST.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_740_A_FIRST, lookup] <;> grind

end CC_740_A_FIRST

namespace CC_740_B_FIRST

structure Findings where
  p1 : Bool -- Under both texts the court finds restitution under s. 738 or 739 applicable and appropriate.
  p2 : Bool -- English first-order requirement in the fine branch: the court is considering a fine and the offender appears unable to comply with both orders.
  p3 : Bool -- French first-order requirement: the court considers restitution applicable and appropriate; the French ability condition concerns the later fine inquiry, not the first order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Under both texts the court finds restitution under s. 738 or 739 applicable and appropriate." then x.p1 else
  if label = "English first-order requirement in the fine branch: the court is considering a fine and the offender appears unable to comply with both orders." then x.p2 else
  if label = "French first-order requirement: the court considers restitution applicable and appropriate; the French ability condition concerns the later fine inquiry, not the first order." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_740_B_FIRST.statement =
      "In the English text's competing-orders case, make the restitution order before considering whether and to what extent a fine is appropriate. French also directs that restitution be made first and states ability to meet both in its provision for subsequent consideration of a fine." then
    match CaLaw.Rules.Restitution.rule_CC_740_B_FIRST.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_740_B_FIRST.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_740_B_FIRST.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_740_B_FIRST.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_740_B_FIRST.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_740_B_FIRST, lookup] <;> grind

end CC_740_B_FIRST

namespace CC_740_THEN

structure Findings where
  p1 : Bool -- Restitution under s. 738 or 739 was found applicable and appropriate and was ordered first.
  p2 : Bool -- The route is forfeiture available for the same property under this or any other Act of Parliament, an English fine being considered with apparent inability to comply with both orders, or a French fine where the court considers the offender able both to comply with restitution and pay the fine.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Restitution under s. 738 or 739 was found applicable and appropriate and was ordered first." then x.p1 else
  if label = "The route is forfeiture available for the same property under this or any other Act of Parliament, an English fine being considered with apparent inability to comply with both orders, or a French fine where the court considers the offender able both to comply with restitution and pay the fine." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_740_THEN.statement =
      "After making a qualifying restitution order under this section, consider whether and to what extent the competing forfeiture or fine is appropriate. The judgment is whether and how far to make the other order." then
    match CaLaw.Rules.Restitution.rule_CC_740_THEN.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_740_THEN.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_740_THEN.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_740_THEN.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_740_THEN.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_740_THEN, lookup] <;> grind

end CC_740_THEN

namespace CC_740_1_DEEM

structure Findings where
  p1 : Bool -- An order referred to in s. 732.1 or 742.3, as that section read on July 18, 2026, contains a payment requirement and terminates before all payments required under that requirement are made.
  p2 : Bool -- The order concerns an offence committed on or after July 18, 2026, as required by S.C. 2026, c. 19, s. 115.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order referred to in s. 732.1 or 742.3, as that section read on July 18, 2026, contains a payment requirement and terminates before all payments required under that requirement are made." then x.p1 else
  if label = "The order concerns an offence committed on or after July 18, 2026, as required by S.C. 2026, c. 19, s. 115." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_740_1_DEEM.statement =
      "On termination of a qualifying order before full payment, deem its payment portion to continue as a restitution order under s. 738 or 739 as applicable." then
    match CaLaw.Rules.Restitution.rule_CC_740_1_DEEM.kind with
    | .definition => CaLaw.Rules.Restitution.rule_CC_740_1_DEEM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_740_1_DEEM.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_740_1_DEEM.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_740_1_DEEM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_740_1_DEEM, lookup] <;> grind

end CC_740_1_DEEM

namespace CC_740_1_DURATION

structure Findings where
  p1 : Bool -- An order referred to in s. 732.1 or 742.3, as that section read on July 18, 2026, contains a payment requirement and terminates before all payments required under that requirement are made.
  p2 : Bool -- The order concerns an offence committed on or after July 18, 2026, as required by S.C. 2026, c. 19, s. 115.
  p3 : Bool -- The payment portion has continued as the deemed restitution order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An order referred to in s. 732.1 or 742.3, as that section read on July 18, 2026, contains a payment requirement and terminates before all payments required under that requirement are made." then x.p1 else
  if label = "The order concerns an offence committed on or after July 18, 2026, as required by S.C. 2026, c. 19, s. 115." then x.p2 else
  if label = "The payment portion has continued as the deemed restitution order." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_740_1_DURATION.statement =
      "The resulting restitution order remains in force until all required payments are made." then
    match CaLaw.Rules.Restitution.rule_CC_740_1_DURATION.kind with
    | .definition => CaLaw.Rules.Restitution.rule_CC_740_1_DURATION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_740_1_DURATION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_740_1_DURATION.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_740_1_DURATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_740_1_DURATION, lookup] <;> grind

end CC_740_1_DURATION

namespace CC_741_1_DEFAULT

structure Findings where
  p1 : Bool -- For an order under s. 732.1, 738, 739 or 742.3, the offender fails to pay the full amount by the specified date or misses a required periodic payment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "For an order under s. 732.1, 738, 739 or 742.3, the offender fails to pay the full amount by the specified date or misses a required periodic payment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_1_DEFAULT.statement =
      "Failing to pay the full amount by the specified day, or missing a periodic payment, puts the offender in default of the listed order." then
    match CaLaw.Rules.Restitution.rule_CC_741_1_DEFAULT.kind with
    | .definition => CaLaw.Rules.Restitution.rule_CC_741_1_DEFAULT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_DEFAULT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_DEFAULT.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_1_DEFAULT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_1_DEFAULT, lookup] <;> grind

end CC_741_1_DEFAULT

namespace CC_741_1_REGISTER

structure Findings where
  p1 : Bool -- For an order under s. 732.1, 738, 739 or 742.3, the offender fails to pay the full amount by the specified date or misses a required periodic payment.
  p2 : Bool -- The civil court in Canada is competent to enter judgment for the amount.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "For an order under s. 732.1, 738, 739 or 742.3, the offender fails to pay the full amount by the specified date or misses a required periodic payment." then x.p1 else
  if label = "The civil court in Canada is competent to enter judgment for the amount." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_1_REGISTER.statement =
      "By filing the order, enter any ordered amount remaining unpaid as a judgment in a Canadian civil court with jurisdiction to enter judgment for that amount." then
    match CaLaw.Rules.Restitution.rule_CC_741_1_REGISTER.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_741_1_REGISTER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_REGISTER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_REGISTER.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_1_REGISTER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_1_REGISTER, lookup] <;> grind

end CC_741_1_REGISTER

namespace CC_741_1_EFFECT

structure Findings where
  p1 : Bool -- A judgment has been entered by filing under s. 741(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A judgment has been entered by filing under s. 741(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_1_EFFECT.statement =
      "A judgment entered by filing is enforceable against the offender as if rendered against the offender in that court in civil proceedings. French expressly identifies the civil judgment as being in the recipient's favour." then
    match CaLaw.Rules.Restitution.rule_CC_741_1_EFFECT.kind with
    | .definition => CaLaw.Rules.Restitution.rule_CC_741_1_EFFECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_EFFECT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_EFFECT.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_1_EFFECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_1_EFFECT, lookup] <;> grind

end CC_741_1_EFFECT

namespace CC_741_2_FUNDS

structure Findings where
  p1 : Bool -- The court makes an order under s. 738 or 739.
  p2 : Bool -- Money was found in the offender's possession at the time of arrest.
  p3 : Bool -- English: the court is satisfied that no claimant other than the offender disputes ownership or the right to possession. French: the court is satisfied that nobody other than the offender claims ownership or possession.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court makes an order under s. 738 or 739." then x.p1 else
  if label = "Money was found in the offender's possession at the time of arrest." then x.p2 else
  if label = "English: the court is satisfied that no claimant other than the offender disputes ownership or the right to possession. French: the court is satisfied that nobody other than the offender claims ownership or possession." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_2_FUNDS.statement =
      "Direct all or part of the restitution amount to be taken out of money found in the offender's possession at the time of arrest." then
    match CaLaw.Rules.Restitution.rule_CC_741_2_FUNDS.kind with
    | .power => CaLaw.Rules.Restitution.rule_CC_741_2_FUNDS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_2_FUNDS.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_2_FUNDS.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_2_FUNDS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_2_FUNDS, lookup] <;> grind

end CC_741_2_FUNDS

namespace CC_741_1_DIRECT

structure Findings where
  p1 : Bool -- A restitution order is made under s. 738 or 739.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A restitution order is made under s. 738 or 739." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_1_DIRECT.statement =
      "Cause notice of the order's content, or a copy of the order, to be given to the person to whom restitution is ordered to be paid." then
    match CaLaw.Rules.Restitution.rule_CC_741_1_DIRECT.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_741_1_DIRECT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_DIRECT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_DIRECT.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_1_DIRECT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_1_DIRECT, lookup] <;> grind

end CC_741_1_DIRECT

namespace CC_741_1_PUBLIC

structure Findings where
  p1 : Bool -- A restitution order under s. 738 or 739 directs payment to the designated public authority.
  p2 : Bool -- English describes designation by regulations made under s. 739.4(2); French describes designation under s. 739.4(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A restitution order under s. 738 or 739 directs payment to the designated public authority." then x.p1 else
  if label = "English describes designation by regulations made under s. 739.4(2); French describes designation under s. 739.4(2)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_1_PUBLIC.statement =
      "When restitution is payable to the public authority designated under s. 739.4(2), cause notice of the content or a copy to be given to the authority and the person to whom it must remit the amounts. English expressly refers to designation by regulations made under subsection (2); French refers to designation under subsection (2)." then
    match CaLaw.Rules.Restitution.rule_CC_741_1_PUBLIC.kind with
    | .duty => CaLaw.Rules.Restitution.rule_CC_741_1_PUBLIC.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_PUBLIC.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_1_PUBLIC.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_1_PUBLIC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_1_PUBLIC, lookup] <;> grind

end CC_741_1_PUBLIC

namespace CC_741_2

structure Findings where
  p1 : Bool -- There is a civil remedy and a restitution order under s. 738 or 739 in respect of the same act or omission.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There is a civil remedy and a restitution order under s. 738 or 739 in respect of the same act or omission." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.Restitution.rule_CC_741_2.statement =
      "Making a restitution order under s. 738 or 739 for an act or omission does not in itself affect a civil remedy for that act or omission." then
    match CaLaw.Rules.Restitution.rule_CC_741_2.kind with
    | .saving => CaLaw.Rules.Restitution.rule_CC_741_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.RestitutionMeaning.CC_741_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.RestitutionMeaning.CC_741_2.Findings) :
    reference x ↔ CaLaw.Semantics.RestitutionMeaning.CC_741_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.Restitution.rule_CC_741_2, lookup] <;> grind

end CC_741_2

end CaLaw.Semantics.RestitutionMeaning

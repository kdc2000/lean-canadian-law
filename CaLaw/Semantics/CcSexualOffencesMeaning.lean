import CaLaw.Rules.CcSexualOffences

/-! cc-sexual-offences. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcSexualOffencesMeaning
open CaLaw.Rules

namespace CC_271_A

structure Findings where
  p1 : Bool -- Sexual assault prosecuted by indictment and the complainant is not under 16

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sexual assault prosecuted by indictment and the complainant is not under 16" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_271_A.statement =
      "On indictment, the maximum for sexual assault where the complainant is 16 or older is ten years. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_271_A.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_271_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_271_A, lookup] <;> grind

end CC_271_A

namespace CC_271_A_YOUTH

structure Findings where
  p1 : Bool -- Sexual assault prosecuted by indictment and complainant under 16

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sexual assault prosecuted by indictment and complainant under 16" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_271_A_YOUTH.statement =
      "On indictment, the maximum for sexual assault of a complainant under 16 is fourteen years and the minimum is one year. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_271_A_YOUTH.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_271_A_YOUTH.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A_YOUTH.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A_YOUTH.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A_YOUTH.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_271_A_YOUTH, lookup] <;> grind

end CC_271_A_YOUTH

namespace CC_271_B

structure Findings where
  p1 : Bool -- Sexual assault prosecuted summarily; the same maximum applies at any age, and the minimum applies only when the complainant is under 16

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Sexual assault prosecuted summarily; the same maximum applies at any age, and the minimum applies only when the complainant is under 16" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_271_B.statement =
      "On summary conviction for sexual assault, the maximum is two years less a day. Where the complainant is under 16, the same maximum applies and the minimum is six months. The mixed-unit maximum is carried in prose. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_271_B.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_271_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_271_B, lookup] <;> grind

end CC_271_B

namespace CC_272_1

structure Findings where
  p1 : Bool -- The person commits a sexual assault and any of paragraphs 272(1)(a) to (d), including (c.1), applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits a sexual assault and any of paragraphs 272(1)(a) to (d), including (c.1), applies" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_1.statement =
      "A person commits this offence if, during a sexual assault, they carry, use or threaten to use a weapon or imitation weapon, threaten bodily harm to someone other than the complainant, cause bodily harm to the complainant, choke, suffocate or strangle the complainant, or are a party with another person. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_1.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_272_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_1, lookup] <;> grind

end CC_272_1

namespace CC_273_1

structure Findings where
  p1 : Bool -- During a sexual assault, the person wounds, maims, disfigures or endangers the complainant's life

def lookup (x : Findings) (label : String) : Bool :=
  if label = "During a sexual assault, the person wounds, maims, disfigures or endangers the complainant's life" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_1.statement =
      "A person commits aggravated sexual assault if, during a sexual assault, they wound, maim, disfigure or endanger the life of the complainant. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_1.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_273_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_1, lookup] <;> grind

end CC_273_1

namespace CC_272_2_A

structure Findings where
  p1 : Bool -- A restricted or prohibited firearm was used, or any firearm was used and the offence was committed for the benefit of, at the direction of, or in association with a criminal organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A restricted or prohibited firearm was used, or any firearm was used and the offence was committed for the benefit of, at the direction of, or in association with a criminal organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A.statement =
      "The indictable maximum is fourteen years. The minimum is five years for a first offence or seven years for a subsequent offence, as counted under subsections (3) and (4). (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A, lookup] <;> grind

end CC_272_2_A

namespace CC_272_2_A1

structure Findings where
  p1 : Bool -- A firearm was used in a case outside paragraph (2)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A firearm was used in a case outside paragraph (2)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A1.statement =
      "The indictable maximum is fourteen years and the minimum is four years. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A1.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A1, lookup] <;> grind

end CC_272_2_A1

namespace CC_272_2_A2

structure Findings where
  p1 : Bool -- The complainant is under 16

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The complainant is under 16" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A2.statement =
      "The indictable maximum is life imprisonment and the minimum is five years. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A2.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_2_A2, lookup] <;> grind

end CC_272_2_A2

namespace CC_272_2_B

structure Findings where
  p1 : Bool -- The case falls outside the preceding penalty categories

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The case falls outside the preceding penalty categories" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_2_B.statement =
      "In any other case not covered by paragraphs (a), (a.1) or (a.2), the maximum is fourteen years. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_2_B.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_272_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_2_B, lookup] <;> grind

end CC_272_2_B

namespace CC_272_3

structure Findings where
  p1 : Bool -- Determine whether a conviction counts as an earlier offence for paragraph (2)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Determine whether a conviction counts as an earlier offence for paragraph (2)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_3.statement =
      "For paragraph (2)(a), an earlier conviction under this section or under ss. 85(1), 85(2), 244 or 244.2 counts as an earlier offence. An earlier conviction under ss. 220, 236, 239, 273, 279(1), 279.1, 344 or 346 counts only if a firearm was used in committing that earlier offence. In either group, exclude time in custody when comparing the two conviction dates. The English text excludes an earlier offence when ten years have elapsed. The French excludes convictions more than ten years earlier. The exact ten-year boundary is unresolved in this encoding. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_3.kind with
    | .definition => CaLaw.Rules.CcSexualOffences.rule_CC_272_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_3, lookup] <;> grind

end CC_272_3

namespace CC_272_4

structure Findings where
  hasSubsectionThree : Bool
  hasPriorConvictionSequence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_272_4.statement =
      "When applying subsection (3), consider only the order of convictions. Do not consider the order of commission or whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_272_4.kind with
    | .duty => (if x.hasSubsectionThree then x.hasPriorConvictionSequence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_4.Findings) : Prop :=
  (x.hasSubsectionThree = true) ∧ (x.hasPriorConvictionSequence = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_272_4] <;> grind

end CC_272_4

namespace CC_273_2_A

structure Findings where
  p1 : Bool -- A restricted or prohibited firearm was used, or any firearm was used and the offence was committed for the benefit of, at the direction of, or in association with a criminal organization

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A restricted or prohibited firearm was used, or any firearm was used and the offence was committed for the benefit of, at the direction of, or in association with a criminal organization" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A.statement =
      "The indictable maximum is life imprisonment. The minimum is five years for a first offence or seven years for a subsequent offence, as counted under subsections (3) and (4). (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A, lookup] <;> grind

end CC_273_2_A

namespace CC_273_2_A1

structure Findings where
  p1 : Bool -- A firearm was used in a case outside paragraph (2)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A firearm was used in a case outside paragraph (2)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A1.statement =
      "The indictable maximum is life imprisonment and the minimum is four years. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A1.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A1, lookup] <;> grind

end CC_273_2_A1

namespace CC_273_2_A2

structure Findings where
  p1 : Bool -- The complainant is under 16

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The complainant is under 16" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A2.statement =
      "The indictable maximum is life imprisonment and the minimum is five years. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A2.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_2_A2, lookup] <;> grind

end CC_273_2_A2

namespace CC_273_2_B

structure Findings where
  p1 : Bool -- The case falls outside the preceding penalty categories

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The case falls outside the preceding penalty categories" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_2_B.statement =
      "In any other case not covered by paragraphs (a), (a.1) or (a.2), the maximum is life imprisonment. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_2_B.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_273_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_2_B, lookup] <;> grind

end CC_273_2_B

namespace CC_273_3

structure Findings where
  p1 : Bool -- Determine whether a conviction counts as an earlier offence for paragraph (2)(a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Determine whether a conviction counts as an earlier offence for paragraph (2)(a)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_3.statement =
      "For paragraph (2)(a), an earlier conviction under this section or under ss. 85(1), 85(2), 244 or 244.2 counts as an earlier offence. An earlier conviction under ss. 220, 236, 239, 272, 279(1), 279.1, 344 or 346 counts only if a firearm was used in committing that earlier offence. In either group, exclude time in custody when comparing the two conviction dates. The English text excludes an earlier offence when ten years have elapsed. The French excludes convictions more than ten years earlier. The exact ten-year boundary is unresolved in this encoding. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_3.kind with
    | .definition => CaLaw.Rules.CcSexualOffences.rule_CC_273_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_3, lookup] <;> grind

end CC_273_3

namespace CC_273_4

structure Findings where
  hasSubsectionThree : Bool
  hasPriorConvictionSequence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_4.statement =
      "When applying subsection (3), consider only the order of convictions. Do not consider the order of commission or whether any offence occurred before or after any conviction." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_4.kind with
    | .duty => (if x.hasSubsectionThree then x.hasPriorConvictionSequence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_4.Findings) : Prop :=
  (x.hasSubsectionThree = true) ∧ (x.hasPriorConvictionSequence = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_4] <;> grind

end CC_273_4

namespace CC_273_1_1

structure Findings where
  hasListedAssault : Bool
  hasVoluntaryAgreement : Bool
  hasSpecificActivity : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1.statement =
      "For ss. 271, 272 and 273, consent is the complainant’s voluntary agreement to engage in the sexual activity in question, subject to ss. 273.1(2) and 265(3)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1.kind with
    | .definition => (if (if x.hasListedAssault then x.hasVoluntaryAgreement else false) then x.hasSpecificActivity else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1.Findings) : Prop :=
  (x.hasListedAssault = true) ∧ (x.hasVoluntaryAgreement = true) ∧ (x.hasSpecificActivity = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1] <;> grind

end CC_273_1_1

namespace CC_273_1_1_1

structure Findings where
  hasAgreement : Bool
  hasContemporaneousWithActivity : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1_1.statement =
      "Consent must exist when the sexual activity in question takes place." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1_1.kind with
    | .applicationGate => (if x.hasAgreement then x.hasContemporaneousWithActivity else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_1.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasContemporaneousWithActivity = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1_1] <;> grind

end CC_273_1_1_1

namespace CC_273_1_1_2

structure Findings where
  hasConsentInquiry : Bool
  hasListedNonConsentProvision : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1_2.statement =
      "Whether consent is not obtained under s. 265(3), 273.1(2) or 273.1(3) is a question of law." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1_2.kind with
    | .definition => (if x.hasConsentInquiry then x.hasListedNonConsentProvision else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_2.Findings) : Prop :=
  (x.hasConsentInquiry = true) ∧ (x.hasListedNonConsentProvision = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_1_1_2] <;> grind

end CC_273_1_1_2

namespace CC_273_1_2

structure Findings where
  p1 : Bool -- Any one of the circumstances in paragraphs 273.1(2)(a) to (e), including (a.1), applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Any one of the circumstances in paragraphs 273.1(2)(a) to (e), including (a.1), applies" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_1_2.statement =
      "For subsection (1), no consent is obtained when another person expresses agreement, the complainant is unconscious or otherwise incapable of consenting, the accused induces participation by abusing trust, power or authority, or the complainant expresses by words or conduct a lack of agreement to begin or continue the activity after consenting. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_1_2.kind with
    | .applicationGate => CaLaw.Rules.CcSexualOffences.rule_CC_273_1_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_1_2, lookup] <;> grind

end CC_273_1_2

namespace CC_273_1_3

structure Findings where
  hasNonConsentInquiry : Bool
  hasOtherCircumstances : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_1_3.statement =
      "The circumstances listed in subsection (2) do not exhaust the circumstances in which consent is not obtained." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_1_3.kind with
    | .saving => (if x.hasNonConsentInquiry then x.hasOtherCircumstances else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_3.Findings) : Prop :=
  (x.hasNonConsentInquiry = true) ∧ (x.hasOtherCircumstances = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_1_3] <;> grind

end CC_273_1_3

namespace CC_273_2

structure Findings where
  p1 : Bool -- Any branch of s. 273.2(a), (b) or (c) applies

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Any branch of s. 273.2(a), (b) or (c) applies" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_2.statement =
      "On a charge under s. 271, 272 or 273, belief in consent is unavailable if it arose from self-induced intoxication, recklessness, wilful blindness or a no-consent circumstance under s. 265(3) or 273.1(2) or (3); if the accused did not take reasonable steps in the circumstances then known to ascertain consent; or if there is no evidence of voluntary agreement affirmatively expressed by words or actively expressed by conduct. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_2.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_273_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_2, lookup] <;> grind

end CC_273_2

namespace CC_273_3_1_A

structure Findings where
  p1 : Bool -- The person ordinarily resides in Canada, is under 16, and the act is done for the purpose of removal with the specified intent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person ordinarily resides in Canada, is under 16, and the act is done for the purpose of removal with the specified intent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_A.statement =
      "A person must not act to remove an ordinarily resident person from Canada where that person is under 16 and the intended act abroad would, if committed in Canada, be an offence under 151, 152, 160(3) or 173(2) in respect of that person. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_A.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_A, lookup] <;> grind

end CC_273_3_1_A

namespace CC_273_3_1_B

structure Findings where
  p1 : Bool -- The person ordinarily resides in Canada, is 16 or 17, and the act is done for the purpose of removal with the specified intent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person ordinarily resides in Canada, is 16 or 17, and the act is done for the purpose of removal with the specified intent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_B.statement =
      "A person must not act to remove an ordinarily resident person from Canada where that person is 16 or 17 and the intended act abroad would, if committed in Canada, be an offence under 153 in respect of that person. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_B.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_B, lookup] <;> grind

end CC_273_3_1_B

namespace CC_273_3_1_C

structure Findings where
  p1 : Bool -- The person ordinarily resides in Canada, is under 18, and the act is done for the purpose of removal with the specified intent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person ordinarily resides in Canada, is under 18, and the act is done for the purpose of removal with the specified intent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_C.statement =
      "A person must not act to remove an ordinarily resident person from Canada where that person is under 18 and the intended act abroad would, if committed in Canada, be an offence under 155, 160(2), 170, 171, 267, 268, 269, 271, 272, 273 or 320.102 in respect of that person. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_C.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_C, lookup] <;> grind

end CC_273_3_1_C

namespace CC_273_3_1_D

structure Findings where
  p1 : Bool -- The person ordinarily resides in Canada, is under 18 for s. 293.1 or under 16 for s. 293.2, and the act is done for the purpose of removal with the specified intent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person ordinarily resides in Canada, is under 18 for s. 293.1 or under 16 for s. 293.2, and the act is done for the purpose of removal with the specified intent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_D.statement =
      "A person must not act to remove an ordinarily resident person from Canada where that person is under 18 for s. 293.1 or under 16 for s. 293.2 and the intended act abroad would, if committed in Canada, be an offence under 293.1 or 293.2 at the corresponding age in respect of that person. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_D.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_D.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_3_1_D, lookup] <;> grind

end CC_273_3_1_D

namespace CC_273_3_2

structure Findings where
  p1 : Bool -- The person contravenes s. 273.3

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person contravenes s. 273.3" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_273_3_2.statement =
      "Contravention is punishable on indictment by imprisonment for at most five years or on summary conviction. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_273_3_2.kind with
    | .penalty => CaLaw.Rules.CcSexualOffences.rule_CC_273_3_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_273_3_2, lookup] <;> grind

end CC_273_3_2

namespace CC_274

structure Findings where
  p1 : Bool -- The accused is charged under one of the provisions listed in s. 274

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The accused is charged under one of the provisions listed in s. 274" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_274.statement =
      "For charges under ss. 151, 152, 153, 153.1, 155, 160, 170, 171, 172, 173, 271, 272, 273, 286.1, 286.2 or 286.3, corroboration is not required for conviction and the judge must not instruct the jury that absence of corroboration makes conviction unsafe. (prose conditions marked debt)." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_274.kind with
    | .prohibition => CaLaw.Rules.CcSexualOffences.rule_CC_274.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_274.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_274.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_274.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_274, lookup] <;> grind

end CC_274

namespace CC_275

structure Findings where
  hasRecentComplaintRule : Bool
  hasListedOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSexualOffences.rule_CC_275.statement =
      "The recent-complaint evidence rules are abrogated for offences under ss. 151, 152, 153, 153.1 and 155, ss. 160(2) and (3), and ss. 170, 171, 172, 173, 271, 272 and 273." then
    match CaLaw.Rules.CcSexualOffences.rule_CC_275.kind with
    | .saving => (if x.hasRecentComplaintRule then x.hasListedOffence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_275.Findings) : Prop :=
  (x.hasRecentComplaintRule = true) ∧ (x.hasListedOffence = true)

theorem correct (x : CaLaw.Semantics.CcSexualOffencesMeaning.CC_275.Findings) :
    reference x ↔ CaLaw.Semantics.CcSexualOffencesMeaning.CC_275.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSexualOffences.rule_CC_275] <;> grind

end CC_275

end CaLaw.Semantics.CcSexualOffencesMeaning

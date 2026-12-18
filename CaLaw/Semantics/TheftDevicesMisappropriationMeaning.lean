import CaLaw.Rules.TheftDevicesMisappropriation

/-! cc-theft-devices-misappropriation. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.TheftDevicesMisappropriationMeaning
open CaLaw.Rules

namespace CC_333_11_1

structure Findings where
  p1 : Bool -- a sentence is imposed on the person for an offence under s. 333.1(3) or (4)
  p2 : Bool -- another sentence is imposed on the person for an offence under s. 348
  p3 : Bool -- both offences arise out of the same event or series of events

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a sentence is imposed on the person for an offence under s. 333.1(3) or (4)" then x.p1 else
  if label = "another sentence is imposed on the person for an offence under s. 348" then x.p2 else
  if label = "both offences arise out of the same event or series of events" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_1.statement =
      "A sentence imposed for an offence under s. 333.1(3) (motor vehicle theft with violence) or s. 333.1(4) (motor vehicle theft for a criminal organization) must be served consecutively to any other sentence imposed on the person for a s. 348 offence (breaking and entering) arising out of the same event or series of events." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_1.kind with
    | .duty => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_1, lookup] <;> grind

end CC_333_11_1

namespace CC_333_11_2

structure Findings where
  p1 : Bool -- the sentence is for a second or subsequent offence under s. 333.1(3) or (4)
  p2 : Bool -- another sentence is imposed on the person for an offence arising out of the same event or series of events

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the sentence is for a second or subsequent offence under s. 333.1(3) or (4)" then x.p1 else
  if label = "another sentence is imposed on the person for an offence arising out of the same event or series of events" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_2.statement =
      "A sentence imposed for a second or subsequent offence under s. 333.1(3) or (4) must be served consecutively to any other sentence imposed on the person for any offence arising out of the same event or series of events." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_2.kind with
    | .duty => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_11_2, lookup] <;> grind

end CC_333_11_2

namespace CC_333_2_1

structure Findings where
  p1 : Bool -- the person possesses an electronic device suitable for committing theft of a motor vehicle
  p2 : Bool -- the person possesses it for the purpose of committing a motor vehicle theft offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person possesses an electronic device suitable for committing theft of a motor vehicle" then x.p1 else
  if label = "the person possesses it for the purpose of committing a motor vehicle theft offence" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_1.statement =
      "Everyone commits an offence who possesses an electronic device suitable for committing theft of a motor vehicle, for the purpose of committing a motor vehicle theft offence." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_1.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_1, lookup] <;> grind

end CC_333_2_1

namespace CC_333_2_2

structure Findings where
  p1 : Bool -- the person makes, repairs, sells, offers for sale, imports into Canada, exports from Canada, distributes or makes available an electronic device suitable for committing theft of a motor vehicle
  p2 : Bool -- the person knows that the device has been used or is intended to be used to commit a motor vehicle theft offence
  p3 : Bool -- the person has no lawful excuse

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person makes, repairs, sells, offers for sale, imports into Canada, exports from Canada, distributes or makes available an electronic device suitable for committing theft of a motor vehicle" then x.p1 else
  if label = "the person knows that the device has been used or is intended to be used to commit a motor vehicle theft offence" then x.p2 else
  if label = "the person has no lawful excuse" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_2.statement =
      "Everyone commits an offence who, without lawful excuse, makes, repairs, sells, offers for sale, imports into Canada, exports from Canada, distributes or makes available an electronic device suitable for committing theft of a motor vehicle, knowing that the device has been used or is intended to be used to commit a motor vehicle theft offence." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_2.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_2, lookup] <;> grind

end CC_333_2_2

namespace CC_333_2_3

structure Findings where
  p1 : Bool -- the person commits an offence under s. 333.2(1) or (2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under s. 333.2(1) or (2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_3.statement =
      "An offence under s. 333.2(1) or (2) is a hybrid offence: on indictment, imprisonment for a term not exceeding 10 years (para. (a)); or on summary conviction (para. (b))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_3.kind with
    | .penalty => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_3, lookup] <;> grind

end CC_333_2_3

namespace CC_333_2_4

structure Findings where
  p1 : Bool -- the person is convicted of an offence under s. 333.2(1) or (2)
  p2 : Bool -- the device is the electronic device in relation to which the offence was committed

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is convicted of an offence under s. 333.2(1) or (2)" then x.p1 else
  if label = "the device is the electronic device in relation to which the offence was committed" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_4.statement =
      "On a conviction under s. 333.2(1) or (2), in addition to any punishment imposed, the electronic device in relation to which the offence was committed may be ordered forfeited to His Majesty and disposed of as the Attorney General directs; subject to the limit in s. 333.2(5)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_4.kind with
    | .power => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_4, lookup] <;> grind

end CC_333_2_4

namespace CC_333_2_5

structure Findings where
  p1 : Bool -- the thing is the property of a person who was not a party to the offence under s. 333.2(1) or (2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the thing is the property of a person who was not a party to the offence under s. 333.2(1) or (2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_5.statement =
      "No order of forfeiture may be made under s. 333.2(4) in respect of any thing that is the property of a person who was not a party to the offence under s. 333.2(1) or (2)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_5.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_5.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_333_2_5, lookup] <;> grind

end CC_333_2_5

namespace CC_335_1_TAKE

structure Findings where
  p1 : Bool -- the person takes a motor vehicle or vessel without the consent of the owner
  p2 : Bool -- the person intends to drive, use, navigate or operate it, or cause it to be driven, used, navigated or operated

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person takes a motor vehicle or vessel without the consent of the owner" then x.p1 else
  if label = "the person intends to drive, use, navigate or operate it, or cause it to be driven, used, navigated or operated" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_TAKE.statement =
      "Every one who, without the consent of the owner, takes a motor vehicle or vessel with intent to drive, use, navigate or operate it or cause it to be driven, used, navigated or operated is guilty of an offence punishable on summary conviction, subject to s. 335(1.1)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_TAKE.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_TAKE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_TAKE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_TAKE.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_TAKE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_TAKE, lookup] <;> grind

end CC_335_1_TAKE

namespace CC_335_1_OCC

structure Findings where
  p1 : Bool -- the person is an occupant of a motor vehicle or vessel
  p2 : Bool -- the person knows that it was taken without the consent of the owner

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is an occupant of a motor vehicle or vessel" then x.p1 else
  if label = "the person knows that it was taken without the consent of the owner" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_OCC.statement =
      "Subject to s. 335(1.1), every one who is an occupant of a motor vehicle or vessel knowing that it was taken without the consent of the owner is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_OCC.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_OCC.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_OCC.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_OCC.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_OCC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_OCC, lookup] <;> grind

end CC_335_1_OCC

namespace CC_335_1_1

structure Findings where
  p1 : Bool -- the person is an occupant of a motor vehicle or vessel taken without the consent of the owner
  p2 : Bool -- on becoming aware of that, the person attempted to leave it, to the extent that it was feasible to do so, or actually left it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is an occupant of a motor vehicle or vessel taken without the consent of the owner" then x.p1 else
  if label = "on becoming aware of that, the person attempted to leave it, to the extent that it was feasible to do so, or actually left it" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_1.statement =
      "Section 335(1) does not apply to an occupant of a motor vehicle or vessel who, on becoming aware that it was taken without the consent of the owner, attempted to leave it, to the extent that it was feasible to do so, or actually left it." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_1.kind with
    | .exemption => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_1_1, lookup] <;> grind

end CC_335_1_1

namespace CC_335_2

structure Findings where
  hasTakingInquiry : Bool
  hasVesselUnder320_11 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_2.statement =
      "For the purposes of s. 335(1), vessel has the same meaning as in s. 320.11." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_2.kind with
    | .definition => (if x.hasTakingInquiry then x.hasVesselUnder320_11 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_2.Findings) : Prop :=
  (x.hasTakingInquiry = true) ∧ (x.hasVesselUnder320_11 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_335_2] <;> grind

end CC_335_2

namespace CC_336

structure Findings where
  p1 : Bool -- the person is a trustee of the thing for the use or benefit, in whole or in part, of another person, or for a public or charitable purpose
  p2 : Bool -- the person converts the thing or any part of it to a use that is not authorized by the trust
  p3 : Bool -- the person does so with intent to defraud and in contravention of the trust

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is a trustee of the thing for the use or benefit, in whole or in part, of another person, or for a public or charitable purpose" then x.p1 else
  if label = "the person converts the thing or any part of it to a use that is not authorized by the trust" then x.p2 else
  if label = "the person does so with intent to defraud and in contravention of the trust" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_336.statement =
      "Every one who, being a trustee of anything for the use or benefit, wholly or partly, of another person, or for a public or charitable purpose, converts that thing or any part of it, with intent to defraud and in contravention of the trust, to a use not authorized by the trust is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_336.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_336.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_336.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_336.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_336.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_336, lookup] <;> grind

end CC_336

namespace CC_338_1_a

structure Findings where
  p1 : Bool -- the person acts without the consent of the owner
  p2 : Bool -- the person fraudulently takes, holds, keeps in their possession, conceals, receives, appropriates, purchases or sells cattle
  p3 : Bool -- the cattle are found astray

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without the consent of the owner" then x.p1 else
  if label = "the person fraudulently takes, holds, keeps in their possession, conceals, receives, appropriates, purchases or sells cattle" then x.p2 else
  if label = "the cattle are found astray" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_a.statement =
      "Every person who, without the consent of the owner, fraudulently takes, holds, keeps in their possession, conceals, receives, appropriates, purchases or sells cattle that are found astray commits a hybrid offence: on indictment, imprisonment for a term of not more than five years, or on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_a.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_a, lookup] <;> grind

end CC_338_1_a

namespace CC_338_1_b

structure Findings where
  p1 : Bool -- the person acts without the consent of the owner
  p2 : Bool -- the person fraudulently, in whole or in part, obliterates, alters or defaces a brand or mark on cattle, or makes a false or counterfeit brand or mark on cattle

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without the consent of the owner" then x.p1 else
  if label = "the person fraudulently, in whole or in part, obliterates, alters or defaces a brand or mark on cattle, or makes a false or counterfeit brand or mark on cattle" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_b.statement =
      "Every person who, without the consent of the owner, fraudulently, in whole or in part, obliterates, alters or defaces a brand or mark on cattle, or makes a false or counterfeit brand or mark on cattle, commits a hybrid offence (indictment: not more than five years, as the s. 338(1) chapeau says)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_b.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_1_b, lookup] <;> grind

end CC_338_1_b

namespace CC_338_2

structure Findings where
  p1 : Bool -- the person commits theft of cattle

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits theft of cattle" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_2.statement =
      "Theft of cattle is a hybrid offence: on indictment, imprisonment for a term of not more than 10 years (para. (a)); or on summary conviction (para. (b))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_2.kind with
    | .penalty => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_2, lookup] <;> grind

end CC_338_2

namespace CC_338_3

structure Findings where
  p1 : Bool -- the proceedings are under the Criminal Code
  p2 : Bool -- the cattle are marked with a brand or mark that is recorded or registered in accordance with any Act
  p3 : Bool -- there is no evidence to the contrary

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under the Criminal Code" then x.p1 else
  if label = "the cattle are marked with a brand or mark that is recorded or registered in accordance with any Act" then x.p2 else
  if label = "there is no evidence to the contrary" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_3.statement =
      "Evidentiary presumption: in any proceedings under the Criminal Code, evidence that cattle are marked with a brand or mark recorded or registered under any Act is, absent evidence to the contrary, proof that the cattle are owned by the registered owner of that brand or mark." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_3.kind with
    | .definition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_3, lookup] <;> grind

end CC_338_3

namespace CC_338_4

structure Findings where
  p1 : Bool -- the accused is charged with an offence under s. 338(1) or (2)
  p2 : Bool -- the accused is not the registered owner of the brand or mark with which the cattle are marked
  p3 : Bool -- it does not appear that possession by an employee of the accused or another person on the accused's behalf was without the knowledge and authority, sanction or approval of the accused

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused is charged with an offence under s. 338(1) or (2)" then x.p1 else
  if label = "the accused is not the registered owner of the brand or mark with which the cattle are marked" then x.p2 else
  if label = "it does not appear that possession by an employee of the accused or another person on the accused's behalf was without the knowledge and authority, sanction or approval of the accused" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_4.statement =
      "Reverse onus: where an accused is charged under s. 338(1) or (2) and is not the registered owner of the brand or mark on the cattle, the accused bears the burden of proving that the cattle came lawfully into the possession of the accused, the accused's employee, or another person on the accused's behalf, unless it appears that the possession by the employee or other person was without the knowledge and authority, sanction or approval of the accused." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_4.kind with
    | .definition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_338_4, lookup] <;> grind

end CC_338_4

namespace CC_339_1_a

structure Findings where
  p1 : Bool -- the person acts without the consent of the owner
  p2 : Bool -- the person fraudulently takes, holds, keeps in their possession, conceals, receives, appropriates, purchases or sells lumber or lumbering equipment
  p3 : Bool -- the lumber or equipment is found adrift, cast ashore or lying on or embedded in the bed or bottom, or on the bank or beach, of a river, stream or lake in Canada, or in the harbours or any of the coastal waters of Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without the consent of the owner" then x.p1 else
  if label = "the person fraudulently takes, holds, keeps in their possession, conceals, receives, appropriates, purchases or sells lumber or lumbering equipment" then x.p2 else
  if label = "the lumber or equipment is found adrift, cast ashore or lying on or embedded in the bed or bottom, or on the bank or beach, of a river, stream or lake in Canada, or in the harbours or any of the coastal waters of Canada" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_a.statement =
      "Every person who, without the consent of the owner, fraudulently takes, holds, keeps in their possession, conceals, receives, appropriates, purchases or sells any lumber or lumbering equipment found adrift, cast ashore, or lying on or embedded in the bed or bottom, or on the bank or beach, of a river, stream or lake in Canada, or in the harbours or coastal waters of Canada, commits a hybrid offence: on indictment, imprisonment for a term of not more than five years, or on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_a.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_a, lookup] <;> grind

end CC_339_1_a

namespace CC_339_1_b

structure Findings where
  p1 : Bool -- the person acts without the consent of the owner
  p2 : Bool -- the person removes, alters, obliterates or defaces a mark or number on lumber or lumbering equipment of the kind described in para. (a)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without the consent of the owner" then x.p1 else
  if label = "the person removes, alters, obliterates or defaces a mark or number on lumber or lumbering equipment of the kind described in para. (a)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_b.statement =
      "Every person who, without the consent of the owner, removes, alters, obliterates or defaces a mark or number on such lumber or lumbering equipment (that of para. (a)) commits a hybrid offence (indictment: not more than five years, as the s. 339(1) chapeau says)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_b.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_b, lookup] <;> grind

end CC_339_1_b

namespace CC_339_1_c

structure Findings where
  p1 : Bool -- the person acts without the consent of the owner
  p2 : Bool -- the person refuses to deliver lumber or lumbering equipment of the kind described in para. (a) up to the owner, the person in charge of it on the owner's behalf, or a person authorized by the owner to receive it

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without the consent of the owner" then x.p1 else
  if label = "the person refuses to deliver lumber or lumbering equipment of the kind described in para. (a) up to the owner, the person in charge of it on the owner's behalf, or a person authorized by the owner to receive it" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_c.statement =
      "Every person who, without the consent of the owner, refuses to deliver such lumber or lumbering equipment up to the owner, to the person in charge of it on the owner's behalf, or to a person authorized by the owner to receive it, commits a hybrid offence (indictment: not more than five years, as the s. 339(1) chapeau says)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_c.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_1_c, lookup] <;> grind

end CC_339_1_c

namespace CC_339_2

structure Findings where
  p1 : Bool -- the person is a dealer in second-hand goods of any kind
  p2 : Bool -- the person trades or traffics in, or has in their possession for sale or traffic, lumbering equipment marked with the mark, brand, registered timber mark, name or initials of a person
  p3 : Bool -- the person does not have that person's written consent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is a dealer in second-hand goods of any kind" then x.p1 else
  if label = "the person trades or traffics in, or has in their possession for sale or traffic, lumbering equipment marked with the mark, brand, registered timber mark, name or initials of a person" then x.p2 else
  if label = "the person does not have that person's written consent" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_2.statement =
      "Every dealer in second-hand goods of any kind who trades or traffics in, or has in their possession for sale or traffic, any lumbering equipment marked with the mark, brand, registered timber mark, name or initials of a person, without that person's written consent, is guilty of an offence punishable on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_2.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_2, lookup] <;> grind

end CC_339_2

namespace CC_339_3

structure Findings where
  p1 : Bool -- the peace officer suspects, on reasonable grounds, that lumber owned by a person and bearing that person's registered timber mark is kept or detained in or on a place without that person's knowledge or consent
  p2 : Bool -- the entry is to ascertain whether or not the lumber is detained there without that person's knowledge or consent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the peace officer suspects, on reasonable grounds, that lumber owned by a person and bearing that person's registered timber mark is kept or detained in or on a place without that person's knowledge or consent" then x.p1 else
  if label = "the entry is to ascertain whether or not the lumber is detained there without that person's knowledge or consent" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_3.statement =
      "A peace officer who suspects, on reasonable grounds, that lumber owned by a person and bearing that person's registered timber mark is kept or detained in or on any place without that person's knowledge or consent may enter into or on that place to ascertain whether it is detained there without that knowledge or consent." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_3.kind with
    | .power => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_3, lookup] <;> grind

end CC_339_3

namespace CC_339_4

structure Findings where
  p1 : Bool -- the lumber or lumbering equipment is marked with a timber mark or boom chain brand registered under any Act
  p2 : Bool -- the proceedings are under s. 339(1)
  p3 : Bool -- there is no evidence to the contrary

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the lumber or lumbering equipment is marked with a timber mark or boom chain brand registered under any Act" then x.p1 else
  if label = "the proceedings are under s. 339(1)" then x.p2 else
  if label = "there is no evidence to the contrary" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_4.statement =
      "Evidentiary presumption: where lumber or lumbering equipment is marked with a timber mark or boom chain brand registered under any Act, the mark or brand is, in proceedings under s. 339(1) and absent evidence to the contrary, proof that it is the property of the registered owner of the mark or brand." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_4.kind with
    | .definition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_4, lookup] <;> grind

end CC_339_4

namespace CC_339_5

structure Findings where
  p1 : Bool -- the proceedings are under s. 339(1)
  p2 : Bool -- the accused or the accused's servants or agents are in possession of lumber or lumbering equipment marked with the mark, brand, registered timber mark, name or initials of another person

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceedings are under s. 339(1)" then x.p1 else
  if label = "the accused or the accused's servants or agents are in possession of lumber or lumbering equipment marked with the mark, brand, registered timber mark, name or initials of another person" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_5.statement =
      "Reverse onus: in proceedings under s. 339(1), where an accused or the accused's servants or agents possess lumber or lumbering equipment marked with the mark, brand, registered timber mark, name or initials of another person, the accused bears the burden of proving that it came lawfully into the accused's possession or that of the servants or agents." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_5.kind with
    | .definition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_5.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_5, lookup] <;> grind

end CC_339_5

namespace CC_339_6_CW

structure Findings where
  hasQueenCharlotteSound : Bool
  hasStraitOfGeorgia : Bool
  hasSpecifiedCanadianWaters : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_CW.statement =
      "In s. 339, coastal waters of Canada includes all of Queen Charlotte Sound, all the Strait of Georgia and the Canadian waters of the Strait of Juan de Fuca (an inclusive, not exhaustive, definition)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_CW.kind with
    | .definition => (if (if x.hasQueenCharlotteSound then true else x.hasStraitOfGeorgia) then true else x.hasSpecifiedCanadianWaters)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_CW.Findings) : Prop :=
  ((x.hasQueenCharlotteSound = true) ∨ (x.hasStraitOfGeorgia = true) ∨ (x.hasSpecifiedCanadianWaters = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_CW.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_CW.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_CW] <;> grind

end CC_339_6_CW

namespace CC_339_6_LUM

structure Findings where
  hasTimber : Bool
  hasMast : Bool
  hasSpar : Bool
  hasShingleBolt : Bool
  hasSawlog : Bool
  hasOtherLumber : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_LUM.statement =
      "In s. 339, lumber means timber, mast, spar, shingle bolt, sawlog or lumber of any description." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_LUM.kind with
    | .definition => (if (if (if (if (if x.hasTimber then true else x.hasMast) then true else x.hasSpar) then true else x.hasShingleBolt) then true else x.hasSawlog) then true else x.hasOtherLumber)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LUM.Findings) : Prop :=
  ((x.hasTimber = true) ∨ (x.hasMast = true) ∨ (x.hasSpar = true) ∨ (x.hasShingleBolt = true) ∨ (x.hasSawlog = true) ∨ (x.hasOtherLumber = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LUM.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LUM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_LUM] <;> grind

end CC_339_6_LUM

namespace CC_339_6_LE

structure Findings where
  hasBoomChain : Bool
  hasChain : Bool
  hasLine : Bool
  hasShackle : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_LE.statement =
      "In s. 339, lumbering equipment includes a boom chain, chain, line and shackle (an inclusive definition)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_LE.kind with
    | .definition => (if (if (if x.hasBoomChain then true else x.hasChain) then true else x.hasLine) then true else x.hasShackle)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LE.Findings) : Prop :=
  ((x.hasBoomChain = true) ∨ (x.hasChain = true) ∨ (x.hasLine = true) ∨ (x.hasShackle = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LE.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_339_6_LE] <;> grind

end CC_339_6_LE

namespace CC_340

structure Findings where
  p1 : Bool -- the person destroys, cancels, conceals or obliterates a document of title to goods or lands, a valuable security or testamentary instrument, or a judicial or official document
  p2 : Bool -- the person does so for a fraudulent purpose

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person destroys, cancels, conceals or obliterates a document of title to goods or lands, a valuable security or testamentary instrument, or a judicial or official document" then x.p1 else
  if label = "the person does so for a fraudulent purpose" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_340.statement =
      "Every person who, for a fraudulent purpose, destroys, cancels, conceals or obliterates (a) a document of title to goods or lands, (b) a valuable security or testamentary instrument, or (c) a judicial or official document commits a hybrid offence: on indictment, imprisonment for a term of not more than 10 years, or on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_340.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_340.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_340.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_340.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_340.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_340, lookup] <;> grind

end CC_340

namespace CC_341

structure Findings where
  p1 : Bool -- the person takes, obtains, removes or conceals anything
  p2 : Bool -- the person does so for a fraudulent purpose

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person takes, obtains, removes or conceals anything" then x.p1 else
  if label = "the person does so for a fraudulent purpose" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_341.statement =
      "Every person who, for a fraudulent purpose, takes, obtains, removes or conceals anything is guilty of a hybrid offence: on indictment, imprisonment for a term of not more than two years (para. (a)), or on summary conviction (para. (b))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_341.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_341.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_341.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_341.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_341.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_341, lookup] <;> grind

end CC_341

namespace CC_342_1_a

structure Findings where
  p1 : Bool -- the person steals a credit card

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person steals a credit card" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_a.statement =
      "Every person who steals a credit card commits a hybrid offence under s. 342(1): on indictment, imprisonment for a term not exceeding ten years (para. (e)), or on summary conviction (para. (f))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_a.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_a, lookup] <;> grind

end CC_342_1_a

namespace CC_342_1_b

structure Findings where
  p1 : Bool -- the person forges or falsifies a credit card

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person forges or falsifies a credit card" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_b.statement =
      "Every person who forges or falsifies a credit card commits a hybrid offence under s. 342(1) (paras. (e) and (f))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_b.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_b, lookup] <;> grind

end CC_342_1_b

namespace CC_342_1_c

structure Findings where
  p1 : Bool -- the person possesses, uses or traffics in a credit card or a forged or falsified credit card
  p2 : Bool -- the person knows that it was obtained, made or altered by the commission in Canada of an offence, or by an act or omission anywhere that, if it had occurred in Canada, would have constituted an offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person possesses, uses or traffics in a credit card or a forged or falsified credit card" then x.p1 else
  if label = "the person knows that it was obtained, made or altered by the commission in Canada of an offence, or by an act or omission anywhere that, if it had occurred in Canada, would have constituted an offence" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_c.statement =
      "Every person who possesses, uses or traffics in a credit card or a forged or falsified credit card, knowing that it was obtained, made or altered by the commission in Canada of an offence, or by an act or omission anywhere that would have been an offence had it occurred in Canada, commits a hybrid offence under s. 342(1) (paras. (e) and (f))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_c.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_c, lookup] <;> grind

end CC_342_1_c

namespace CC_342_1_d

structure Findings where
  p1 : Bool -- the person uses a credit card
  p2 : Bool -- the person knows that it has been revoked or cancelled

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person uses a credit card" then x.p1 else
  if label = "the person knows that it has been revoked or cancelled" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_d.statement =
      "Every person who uses a credit card knowing that it has been revoked or cancelled commits a hybrid offence under s. 342(1) (paras. (e) and (f))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_d.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_d, lookup] <;> grind

end CC_342_1_d

namespace CC_342_1_PEN

structure Findings where
  p1 : Bool -- the person commits an offence under any of paras. 342(1)(a) to (d)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under any of paras. 342(1)(a) to (d)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_PEN.statement =
      "An offence under s. 342(1)(a) to (d) is a hybrid offence: on indictment, imprisonment for a term not exceeding ten years (para. (e)); or on summary conviction (para. (f))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_PEN.kind with
    | .penalty => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_PEN.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_PEN.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_PEN.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_PEN.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_PEN, lookup] <;> grind

end CC_342_1_PEN

namespace CC_342_2

structure Findings where
  p1 : Bool -- the accused is charged with an offence under s. 342(1)
  p2 : Bool -- the court has jurisdiction to try that offence in the place where it is alleged to have been committed, or where the accused is found, is arrested or is in custody

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused is charged with an offence under s. 342(1)" then x.p1 else
  if label = "the court has jurisdiction to try that offence in the place where it is alleged to have been committed, or where the accused is found, is arrested or is in custody" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2.statement =
      "An accused charged with an offence under s. 342(1) may be tried and punished by any court having jurisdiction to try that offence in the place where the offence is alleged to have been committed, or in the place where the accused is found, is arrested or is in custody; subject to the consent rule for a place outside the province of the alleged offence." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2.kind with
    | .power => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2, lookup] <;> grind

end CC_342_2

namespace CC_342_2_CONSENT

structure Findings where
  p1 : Bool -- the accused is charged with an offence under s. 342(1)
  p2 : Bool -- the place where the accused is found, is arrested or is in custody is outside the province in which the offence is alleged to have been committed
  p3 : Bool -- the Attorney General of that province has not consented

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused is charged with an offence under s. 342(1)" then x.p1 else
  if label = "the place where the accused is found, is arrested or is in custody is outside the province in which the offence is alleged to have been committed" then x.p2 else
  if label = "the Attorney General of that province has not consented" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_CONSENT.statement =
      "Where the place where the accused is found, is arrested or is in custody is outside the province in which the s. 342(1) offence is alleged to have been committed, no proceedings for that offence may be commenced in that place without the consent of the Attorney General of that province." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_CONSENT.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_CONSENT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_CONSENT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_CONSENT.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_CONSENT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_CONSENT, lookup] <;> grind

end CC_342_2_CONSENT

namespace CC_342_3

structure Findings where
  p1 : Bool -- the person possesses, uses, traffics in or permits another person to use credit card data, including personal authentication information, whether or not the data is authentic
  p2 : Bool -- the data would enable a person to use a credit card or to obtain the services that are provided by the issuer of a credit card to credit card holders
  p3 : Bool -- the person acts fraudulently and without colour of right

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person possesses, uses, traffics in or permits another person to use credit card data, including personal authentication information, whether or not the data is authentic" then x.p1 else
  if label = "the data would enable a person to use a credit card or to obtain the services that are provided by the issuer of a credit card to credit card holders" then x.p2 else
  if label = "the person acts fraudulently and without colour of right" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_3.statement =
      "Every person who, fraudulently and without colour of right, possesses, uses, traffics in or permits another person to use credit card data, including personal authentication information, whether or not the data is authentic, that would enable a person to use a credit card or to obtain the services that the issuer of a credit card provides to credit card holders, commits a hybrid offence: on indictment, imprisonment for a term not exceeding ten years (para. (a)), or on summary conviction (para. (b))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_3.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_3, lookup] <;> grind

end CC_342_3

namespace CC_342_4_PAI

structure Findings where
  hasPin : Bool
  hasOtherAuthenticationPasswordOrInformation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_4_PAI.statement =
      "In s. 342, personal authentication information means a personal identification number or any other password or information that a credit card holder creates or adopts to be used to authenticate their identity in relation to the credit card." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_4_PAI.kind with
    | .definition => (if x.hasPin then true else x.hasOtherAuthenticationPasswordOrInformation)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_PAI.Findings) : Prop :=
  ((x.hasPin = true) ∨ (x.hasOtherAuthenticationPasswordOrInformation = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_PAI.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_PAI.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_4_PAI] <;> grind

end CC_342_4_PAI

namespace CC_342_4_TRAFFIC

structure Findings where
  hasCardOrData : Bool
  hasListedTraffickingConduct : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_4_TRAFFIC.statement =
      "In s. 342, traffic means, in relation to a credit card or credit card data, to sell, export from or import into Canada, distribute or deal with in any other way." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_4_TRAFFIC.kind with
    | .definition => (if x.hasCardOrData then x.hasListedTraffickingConduct else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_TRAFFIC.Findings) : Prop :=
  (x.hasCardOrData = true) ∧ (x.hasListedTraffickingConduct = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_TRAFFIC.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_TRAFFIC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_4_TRAFFIC] <;> grind

end CC_342_4_TRAFFIC

namespace CC_342_01_1_a

structure Findings where
  p1 : Bool -- the person makes, repairs, buys, sells, exports from Canada, imports into Canada or possesses an instrument, device, apparatus, material or thing
  p2 : Bool -- the person knows it has been used, or knows it is adapted or intended, for use in the copying of credit card data for use in the commission of an offence under s. 342(3)
  p3 : Bool -- the person has no lawful justification or excuse

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person makes, repairs, buys, sells, exports from Canada, imports into Canada or possesses an instrument, device, apparatus, material or thing" then x.p1 else
  if label = "the person knows it has been used, or knows it is adapted or intended, for use in the copying of credit card data for use in the commission of an offence under s. 342(3)" then x.p2 else
  if label = "the person has no lawful justification or excuse" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_a.statement =
      "Every person who, without lawful justification or excuse, makes, repairs, buys, sells, exports from Canada, imports into Canada or possesses any instrument, device, apparatus, material or thing that they know has been used, or know is adapted or intended, for use in copying credit card data for use in the commission of an offence under s. 342(3) commits a hybrid offence: on indictment, imprisonment for a term of not more than 10 years, or on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_a.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_a, lookup] <;> grind

end CC_342_01_1_a

namespace CC_342_01_1_b

structure Findings where
  p1 : Bool -- the person makes, repairs, buys, sells, exports from Canada, imports into Canada or possesses an instrument, device, apparatus, material or thing
  p2 : Bool -- the person knows it has been used, or knows it is adapted or intended, for use in the forging or falsifying of credit cards
  p3 : Bool -- the person has no lawful justification or excuse

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person makes, repairs, buys, sells, exports from Canada, imports into Canada or possesses an instrument, device, apparatus, material or thing" then x.p1 else
  if label = "the person knows it has been used, or knows it is adapted or intended, for use in the forging or falsifying of credit cards" then x.p2 else
  if label = "the person has no lawful justification or excuse" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_b.statement =
      "Every person who, without lawful justification or excuse, makes, repairs, buys, sells, exports from Canada, imports into Canada or possesses any instrument, device, apparatus, material or thing that they know has been used, or know is adapted or intended, for use in the forging or falsifying of credit cards commits a hybrid offence (indictment: not more than 10 years, as the s. 342.01(1) chapeau says)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_b.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_1_b, lookup] <;> grind

end CC_342_01_1_b

namespace CC_342_01_2

structure Findings where
  p1 : Bool -- the person is convicted of an offence under s. 342.01(1)
  p2 : Bool -- the thing is one in relation to which the offence was committed or the possession of which constituted the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is convicted of an offence under s. 342.01(1)" then x.p1 else
  if label = "the thing is one in relation to which the offence was committed or the possession of which constituted the offence" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_2.statement =
      "On a conviction under s. 342.01(1), any instrument, device, apparatus, material or thing in relation to which the offence was committed, or the possession of which constituted the offence, may, in addition to any other punishment, be ordered forfeited to Her Majesty and then disposed of as the Attorney General directs; subject to the limit in s. 342.01(3)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_2.kind with
    | .power => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_2, lookup] <;> grind

end CC_342_01_2

namespace CC_342_01_3

structure Findings where
  p1 : Bool -- the thing is the property of a person who was not a party to the offence under s. 342.01(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the thing is the property of a person who was not a party to the offence under s. 342.01(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_3.statement =
      "No order of forfeiture may be made under s. 342.01(2) in respect of any thing that is the property of a person who was not a party to the offence under s. 342.01(1)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_3.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_01_3, lookup] <;> grind

end CC_342_01_3

namespace CC_342_1_1_a

structure Findings where
  p1 : Bool -- the person obtains, directly or indirectly, a computer service
  p2 : Bool -- the person acts fraudulently and without colour of right

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person obtains, directly or indirectly, a computer service" then x.p1 else
  if label = "the person acts fraudulently and without colour of right" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_a.statement =
      "Everyone who, fraudulently and without colour of right, obtains, directly or indirectly, any computer service commits a hybrid offence: on indictment, imprisonment for a term of not more than 10 years, or on summary conviction." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_a.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_a, lookup] <;> grind

end CC_342_1_1_a

namespace CC_342_1_1_b

structure Findings where
  p1 : Bool -- the person, by means of an electro-magnetic, acoustic, mechanical or other device, intercepts or causes to be intercepted, directly or indirectly, a function of a computer system
  p2 : Bool -- the person acts fraudulently and without colour of right

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person, by means of an electro-magnetic, acoustic, mechanical or other device, intercepts or causes to be intercepted, directly or indirectly, a function of a computer system" then x.p1 else
  if label = "the person acts fraudulently and without colour of right" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_b.statement =
      "Everyone who, fraudulently and without colour of right, by means of an electro-magnetic, acoustic, mechanical or other device, intercepts or causes to be intercepted, directly or indirectly, any function of a computer system commits a hybrid offence (indictment: not more than 10 years, as the s. 342.1(1) chapeau says)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_b.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_b, lookup] <;> grind

end CC_342_1_1_b

namespace CC_342_1_1_c

structure Findings where
  p1 : Bool -- the person uses or causes to be used, directly or indirectly, a computer system
  p2 : Bool -- the person intends to commit an offence under para. 342.1(1)(a) or (b), or under s. 430 in relation to computer data or a computer system
  p3 : Bool -- the person acts fraudulently and without colour of right

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person uses or causes to be used, directly or indirectly, a computer system" then x.p1 else
  if label = "the person intends to commit an offence under para. 342.1(1)(a) or (b), or under s. 430 in relation to computer data or a computer system" then x.p2 else
  if label = "the person acts fraudulently and without colour of right" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_c.statement =
      "Everyone who, fraudulently and without colour of right, uses or causes to be used, directly or indirectly, a computer system with intent to commit an offence under s. 342.1(1)(a) or (b) or under s. 430 (mischief) in relation to computer data or a computer system commits a hybrid offence (indictment: not more than 10 years)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_c.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_c, lookup] <;> grind

end CC_342_1_1_c

namespace CC_342_1_1_d

structure Findings where
  p1 : Bool -- the person uses, possesses, traffics in or permits another person to have access to a computer password
  p2 : Bool -- the password would enable a person to commit an offence under para. 342.1(1)(a), (b) or (c)
  p3 : Bool -- the person acts fraudulently and without colour of right

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person uses, possesses, traffics in or permits another person to have access to a computer password" then x.p1 else
  if label = "the password would enable a person to commit an offence under para. 342.1(1)(a), (b) or (c)" then x.p2 else
  if label = "the person acts fraudulently and without colour of right" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_d.statement =
      "Everyone who, fraudulently and without colour of right, uses, possesses, traffics in or permits another person to have access to a computer password that would enable a person to commit an offence under s. 342.1(1)(a), (b) or (c) commits a hybrid offence (indictment: not more than 10 years)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_d.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_1_d, lookup] <;> grind

end CC_342_1_1_d

namespace CC_342_1_2_CDATA

structure Findings where
  hasRepresentation : Bool
  hasSuitableForComputerProcessing : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CDATA.statement =
      "In s. 342.1, computer data means representations, including signs, signals or symbols, that are in a form suitable for processing in a computer system." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CDATA.kind with
    | .definition => (if x.hasRepresentation then x.hasSuitableForComputerProcessing else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CDATA.Findings) : Prop :=
  (x.hasRepresentation = true) ∧ (x.hasSuitableForComputerProcessing = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CDATA.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CDATA.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CDATA] <;> grind

end CC_342_1_2_CDATA

namespace CC_342_1_2_CPASS

structure Findings where
  hasComputerData : Bool
  hasEnablesComputerServiceOrSystemAccess : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CPASS.statement =
      "In s. 342.1, computer password means any computer data by which a computer service or computer system is capable of being obtained or used." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CPASS.kind with
    | .definition => (if x.hasComputerData then x.hasEnablesComputerServiceOrSystemAccess else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPASS.Findings) : Prop :=
  (x.hasComputerData = true) ∧ (x.hasEnablesComputerServiceOrSystemAccess = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPASS.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPASS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CPASS] <;> grind

end CC_342_1_2_CPASS

namespace CC_342_1_2_CPROG

structure Findings where
  hasComputerData : Bool
  hasExecutableInstructionsOrStatements : Bool
  hasDirectedFunction : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CPROG.statement =
      "In s. 342.1, computer program means computer data representing instructions or statements that, when executed in a computer system, causes the computer system to perform a function." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CPROG.kind with
    | .definition => (if (if x.hasComputerData then x.hasExecutableInstructionsOrStatements else false) then x.hasDirectedFunction else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPROG.Findings) : Prop :=
  (x.hasComputerData = true) ∧ (x.hasExecutableInstructionsOrStatements = true) ∧ (x.hasDirectedFunction = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPROG.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPROG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CPROG] <;> grind

end CC_342_1_2_CPROG

namespace CC_342_1_2_CSERV

structure Findings where
  hasProcessing : Bool
  hasStorage : Bool
  hasRetrieval : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CSERV.statement =
      "In s. 342.1, computer service includes data processing and the storage or retrieval of computer data (an inclusive definition)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CSERV.kind with
    | .definition => (if (if x.hasProcessing then true else x.hasStorage) then true else x.hasRetrieval)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSERV.Findings) : Prop :=
  ((x.hasProcessing = true) ∨ (x.hasStorage = true) ∨ (x.hasRetrieval = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSERV.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSERV.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CSERV] <;> grind

end CC_342_1_2_CSERV

namespace CC_342_1_2_CSYS

structure Findings where
  hasDeviceOrConnectedGroup : Bool
  hasContainsProgramsOrData : Bool
  hasPerformsLogicAndControl : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CSYS.statement =
      "In s. 342.1, computer system means a device, or a group of interconnected or related devices one or more of which, (a) contains computer programs or other computer data, and (b) by means of computer programs (i) performs logic and control and (ii) may perform any other function." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CSYS.kind with
    | .definition => (if (if x.hasDeviceOrConnectedGroup then x.hasContainsProgramsOrData else false) then x.hasPerformsLogicAndControl else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSYS.Findings) : Prop :=
  (x.hasDeviceOrConnectedGroup = true) ∧ (x.hasContainsProgramsOrData = true) ∧ (x.hasPerformsLogicAndControl = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSYS.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSYS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_CSYS] <;> grind

end CC_342_1_2_CSYS

namespace CC_342_1_2_EMAD

structure Findings where
  hasApparatus : Bool
  hasUsedOrCapableOfInterception : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_EMAD.statement =
      "In s. 342.1, electro-magnetic, acoustic, mechanical or other device means any device or apparatus that is used or is capable of being used to intercept any function of a computer system, but does not include a hearing aid used to correct subnormal hearing of the user to not better than normal hearing." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_EMAD.kind with
    | .definition => (if x.hasApparatus then x.hasUsedOrCapableOfInterception else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_EMAD.Findings) : Prop :=
  (x.hasApparatus = true) ∧ (x.hasUsedOrCapableOfInterception = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_EMAD.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_EMAD.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_EMAD] <;> grind

end CC_342_1_2_EMAD

namespace CC_342_1_2_FUNCTION

structure Findings where
  hasLogic : Bool
  hasControl : Bool
  hasArithmetic : Bool
  hasDeletion : Bool
  hasStorage : Bool
  hasRetrieval : Bool
  hasCommunication : Bool
  hasTelecommunication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_FUNCTION.statement =
      "In s. 342.1, function includes logic, control, arithmetic, deletion, storage and retrieval and communication or telecommunication to, from or within a computer system (an inclusive definition)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_FUNCTION.kind with
    | .definition => (if (if (if (if (if (if (if x.hasLogic then true else x.hasControl) then true else x.hasArithmetic) then true else x.hasDeletion) then true else x.hasStorage) then true else x.hasRetrieval) then true else x.hasCommunication) then true else x.hasTelecommunication)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_FUNCTION.Findings) : Prop :=
  ((x.hasLogic = true) ∨ (x.hasControl = true) ∨ (x.hasArithmetic = true) ∨ (x.hasDeletion = true) ∨ (x.hasStorage = true) ∨ (x.hasRetrieval = true) ∨ (x.hasCommunication = true) ∨ (x.hasTelecommunication = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_FUNCTION.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_FUNCTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_FUNCTION] <;> grind

end CC_342_1_2_FUNCTION

namespace CC_342_1_2_INTERCEPT

structure Findings where
  hasListenToFunction : Bool
  hasRecordFunction : Bool
  hasAcquireSubstanceMeaningOrPurport : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_INTERCEPT.statement =
      "In s. 342.1, intercept includes listen to or record a function of a computer system, or acquire the substance, meaning or purport thereof (an inclusive definition)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_INTERCEPT.kind with
    | .definition => (if (if x.hasListenToFunction then true else x.hasRecordFunction) then true else x.hasAcquireSubstanceMeaningOrPurport)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_INTERCEPT.Findings) : Prop :=
  ((x.hasListenToFunction = true) ∨ (x.hasRecordFunction = true) ∨ (x.hasAcquireSubstanceMeaningOrPurport = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_INTERCEPT.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_INTERCEPT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_INTERCEPT] <;> grind

end CC_342_1_2_INTERCEPT

namespace CC_342_1_2_TRAFFIC

structure Findings where
  hasComputerPassword : Bool
  hasListedTraffickingConduct : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_TRAFFIC.statement =
      "In s. 342.1, traffic means, in respect of a computer password, to sell, export from or import into Canada, distribute or deal with in any other way." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_TRAFFIC.kind with
    | .definition => (if x.hasComputerPassword then x.hasListedTraffickingConduct else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_TRAFFIC.Findings) : Prop :=
  (x.hasComputerPassword = true) ∧ (x.hasListedTraffickingConduct = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_TRAFFIC.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_TRAFFIC.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_1_2_TRAFFIC] <;> grind

end CC_342_1_2_TRAFFIC

namespace CC_342_2_1

structure Findings where
  p1 : Bool -- the person makes, possesses, sells, offers for sale, imports, obtains for use, distributes or makes available a device
  p2 : Bool -- the device is designed or adapted primarily to commit an offence under s. 342.1 or 430
  p3 : Bool -- the person knows that the device has been used or is intended to be used to commit such an offence
  p4 : Bool -- the person has no lawful excuse

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person makes, possesses, sells, offers for sale, imports, obtains for use, distributes or makes available a device" then x.p1 else
  if label = "the device is designed or adapted primarily to commit an offence under s. 342.1 or 430" then x.p2 else
  if label = "the person knows that the device has been used or is intended to be used to commit such an offence" then x.p3 else
  if label = "the person has no lawful excuse" then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_1.statement =
      "Every person who, without lawful excuse, makes, possesses, sells, offers for sale, imports, obtains for use, distributes or makes available a device designed or adapted primarily to commit an offence under s. 342.1 or s. 430, knowing that the device has been used or is intended to be used to commit such an offence, commits a hybrid offence: on indictment, imprisonment for a term of not more than two years (para. (a)), or on summary conviction (para. (b))." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_1.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_1, lookup] <;> grind

end CC_342_2_1

namespace CC_342_2_2

structure Findings where
  p1 : Bool -- the person is convicted of an offence under s. 342.2(1)
  p2 : Bool -- the device is one in relation to which the offence was committed or the possession of which constituted the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is convicted of an offence under s. 342.2(1)" then x.p1 else
  if label = "the device is one in relation to which the offence was committed or the possession of which constituted the offence" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_2.statement =
      "On a conviction under s. 342.2(1), in addition to any punishment imposed, any device in relation to which the offence was committed, or the possession of which constituted the offence, may be ordered forfeited to Her Majesty and disposed of as the Attorney General directs; subject to the limit in s. 342.2(3)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_2.kind with
    | .power => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_2, lookup] <;> grind

end CC_342_2_2

namespace CC_342_2_3

structure Findings where
  p1 : Bool -- the thing is the property of a person who was not a party to the offence under s. 342.2(1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the thing is the property of a person who was not a party to the offence under s. 342.2(1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_3.statement =
      "No order of forfeiture may be made under s. 342.2(2) in respect of any thing that is the property of a person who was not a party to the offence under s. 342.2(1)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_3.kind with
    | .prohibition => CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_3, lookup] <;> grind

end CC_342_2_3

namespace CC_342_2_4

structure Findings where
  hasComponent : Bool
  hasProgramUnder342_1 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_4.statement =
      "In s. 342.2, device includes (a) a component of a device and (b) a computer program within the meaning of s. 342.1(2) (an inclusive definition)." then
    match CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_4.kind with
    | .definition => (if x.hasComponent then true else x.hasProgramUnder342_1)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_4.Findings) : Prop :=
  ((x.hasComponent = true) ∨ (x.hasProgramUnder342_1 = true))

theorem correct (x : CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_4.Findings) :
    reference x ↔ CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.TheftDevicesMisappropriation.rule_CC_342_2_4] <;> grind

end CC_342_2_4

end CaLaw.Semantics.TheftDevicesMisappropriationMeaning

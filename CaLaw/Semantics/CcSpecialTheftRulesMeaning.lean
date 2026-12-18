import CaLaw.Rules.CcSpecialTheftRules

/-! cc-special-theft-rules. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcSpecialTheftRulesMeaning
open CaLaw.Rules

namespace CC_323_1

structure Findings where
  p1 : Bool -- The oysters and brood are in oyster beds, layings or fisheries that belong to the person.
  p2 : Bool -- The beds, layings or fisheries are sufficiently marked out or known as the person's property.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The oysters and brood are in oyster beds, layings or fisheries that belong to the person." then x.p1 else
  if label = "The beds, layings or fisheries are sufficiently marked out or known as the person's property." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_1.statement =
      "The owner is deemed to have a special property or interest in the oysters and oyster brood." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_1.kind with
    | .definition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_1, lookup] <;> grind

end CC_323_1

namespace CC_323_2

structure Findings where
  p1 : Bool -- The indictment describes the bed, laying or fishery by name or otherwise.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The indictment describes the bed, laying or fishery by name or otherwise." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_2.statement =
      "An indictment is sufficient if it describes an oyster bed, laying or fishery by name or otherwise, without specifying a particular territorial division." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_2.kind with
    | .applicationGate => CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_323_2, lookup] <;> grind

end CC_323_2

namespace CC_324

structure Findings where
  p1 : Bool -- At the time of the failure, the thing is under lawful seizure by a peace or public officer in the execution of official duties.
  p2 : Bool -- Law or agreement requires the bailee to produce and deliver it to that officer or another person entitled to it at the specified time and place or on demand.
  p3 : Bool -- The bailee fails to produce and deliver accordingly through a wilful act or omission.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "At the time of the failure, the thing is under lawful seizure by a peace or public officer in the execution of official duties." then x.p1 else
  if label = "Law or agreement requires the bailee to produce and deliver it to that officer or another person entitled to it at the specified time and place or on demand." then x.p2 else
  if label = "The bailee fails to produce and deliver accordingly through a wilful act or omission." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_324.statement =
      "A bailee steals a lawfully seized thing by wilfully failing to produce and deliver it in accordance with the obligation." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_324.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_324.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_324, lookup] <;> grind

end CC_324

namespace CC_324_EX

structure Findings where
  p1 : Bool -- The failure to produce and deliver does not result from a wilful act or omission by the bailee.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The failure to produce and deliver does not result from a wilful act or omission by the bailee." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_324_EX.statement =
      "The failure to produce and deliver is outside section 324 if it did not result from the bailee’s wilful act or omission." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_324_EX.kind with
    | .exemption => CaLaw.Rules.CcSpecialTheftRules.rule_CC_324_EX.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324_EX.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324_EX.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324_EX.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_324_EX, lookup] <;> grind

end CC_324_EX

namespace CC_325

structure Findings where
  p1 : Bool -- The goods or title documents are entrusted for sale or any other purpose.
  p2 : Bool -- The pledge or lien amount is at most the amount due at the pledge or lien plus the amount of any qualifying bill of exchange.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The goods or title documents are entrusted for sale or any other purpose." then x.p1 else
  if label = "The pledge or lien amount is at most the amount due at the pledge or lien plus the amount of any qualifying bill of exchange." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_325.statement =
      "The factor or agent commits no theft by pledging or giving a lien on the entrusted goods or title documents if the secured amount does not exceed the amount then due from the principal plus the amount of any bill of exchange accepted for or on behalf of the principal." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_325.kind with
    | .exemption => CaLaw.Rules.CcSpecialTheftRules.rule_CC_325.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_325.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_325.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_325.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_325, lookup] <;> grind

end CC_325

namespace CC_326_1_A

structure Findings where
  p1 : Bool -- fraudulently, maliciously, or without colour of right
  p2 : Bool -- The person abstracts, consumes or uses electricity or gas, or causes it to be wasted or diverted.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "fraudulently, maliciously, or without colour of right" then x.p1 else
  if label = "The person abstracts, consumes or uses electricity or gas, or causes it to be wasted or diverted." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_A.statement =
      "Abstracting, consuming or using electricity or gas, or causing it to be wasted or diverted, is theft when done fraudulently, maliciously or without colour of right." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_A.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_A, lookup] <;> grind

end CC_326_1_A

namespace CC_326_1_B

structure Findings where
  p1 : Bool -- fraudulently, maliciously, or without colour of right
  p2 : Bool -- The person uses a telecommunication facility or obtains a telecommunication service.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "fraudulently, maliciously, or without colour of right" then x.p1 else
  if label = "The person uses a telecommunication facility or obtains a telecommunication service." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_B.statement =
      "Using a telecommunication facility or obtaining a telecommunication service is theft when done fraudulently, maliciously or without colour of right." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_B.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_326_1_B, lookup] <;> grind

end CC_326_1_B

namespace CC_327_1

structure Findings where
  p1 : Bool -- No lawful excuse.
  p2 : Bool -- The person makes, possesses, sells, offers for sale, imports, obtains for use, distributes or makes available the device.
  p3 : Bool -- The device is designed or adapted primarily to use a telecommunication facility or obtain a telecommunication service without paying a lawful charge.
  p4 : Bool -- The person knows that the device has been used or is intended for that purpose.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "No lawful excuse." then x.p1 else
  if label = "The person makes, possesses, sells, offers for sale, imports, obtains for use, distributes or makes available the device." then x.p2 else
  if label = "The device is designed or adapted primarily to use a telecommunication facility or obtain a telecommunication service without paying a lawful charge." then x.p3 else
  if label = "The person knows that the device has been used or is intended for that purpose." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1.statement =
      "Without lawful excuse, dealing in a device by any listed act is a hybrid offence when the device is primarily designed or adapted for unpaid telecommunication use or service and the person knows it was used or is intended for that purpose." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1, lookup] <;> grind

end CC_327_1

namespace CC_327_1_A

structure Findings where
  p1 : Bool -- The subsection (1) offence is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The subsection (1) offence is prosecuted by indictment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_A.statement =
      "On the indictment route, imprisonment may be for up to two years." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_A.kind with
    | .penalty => CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_A, lookup] <;> grind

end CC_327_1_A

namespace CC_327_1_B

structure Findings where
  p1 : Bool -- The subsection (1) offence is prosecuted summarily.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The subsection (1) offence is prosecuted summarily." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_B.statement =
      "The subsection (1) offence is also punishable on summary conviction." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_B.kind with
    | .penalty => CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_1_B, lookup] <;> grind

end CC_327_1_B

namespace CC_327_2_FORFEIT

structure Findings where
  p1 : Bool -- Conviction under subsection 327(1) or paragraph 326(1)(b).
  p2 : Bool -- The offence was committed in relation to the device or possession of it constituted the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Conviction under subsection 327(1) or paragraph 326(1)(b)." then x.p1 else
  if label = "The offence was committed in relation to the device or possession of it constituted the offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_FORFEIT.statement =
      "A qualifying device may be ordered forfeited to the Crown in addition to any punishment imposed. For the commission limb, English connects the offence to the device, while French refers to the device by means of which it was committed. Both separately cover possession constituting the offence." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_FORFEIT.kind with
    | .power => CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_FORFEIT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_FORFEIT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_FORFEIT.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_FORFEIT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_FORFEIT, lookup] <;> grind

end CC_327_2_FORFEIT

namespace CC_327_2_DISPOSE

structure Findings where
  p1 : Bool -- The device has been ordered forfeited.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The device has been ordered forfeited." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_DISPOSE.statement =
      "The Attorney General may direct disposition of the forfeited device." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_DISPOSE.kind with
    | .power => CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_DISPOSE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_DISPOSE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_DISPOSE.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_DISPOSE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_2_DISPOSE, lookup] <;> grind

end CC_327_2_DISPOSE

namespace CC_327_3

structure Findings where
  p1 : Bool -- The subsection (1) offence was committed by means of the facilities or equipment.
  p2 : Bool -- A person providing a telecommunication service to the public owns them or they form part of that provider’s service or system.
  p3 : Bool -- That provider was not a party to the offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The subsection (1) offence was committed by means of the facilities or equipment." then x.p1 else
  if label = "A person providing a telecommunication service to the public owns them or they form part of that provider’s service or system." then x.p2 else
  if label = "That provider was not a party to the offence." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_3.statement =
      "The court cannot order forfeiture of the facilities or equipment used to commit a subsection (1) offence if they are owned by a person providing telecommunications service to the public or form part of that provider’s service or system. In either case the provider must not be a party to the offence." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_3.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_3, lookup] <;> grind

end CC_327_3

namespace CC_327_4

structure Findings where
  hasSection327 : Bool
  hasComponent : Bool
  hasComputerProgram : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_4.statement =
      "For section 327, device includes a component and a computer program within subsection 342.1(2)." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_4.kind with
    | .definition => (if x.hasSection327 then (if x.hasComponent then true else x.hasComputerProgram) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_4.Findings) : Prop :=
  (x.hasSection327 = true) ∧ ((x.hasComponent = true) ∨ (x.hasComputerProgram = true))

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_327_4] <;> grind

end CC_327_4

namespace CC_328

structure Findings where
  p1 : Bool -- The alleged theft is by owner from a person with special property or interest, by a person with special property or interest from owner, by lessee from reversioner, by one joint owner, tenant in common or partner from other interested persons, or by organizational representatives from the organization.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The alleged theft is by owner from a person with special property or interest, by a person with special property or interest from owner, by lessee from reversioner, by one joint owner, tenant in common or partner from other interested persons, or by organizational representatives from the organization." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_328.statement =
      "The listed relationships do not bar a theft conviction. The chapeau names circumstances rather than an overridden provision. The French text refers to an organizational agent in paragraph (e), where English refers to representatives." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_328.kind with
    | .applicationGate => CaLaw.Rules.CcSpecialTheftRules.rule_CC_328.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_328.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_328.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_328.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_328, lookup] <;> grind

end CC_328

namespace CC_330_1

structure Findings where
  p1 : Bool -- The receiver took the thing on terms requiring accounting or payment to the source or another person.
  p2 : Bool -- The receiver fraudulently fails to account or pay as required.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The receiver took the thing on terms requiring accounting or payment to the source or another person." then x.p1 else
  if label = "The receiver fraudulently fails to account or pay as required." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_1.statement =
      "A receiver commits theft by fraudulently failing to account for or pay the received thing, its proceeds or the relevant part as required by the terms of receipt." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_1.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_1, lookup] <;> grind

end CC_330_1

namespace CC_330_2

structure Findings where
  p1 : Bool -- Subsection (1) otherwise applies.
  p2 : Bool -- The terms require the thing, proceeds or part to be entered in a debtor-creditor account between the receiver and the person entitled to accounting or payment, who must rely solely on the receiver's debtor liability.
  p3 : Bool -- The receiver makes the proper entry for that thing, proceeds or part.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Subsection (1) otherwise applies." then x.p1 else
  if label = "The terms require the thing, proceeds or part to be entered in a debtor-creditor account between the receiver and the person entitled to accounting or payment, who must rely solely on the receiver's debtor liability." then x.p2 else
  if label = "The receiver makes the proper entry for that thing, proceeds or part." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_2.statement =
      "A proper debtor-creditor entry is sufficient accounting for the item entered and no fraudulent conversion of the item thereby accounted for is deemed to occur." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_2.kind with
    | .definition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_330_2, lookup] <;> grind

end CC_330_2

namespace CC_331

structure Findings where
  p1 : Bool -- The person is entrusted alone or jointly with a power of attorney to sell, mortgage, pledge or otherwise dispose of real or personal property.
  p2 : Bool -- The person fraudulently disposes of the property or a part, or fraudulently converts proceeds or a part to a purpose outside the entrustment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is entrusted alone or jointly with a power of attorney to sell, mortgage, pledge or otherwise dispose of real or personal property." then x.p1 else
  if label = "The person fraudulently disposes of the property or a part, or fraudulently converts proceeds or a part to a purpose outside the entrustment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_331.statement =
      "An entrusted attorney commits theft by fraudulently disposing of all or part of the property or fraudulently diverting all or part of the proceeds to a purpose outside the entrustment." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_331.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_331.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_331.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_331.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_331.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_331, lookup] <;> grind

end CC_331

namespace CC_332_1

structure Findings where
  p1 : Bool -- Alone or jointly, the person receives money, valuable security or a power of attorney to sell real or personal property.
  p2 : Bool -- The direction governs all or part of the money, or all or part of the proceeds of the security or property, and specifies a purpose or payee.
  p3 : Bool -- The person fraudulently departs from that purpose or payee and uses or pays the money, proceeds or a part.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Alone or jointly, the person receives money, valuable security or a power of attorney to sell real or personal property." then x.p1 else
  if label = "The direction governs all or part of the money, or all or part of the proceeds of the security or property, and specifies a purpose or payee." then x.p2 else
  if label = "The person fraudulently departs from that purpose or payee and uses or pays the money, proceeds or a part." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_1.statement =
      "A receiver commits theft by fraudulently applying the directed money or proceeds to another purpose or paying another person contrary to the direction." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_1.kind with
    | .prohibition => CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_1, lookup] <;> grind

end CC_332_1

namespace CC_332_2

structure Findings where
  p1 : Bool -- The receiver and transferor deal on terms under which all money paid to the receiver would, absent the direction, be properly accounted for in a debtor-creditor account between them.
  p2 : Bool -- The direction is not in writing.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The receiver and transferor deal on terms under which all money paid to the receiver would, absent the direction, be properly accounted for in a debtor-creditor account between them." then x.p1 else
  if label = "The direction is not in writing." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_2.statement =
      "Section 332 does not apply to the qualifying debtor-creditor arrangement unless the direction is in writing." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_2.kind with
    | .applicationGate => CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_332_2, lookup] <;> grind

end CC_332_2

namespace CC_333

structure Findings where
  p1 : Bool -- The person takes a specimen of ore or mineral for exploration or scientific investigation.
  p2 : Bool -- The land is unenclosed and is not occupied or worked as a mine, quarry or digging.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person takes a specimen of ore or mineral for exploration or scientific investigation." then x.p1 else
  if label = "The land is unenclosed and is not occupied or worked as a mine, quarry or digging." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSpecialTheftRules.rule_CC_333.statement =
      "Taking a specimen of ore or mineral for exploration or scientific investigation alone is not theft under these land conditions." then
    match CaLaw.Rules.CcSpecialTheftRules.rule_CC_333.kind with
    | .exemption => CaLaw.Rules.CcSpecialTheftRules.rule_CC_333.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_333.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_333.Findings) :
    reference x ↔ CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_333.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSpecialTheftRules.rule_CC_333, lookup] <;> grind

end CC_333

end CaLaw.Semantics.CcSpecialTheftRulesMeaning

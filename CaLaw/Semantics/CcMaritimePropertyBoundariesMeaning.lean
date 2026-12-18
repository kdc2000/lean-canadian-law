import CaLaw.Rules.CcMaritimePropertyBoundaries

/-! cc-maritime-property-boundaries. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning
open CaLaw.Rules

namespace CC_438_1_a

structure Findings where
  p1 : Bool -- The vessel is wrecked, stranded, abandoned or in distress.
  p2 : Bool -- The person intentionally prevents or impedes, or intentionally endeavours to prevent or impede, the saving of the vessel.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The vessel is wrecked, stranded, abandoned or in distress." then x.p1 else
  if label = "The person intentionally prevents or impedes, or intentionally endeavours to prevent or impede, the saving of the vessel." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_a.statement =
      "Intentionally preventing or impeding, or intentionally endeavouring to prevent or impede, the saving of a vessel that is wrecked, stranded, abandoned or in distress constitutes an offence." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_a.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_a, lookup] <;> grind

end CC_438_1_a

namespace CC_438_1_b

structure Findings where
  p1 : Bool -- The vessel is wrecked, stranded, abandoned or in distress.
  p2 : Bool -- A person attempts to save the vessel and the actor intentionally prevents or impedes them or intentionally endeavours to do so.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The vessel is wrecked, stranded, abandoned or in distress." then x.p1 else
  if label = "A person attempts to save the vessel and the actor intentionally prevents or impedes them or intentionally endeavours to do so." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_b.statement =
      "Intentionally preventing or impeding, or intentionally endeavouring to prevent or impede, a person attempting to save a vessel that is wrecked, stranded, abandoned or in distress constitutes an offence." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_b.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_b, lookup] <;> grind

end CC_438_1_b

namespace CC_438_1_INDICTABLE

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence in subsection 438(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence in subsection 438(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_INDICTABLE.statement =
      "On indictment, either branch of the subsection 438(1) offence is punishable by imprisonment for up to five years." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_INDICTABLE.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_INDICTABLE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_INDICTABLE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_INDICTABLE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_INDICTABLE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_INDICTABLE, lookup] <;> grind

end CC_438_1_INDICTABLE

namespace CC_438_1_SUMMARY

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence in subsection 438(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence in subsection 438(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_SUMMARY.statement =
      "Either branch of the subsection 438(1) offence is punishable on summary conviction if prosecuted summarily." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_SUMMARY.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_SUMMARY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_SUMMARY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_SUMMARY.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_SUMMARY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_1_SUMMARY, lookup] <;> grind

end CC_438_1_SUMMARY

namespace CC_438_2

structure Findings where
  p1 : Bool -- The object of the saving activity is wreck within section 2.
  p2 : Bool -- The actor wilfully prevents or impedes, or wilfully endeavours to prevent or impede, the saving of the wreck.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The object of the saving activity is wreck within section 2." then x.p1 else
  if label = "The actor wilfully prevents or impedes, or wilfully endeavours to prevent or impede, the saving of the wreck." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_2.statement =
      "Wilfully preventing or impeding, or wilfully endeavouring to prevent or impede, the saving of wreck is an offence punishable on summary conviction. Wreck takes its inclusive meaning from section 2." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_2.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_438_2, lookup] <;> grind

end CC_438_2

namespace CC_439_1

structure Findings where
  p1 : Bool -- The signal, buoy or other sea-mark is used for navigation.
  p2 : Bool -- The person makes a vessel or boat fast to that navigation mark.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The signal, buoy or other sea-mark is used for navigation." then x.p1 else
  if label = "The person makes a vessel or boat fast to that navigation mark." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_1.statement =
      "Making a vessel or boat fast to a signal, buoy or other sea-mark used for navigation is an offence punishable on summary conviction." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_1.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_1, lookup] <;> grind

end CC_439_1

namespace CC_439_2

structure Findings where
  p1 : Bool -- The signal, buoy or other sea-mark is used for navigation.
  p2 : Bool -- The person intentionally alters, removes or conceals that navigation mark.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The signal, buoy or other sea-mark is used for navigation." then x.p1 else
  if label = "The person intentionally alters, removes or conceals that navigation mark." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2.statement =
      "Intentionally altering, removing or concealing a signal, buoy or other sea-mark used for navigation constitutes an offence." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2, lookup] <;> grind

end CC_439_2

namespace CC_439_2_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the offence in subsection 439(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the offence in subsection 439(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_a.statement =
      "On indictment, the subsection 439(2) offence is punishable by imprisonment for up to ten years." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_a.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_a, lookup] <;> grind

end CC_439_2_a

namespace CC_439_2_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the offence in subsection 439(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the offence in subsection 439(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_b.statement =
      "The subsection 439(2) offence is punishable on summary conviction if prosecuted summarily." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_b.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_439_2_b, lookup] <;> grind

end CC_439_2_b

namespace CC_440

structure Findings where
  p1 : Bool -- The person knowingly removes stone, wood, earth or other material.
  p2 : Bool -- The material forms a natural bar necessary to the existence of a public harbour or a natural protection for that bar.
  p3 : Bool -- The removal takes place without the Minister of Transport’s written permission.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person knowingly removes stone, wood, earth or other material." then x.p1 else
  if label = "The material forms a natural bar necessary to the existence of a public harbour or a natural protection for that bar." then x.p2 else
  if label = "The removal takes place without the Minister of Transport’s written permission." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440.statement =
      "Knowingly removing material that forms a natural bar necessary to the existence of a public harbour or a natural protection for it constitutes an offence when the Minister of Transport has not given written permission." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440, lookup] <;> grind

end CC_440

namespace CC_440_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the section 440 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the section 440 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_a.statement =
      "On indictment, the section 440 offence is punishable by imprisonment for up to two years." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_a.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_a, lookup] <;> grind

end CC_440_a

namespace CC_440_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the section 440 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the section 440 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_b.statement =
      "The section 440 offence is punishable on summary conviction if prosecuted summarily." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_b.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_440_b, lookup] <;> grind

end CC_440_b

namespace CC_441_BUILDING

structure Findings where
  p1 : Bool -- The person intentionally pulls down, demolishes or removes all or part of a dwelling-house or other building in their possession or occupation.
  p2 : Bool -- The intentional conduct prejudices a mortgagee, a hypothecary creditor or an owner in the shared statutory scope.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person intentionally pulls down, demolishes or removes all or part of a dwelling-house or other building in their possession or occupation." then x.p1 else
  if label = "The intentional conduct prejudices a mortgagee, a hypothecary creditor or an owner in the shared statutory scope." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_BUILDING.statement =
      "Intentionally pulling down, demolishing or removing all or part of a dwelling-house or other building in the person’s possession or occupation, to the prejudice of a mortgagee, hypothecary creditor or owner, constitutes an offence. Dwelling-house has its section 2 meaning. French uses ‘créancier hypothécaire ou propriétaire’. Cases turning on a difference in the creditor language remain reserved." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_BUILDING.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_BUILDING.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_BUILDING.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_BUILDING.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_BUILDING.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_BUILDING, lookup] <;> grind

end CC_441_BUILDING

namespace CC_441_SEVERANCE

structure Findings where
  p1 : Bool -- The intentional conduct prejudices a mortgagee, a hypothecary creditor or an owner in the shared statutory scope.
  p2 : Bool -- The person intentionally severs a fixture from the freehold to which it is fixed or severs movable property from the immovable property to which it is permanently attached or joined in the shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The intentional conduct prejudices a mortgagee, a hypothecary creditor or an owner in the shared statutory scope." then x.p1 else
  if label = "The person intentionally severs a fixture from the freehold to which it is fixed or severs movable property from the immovable property to which it is permanently attached or joined in the shared case." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_SEVERANCE.statement =
      "Intentional severance to the prejudice of a mortgagee, hypothecary creditor or owner is an offence within this branch. English covers severing a fixture from the freehold to which it is fixed or severing movable property from the immovable property to which it is permanently attached or joined. French refers to a thing permanently fixed to or incorporated in the real property. Cases turning on these descriptions, the named creditor wording or a disputed possession or occupation requirement in the severance branch remain reserved." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_SEVERANCE.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_SEVERANCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_SEVERANCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_SEVERANCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_SEVERANCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_SEVERANCE, lookup] <;> grind

end CC_441_SEVERANCE

namespace CC_441_a

structure Findings where
  p1 : Bool -- The person is convicted on indictment of the section 441 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment of the section 441 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_a.statement =
      "On indictment, the section 441 offence is punishable by imprisonment for up to five years." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_a.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_a, lookup] <;> grind

end CC_441_a

namespace CC_441_b

structure Findings where
  p1 : Bool -- The person is convicted summarily of the section 441 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily of the section 441 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_b.statement =
      "The section 441 offence is punishable on summary conviction if prosecuted summarily." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_b.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_441_b, lookup] <;> grind

end CC_441_b

namespace CC_442

structure Findings where
  p1 : Bool -- An object is planted or set up as the boundary line or part of the boundary line of land.
  p2 : Bool -- The person wilfully pulls down, defaces, alters or removes that object.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An object is planted or set up as the boundary line or part of the boundary line of land." then x.p1 else
  if label = "The person wilfully pulls down, defaces, alters or removes that object." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_442.statement =
      "Wilfully pulling down, defacing, altering or removing an object planted or set up as the boundary line or part of the boundary line of land is an offence punishable on summary conviction." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_442.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_442.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_442.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_442.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_442.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_442, lookup] <;> grind

end CC_442

namespace CC_443_1_a

structure Findings where
  p1 : Bool -- The mark is lawfully placed to mark an international, provincial, county or municipal boundary.
  p2 : Bool -- The person intentionally pulls down, defaces, alters or removes that mark.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The mark is lawfully placed to mark an international, provincial, county or municipal boundary." then x.p1 else
  if label = "The person intentionally pulls down, defaces, alters or removes that mark." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_a.statement =
      "Intentionally pulling down, defacing, altering or removing a boundary mark lawfully placed to mark an international, provincial, county or municipal boundary constitutes an offence." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_a.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_a, lookup] <;> grind

end CC_443_1_a

namespace CC_443_1_b

structure Findings where
  p1 : Bool -- A land surveyor lawfully placed the mark to indicate a limit, boundary or angle of a concession, range, lot or parcel of land.
  p2 : Bool -- The person intentionally pulls down, defaces, alters or removes that mark.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A land surveyor lawfully placed the mark to indicate a limit, boundary or angle of a concession, range, lot or parcel of land." then x.p1 else
  if label = "The person intentionally pulls down, defaces, alters or removes that mark." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_b.statement =
      "Intentionally pulling down, defacing, altering or removing a boundary mark lawfully placed by a land surveyor to mark a limit, boundary or angle of a concession, range, lot or parcel of land constitutes an offence, subject to the surveyor protections in subsection (2)." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_b.kind with
    | .prohibition => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_b, lookup] <;> grind

end CC_443_1_b

namespace CC_443_1_INDICTABLE

structure Findings where
  p1 : Bool -- The person is convicted on indictment under subsection 443(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted on indictment under subsection 443(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_INDICTABLE.statement =
      "On indictment, either branch of the subsection 443(1) offence is punishable by imprisonment for up to five years." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_INDICTABLE.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_INDICTABLE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_INDICTABLE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_INDICTABLE.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_INDICTABLE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_INDICTABLE, lookup] <;> grind

end CC_443_1_INDICTABLE

namespace CC_443_1_SUMMARY

structure Findings where
  p1 : Bool -- The person is convicted summarily under subsection 443(1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted summarily under subsection 443(1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_SUMMARY.statement =
      "Either branch of the subsection 443(1) offence is punishable on summary conviction if prosecuted summarily." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_SUMMARY.kind with
    | .penalty => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_SUMMARY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_SUMMARY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_SUMMARY.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_SUMMARY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_1_SUMMARY, lookup] <;> grind

end CC_443_1_SUMMARY

namespace CC_443_2

structure Findings where
  p1 : Bool -- The person acts in their operations as a land surveyor.
  p2 : Bool -- The mark is a paragraph 443(1)(b) boundary mark lawfully placed by a land surveyor.
  p3 : Bool -- The circumstances satisfy paragraph 443(2)(a) or 443(2)(b).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts in their operations as a land surveyor." then x.p1 else
  if label = "The mark is a paragraph 443(1)(b) boundary mark lawfully placed by a land surveyor." then x.p2 else
  if label = "The circumstances satisfy paragraph 443(2)(a) or 443(2)(b)." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2.statement =
      "A land surveyor does not commit the subsection 443(1) offence when a paragraph 443(1)(b) mark is taken up in the surveyor’s operations and the circumstances satisfy paragraph (2)(a) or (b). Each route carries its own limits." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2.kind with
    | .saving => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2, lookup] <;> grind

end CC_443_2

namespace CC_443_2_a

structure Findings where
  p1 : Bool -- The person acts in their operations as a land surveyor.
  p2 : Bool -- The mark is a paragraph 443(1)(b) boundary mark lawfully placed by a land surveyor.
  p3 : Bool -- The surveyor takes up the mark when necessary.
  p4 : Bool -- In the common case, the surveyor carefully replaces the mark in its former position as it was before.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts in their operations as a land surveyor." then x.p1 else
  if label = "The mark is a paragraph 443(1)(b) boundary mark lawfully placed by a land surveyor." then x.p2 else
  if label = "The surveyor takes up the mark when necessary." then x.p3 else
  if label = "In the common case, the surveyor carefully replaces the mark in its former position as it was before." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_a.statement =
      "Apply the surveyor’s exclusion under subsection (2) if the surveyor takes up a paragraph 443(1)(b) mark when necessary in those operations and carefully restores it within the shared wording. English requires careful replacement ‘as it was before’; French specifies careful replacement in the former position. Cases turning on the form or extent of restoration are reserved." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_a.kind with
    | .applicationGate => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_a, lookup] <;> grind

end CC_443_2_a

namespace CC_443_2_b

structure Findings where
  p1 : Bool -- The person acts in their operations as a land surveyor.
  p2 : Bool -- The mark is a paragraph 443(1)(b) boundary mark lawfully placed by a land surveyor.
  p3 : Bool -- The surveyor takes up the mark while surveying for a highway or other work.
  p4 : Bool -- When completed, the highway or other work will make it impossible or impracticable for the mark to occupy its original position.
  p5 : Bool -- The surveyor establishes a permanent record sufficient to ascertain the original position in the clear shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person acts in their operations as a land surveyor." then x.p1 else
  if label = "The mark is a paragraph 443(1)(b) boundary mark lawfully placed by a land surveyor." then x.p2 else
  if label = "The surveyor takes up the mark while surveying for a highway or other work." then x.p3 else
  if label = "When completed, the highway or other work will make it impossible or impracticable for the mark to occupy its original position." then x.p4 else
  if label = "The surveyor establishes a permanent record sufficient to ascertain the original position in the clear shared case." then x.p5 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_b.statement =
      "Apply the surveyor’s exclusion if the paragraph 443(1)(b) mark is taken up while surveying for a highway or other work whose completion will make the original position impossible or impracticable, and the surveyor establishes a permanent record sufficient to ascertain that position. English says ‘permanent record’ and French ‘levé permanent’. A case turning on whether a record other than a survey is sufficient remains reserved." then
    match CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_b.kind with
    | .applicationGate => CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true) ∧ (x.p5 = true)

theorem correct (x : CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcMaritimePropertyBoundaries.rule_CC_443_2_b, lookup] <;> grind

end CC_443_2_b

end CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning

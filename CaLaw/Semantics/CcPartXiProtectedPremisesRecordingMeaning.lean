import CaLaw.Rules.CcPartXiProtectedPremisesRecording

/-! cc-part-xi-protected-premises-recording. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning
open CaLaw.Rules

namespace CC_431_OFFENCE

structure Findings where
  p1 : Bool -- The person connected with the premises, private accommodation or means of transport is internationally protected within section 2.
  p2 : Bool -- The person commits a violent attack on the specified premises, accommodation or means of transport.
  p3 : Bool -- The violent attack is likely to endanger that protected person’s life or liberty.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person connected with the premises, private accommodation or means of transport is internationally protected within section 2." then x.p1 else
  if label = "The person commits a violent attack on the specified premises, accommodation or means of transport." then x.p2 else
  if label = "The violent attack is likely to endanger that protected person’s life or liberty." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_OFFENCE.statement =
      "A violent attack on an internationally protected person’s official premises, private accommodation or means of transport is an offence if it is likely to endanger that person’s life or liberty. ‘Internationally protected person’ has the meaning in section 2. English says ‘such a person’ and French says ‘cette personne’. The record covers danger to the same qualifying person. A case involving danger to a different qualifying person is reserved." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_OFFENCE.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_OFFENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_OFFENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_OFFENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_OFFENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_OFFENCE, lookup] <;> grind

end CC_431_OFFENCE

namespace CC_431_PENALTY

structure Findings where
  p1 : Bool -- The person commits the section 431 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the section 431 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_PENALTY.statement =
      "The section 431 offence is indictable and carries a maximum of fourteen years’ imprisonment." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_PENALTY.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_PENALTY, lookup] <;> grind

end CC_431_PENALTY

namespace CC_431_dot_1_OFFENCE

structure Findings where
  p1 : Bool -- The person connected with the premises, private accommodation or means of transport is a member of United Nations personnel or associated personnel within section 2.
  p2 : Bool -- The person commits a violent attack on the specified premises, accommodation or means of transport.
  p3 : Bool -- The violent attack is likely to endanger that protected person’s life or liberty.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person connected with the premises, private accommodation or means of transport is a member of United Nations personnel or associated personnel within section 2." then x.p1 else
  if label = "The person commits a violent attack on the specified premises, accommodation or means of transport." then x.p2 else
  if label = "The violent attack is likely to endanger that protected person’s life or liberty." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_OFFENCE.statement =
      "A violent attack on the official premises, private accommodation or means of transport of a member of United Nations personnel or associated personnel is an offence if it is likely to endanger that member’s life or liberty. These two personnel classes take their meanings from section 2. English says ‘such a person’ and French says ‘cette personne’. The record covers danger to the same qualifying member. A case involving danger to a different qualifying member is reserved." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_OFFENCE.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_OFFENCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_OFFENCE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_OFFENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_OFFENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_OFFENCE, lookup] <;> grind

end CC_431_dot_1_OFFENCE

namespace CC_431_dot_1_PENALTY

structure Findings where
  p1 : Bool -- The person commits the section 431.1 offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the section 431.1 offence." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_PENALTY.statement =
      "The section 431.1 offence is indictable and carries a maximum of fourteen years’ imprisonment." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_PENALTY.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_1_PENALTY, lookup] <;> grind

end CC_431_dot_1_PENALTY

namespace CC_431_dot_2_1_DEVICE

structure Findings where
  p1 : Bool -- The definition is used for section 431.2.
  p2 : Bool -- The item meets either statutory device category and the designated design or capability standard.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 431.2." then x.p1 else
  if label = "The item meets either statutory device category and the designated design or capability standard." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_DEVICE.statement =
      "For section 431.2, the first device category is an explosive or incendiary weapon or device designed to cause, or capable of causing, death, serious bodily injury or substantial material damage. The alternative is a weapon or device meeting the same design or capability standard through the effects of a hazardous agent or material described in paragraph (b)." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_DEVICE.kind with
    | .definition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_DEVICE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_DEVICE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_DEVICE.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_DEVICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_DEVICE, lookup] <;> grind

end CC_431_dot_2_1_DEVICE

namespace CC_431_dot_2_1_INFRASTRUCTURE

structure Findings where
  p1 : Bool -- The definition is used for section 431.2.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 431.2." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_INFRASTRUCTURE.statement =
      "For section 431.2, an infrastructure facility is a publicly or privately owned facility providing or distributing services for public benefit. The listed service categories are illustrative." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_INFRASTRUCTURE.kind with
    | .definition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_INFRASTRUCTURE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_INFRASTRUCTURE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_INFRASTRUCTURE.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_INFRASTRUCTURE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_INFRASTRUCTURE, lookup] <;> grind

end CC_431_dot_2_1_INFRASTRUCTURE

namespace CC_431_dot_2_1_MILITARY

structure Findings where
  p1 : Bool -- The definition is used for section 431.2.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 431.2." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_MILITARY.statement =
      "For section 431.2, military forces of a state are armed forces organized, trained and equipped by the state in accordance with its law for the primary purpose of national defence or security, and persons supporting those forces under their formal command, control and responsibility." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_MILITARY.kind with
    | .definition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_MILITARY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_MILITARY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_MILITARY.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_MILITARY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_MILITARY, lookup] <;> grind

end CC_431_dot_2_1_MILITARY

namespace CC_431_dot_2_1_PUBLIC_USE

structure Findings where
  p1 : Bool -- The definition is used for section 431.2.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 431.2." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_USE.statement =
      "For section 431.2, a place of public use encompasses the parts of land, a building, street, waterway or other location open or accessible to members of the public continuously, periodically or occasionally. The statute’s examples remain subject to this public-access criterion." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_USE.kind with
    | .definition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_USE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_USE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_USE.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_USE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_USE, lookup] <;> grind

end CC_431_dot_2_1_PUBLIC_USE

namespace CC_431_dot_2_1_PUBLIC_TRANSPORT

structure Findings where
  p1 : Bool -- The definition is used for section 431.2.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The definition is used for section 431.2." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_TRANSPORT.statement =
      "For section 431.2, a public transportation system is a publicly or privately owned facility, conveyance or other thing used for publicly available services transporting persons or cargo." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_TRANSPORT.kind with
    | .definition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_TRANSPORT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_TRANSPORT.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_TRANSPORT.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_TRANSPORT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_1_PUBLIC_TRANSPORT, lookup] <;> grind

end CC_431_dot_2_1_PUBLIC_TRANSPORT

namespace CC_431_dot_2_2_HARM

structure Findings where
  p1 : Bool -- The actor engages in one of the acts named in subsection 431.2(2) involving a device within subsection (1).
  p2 : Bool -- The act involves a place of public use, a government or public facility within section 2, a public transportation system or an infrastructure facility, within the shared scope of the two texts.
  p3 : Bool -- The actor intends to cause death or serious bodily injury.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The actor engages in one of the acts named in subsection 431.2(2) involving a device within subsection (1)." then x.p1 else
  if label = "The act involves a place of public use, a government or public facility within section 2, a public transportation system or an infrastructure facility, within the shared scope of the two texts." then x.p2 else
  if label = "The actor intends to cause death or serious bodily injury." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_HARM.statement =
      "The conduct specified in subsection 431.2(2), involving a statutory device and the named place or facility classes, is an offence on intent to cause death or serious bodily injury. English expressly says ‘public transportation system’ and names several directional relationships to the protected places. French says ‘système de transport’ in subsection (2) and ‘dans ou contre’, while subsection (1) defines the public transportation term. A case turning on the location or directional wording is reserved." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_HARM.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_HARM.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_HARM.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_HARM.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_HARM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_HARM, lookup] <;> grind

end CC_431_dot_2_2_HARM

namespace CC_431_dot_2_2_DESTRUCTION

structure Findings where
  p1 : Bool -- The actor engages in one of the acts named in subsection 431.2(2) involving a device within subsection (1).
  p2 : Bool -- The act involves a place of public use, a government or public facility within section 2, a public transportation system or an infrastructure facility, within the shared scope of the two texts.
  p3 : Bool -- The actor intends extensive destruction of the relevant place, facility or system of a kind resulting in or likely to result in major economic loss. A case turning on whether the destruction must have occurred remains reserved.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The actor engages in one of the acts named in subsection 431.2(2) involving a device within subsection (1)." then x.p1 else
  if label = "The act involves a place of public use, a government or public facility within section 2, a public transportation system or an infrastructure facility, within the shared scope of the two texts." then x.p2 else
  if label = "The actor intends extensive destruction of the relevant place, facility or system of a kind resulting in or likely to result in major economic loss. A case turning on whether the destruction must have occurred remains reserved." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_DESTRUCTION.statement =
      "The other route through subsection 431.2(2) requires the specified conduct involving a statutory device and a named place or facility class, with intent to cause extensive destruction of a kind resulting in or likely to result in major economic loss. This loss qualification applies to the destruction-intent route. Cases involving unrealized destruction that turn on whether completion is necessary are reserved. The transportation and locative wording reservations also apply." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_DESTRUCTION.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_DESTRUCTION.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_DESTRUCTION.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_DESTRUCTION.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_DESTRUCTION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_DESTRUCTION, lookup] <;> grind

end CC_431_dot_2_2_DESTRUCTION

namespace CC_431_dot_2_2_PENALTY

structure Findings where
  p1 : Bool -- The person commits the offence under subsection 431.2(2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the offence under subsection 431.2(2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_PENALTY.statement =
      "Both section 431.2(2) routes constitute an indictable offence punishable by imprisonment up to life." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_PENALTY.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_2_PENALTY, lookup] <;> grind

end CC_431_dot_2_2_PENALTY

namespace CC_431_dot_2_3_ARMED_CONFLICT

structure Findings where
  p1 : Bool -- An act or omission is committed during an armed conflict.
  p2 : Bool -- At the time and place of its commission, the act or omission accords with the customary or conventional international law applicable to that conflict.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An act or omission is committed during an armed conflict." then x.p1 else
  if label = "At the time and place of its commission, the act or omission accords with the customary or conventional international law applicable to that conflict." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_ARMED_CONFLICT.statement =
      "Subsection 431.2(2) does not apply to an act or omission during armed conflict that conforms at its time and place to the customary or conventional international law applicable to that conflict." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_ARMED_CONFLICT.kind with
    | .applicationGate => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_ARMED_CONFLICT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_ARMED_CONFLICT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_ARMED_CONFLICT.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_ARMED_CONFLICT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_ARMED_CONFLICT, lookup] <;> grind

end CC_431_dot_2_3_ARMED_CONFLICT

namespace CC_431_dot_2_3_OFFICIAL_DUTIES

structure Findings where
  p1 : Bool -- Military forces of a state undertake the activity in the exercise of their official duties.
  p2 : Bool -- The activity is governed by other rules of international law to the extent at issue.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Military forces of a state undertake the activity in the exercise of their official duties." then x.p1 else
  if label = "The activity is governed by other rules of international law to the extent at issue." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_OFFICIAL_DUTIES.statement =
      "Subsection 431.2(2) does not apply to activities undertaken by military forces of a state in the exercise of their official duties to the extent those activities are governed by other international-law rules." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_OFFICIAL_DUTIES.kind with
    | .applicationGate => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_OFFICIAL_DUTIES.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_OFFICIAL_DUTIES.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_OFFICIAL_DUTIES.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_OFFICIAL_DUTIES.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_431_dot_2_3_OFFICIAL_DUTIES, lookup] <;> grind

end CC_431_dot_2_3_OFFICIAL_DUTIES

namespace CC_432_1

structure Findings where
  p1 : Bool -- The person records in a movie theatre a performance of a cinematographic work within Copyright Act section 2, or its soundtrack, in the shared theatre-projection case.
  p2 : Bool -- The theatre manager did not consent to the recording.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person records in a movie theatre a performance of a cinematographic work within Copyright Act section 2, or its soundtrack, in the shared theatre-projection case." then x.p1 else
  if label = "The theatre manager did not consent to the recording." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1.statement =
      "It is an offence to record in a movie theatre a performance of a cinematographic work within Copyright Act section 2, or its soundtrack, without the theatre manager’s consent. English locates the recording in the theatre. French describes the recorded work as projected in a theatre. The shared case covers recording that projection or its soundtrack in the theatre. A case turning on recording from outside the theatre is reserved." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1, lookup] <;> grind

end CC_432_1

namespace CC_432_1_a

structure Findings where
  p1 : Bool -- The person commits the subsection 432(1) offence and is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the subsection 432(1) offence and is prosecuted by indictment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_a.statement =
      "On indictment, the subsection 432(1) offence is punishable by imprisonment up to two years." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_a.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_a, lookup] <;> grind

end CC_432_1_a

namespace CC_432_1_b

structure Findings where
  p1 : Bool -- The person commits the subsection 432(1) offence and is prosecuted summarily.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the subsection 432(1) offence and is prosecuted summarily." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_b.statement =
      "The subsection 432(1) offence may be prosecuted as an offence punishable on summary conviction." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_b.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_1_b, lookup] <;> grind

end CC_432_1_b

namespace CC_432_2

structure Findings where
  p1 : Bool -- The person records in a movie theatre a performance of a cinematographic work within Copyright Act section 2, or its soundtrack, in the shared theatre-projection case.
  p2 : Bool -- The theatre manager did not consent to the recording.
  p3 : Bool -- The person records for the purpose of sale, rental or other commercial distribution of a copy of the cinematographic work.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person records in a movie theatre a performance of a cinematographic work within Copyright Act section 2, or its soundtrack, in the shared theatre-projection case." then x.p1 else
  if label = "The theatre manager did not consent to the recording." then x.p2 else
  if label = "The person records for the purpose of sale, rental or other commercial distribution of a copy of the cinematographic work." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2.statement =
      "Recording a qualifying in-theatre performance or its soundtrack without the theatre manager’s consent is an offence under subsection 432(2) when done with the purpose of sale, rental or other commercial distribution of a copy of the cinematographic work. English locates the recording in the theatre. French describes the work as projected in a theatre. A case turning on recording from outside the theatre is reserved here as well." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2, lookup] <;> grind

end CC_432_2

namespace CC_432_2_a

structure Findings where
  p1 : Bool -- The person commits the subsection 432(2) offence and is prosecuted by indictment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the subsection 432(2) offence and is prosecuted by indictment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_a.statement =
      "On indictment, the subsection 432(2) offence is punishable by imprisonment up to five years." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_a.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_a, lookup] <;> grind

end CC_432_2_a

namespace CC_432_2_b

structure Findings where
  p1 : Bool -- The person commits the subsection 432(2) offence and is prosecuted summarily.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person commits the subsection 432(2) offence and is prosecuted summarily." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_b.statement =
      "The subsection 432(2) offence may be prosecuted as an offence punishable on summary conviction." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_b.kind with
    | .penalty => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_2_b, lookup] <;> grind

end CC_432_2_b

namespace CC_432_3_FORFEITURE

structure Findings where
  p1 : Bool -- A person is convicted of a section 432 offence.
  p2 : Bool -- The thing was used in the commission of that offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A person is convicted of a section 432 offence." then x.p1 else
  if label = "The thing was used in the commission of that offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_FORFEITURE.statement =
      "In addition to any punishment, the court may order forfeiture of a thing used in the offence to the Crown in right of the province. English refers to the province where proceedings are taken and French to the province where the prosecution was instituted. A transferred proceeding that turns on the difference is reserved. Subsection (4) limits the order where a non-party owns the thing." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_FORFEITURE.kind with
    | .power => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_FORFEITURE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_FORFEITURE.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_FORFEITURE.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_FORFEITURE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_FORFEITURE, lookup] <;> grind

end CC_432_3_FORFEITURE

namespace CC_432_3_DISPOSAL

structure Findings where
  p1 : Bool -- The thing is forfeited under subsection 432(3).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The thing is forfeited under subsection 432(3)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_DISPOSAL.statement =
      "Direct the disposal of a thing after its forfeiture under subsection 432(3). The forfeited thing may be disposed of as directed." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_DISPOSAL.kind with
    | .power => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_DISPOSAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_DISPOSAL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_DISPOSAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_DISPOSAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_3_DISPOSAL, lookup] <;> grind

end CC_432_3_DISPOSAL

namespace CC_432_4

structure Findings where
  p1 : Bool -- The thing is owned by a person who is not a party to the offence in the clear shared case.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The thing is owned by a person who is not a party to the offence in the clear shared case." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_4.statement =
      "Do not order forfeiture under subsection 432(3) of property owned by a non-party to the offence. English uses ‘not a party to the offence’ and French uses ‘n’a pas participé à l’infraction’. A dispute turning on participation versus legal party status is reserved." then
    match CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_4.kind with
    | .prohibition => CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcPartXiProtectedPremisesRecording.rule_CC_432_4, lookup] <;> grind

end CC_432_4

end CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning

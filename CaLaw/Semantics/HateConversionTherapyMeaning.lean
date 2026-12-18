import CaLaw.Rules.HateConversionTherapy

/-! cc-hate-conversion-therapy. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.HateConversionTherapyMeaning
open CaLaw.Rules

namespace CC_318_1

structure Findings where
  p1 : Bool -- the person advocates or promotes genocide

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person advocates or promotes genocide" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_318_1.statement =
      "Advocating or promoting genocide is an indictable offence punishable by imprisonment for a term of not more than five years. Any mental element beyond the statutory text lives in case law and is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_318_1.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_318_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_318_1, lookup] <;> grind

end CC_318_1

namespace CC_318_2

structure Findings where
  hasIdentifiableGroup : Bool
  hasDestructionIntent : Bool
  hasKilling : Bool
  hasImposedDestructiveConditions : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_318_2.statement =
      "For section 318, genocide means killing members of an identifiable group, or deliberately inflicting on the group conditions of life calculated to bring about its physical destruction, committed with intent to destroy the group in whole or in part." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_318_2.kind with
    | .definition => (if (if x.hasIdentifiableGroup then x.hasDestructionIntent else false) then (if x.hasKilling then true else x.hasImposedDestructiveConditions) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_2.Findings) : Prop :=
  (x.hasIdentifiableGroup = true) ∧ (x.hasDestructionIntent = true) ∧ ((x.hasKilling = true) ∨ (x.hasImposedDestructiveConditions = true))

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_2.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_318_2] <;> grind

end CC_318_2

namespace CC_318_3

structure Findings where
  p1 : Bool -- the Attorney General has not consented to instituting the proceeding

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the Attorney General has not consented to instituting the proceeding" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_318_3.statement =
      "No proceeding may be instituted under section 318 without the consent of the Attorney General (defined in s. 2, outside this block). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_318_3.kind with
    | .applicationGate => CaLaw.Rules.HateConversionTherapy.rule_CC_318_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_3.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_318_3, lookup] <;> grind

end CC_318_3

namespace CC_318_4

structure Findings where
  hasPublicSection : Bool
  hasListedCharacteristic : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_318_4.statement =
      "For section 318, identifiable group means any section of the public distinguished by colour, race, religion, national or ethnic origin, age, sex, sexual orientation, gender identity or expression, or mental or physical disability." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_318_4.kind with
    | .definition => (if x.hasPublicSection then x.hasListedCharacteristic else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_4.Findings) : Prop :=
  (x.hasPublicSection = true) ∧ (x.hasListedCharacteristic = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_4.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_318_4] <;> grind

end CC_318_4

namespace CC_319_1

structure Findings where
  p1 : Bool -- the person communicates statements in a public place
  p2 : Bool -- the communication incites hatred against an identifiable group
  p3 : Bool -- such incitement is likely to lead to a breach of the peace

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person communicates statements in a public place" then x.p1 else
  if label = "the communication incites hatred against an identifiable group" then x.p2 else
  if label = "such incitement is likely to lead to a breach of the peace" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_1.statement =
      "Public incitement of hatred against an identifiable group, where likely to lead to a breach of the peace, is a hybrid offence punishable on indictment by up to two years imprisonment or on summary conviction (s. 787(1) penalty outside this block). Breach of the peace and case-law mental elements are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_1.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_319_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_1, lookup] <;> grind

end CC_319_1

namespace CC_319_2

structure Findings where
  p1 : Bool -- the person communicates statements other than in private conversation
  p2 : Bool -- the person wilfully promotes hatred against an identifiable group

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person communicates statements other than in private conversation" then x.p1 else
  if label = "the person wilfully promotes hatred against an identifiable group" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_2.statement =
      "Wilfully promoting hatred against an identifiable group by communicating statements, other than in private conversation, is a hybrid offence punishable on indictment by up to two years imprisonment or on summary conviction (s. 787(1) penalty outside this block). Private conversation and wilfully (case-law mental element) are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_2.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_319_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_2, lookup] <;> grind

end CC_319_2

namespace CC_319_2_1

structure Findings where
  p1 : Bool -- the person communicates statements other than in private conversation
  p2 : Bool -- the person wilfully promotes antisemitism by condoning, denying or downplaying the Holocaust

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person communicates statements other than in private conversation" then x.p1 else
  if label = "the person wilfully promotes antisemitism by condoning, denying or downplaying the Holocaust" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_1.statement =
      "Wilfully promoting antisemitism by condoning, denying or downplaying the Holocaust through communicating statements, other than in private conversation, is a hybrid offence punishable on indictment by up to two years imprisonment or on summary conviction (s. 787(1) penalty outside this block). Antisemitism, private conversation, and wilfully are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_1.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_1, lookup] <;> grind

end CC_319_2_1

namespace CC_319_2_2

structure Findings where
  p1 : Bool -- the person wilfully promotes hatred against an identifiable group
  p2 : Bool -- the person displays the symbol in a public place
  p3 : Bool -- the symbol is (a) principally used by, or principally associated with, a listed entity under s. 83.01(1), (b) the Nazi Hakenkreuz, the Nazi double Sig-Rune (SS bolts), or a noose, or (c) a symbol so nearly resembling one in (a) or (b) that it is likely to be one

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person wilfully promotes hatred against an identifiable group" then x.p1 else
  if label = "the person displays the symbol in a public place" then x.p2 else
  if label = "the symbol is (a) principally used by, or principally associated with, a listed entity under s. 83.01(1), (b) the Nazi Hakenkreuz, the Nazi double Sig-Rune (SS bolts), or a noose, or (c) a symbol so nearly resembling one in (a) or (b) that it is likely to be one" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_2.statement =
      "Wilfully promoting hatred against an identifiable group by displaying in a public place a symbol principally used by, or principally associated with, a listed entity (s. 83.01(1), outside this block), the Nazi Hakenkreuz, the Nazi double Sig-Rune (SS bolts), a noose, or a closely resembling symbol is an offence (punishment in s. 319(2.3)). Wilfully is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_2.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_2, lookup] <;> grind

end CC_319_2_2

namespace CC_319_2_3

structure Findings where
  p1 : Bool -- the person commits an offence under subsection 319(2.2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under subsection 319(2.2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_3.statement =
      "A person who commits an offence under subsection 319(2.2) is guilty of an indictable offence liable to imprisonment for up to two years, or an offence punishable on summary conviction (s. 787(1) penalty outside this block). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_3.kind with
    | .penalty => CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_2_3, lookup] <;> grind

end CC_319_2_3

namespace CC_319_3_a

structure Findings where
  p1 : Bool -- the accused establishes that the statements communicated were true

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused establishes that the statements communicated were true" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_a.statement =
      "No person shall be convicted under subsection 319(2) if the person establishes that the statements communicated were true. Paragraph 319(3)(b) is repealed (2026, c. 15, s. 4). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_a.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_a, lookup] <;> grind

end CC_319_3_a

namespace CC_319_3_c

structure Findings where
  p1 : Bool -- the statements were relevant to a subject of public interest
  p2 : Bool -- the discussion of that subject was for the public benefit
  p3 : Bool -- on reasonable grounds the person believed the statements to be true

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the statements were relevant to a subject of public interest" then x.p1 else
  if label = "the discussion of that subject was for the public benefit" then x.p2 else
  if label = "on reasonable grounds the person believed the statements to be true" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_c.statement =
      "No person shall be convicted under subsection 319(2) if the statements were relevant to a subject of public interest whose discussion was for the public benefit and the person believed them true on reasonable grounds. Public interest, public benefit, and reasonable grounds are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_c.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_c, lookup] <;> grind

end CC_319_3_c

namespace CC_319_3_d

structure Findings where
  p1 : Bool -- the person acted in good faith
  p2 : Bool -- the person intended to point out, for the purpose of removal, matters producing or tending to produce feelings of hatred toward an identifiable group in Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acted in good faith" then x.p1 else
  if label = "the person intended to point out, for the purpose of removal, matters producing or tending to produce feelings of hatred toward an identifiable group in Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_d.statement =
      "No person shall be convicted under subsection 319(2) if, in good faith, the person intended to point out, for the purpose of removal, matters producing or tending to produce feelings of hatred toward an identifiable group in Canada. Good faith is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_d.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_d.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_d, lookup] <;> grind

end CC_319_3_d

namespace CC_319_3_1_a

structure Findings where
  p1 : Bool -- the accused establishes that the statements communicated were true

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the accused establishes that the statements communicated were true" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_a.statement =
      "No person shall be convicted under subsection 319(2.1) if they establish that the statements communicated were true. Paragraph 319(3.1)(b) is repealed (2026, c. 15, s. 4). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_a.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_a, lookup] <;> grind

end CC_319_3_1_a

namespace CC_319_3_1_c

structure Findings where
  p1 : Bool -- the statements were relevant to a subject of public interest
  p2 : Bool -- the discussion of that subject was for the public benefit
  p3 : Bool -- on reasonable grounds they believed the statements to be true

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the statements were relevant to a subject of public interest" then x.p1 else
  if label = "the discussion of that subject was for the public benefit" then x.p2 else
  if label = "on reasonable grounds they believed the statements to be true" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_c.statement =
      "No person shall be convicted under subsection 319(2.1) if the statements were relevant to a subject of public interest whose discussion was for the public benefit and they believed them true on reasonable grounds. Public interest, public benefit, and reasonable grounds are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_c.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_c, lookup] <;> grind

end CC_319_3_1_c

namespace CC_319_3_1_d

structure Findings where
  p1 : Bool -- the person acted in good faith
  p2 : Bool -- the person intended to point out, for the purpose of removal, matters producing or tending to produce feelings of antisemitism toward Jews

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acted in good faith" then x.p1 else
  if label = "the person intended to point out, for the purpose of removal, matters producing or tending to produce feelings of antisemitism toward Jews" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_d.statement =
      "No person shall be convicted under subsection 319(2.1) if, in good faith, they intended to point out, for the purpose of removal, matters producing or tending to produce feelings of antisemitism toward Jews. Good faith and antisemitism are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_d.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_1_d, lookup] <;> grind

end CC_319_3_1_d

namespace CC_319_3_2_a

structure Findings where
  p1 : Bool -- the display of the symbol was for a legitimate purpose, including a legitimate purpose related to journalism, education or art
  p2 : Bool -- the purpose is not contrary to the public interest

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the display of the symbol was for a legitimate purpose, including a legitimate purpose related to journalism, education or art" then x.p1 else
  if label = "the purpose is not contrary to the public interest" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_a.statement =
      "No person shall be convicted under subsection 319(2.2) if the display of the symbol was for a legitimate purpose, including one related to journalism, education or art, that is not contrary to the public interest. Legitimate purpose and public interest are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_a.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_a, lookup] <;> grind

end CC_319_3_2_a

namespace CC_319_3_2_b

structure Findings where
  p1 : Bool -- the display of the symbol was in good faith
  p2 : Bool -- the display was intended to point out, for the purpose of removal, matters producing or tending to produce feelings of hatred toward an identifiable group in Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the display of the symbol was in good faith" then x.p1 else
  if label = "the display was intended to point out, for the purpose of removal, matters producing or tending to produce feelings of hatred toward an identifiable group in Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_b.statement =
      "No person shall be convicted under subsection 319(2.2) if, in good faith, the display of the symbol was intended to point out, for the purpose of removal, matters producing or tending to produce feelings of hatred toward an identifiable group in Canada. Good faith is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_b.kind with
    | .exemption => CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_3_2_b, lookup] <;> grind

end CC_319_3_2_b

namespace CC_319_4

structure Findings where
  p1 : Bool -- a person is convicted of an offence under subsection 319(1), (2), (2.1) or (2.2) or section 318
  p2 : Bool -- the thing is one by means of or in relation to which the offence was committed

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a person is convicted of an offence under subsection 319(1), (2), (2.1) or (2.2) or section 318" then x.p1 else
  if label = "the thing is one by means of or in relation to which the offence was committed" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_4.statement =
      "On conviction of an offence under subsection 319(1), (2), (2.1) or (2.2) or section 318, the presiding provincial court judge or judge may order anything by means of or in relation to which the offence was committed forfeited to His Majesty in right of the province of conviction, in addition to any other punishment, for disposal as the Attorney General directs (provincial court judge and Attorney General defined in s. 2, outside this block). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_4.kind with
    | .power => CaLaw.Rules.HateConversionTherapy.rule_CC_319_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_4.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_4, lookup] <;> grind

end CC_319_4

namespace CC_319_5

structure Findings where
  hasCoveredOffence : Bool
  hasSeizureOfCommunicationFacility : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_5.statement =
      "Subsections 199(6) and (7) (exemption from seizure of communication facilities, outside this block) apply, with any modifications that the circumstances require, to subsections 319(1), (2), (2.1) and (2.2) and section 318." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_5.kind with
    | .applicationGate => (if x.hasCoveredOffence then x.hasSeizureOfCommunicationFacility else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_5.Findings) : Prop :=
  (x.hasCoveredOffence = true) ∧ (x.hasSeizureOfCommunicationFacility = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_5.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_5] <;> grind

end CC_319_5

namespace CC_319_6

structure Findings where
  hasCommunication : Bool
  hasMereDiscreditHumiliationHurtOrOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_6.statement =
      "For greater certainty, communicating a statement does not incite or promote hatred for section 319 solely because it discredits, humiliates, hurts or offends." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_6.kind with
    | .definition => (if x.hasCommunication then x.hasMereDiscreditHumiliationHurtOrOffence else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6.Findings) : Prop :=
  (x.hasCommunication = true) ∧ (x.hasMereDiscreditHumiliationHurtOrOffence = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_6] <;> grind

end CC_319_6

namespace CC_319_6_1

structure Findings where
  p1 : Bool -- the Attorney General has not consented to instituting the proceeding

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the Attorney General has not consented to instituting the proceeding" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_6_1.statement =
      "No proceeding for an offence under subsection 319(2), (2.1) or (2.2) shall be instituted without the consent of the Attorney General (defined in s. 2, outside this block). Section 319(1) requires no Attorney General consent. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_6_1.kind with
    | .applicationGate => CaLaw.Rules.HateConversionTherapy.rule_CC_319_6_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_6_1, lookup] <;> grind

end CC_319_6_1

namespace CC_319_7_COMM

structure Findings where
  hasTelephone : Bool
  hasBroadcast : Bool
  hasOtherAudibleOrVisibleMeans : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_COMM.statement =
      "For section 319, communicating includes communicating by telephone, broadcasting or other audible or visible means." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_COMM.kind with
    | .definition => (if (if x.hasTelephone then true else x.hasBroadcast) then true else x.hasOtherAudibleOrVisibleMeans)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_COMM.Findings) : Prop :=
  ((x.hasTelephone = true) ∨ (x.hasBroadcast = true) ∨ (x.hasOtherAudibleOrVisibleMeans = true))

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_COMM.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_COMM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_COMM] <;> grind

end CC_319_7_COMM

namespace CC_319_7_HATRED

structure Findings where
  hasIntenseExtreme : Bool
  hasVilificationAndDetestation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_HATRED.statement =
      "For section 319, hatred means an emotion of an intense and extreme nature that is clearly associated with vilification and detestation." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_HATRED.kind with
    | .definition => (if x.hasIntenseExtreme then x.hasVilificationAndDetestation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HATRED.Findings) : Prop :=
  (x.hasIntenseExtreme = true) ∧ (x.hasVilificationAndDetestation = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HATRED.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HATRED.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_HATRED] <;> grind

end CC_319_7_HATRED

namespace CC_319_7_HOL

structure Findings where
  hasPlannedDeliberateStatePersecution : Bool
  hasTargetedJews : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_HOL.statement =
      "For section 319, Holocaust means the planned and deliberate state-sponsored persecution and annihilation of European Jewry by the Nazis and their collaborators from 1933 to 1945." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_HOL.kind with
    | .definition => (if x.hasPlannedDeliberateStatePersecution then x.hasTargetedJews else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HOL.Findings) : Prop :=
  (x.hasPlannedDeliberateStatePersecution = true) ∧ (x.hasTargetedJews = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HOL.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HOL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_HOL] <;> grind

end CC_319_7_HOL

namespace CC_319_7_IG

structure Findings where
  hasSection319 : Bool
  hasGroupUnder318 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_IG.statement =
      "For section 319, identifiable group has the same meaning as in section 318." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_IG.kind with
    | .definition => (if x.hasSection319 then x.hasGroupUnder318 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_IG.Findings) : Prop :=
  (x.hasSection319 = true) ∧ (x.hasGroupUnder318 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_IG.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_IG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_IG] <;> grind

end CC_319_7_IG

namespace CC_319_7_PUB

structure Findings where
  hasPublicAccess : Bool
  hasRight : Bool
  hasInvitation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_PUB.statement =
      "For section 319, public place includes any place to which the public have access as of right or by invitation, express or implied." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_PUB.kind with
    | .definition => (if x.hasPublicAccess then (if x.hasRight then true else x.hasInvitation) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_PUB.Findings) : Prop :=
  (x.hasPublicAccess = true) ∧ ((x.hasRight = true) ∨ (x.hasInvitation = true))

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_PUB.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_PUB.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_PUB] <;> grind

end CC_319_7_PUB

namespace CC_319_7_STMT

structure Findings where
  hasSpoken : Bool
  hasWritten : Bool
  hasRecorded : Bool
  hasGesturesOrVisibleRepresentation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_STMT.statement =
      "For section 319, statements includes words spoken or written or recorded electronically or electro-magnetically or otherwise, and gestures, signs or other visible representations." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_STMT.kind with
    | .definition => (if (if (if x.hasSpoken then true else x.hasWritten) then true else x.hasRecorded) then true else x.hasGesturesOrVisibleRepresentation)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_STMT.Findings) : Prop :=
  ((x.hasSpoken = true) ∨ (x.hasWritten = true) ∨ (x.hasRecorded = true) ∨ (x.hasGesturesOrVisibleRepresentation = true))

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_STMT.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_STMT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_319_7_STMT] <;> grind

end CC_319_7_STMT

namespace CC_320_1

structure Findings where
  p1 : Bool -- the judge is satisfied by information on oath
  p2 : Bool -- there are reasonable grounds for believing that a publication is hate propaganda
  p3 : Bool -- copies of the publication are kept for sale or distribution in premises within the jurisdiction of the court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge is satisfied by information on oath" then x.p1 else
  if label = "there are reasonable grounds for believing that a publication is hate propaganda" then x.p2 else
  if label = "copies of the publication are kept for sale or distribution in premises within the jurisdiction of the court" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1.statement =
      "A judge satisfied by information on oath that there are reasonable grounds to believe that a publication kept for sale or distribution in premises within the court's jurisdiction is hate propaganda shall issue a warrant under hand authorizing seizure of the copies. Reasonable grounds is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1.kind with
    | .duty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1, lookup] <;> grind

end CC_320_1

namespace CC_320_2

structure Findings where
  p1 : Bool -- a warrant has been issued under subsection 320(1)
  p2 : Bool -- within seven days of the issue of the warrant

def lookup (x : Findings) (label : String) : Bool :=
  if label = "a warrant has been issued under subsection 320(1)" then x.p1 else
  if label = "within seven days of the issue of the warrant" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_2.statement =
      "Within seven days of issuing a warrant under subsection 320(1), the judge shall issue a summons to the occupier of the premises requiring appearance before the court to show cause why the seized matter should not be forfeited to Her Majesty. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_2.kind with
    | .duty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_2.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_2, lookup] <;> grind

end CC_320_2

namespace CC_320_3

structure Findings where
  p1 : Bool -- matter has been seized under subsection 320(1) and is alleged to be hate propaganda

def lookup (x : Findings) (label : String) : Bool :=
  if label = "matter has been seized under subsection 320(1) and is alleged to be hate propaganda" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_3.statement =
      "The owner and the author of matter seized under subsection 320(1) and alleged to be hate propaganda may appear and be represented in the proceedings to oppose a forfeiture order. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_3.kind with
    | .permission => CaLaw.Rules.HateConversionTherapy.rule_CC_320_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_3.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_3, lookup] <;> grind

end CC_320_3

namespace CC_320_4

structure Findings where
  p1 : Bool -- the court is satisfied that the publication referred to in subsection 320(1) is hate propaganda

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court is satisfied that the publication referred to in subsection 320(1) is hate propaganda" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_4.statement =
      "If satisfied that the publication referred to in subsection 320(1) is hate propaganda, the court shall order the matter forfeited to Her Majesty in right of the province in which the proceedings take place, for disposal as the Attorney General may direct. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_4.kind with
    | .duty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_4.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_4, lookup] <;> grind

end CC_320_4

namespace CC_320_5

structure Findings where
  p1 : Bool -- the court is not satisfied that the publication referred to in subsection 320(1) is hate propaganda

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court is not satisfied that the publication referred to in subsection 320(1) is hate propaganda" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_5.statement =
      "If not satisfied that the publication referred to in subsection 320(1) is hate propaganda, the court shall order the matter restored to the person from whom it was seized forthwith after the time for final appeal has expired. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_5.kind with
    | .duty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_5.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_5, lookup] <;> grind

end CC_320_5

namespace CC_320_6

structure Findings where
  p1 : Bool -- an order has been made under subsection 320(4) or (5)
  p2 : Bool -- the appellant appeared in the proceedings
  p3 : Bool -- the ground of appeal involves (a) a question of law alone, (b) a question of fact alone, or (c) a question of mixed law and fact

def lookup (x : Findings) (label : String) : Bool :=
  if label = "an order has been made under subsection 320(4) or (5)" then x.p1 else
  if label = "the appellant appeared in the proceedings" then x.p2 else
  if label = "the ground of appeal involves (a) a question of law alone, (b) a question of fact alone, or (c) a question of mixed law and fact" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_6.statement =
      "Any person who appeared in the proceedings may appeal an order under subsection 320(4) or (5) on a question of law alone, fact alone, or mixed law and fact, deemed treated as an appeal against conviction or acquittal on a question of law alone under Part XXI, with sections 673 to 696 (outside this block) applying with modifications. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_6.kind with
    | .permission => CaLaw.Rules.HateConversionTherapy.rule_CC_320_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_6.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_6, lookup] <;> grind

end CC_320_6

namespace CC_320_7

structure Findings where
  p1 : Bool -- the Attorney General has not consented to instituting the proceeding

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the Attorney General has not consented to instituting the proceeding" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_7.statement =
      "No proceeding under section 320 shall be instituted without the consent of the Attorney General (defined in s. 2, outside this block). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_7.kind with
    | .applicationGate => CaLaw.Rules.HateConversionTherapy.rule_CC_320_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_7.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_7, lookup] <;> grind

end CC_320_7

namespace CC_320_8_COURT

structure Findings where
  hasListedCourt : Bool
  hasCorrespondingProvince : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_COURT.statement =
      "For section 320, court means the Court of Quebec (QC), Superior Court of Justice (ON), Court of Queen's Bench (NB, MB, SK, AB), Supreme Court (NS, BC, PE, NL, YT, NT), and Nunavut Court of Justice (NU). Paragraphs (c) and (c.1) are repealed." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_COURT.kind with
    | .definition => (if x.hasListedCourt then x.hasCorrespondingProvince else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_COURT.Findings) : Prop :=
  (x.hasListedCourt = true) ∧ (x.hasCorrespondingProvince = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_COURT] <;> grind

end CC_320_8_COURT

namespace CC_320_8_GEN

structure Findings where
  hasSection320 : Bool
  hasGenocideUnder318 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_GEN.statement =
      "For section 320, genocide has the same meaning as in section 318." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_GEN.kind with
    | .definition => (if x.hasSection320 then x.hasGenocideUnder318 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_GEN.Findings) : Prop :=
  (x.hasSection320 = true) ∧ (x.hasGenocideUnder318 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_GEN.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_GEN.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_GEN] <;> grind

end CC_320_8_GEN

namespace CC_320_8_HP

structure Findings where
  hasWritingOrSignOrRepresentation : Bool
  hasAdvocatesGenocide : Bool
  hasCommunicatesCoveredStatement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_HP.statement =
      "For section 320, hate propaganda means any writing, sign or visible representation that advocates or promotes genocide or whose communication by any person would constitute an offence under section 319." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_HP.kind with
    | .definition => (if x.hasWritingOrSignOrRepresentation then (if x.hasAdvocatesGenocide then true else x.hasCommunicatesCoveredStatement) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_HP.Findings) : Prop :=
  (x.hasWritingOrSignOrRepresentation = true) ∧ ((x.hasAdvocatesGenocide = true) ∨ (x.hasCommunicatesCoveredStatement = true))

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_HP.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_HP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_HP] <;> grind

end CC_320_8_HP

namespace CC_320_8_JUDGE

structure Findings where
  hasJudge : Bool
  hasMemberOfListedCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_JUDGE.statement =
      "For section 320, judge means a judge of a court." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_JUDGE.kind with
    | .definition => (if x.hasJudge then x.hasMemberOfListedCourt else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_JUDGE.Findings) : Prop :=
  (x.hasJudge = true) ∧ (x.hasMemberOfListedCourt = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_JUDGE.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_JUDGE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_8_JUDGE] <;> grind

end CC_320_8_JUDGE

namespace CC_320_1_1

structure Findings where
  p1 : Bool -- the judge is satisfied by information on oath
  p2 : Bool -- there are reasonable grounds to believe material is hate propaganda under s. 320(8) or computer data under s. 342.1(2) making hate propaganda available
  p3 : Bool -- the material is stored on and made available to the public through a computer system under s. 342.1(2) within the jurisdiction of the court

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge is satisfied by information on oath" then x.p1 else
  if label = "there are reasonable grounds to believe material is hate propaganda under s. 320(8) or computer data under s. 342.1(2) making hate propaganda available" then x.p2 else
  if label = "the material is stored on and made available to the public through a computer system under s. 342.1(2) within the jurisdiction of the court" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_1.statement =
      "If satisfied by information on oath of reasonable grounds to believe publicly available hate propaganda (s. 320(8)) or computer data making it available (s. 342.1(2), outside this block) is stored on a computer system (s. 342.1(2)) within the court's jurisdiction, a judge may order the custodian to provide an electronic copy of the material to the court, stop storing/making it available, and provide information to identify and locate the poster. Reasonable grounds is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_1.kind with
    | .power => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_1, lookup] <;> grind

end CC_320_1_1

namespace CC_320_1_2_A

structure Findings where
  p1 : Bool -- the judge has received the information referred to in paragraph 320.1(1)(c)
  p2 : Bool -- within a reasonable time after receiving that information

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the judge has received the information referred to in paragraph 320.1(1)(c)" then x.p1 else
  if label = "within a reasonable time after receiving that information" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_A.statement =
      "Within a reasonable time after receiving the identifying and locating information under paragraph 320.1(1)(c), the judge shall cause notice to be given to the person who posted the material, giving an opportunity to appear, be represented, and show cause why the material should not be deleted. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_A.kind with
    | .duty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_A, lookup] <;> grind

end CC_320_1_2_A

namespace CC_320_1_2_B

structure Findings where
  p1 : Bool -- the person who posted the material cannot be identified or located, or does not reside in Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person who posted the material cannot be identified or located, or does not reside in Canada" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_B.statement =
      "If the person who posted the material cannot be identified or located or does not reside in Canada, the judge may order the custodian of the computer system to post the text of the notice at the prior storage location until the time set for appearance. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_B.kind with
    | .power => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_2_B, lookup] <;> grind

end CC_320_1_2_B

namespace CC_320_1_3

structure Findings where
  hasPoster : Bool
  hasAppearanceOrRepresentation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_3.statement =
      "The person who posted the material may appear and be represented in the proceedings to oppose the making of a deletion order under subsection 320.1(5)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_3.kind with
    | .permission => (if x.hasPoster then x.hasAppearanceOrRepresentation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_3.Findings) : Prop :=
  (x.hasPoster = true) ∧ (x.hasAppearanceOrRepresentation = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_3] <;> grind

end CC_320_1_3

namespace CC_320_1_4

structure Findings where
  p1 : Bool -- the person who posted the material does not appear for the proceedings

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person who posted the material does not appear for the proceedings" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_4.statement =
      "If the person who posted the material does not appear for the proceedings, the court may proceed ex parte to hear and determine the proceedings in their absence as fully and effectually as if they had appeared. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_4.kind with
    | .power => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_4, lookup] <;> grind

end CC_320_1_4

namespace CC_320_1_5

structure Findings where
  p1 : Bool -- the court is satisfied on a balance of probabilities
  p2 : Bool -- the material is available to the public
  p3 : Bool -- the material is hate propaganda under s. 320(8) or computer data under s. 342.1(2) that makes hate propaganda available

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court is satisfied on a balance of probabilities" then x.p1 else
  if label = "the material is available to the public" then x.p2 else
  if label = "the material is hate propaganda under s. 320(8) or computer data under s. 342.1(2) that makes hate propaganda available" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_5.statement =
      "If satisfied on a balance of probabilities that the material is available to the public and is hate propaganda (s. 320(8)) or computer data (s. 342.1(2)) making hate propaganda available, the court may order the custodian to delete the material. Balance of probabilities is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_5.kind with
    | .power => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_5, lookup] <;> grind

end CC_320_1_5

namespace CC_320_1_6

structure Findings where
  p1 : Bool -- the court makes an order for the deletion of the material under subsection 320.1(5)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court makes an order for the deletion of the material under subsection 320.1(5)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_6.statement =
      "When the court makes an order for the deletion of the material under subsection 320.1(5), it may order the destruction of the electronic copy in the court's possession. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_6.kind with
    | .power => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_6.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_6, lookup] <;> grind

end CC_320_1_6

namespace CC_320_1_7

structure Findings where
  p1 : Bool -- the court is not satisfied that the material is available to the public and is hate propaganda under s. 320(8) or computer data under s. 342.1(2) making hate propaganda available

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the court is not satisfied that the material is available to the public and is hate propaganda under s. 320(8) or computer data under s. 342.1(2) making hate propaganda available" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_7.statement =
      "If not satisfied that the material is publicly available hate propaganda (s. 320(8)) or computer data (s. 342.1(2)) making it available, the court shall order the electronic copy returned to the custodian and terminate the order under paragraph 320.1(1)(b). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_7.kind with
    | .duty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_7.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_7, lookup] <;> grind

end CC_320_1_7

namespace CC_320_1_8

structure Findings where
  hasOnlineProceeding : Bool
  hasIncorporated320Rules : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_8.statement =
      "Subsections 320(6) to (8) (appeals, Attorney General consent, and definitions) apply, with any modifications that the circumstances require, to section 320.1." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_8.kind with
    | .applicationGate => (if x.hasOnlineProceeding then x.hasIncorporated320Rules else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_8.Findings) : Prop :=
  (x.hasOnlineProceeding = true) ∧ (x.hasIncorporated320Rules = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_8.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_8] <;> grind

end CC_320_1_8

namespace CC_320_1_9

structure Findings where
  p1 : Bool -- the time for final appeal has not yet expired

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the time for final appeal has not yet expired" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_9.statement =
      "No order made under subsections 320.1(5) to (7) takes effect until the time for final appeal has expired. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_9.kind with
    | .applicationGate => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_9.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_9.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1_9, lookup] <;> grind

end CC_320_1_9

namespace CC_320_1001_1

structure Findings where
  p1 : Bool -- the person commits an included offence under the Criminal Code or any other Act of Parliament
  p2 : Bool -- the commission of the included offence is motivated by hatred based on race, national or ethnic origin, language, colour, religion, sex, age, mental or physical disability, sexual orientation, or gender identity or expression

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an included offence under the Criminal Code or any other Act of Parliament" then x.p1 else
  if label = "the commission of the included offence is motivated by hatred based on race, national or ethnic origin, language, colour, religion, sex, age, mental or physical disability, sexual orientation, or gender identity or expression" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_1.statement =
      "Committing an offence under the Criminal Code or any other Act of Parliament (the 'included offence') motivated by hatred based on race, national or ethnic origin, language, colour, religion, sex, age, mental or physical disability, sexual orientation, or gender identity or expression is a hybrid offence punishable on indictment under subsection 320.1001(5) or on summary conviction (s. 787(1) penalty outside this block). Cross-Act included offences and case-law mental elements are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_1.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_1.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_1, lookup] <;> grind

end CC_320_1001_1

namespace CC_320_1001_2

structure Findings where
  hasHateMotivationInquiry : Bool
  hasHatredUnder319 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_2.statement =
      "For section 320.1001, hatred has the same meaning as in subsection 319(7)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_2.kind with
    | .definition => (if x.hasHateMotivationInquiry then x.hasHatredUnder319 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_2.Findings) : Prop :=
  (x.hasHateMotivationInquiry = true) ∧ (x.hasHatredUnder319 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_2.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_2] <;> grind

end CC_320_1001_2

namespace CC_320_1001_3

structure Findings where
  hasFederalOffence : Bool
  hasMereOffenceOrDiscredit : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_3.statement =
      "For greater certainty, committing an offence under the Criminal Code or another Act of Parliament is not motivated by hatred based on any factor in subsection 320.1001(1) solely because it discredits, humiliates, hurts or offends." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_3.kind with
    | .definition => (if x.hasFederalOffence then x.hasMereOffenceOrDiscredit else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_3.Findings) : Prop :=
  (x.hasFederalOffence = true) ∧ (x.hasMereOffenceOrDiscredit = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_3.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_3] <;> grind

end CC_320_1001_3

namespace CC_320_1001_4

structure Findings where
  p1 : Bool -- the included offence may be prosecuted only by way of summary conviction proceedings

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the included offence may be prosecuted only by way of summary conviction proceedings" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_4.statement =
      "No proceedings shall be commenced under subsection 320.1001(1) by way of indictment if the included offence may be prosecuted only by way of summary conviction proceedings. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_4.kind with
    | .applicationGate => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_4.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_4, lookup] <;> grind

end CC_320_1001_4

namespace CC_320_1001_5_a

structure Findings where
  p1 : Bool -- the person is found guilty of an indictable offence under subsection 320.1001(1)
  p2 : Bool -- the maximum term of imprisonment for the included offence is two years or more but less than five years

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is found guilty of an indictable offence under subsection 320.1001(1)" then x.p1 else
  if label = "the maximum term of imprisonment for the included offence is two years or more but less than five years" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_a.statement =
      "A person found guilty of an indictable offence under subsection 320.1001(1) is liable to imprisonment for not more than five years if the included offence's maximum term of imprisonment is two years or more but less than five years (French: 'de deux ans à cinq ans moins un jour'). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_a.kind with
    | .penalty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_a.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_a.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_a, lookup] <;> grind

end CC_320_1001_5_a

namespace CC_320_1001_5_b

structure Findings where
  p1 : Bool -- the person is found guilty of an indictable offence under subsection 320.1001(1)
  p2 : Bool -- the maximum term of imprisonment for the included offence is five years or more but less than 10 years

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is found guilty of an indictable offence under subsection 320.1001(1)" then x.p1 else
  if label = "the maximum term of imprisonment for the included offence is five years or more but less than 10 years" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_b.statement =
      "A person found guilty of an indictable offence under subsection 320.1001(1) is liable to imprisonment for not more than 10 years if the included offence's maximum term of imprisonment is five years or more but less than 10 years (French: 'de cinq ans à dix ans moins un jour'). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_b.kind with
    | .penalty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_b.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_b.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_b, lookup] <;> grind

end CC_320_1001_5_b

namespace CC_320_1001_5_c

structure Findings where
  p1 : Bool -- the person is found guilty of an indictable offence under subsection 320.1001(1)
  p2 : Bool -- the maximum term of imprisonment for the included offence is 10 years or more but less than 14 years

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is found guilty of an indictable offence under subsection 320.1001(1)" then x.p1 else
  if label = "the maximum term of imprisonment for the included offence is 10 years or more but less than 14 years" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_c.statement =
      "A person found guilty of an indictable offence under subsection 320.1001(1) is liable to imprisonment for not more than 14 years if the included offence's maximum term of imprisonment is 10 years or more but less than 14 years (French: 'de dix ans à quatorze ans moins un jour'). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_c.kind with
    | .penalty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_c.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_c, lookup] <;> grind

end CC_320_1001_5_c

namespace CC_320_1001_5_d

structure Findings where
  p1 : Bool -- the person is found guilty of an indictable offence under subsection 320.1001(1)
  p2 : Bool -- the maximum term of imprisonment for the included offence is 14 years or more and up to imprisonment for life

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is found guilty of an indictable offence under subsection 320.1001(1)" then x.p1 else
  if label = "the maximum term of imprisonment for the included offence is 14 years or more and up to imprisonment for life" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_d.statement =
      "A person found guilty of an indictable offence under subsection 320.1001(1) is liable to imprisonment for life if the included offence's maximum term of imprisonment is 14 years or more and up to imprisonment for life (French: 'de quatorze ans à la perpétuité'). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_d.kind with
    | .penalty => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_d.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_d.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_5_d, lookup] <;> grind

end CC_320_1001_5_d

namespace CC_320_1001_6

structure Findings where
  p1 : Bool -- the provision of the Criminal Code or other Act of Parliament would have been applicable in relation to the included offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the provision of the Criminal Code or other Act of Parliament would have been applicable in relation to the included offence" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_6.statement =
      "Subject to paragraphs 320.1001(1)(a) and (b) and subsections 320.1001(4) and (5), any provision of the Criminal Code or another Act of Parliament (including procedure, orders or consequences) applicable to the included offence applies to an offence under subsection 320.1001(1). The subsection (5) target is encoded across paragraphs 320.1001(5)(a) to (d). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_6.kind with
    | .applicationGate => CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_6.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_6.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_1001_6, lookup] <;> grind

end CC_320_1001_6

namespace CC_320_101

structure Findings where
  hasPracticeTreatmentOrService : Bool
  hasProhibitedChangeOrSuppressionAim : Bool
  hasExcludedExploration : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_101.statement =
      "For sections 320.102 to 320.104, conversion therapy means a practice, treatment or service designed to change a person's sexual orientation to heterosexual, change gender identity to cisgender, change gender expression to conform to sex assigned at birth, repress or reduce non-heterosexual attraction or sexual behaviour, repress a person's non-cisgender gender identity, or repress or reduce gender expression that does not conform to the sex assigned at birth; for greater certainty, it excludes practices, treatments or services relating to exploring or developing an integrated personal identity (such as gender transition) not based on preferring one sexual orientation, gender identity or gender expression over another." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_101.kind with
    | .definition => (if (if x.hasPracticeTreatmentOrService then x.hasProhibitedChangeOrSuppressionAim else false) then (!x.hasExcludedExploration) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_101.Findings) : Prop :=
  (x.hasPracticeTreatmentOrService = true) ∧ (x.hasProhibitedChangeOrSuppressionAim = true) ∧ ¬ (x.hasExcludedExploration = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_101.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_101.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_101] <;> grind

end CC_320_101

namespace CC_320_102

structure Findings where
  p1 : Bool -- the person knowingly causes another person to undergo conversion therapy, including by providing conversion therapy to that other person

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knowingly causes another person to undergo conversion therapy, including by providing conversion therapy to that other person" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_102.statement =
      "Knowingly causing another person to undergo conversion therapy (including by providing it) is a hybrid offence punishable on indictment by up to five years imprisonment or on summary conviction (s. 787(1) penalty outside this block). Knowingly is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_102.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_320_102.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_102.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_102.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_102.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_102, lookup] <;> grind

end CC_320_102

namespace CC_320_103

structure Findings where
  p1 : Bool -- the person knowingly promotes or advertises conversion therapy

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knowingly promotes or advertises conversion therapy" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_103.statement =
      "Knowingly promoting or advertising conversion therapy is a hybrid offence punishable on indictment by up to two years imprisonment or on summary conviction (s. 787(1) penalty outside this block). Knowingly is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_103.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_320_103.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_103.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_103.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_103.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_103, lookup] <;> grind

end CC_320_103

namespace CC_320_104

structure Findings where
  p1 : Bool -- the person receives a financial or other material benefit
  p2 : Bool -- the person knows that the benefit is obtained or derived directly or indirectly from the provision of conversion therapy

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person receives a financial or other material benefit" then x.p1 else
  if label = "the person knows that the benefit is obtained or derived directly or indirectly from the provision of conversion therapy" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.HateConversionTherapy.rule_CC_320_104.statement =
      "Receiving a financial or other material benefit knowing that it is obtained or derived directly or indirectly from the provision of conversion therapy is a hybrid offence punishable on indictment by up to two years imprisonment or on summary conviction (s. 787(1) penalty outside this block). Knowing is a named gap. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.HateConversionTherapy.rule_CC_320_104.kind with
    | .prohibition => CaLaw.Rules.HateConversionTherapy.rule_CC_320_104.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_104.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_104.Findings) :
    reference x ↔ CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_104.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.HateConversionTherapy.rule_CC_320_104, lookup] <;> grind

end CC_320_104

end CaLaw.Semantics.HateConversionTherapyMeaning

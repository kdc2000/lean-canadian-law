import CaLaw.Rules.ForgeryDocuments

/-! cc-forgery-documents. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.ForgeryDocumentsMeaning
open CaLaw.Rules

namespace CC_366_1_A

structure Findings where
  p1 : Bool -- the maker knows the document is false
  p2 : Bool -- the maker intends use or action on it as genuine to anyone's prejudice, whether within Canada or not

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the maker knows the document is false" then x.p1 else
  if label = "the maker intends use or action on it as genuine to anyone's prejudice, whether within Canada or not" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_A.statement =
      "Forgery is committed by making a false document, knowing it to be false, with intent that it be used or acted on in any way as genuine to anyone's prejudice. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_A, lookup] <;> grind

end CC_366_1_A

namespace CC_366_1_B

structure Findings where
  p1 : Bool -- the maker knows the document is false
  p2 : Bool -- the maker intends to induce a person by belief that the document is genuine to do or refrain from doing anything, whether within Canada or not

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the maker knows the document is false" then x.p1 else
  if label = "the maker intends to induce a person by belief that the document is genuine to do or refrain from doing anything, whether within Canada or not" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_B.statement =
      "Forgery is committed by making a false document, knowing it to be false, with intent that a person be induced by belief in its genuineness to act or refrain from acting. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_1_B, lookup] <;> grind

end CC_366_1_B

namespace CC_366_2_A

structure Findings where
  hasGenuineDocument : Bool
  hasMaterialAlteration : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_A.statement =
      "Making a false document includes materially altering a genuine document." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_A.kind with
    | .definition => (if x.hasGenuineDocument then x.hasMaterialAlteration else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_A.Findings) : Prop :=
  (x.hasGenuineDocument = true) ∧ (x.hasMaterialAlteration = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_A] <;> grind

end CC_366_2_A

namespace CC_366_2_B

structure Findings where
  hasGenuineDocument : Bool
  hasMaterialAddition : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_B.statement =
      "Making a false document includes materially adding to a genuine document, including a false date, attestation or seal." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_B.kind with
    | .definition => (if x.hasGenuineDocument then x.hasMaterialAddition else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_B.Findings) : Prop :=
  (x.hasGenuineDocument = true) ∧ (x.hasMaterialAddition = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_B] <;> grind

end CC_366_2_B

namespace CC_366_2_C

structure Findings where
  hasGenuineDocument : Bool
  hasMaterialErasureOrRemoval : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_C.statement =
      "Making a false document includes materially altering a genuine document by erasure, obliteration, removal or otherwise." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_C.kind with
    | .definition => (if x.hasGenuineDocument then x.hasMaterialErasureOrRemoval else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_C.Findings) : Prop :=
  (x.hasGenuineDocument = true) ∧ (x.hasMaterialErasureOrRemoval = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_C.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_2_C] <;> grind

end CC_366_2_C

namespace CC_366_3

structure Findings where
  p1 : Bool -- the document is made with subsection (1) knowledge and intent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the document is made with subsection (1) knowledge and intent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_3.statement =
      "Forgery is complete when the document is made with the knowledge and intent in subsection (1), even if the maker does not intend any particular person to use it or be induced to act. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_3.kind with
    | .definition => CaLaw.Rules.ForgeryDocuments.rule_CC_366_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_3.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_3, lookup] <;> grind

end CC_366_3

namespace CC_366_4

structure Findings where
  p1 : Bool -- the incomplete or non-binding document indicates intended use as genuine

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the incomplete or non-binding document indicates intended use as genuine" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_4.statement =
      "Forgery is complete even if the false document is incomplete or does not purport to be legally binding, if it indicates intended use as genuine. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_4.kind with
    | .definition => CaLaw.Rules.ForgeryDocuments.rule_CC_366_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_4.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_4, lookup] <;> grind

end CC_366_4

namespace CC_366_5

structure Findings where
  p1 : Bool -- the person acts in good faith
  p2 : Bool -- the document is made at the request of a listed authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts in good faith" then x.p1 else
  if label = "the document is made at the request of a listed authority" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_366_5.statement =
      "A person does not commit forgery solely because they in good faith make a false document at the request of a police force, the Canadian Forces, or a federal or provincial government department or agency. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_366_5.kind with
    | .exemption => CaLaw.Rules.ForgeryDocuments.rule_CC_366_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_5.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_5.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_366_5, lookup] <;> grind

end CC_366_5

namespace CC_367_A

structure Findings where
  p1 : Bool -- the person commits forgery

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits forgery" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_367_A.statement =
      "A person who commits forgery is guilty of an indictable offence and liable to imprisonment for up to ten years. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_367_A.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_367_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_367_A, lookup] <;> grind

end CC_367_A

namespace CC_367_B

structure Findings where
  p1 : Bool -- the person commits forgery

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits forgery" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_367_B.statement =
      "A person who commits forgery is guilty of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_367_B.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_367_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_367_B, lookup] <;> grind

end CC_367_B

namespace CC_368_1_A

structure Findings where
  p1 : Bool -- the person knows or believes the document is forged

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knows or believes the document is forged" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_A.statement =
      "A person commits an offence by using, dealing with or acting on a forged document as if genuine, knowing or believing it is forged. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_A, lookup] <;> grind

end CC_368_1_A

namespace CC_368_1_B

structure Findings where
  p1 : Bool -- the person knows or believes the document is forged

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knows or believes the document is forged" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_B.statement =
      "A person commits an offence by causing or attempting to cause another person to use, deal with or act on a forged document as if genuine, knowing or believing it is forged. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_B, lookup] <;> grind

end CC_368_1_B

namespace CC_368_1_C

structure Findings where
  p1 : Bool -- the person knows or believes the document is forged
  p2 : Bool -- the person knows or is reckless whether an offence under paragraph (a) or (b) will be committed

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knows or believes the document is forged" then x.p1 else
  if label = "the person knows or is reckless whether an offence under paragraph (a) or (b) will be committed" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_C.statement =
      "A person commits an offence by transferring, selling, offering to sell or making a forged document available, knowing or being reckless whether an offence under paragraph (a) or (b) will be committed. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_C.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_C, lookup] <;> grind

end CC_368_1_C

namespace CC_368_1_D

structure Findings where
  p1 : Bool -- the person knows or believes the document is forged
  p2 : Bool -- the person intends to commit an offence under paragraphs (a) to (c)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knows or believes the document is forged" then x.p1 else
  if label = "the person intends to commit an offence under paragraphs (a) to (c)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_D.statement =
      "A person commits an offence by possessing a forged document with intent to commit an offence under paragraphs (a) to (c), knowing or believing it is forged. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_D.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_D.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_D.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_D, lookup] <;> grind

end CC_368_1_D

namespace CC_368_1_1_A

structure Findings where
  p1 : Bool -- the person commits an offence under subsection (1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under subsection (1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_A.statement =
      "A person committing an offence under subsection (1) is guilty of an indictable offence and liable to imprisonment for up to ten years. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_A.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_A, lookup] <;> grind

end CC_368_1_1_A

namespace CC_368_1_1_B

structure Findings where
  p1 : Bool -- the person commits an offence under subsection (1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under subsection (1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_B.statement =
      "A person committing an offence under subsection (1) is guilty of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_B.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_1_B, lookup] <;> grind

end CC_368_1_1_B

namespace CC_368_2_PLACE

structure Findings where
  p1 : Bool -- the proceeding is under this section

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the proceeding is under this section" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_2_PLACE.statement =
      "In proceedings under s. 368, the place where the document was forged is immaterial. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_2_PLACE.kind with
    | .definition => CaLaw.Rules.ForgeryDocuments.rule_CC_368_2_PLACE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2_PLACE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2_PLACE.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2_PLACE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_2_PLACE, lookup] <;> grind

end CC_368_2_PLACE

namespace CC_368_1

structure Findings where
  p1 : Bool -- the person acts without lawful authority or excuse
  p2 : Bool -- the person knows the thing has been used, or knows it is adapted or intended for use, by anyone to commit forgery

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without lawful authority or excuse" then x.p1 else
  if label = "the person knows the thing has been used, or knows it is adapted or intended for use, by anyone to commit forgery" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1.statement =
      "Without lawful authority or excuse, making, repairing, buying, selling, exporting, importing or possessing an instrument, device, apparatus, material or thing known to have been used or adapted or intended for use to commit forgery is prohibited. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1, lookup] <;> grind

end CC_368_1

namespace CC_368_1_PENALTY

structure Findings where
  p1 : Bool -- the person commits the offence under this section

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits the offence under this section" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_PENALTY.statement =
      "The s. 368.1 offence is punishable by indictment with imprisonment up to fourteen years or by summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_1_PENALTY, lookup] <;> grind

end CC_368_1_PENALTY

namespace CC_368_2

structure Findings where
  p1 : Bool -- the person is a public officer under s. 25.1(1)
  p2 : Bool -- the sole purpose is establishing or maintaining a covert identity for use in the course of the public officer's duties or employment

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is a public officer under s. 25.1(1)" then x.p1 else
  if label = "the sole purpose is establishing or maintaining a covert identity for use in the course of the public officer's duties or employment" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_368_2.statement =
      "A public officer is not guilty of an offence under ss. 366 to 368.1 where the alleged acts were committed solely to establish or maintain a covert identity for use in the course of the officer's duties or employment. External gap: the definition of 'public officer' in s. 25.1(1) is outside this slice and is not encoded. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_368_2.kind with
    | .exemption => CaLaw.Rules.ForgeryDocuments.rule_CC_368_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_368_2, lookup] <;> grind

end CC_368_2

namespace CC_369_A

structure Findings where
  p1 : Bool -- the person acts without lawful authority or excuse
  p2 : Bool -- the object is exchequer bill paper, revenue paper, paper used to make bank-notes or paper intended to resemble one of those papers

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without lawful authority or excuse" then x.p1 else
  if label = "the object is exchequer bill paper, revenue paper, paper used to make bank-notes or paper intended to resemble one of those papers" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_369_A.statement =
      "Without lawful authority or excuse, making, using or possessing exchequer bill paper, revenue paper, paper used to make bank-notes or paper intended to resemble one of those papers is prohibited. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_369_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_369_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_369_A, lookup] <;> grind

end CC_369_A

namespace CC_369_B

structure Findings where
  p1 : Bool -- the person acts without lawful authority or excuse
  p2 : Bool -- the seal is a public seal listed in paragraph (b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without lawful authority or excuse" then x.p1 else
  if label = "the seal is a public seal listed in paragraph (b)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_369_B.statement =
      "Without lawful authority or excuse, making, reproducing or using a public seal of Canada or a province, or a seal of a public body or authority in Canada or a court, is prohibited. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_369_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_369_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_369_B, lookup] <;> grind

end CC_369_B

namespace CC_369_PENALTY

structure Findings where
  p1 : Bool -- the person commits the offence under this section

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits the offence under this section" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_369_PENALTY.statement =
      "The s. 369 offence is an indictable offence punishable by up to fourteen years of imprisonment. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_369_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_369_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_369_PENALTY, lookup] <;> grind

end CC_369_PENALTY

namespace CC_372_1

structure Findings where
  p1 : Bool -- the person knows the information is false
  p2 : Bool -- the person intends to injure or alarm a person
  p3 : Bool -- if causing another to convey information, it is conveyed by letter or any means of telecommunication

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knows the information is false" then x.p1 else
  if label = "the person intends to injure or alarm a person" then x.p2 else
  if label = "if causing another to convey information, it is conveyed by letter or any means of telecommunication" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_372_1.statement =
      "A person commits an offence by conveying information they know is false, or causing such information to be conveyed by letter or any means of telecommunication, with intent to injure or alarm a person. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_372_1.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_372_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_1.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_372_1, lookup] <;> grind

end CC_372_1

namespace CC_372_2

structure Findings where
  p1 : Bool -- the person intends to alarm or annoy a person
  p2 : Bool -- the communication is indecent and made by telecommunications to that person or any other person

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person intends to alarm or annoy a person" then x.p1 else
  if label = "the communication is indecent and made by telecommunications to that person or any other person" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_372_2.statement =
      "A person commits an offence by making an indecent communication by telecommunications, intending to alarm or annoy a person; the communication may be made to that person or anyone else. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_372_2.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_372_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_2.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_372_2, lookup] <;> grind

end CC_372_2

namespace CC_372_3

structure Findings where
  p1 : Bool -- the person has no lawful excuse
  p2 : Bool -- the person intends to harass
  p3 : Bool -- communications with the person are repeated and made by telecommunications

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person has no lawful excuse" then x.p1 else
  if label = "the person intends to harass" then x.p2 else
  if label = "communications with the person are repeated and made by telecommunications" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_372_3.statement =
      "Without lawful excuse, a person commits an offence by repeatedly communicating or causing repeated telecommunications communications with a person, intending to harass them. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_372_3.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_372_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_3.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_372_3, lookup] <;> grind

end CC_372_3

namespace CC_372_4_A

structure Findings where
  p1 : Bool -- the person commits an offence under this section

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under this section" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_A.statement =
      "A person committing an offence under s. 372 is guilty of an indictable offence and liable to imprisonment for up to two years. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_A.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_A, lookup] <;> grind

end CC_372_4_A

namespace CC_372_4_B

structure Findings where
  p1 : Bool -- the person commits an offence under this section

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under this section" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_B.statement =
      "A person committing an offence under s. 372 is guilty of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_B.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_372_4_B, lookup] <;> grind

end CC_372_4_B

namespace CC_374_A

structure Findings where
  p1 : Bool -- the person intends to defraud
  p2 : Bool -- the person lacks lawful authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person intends to defraud" then x.p1 else
  if label = "the person lacks lawful authority" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_374_A.statement =
      "With intent to defraud and without lawful authority, a person commits an indictable offence by making, executing, drawing, signing, accepting or endorsing in another person's name or account a document by procuration or otherwise. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_374_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_374_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_374_A, lookup] <;> grind

end CC_374_A

namespace CC_374_B

structure Findings where
  p1 : Bool -- the person knows of the described fraudulent and unauthorized making or execution

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person knows of the described fraudulent and unauthorized making or execution" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_374_B.statement =
      "A person commits an indictable offence by using or uttering a document knowing it was made, executed, signed, accepted or endorsed with intent to defraud and without lawful authority in another person's name or account. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_374_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_374_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_374_B, lookup] <;> grind

end CC_374_B

namespace CC_374_PENALTY

structure Findings where
  p1 : Bool -- the person engages in conduct under paragraph (a) or (b)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person engages in conduct under paragraph (a) or (b)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_374_PENALTY.statement =
      "The conduct in paragraph (a) or (b) is an indictable offence punishable by up to fourteen years of imprisonment. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_374_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_374_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_374_PENALTY, lookup] <;> grind

end CC_374_PENALTY

namespace CC_375_CONDUCT

structure Findings where
  p1 : Bool -- the instrument is issued under authority of law
  p2 : Bool -- the person knows it is based on a forged document

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the instrument is issued under authority of law" then x.p1 else
  if label = "the person knows it is based on a forged document" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_375_CONDUCT.statement =
      "A person commits an offence by demanding, receiving or obtaining anything, or causing or procuring it to be delivered or paid to any person under, on or by virtue of an instrument issued under authority of law, knowing it is based on a forged document. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_375_CONDUCT.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_375_CONDUCT.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375_CONDUCT.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375_CONDUCT.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375_CONDUCT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_375_CONDUCT, lookup] <;> grind

end CC_375_CONDUCT

namespace CC_375

structure Findings where
  p1 : Bool -- the person commits the offence under this section

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits the offence under this section" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_375.statement =
      "The s. 375 offence is an indictable offence punishable by up to fourteen years of imprisonment. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_375.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_375.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_375, lookup] <;> grind

end CC_375

namespace CC_376_1_A

structure Findings where
  p1 : Bool -- the conduct is fraudulent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the conduct is fraudulent" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_A.statement =
      "A person commits an indictable offence by fraudulently using, mutilating, affixing, removing or counterfeiting a stamp or part of one. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_A, lookup] <;> grind

end CC_376_1_A

namespace CC_376_1_B

structure Findings where
  p1 : Bool -- the person acts knowingly and without lawful excuse

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts knowingly and without lawful excuse" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B.statement =
      "Knowingly and without lawful excuse possessing a counterfeit stamp or a fraudulently mutilated stamp is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B, lookup] <;> grind

end CC_376_1_B

namespace CC_376_1_B2

structure Findings where
  p1 : Bool -- the person acts knowingly and without lawful excuse

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts knowingly and without lawful excuse" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B2.statement =
      "Knowingly and without lawful excuse possessing anything bearing a stamp with a part fraudulently erased, removed or concealed is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B2.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B2.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_B2, lookup] <;> grind

end CC_376_1_B2

namespace CC_376_1_C

structure Findings where
  p1 : Bool -- the person acts without lawful excuse
  p2 : Bool -- possession, if charged, is knowing

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person acts without lawful excuse" then x.p1 else
  if label = "possession, if charged, is knowing" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_C.statement =
      "Without lawful excuse, making or knowingly possessing a die or instrument capable of making a stamp impression is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_C.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_C, lookup] <;> grind

end CC_376_1_C

namespace CC_376_2_A

structure Findings where
  p1 : Bool -- the person lacks lawful authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person lacks lawful authority" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_A.statement =
      "Without lawful authority, making a mark is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_A, lookup] <;> grind

end CC_376_2_A

namespace CC_376_2_B

structure Findings where
  p1 : Bool -- the person lacks lawful authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person lacks lawful authority" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_B.statement =
      "Without lawful authority, selling, offering for sale or possessing a counterfeit mark is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_B, lookup] <;> grind

end CC_376_2_B

namespace CC_376_2_C

structure Findings where
  p1 : Bool -- the person lacks lawful authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person lacks lawful authority" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_C.statement =
      "Without lawful authority, affixing a mark to an item required by law to be marked, branded, sealed or wrapped, other than the item it was originally or intended to be affixed to, is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_C.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_C.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_C, lookup] <;> grind

end CC_376_2_C

namespace CC_376_2_D

structure Findings where
  p1 : Bool -- the person lacks lawful authority

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person lacks lawful authority" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_D.statement =
      "Without lawful authority, affixing a counterfeit mark to an item required by law to be marked, branded, sealed or wrapped is an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_D.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_D.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_D, lookup] <;> grind

end CC_376_2_D

namespace CC_376_1_PENALTY

structure Findings where
  p1 : Bool -- the person commits an offence under subsection (1)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under subsection (1)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_PENALTY.statement =
      "A person committing a s. 376(1) offence is guilty of an indictable offence and liable to imprisonment for up to fourteen years. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_1_PENALTY, lookup] <;> grind

end CC_376_1_PENALTY

namespace CC_376_2_PENALTY

structure Findings where
  p1 : Bool -- the person commits an offence under subsection (2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under subsection (2)" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_PENALTY.statement =
      "A person committing a s. 376(2) offence is guilty of an indictable offence and liable to imprisonment for up to fourteen years. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_2_PENALTY, lookup] <;> grind

end CC_376_2_PENALTY

namespace CC_376_3_MARK

structure Findings where
  hasListedMark : Bool
  hasGovernmentUse : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_3_MARK.statement =
      "For s. 376, mark means a mark, brand, seal, wrapper or design used by or on behalf of Canada, a province, a foreign state, or a government department, board, commission or agent in connection with government service or business." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_3_MARK.kind with
    | .definition => (if x.hasListedMark then x.hasGovernmentUse else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_MARK.Findings) : Prop :=
  (x.hasListedMark = true) ∧ (x.hasGovernmentUse = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_MARK.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_MARK.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_3_MARK] <;> grind

end CC_376_3_MARK

namespace CC_376_3_STAMP

structure Findings where
  hasImpressed : Bool
  hasAdhesive : Bool
  hasGovernmentalRevenue : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_376_3_STAMP.statement =
      "For s. 376, stamp means an impressed or adhesive stamp used for revenue by Canada, a province or a foreign state." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_376_3_STAMP.kind with
    | .definition => (if (if x.hasImpressed then true else x.hasAdhesive) then x.hasGovernmentalRevenue else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_STAMP.Findings) : Prop :=
  ((x.hasImpressed = true) ∨ (x.hasAdhesive = true)) ∧ (x.hasGovernmentalRevenue = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_STAMP.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_STAMP.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_376_3_STAMP] <;> grind

end CC_376_3_STAMP

namespace CC_377_1_A

structure Findings where
  p1 : Bool -- the conduct is unlawful
  p2 : Bool -- the register or copy is required or authorized by law to be kept or transmitted in Canada

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the conduct is unlawful" then x.p1 else
  if label = "the register or copy is required or authorized by law to be kept or transmitted in Canada" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_A.statement =
      "Unlawfully destroying, defacing or injuring specified birth, baptism, marriage, death or burial registers or copies is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_A, lookup] <;> grind

end CC_377_1_A

namespace CC_377_1_B

structure Findings where
  p1 : Bool -- the conduct is unlawful
  p2 : Bool -- the entry is known to be false

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the conduct is unlawful" then x.p1 else
  if label = "the entry is known to be false" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_B.statement =
      "Unlawfully inserting a known false entry about a birth, baptism, marriage, death or burial, or erasing a material part, in a specified register or copy is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_B, lookup] <;> grind

end CC_377_1_B

namespace CC_377_1_C

structure Findings where
  p1 : Bool -- the conduct is unlawful

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the conduct is unlawful" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_C.statement =
      "Unlawfully destroying, damaging or obliterating an election document, or causing that conduct, is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_C.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_C.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_C.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_C, lookup] <;> grind

end CC_377_1_C

namespace CC_377_1_D

structure Findings where
  p1 : Bool -- the conduct is unlawful

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the conduct is unlawful" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_D.statement =
      "Unlawfully making or causing an erasure, alteration or interlineation in or on an election document is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_D.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_D.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_D.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_D.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_D.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_D, lookup] <;> grind

end CC_377_1_D

namespace CC_377_1_PENALTY

structure Findings where
  p1 : Bool -- the person unlawfully commits an offence under subsection (1)
  p2 : Bool -- paragraphs (c) and (d) include offences concerning an election document as defined in subsection (2)

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person unlawfully commits an offence under subsection (1)" then x.p1 else
  if label = "paragraphs (c) and (d) include offences concerning an election document as defined in subsection (2)" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_PENALTY.statement =
      "A person committing a s. 377(1) offence is guilty of an indictable offence and liable to imprisonment for up to five years, or is guilty of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_PENALTY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_377_1_PENALTY, lookup] <;> grind

end CC_377_1_PENALTY

namespace CC_377_2

structure Findings where
  hasStatutoryElection : Bool
  hasWritingIssuedUnderLegislativeAuthority : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_377_2.statement =
      "For s. 377, election document means a document or writing issued under federal or provincial legislative authority concerning an election held under that Act's authority." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_377_2.kind with
    | .definition => (if x.hasStatutoryElection then x.hasWritingIssuedUnderLegislativeAuthority else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_2.Findings) : Prop :=
  (x.hasStatutoryElection = true) ∧ (x.hasWritingIssuedUnderLegislativeAuthority = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_2.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_377_2] <;> grind

end CC_377_2

namespace CC_378_PENALTY

structure Findings where
  p1 : Bool -- the person commits an offence under section 378

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person commits an offence under section 378" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_378_PENALTY.statement =
      "A person committing an offence under s. 378 is guilty of an indictable offence and liable to imprisonment for up to five years, or is guilty of an offence punishable on summary conviction. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_378_PENALTY.kind with
    | .penalty => CaLaw.Rules.ForgeryDocuments.rule_CC_378_PENALTY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_PENALTY.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_PENALTY.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_PENALTY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_378_PENALTY, lookup] <;> grind

end CC_378_PENALTY

namespace CC_378_A

structure Findings where
  p1 : Bool -- the person is authorized or required by law to issue it
  p2 : Bool -- the person knows it is false

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is authorized or required by law to issue it" then x.p1 else
  if label = "the person knows it is false" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_378_A.statement =
      "Knowingly making or issuing a false certified copy, extract or certificate concerning a register, record or document is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_378_A.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_378_A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_A.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_A.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_378_A, lookup] <;> grind

end CC_378_A

namespace CC_378_B

structure Findings where
  p1 : Bool -- the person is not authorized or required by law to issue it
  p2 : Bool -- the conduct is fraudulent

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is not authorized or required by law to issue it" then x.p1 else
  if label = "the conduct is fraudulent" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_378_B.statement =
      "Fraudulently making or issuing a copy, extract or certificate that purports to be certified as lawfully authorized or required is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_378_B.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_378_B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_B.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_378_B, lookup] <;> grind

end CC_378_B

namespace CC_378_C

structure Findings where
  p1 : Bool -- the person is authorized or required by law to make the certificate or declaration
  p2 : Bool -- the person acts knowingly and falsely

def lookup (x : Findings) (label : String) : Bool :=
  if label = "the person is authorized or required by law to make the certificate or declaration" then x.p1 else
  if label = "the person acts knowingly and falsely" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ForgeryDocuments.rule_CC_378_C.statement =
      "Knowingly and falsely making a certificate or declaration concerning a particular required for entries in a register, record or document is an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ForgeryDocuments.rule_CC_378_C.kind with
    | .prohibition => CaLaw.Rules.ForgeryDocuments.rule_CC_378_C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_C.Findings) :
    reference x ↔ CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ForgeryDocuments.rule_CC_378_C, lookup] <;> grind

end CC_378_C

end CaLaw.Semantics.ForgeryDocumentsMeaning

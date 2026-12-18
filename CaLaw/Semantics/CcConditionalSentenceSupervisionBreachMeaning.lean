import CaLaw.Rules.CcConditionalSentenceSupervisionBreach

/-! cc-conditional-sentence-supervision-breach. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning
open CaLaw.Rules

namespace CC_742_6_1_a

structure Findings where
  p1 : Bool -- Proceedings are under section 742.6.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Proceedings are under section 742.6." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_a.statement =
      "For proceedings under section 742.6, apply the Parts XVI and XVIII provisions about compelling an accused to appear before a justice with the necessary modifications. For these proceedings, read a reference in those Parts to committing an offence as a reference to breaching a condition of a conditional sentence order. Paragraph (c) supplies an express special commencement rule." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_a.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_a, lookup] <;> grind

end CC_742_6_1_a

namespace CC_742_6_1_b

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_b.statement =
      "For arrest for breach of a conditional sentence condition, apply the powers of arrest for an indictable offence with the necessary modifications. Subsection 495(2) does not apply." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_b.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_b, lookup] <;> grind

end CC_742_6_1_b

namespace CC_742_6_1_c

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- One of the three alternative events in subparagraphs (i) to (iii) has occurred.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "One of the three alternative events in subparagraphs (i) to (iii) has occurred." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c.statement =
      "Despite paragraph (a), an alleged-breach proceeding is commenced on issuance of the arrest warrant for the allegation, arrest without warrant for the allegation, or compelling the offender's appearance under paragraph (d)." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c, lookup] <;> grind

end CC_742_6_1_c

namespace CC_742_6_1_c_i

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- An arrest warrant for the offender has been issued for this allegation.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "An arrest warrant for the offender has been issued for this allegation." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_i.statement =
      "Issuing a warrant for the offender's arrest for the alleged breach is one way to commence the proceeding." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_i.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_i.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_i, lookup] <;> grind

end CC_742_6_1_c_i

namespace CC_742_6_1_c_ii

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- The offender has been arrested without warrant for this allegation.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "The offender has been arrested without warrant for this allegation." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_ii.statement =
      "Arresting the offender without a warrant for the alleged breach is one way to commence the proceeding." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_ii.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_ii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_ii, lookup] <;> grind

end CC_742_6_1_c_ii

namespace CC_742_6_1_c_iii

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- The offender's appearance is compelled under paragraph (d).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "The offender's appearance is compelled under paragraph (d)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_iii.statement =
      "Compelling the offender's appearance under paragraph (d) is one way to commence the proceeding." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_iii.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_iii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_iii.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_iii.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_iii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_c_iii, lookup] <;> grind

end CC_742_6_1_c_iii

namespace CC_742_6_1_d

structure Findings where
  p1 : Bool -- The offender is already detained or before a court.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is already detained or before a court." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_d.statement =
      "If the offender is already detained or before a court, that offender's appearance may be compelled under the provisions identified by paragraph (a)." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_d.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_d, lookup] <;> grind

end CC_742_6_1_d

namespace CC_742_6_1_e_RELEASE

structure Findings where
  p1 : Bool -- The offender has been arrested for the alleged breach.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender has been arrested for the alleged breach." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_RELEASE.statement =
      "After an arrest for the alleged breach, the peace officer who made that arrest, a judge or a justice may release the offender. Subsection (2) addresses section 515 release where the offender is detained on the allegation. The current wording applies from December 18, 2019." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_RELEASE.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_RELEASE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_RELEASE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_RELEASE.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_RELEASE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_RELEASE, lookup] <;> grind

end CC_742_6_1_e_RELEASE

namespace CC_742_6_1_e_APPEARANCE

structure Findings where
  p1 : Bool -- The offender has been arrested for the alleged breach.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender has been arrested for the alleged breach." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_APPEARANCE.statement =
      "After an arrest for the alleged breach, the offender's appearance may be compelled under the provisions identified by paragraph (a). The current wording applies from December 18, 2019." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_APPEARANCE.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_APPEARANCE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_APPEARANCE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_APPEARANCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_APPEARANCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_e_APPEARANCE, lookup] <;> grind

end CC_742_6_1_e_APPEARANCE

namespace CC_742_6_1_f

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_f.statement =
      "Any judge of a superior court of criminal jurisdiction, judge of a court of criminal jurisdiction or justice of the peace may issue the breach arrest warrant, regardless of which court, judge or justice sentenced the offender. This paragraph is the January 14, 2023 replacement under S.C. 2022, c. 17, subsection 49(1). Earlier paragraph (f) named the same issuer classes and separately applied the earlier telewarrant rules with necessary modifications, treating breach as an indictable offence for issuance. Consult the prior version where it is applicable." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_f.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_f.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_f.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_f.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_f.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_f, lookup] <;> grind

end CC_742_6_1_f

namespace CC_742_6_1_1

structure Findings where
  p1 : Bool -- The warrant is within paragraph (1)(f).
  p2 : Bool -- The current authority applies from January 14, 2023, including ongoing proceedings subject to sections 77 and 78 of S.C. 2022, c. 17.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The warrant is within paragraph (1)(f)." then x.p1 else
  if label = "The current authority applies from January 14, 2023, including ongoing proceedings subject to sections 77 and 78 of S.C. 2022, c. 17." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_1.statement =
      "An authorized issuer may issue the paragraph (1)(f) warrant by telecommunication. The warrant-issuance provisions in section 487.1 apply with necessary modifications. This authority was added by S.C. 2022, c. 17, subsection 49(2) on January 14, 2023. Section 76 applies the amendment to proceedings ongoing on that date, subject to sections 77 and 78. Section 77(1) preserves prior law for specified earlier warrants and authorizations and qualifying unresolved applications, including qualifying instruments issued on or after commencement on those applications. Whether any older breach warrant or application is saved depends on that statutory class." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_1.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_1_1, lookup] <;> grind

end CC_742_6_1_1

namespace CC_742_6_2

structure Findings where
  p1 : Bool -- The offender is detained on the basis of the alleged breach of a condition of a conditional sentence order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is detained on the basis of the alleged breach of a condition of a conditional sentence order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_2.statement =
      "For section 515, subsection 515(6) governs release from custody of an offender detained on the basis of the alleged breach of a conditional sentence condition." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_2.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_2, lookup] <;> grind

end CC_742_6_2

namespace CC_742_6_3

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- The offender was arrested or their appearance was compelled under paragraph (1)(d).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "The offender was arrested or their appearance was compelled under paragraph (1)(d)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3.statement =
      "Begin the hearing within 30 days after the offender's arrest or being compelled to appear under paragraph (1)(d), as applicable, or as soon as practicable after that period. Warrant issuance alone is not one of these hearing triggers. French includes both trigger alternatives in the subsection text without separate paragraph labels." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3, lookup] <;> grind

end CC_742_6_3

namespace CC_742_6_3_1

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- The court has jurisdiction to hear the allegation in one of the specified places.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "The court has jurisdiction to hear the allegation in one of the specified places." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_1.statement =
      "The allegation may be heard by a court having jurisdiction in the place of alleged breach or the place where the offender is found, arrested or held in custody. Subsection (3.2) separately limits use of the latter venue when it is outside the province of alleged breach." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_1.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_1, lookup] <;> grind

end CC_742_6_3_1

namespace CC_742_6_3_2

structure Findings where
  p1 : Bool -- The offender is found, arrested or held in custody outside the province of alleged breach.
  p2 : Bool -- The proceedings would be instituted in that other place.
  p3 : Bool -- No consent meeting the applicable provincial or qualified federal route has been obtained.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is found, arrested or held in custody outside the province of alleged breach." then x.p1 else
  if label = "The proceedings would be instituted in that other place." then x.p2 else
  if label = "No consent meeting the applicable provincial or qualified federal route has been obtained." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_2.statement =
      "If the offender is found, arrested or in custody outside the province of alleged breach, no proceeding for that breach may be instituted at that place without consent of the Attorney General of the province of alleged breach, or consent of the Attorney General of Canada if the underlying proceedings were instituted by or on behalf of that Attorney General. English expressly joins the branches by 'or' and refers to institution there. French states the consent routes without that connective and refers to proceeding before the local court. Reserve outcomes turning on cumulative consent or the procedural step." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_2.kind with
    | .prohibition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_2, lookup] <;> grind

end CC_742_6_3_2

namespace CC_742_6_3_3

structure Findings where
  p1 : Bool -- The hearing of the allegation is underway.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The hearing of the allegation is underway." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_3.statement =
      "A judge may adjourn the hearing for a reasonable period at any time during the hearing of the alleged breach." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_3.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_3_3, lookup] <;> grind

end CC_742_6_3_3

namespace CC_742_6_4

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_4.statement =
      "The allegation requires a written report from the supervisor, with signed witness statements included where appropriate. French describes the allegation as established on the basis of the report. The court's separate merits determination and proof standard under subsection (9) remain in place." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_4.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_4, lookup] <;> grind

end CC_742_6_4

namespace CC_742_6_5

structure Findings where
  p1 : Bool -- The party intending to produce the report gave the offender reasonable notice and a copy before the hearing, read with the French recipient and notice wording.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The party intending to produce the report gave the offender reasonable notice and a copy before the hearing, read with the French recipient and notice wording." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_5.statement =
      "The statutory notice-and-copy prerequisite to admitting the report is reasonable notice and a copy given before the hearing. English names the offender and states that the report is admissible if the prerequisite is met. French names the opposing party and expresses notice of intention to produce as a necessary condition. Reserve outcome-sensitive differences and other applicable rules of admissibility." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_5.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_5, lookup] <;> grind

end CC_742_6_5

namespace CC_742_6_8

structure Findings where
  p1 : Bool -- The court grants leave.
  p2 : Bool -- Attendance is sought for the supervisor or a witness whose signed statement is included in the report.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court grants leave." then x.p1 else
  if label = "Attendance is sought for the supervisor or a witness whose signed statement is included in the report." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_8.statement =
      "With leave of the court, the offender may require the supervisor or a witness whose signed statement is included in the report to attend for cross-examination." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_8.kind with
    | .permission => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_8.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_8, lookup] <;> grind

end CC_742_6_8

namespace CC_742_6_9

structure Findings where
  p1 : Bool -- On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9.statement =
      "The court's disposition powers under paragraphs (a) to (d) require satisfaction on a balance of probabilities that the offender breached a condition without reasonable excuse. The offender bears proof of reasonable excuse. A qualifying finding makes the alternatives available to the court as discretionary dispositions." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9, lookup] <;> grind

end CC_742_6_9

namespace CC_742_6_9_a

structure Findings where
  p1 : Bool -- On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_a.statement =
      "On the qualifying subsection (9) finding, the court may take no action." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_a.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_a, lookup] <;> grind

end CC_742_6_9_a

namespace CC_742_6_9_b

structure Findings where
  p1 : Bool -- On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_b.statement =
      "On the qualifying subsection (9) finding, the court may change the optional conditions." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_b.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_b, lookup] <;> grind

end CC_742_6_9_b

namespace CC_742_6_9_c

structure Findings where
  p1 : Bool -- On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c.statement =
      "On the qualifying subsection (9) finding, the court may suspend the conditional sentence order and give both the custody and resumption directions in subparagraphs (i) and (ii)." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c, lookup] <;> grind

end CC_742_6_9_c

namespace CC_742_6_9_c_i

structure Findings where
  p1 : Bool -- The court chooses the suspension-and-custody disposition in paragraph 742.6(9)(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court chooses the suspension-and-custody disposition in paragraph 742.6(9)(c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_i.statement =
      "If the court chooses the subsection (9)(c) disposition, it directs that the offender serve a portion of the unexpired sentence in custody." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_i.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_i.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_i.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_i, lookup] <;> grind

end CC_742_6_9_c_i

namespace CC_742_6_9_c_ii

structure Findings where
  p1 : Bool -- The court chooses the suspension-and-custody disposition in paragraph 742.6(9)(c).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court chooses the suspension-and-custody disposition in paragraph 742.6(9)(c)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_ii.statement =
      "In the paragraph (c) disposition the court also directs that the conditional sentence order resume on release from that custody, with or without changes to optional conditions." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_ii.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_ii.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_ii.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_ii.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_ii.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_c_ii, lookup] <;> grind

end CC_742_6_9_c_ii

namespace CC_742_6_9_d

structure Findings where
  p1 : Bool -- On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_d.statement =
      "On the qualifying subsection (9) finding, the court may terminate the conditional sentence order and order the offender committed to custody until the sentence expires." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_d.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_9_d, lookup] <;> grind

end CC_742_6_9_d

namespace CC_742_6_10

structure Findings where
  p1 : Bool -- A breach of a condition of a conditional sentence order is alleged.
  p2 : Bool -- At least one of the statutory warrant issue, warrantless arrest or paragraph (1)(d) compulsion events has occurred.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A breach of a condition of a conditional sentence order is alleged." then x.p1 else
  if label = "At least one of the statutory warrant issue, warrantless arrest or paragraph (1)(d) compulsion events has occurred." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_10.statement =
      "The running of the conditional sentence order is suspended from the earliest of warrant issuance for the alleged breach, warrantless arrest for that alleged breach, or compelling appearance under paragraph (1)(d) until the determination whether the breach occurred. Subsection (12) provides for earlier resumption on the specified detention order." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_10.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_10.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_10.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_10.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_10, lookup] <;> grind

end CC_742_6_10

namespace CC_742_6_11

structure Findings where
  p1 : Bool -- The offender is not detained in custody during the subsection (10) period in question.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is not detained in custody during the subsection (10) period in question." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_11.statement =
      "While the order's running is suspended under subsection (10) and the offender is not detained, the conditions remain applicable, including changes under section 742.4's optional-condition power. A subsequent breach may be dealt with under section 742.6. French expressly refers to a subsequent alleged breach. The continuation does not itself establish breach." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_11.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_11.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_11.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_11.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_11, lookup] <;> grind

end CC_742_6_11

namespace CC_742_6_12

structure Findings where
  p1 : Bool -- The running of the conditional sentence order was suspended under subsection (10).
  p2 : Bool -- A subsection 515(6) detention order was made.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The running of the conditional sentence order was suspended under subsection (10)." then x.p1 else
  if label = "A subsection 515(6) detention order was made." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_12.statement =
      "A conditional sentence order referred to in subsection (10) starts running again when an order is made to detain the offender under subsection 515(6). It continues to run during detention under that order unless section 742.7 applies." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_12.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_12.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_12.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_12.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_12.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_12, lookup] <;> grind

end CC_742_6_12

namespace CC_742_6_13

structure Findings where
  p1 : Bool -- The offender is detained in custody under subsection 515(6).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is detained in custody under subsection 515(6)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_13.statement =
      "Section 6 of the Prisons and Reformatories Act does not apply to detention under subsection 515(6)." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_13.kind with
    | .applicationGate => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_13.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_13.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_13.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_13.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_13, lookup] <;> grind

end CC_742_6_13

namespace CC_742_6_14

structure Findings where
  p1 : Bool -- There was unreasonable delay in executing the warrant.
  p2 : Bool -- The court considers the claimed period appropriate in the interests of justice.
  p3 : Bool -- Subsection (15) has not already deemed that period served.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "There was unreasonable delay in executing the warrant." then x.p1 else
  if label = "The court considers the claimed period appropriate in the interests of justice." then x.p2 else
  if label = "Subsection (15) has not already deemed that period served." then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_14.statement =
      "Despite subsection (10), if execution of the warrant was unreasonably delayed, the court may at any time order that an appropriate part or all of the issuance-to-execution period count as time served under the conditional sentence order in the interests of justice, except a period already so deemed under subsection (15)." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_14.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_14.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_14.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_14.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_14.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_14, lookup] <;> grind

end CC_742_6_14

namespace CC_742_6_15

structure Findings where
  p1 : Bool -- The allegation was withdrawn or dismissed, or the offender was found to have had a reasonable excuse for the breach.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The allegation was withdrawn or dismissed, or the offender was found to have had a reasonable excuse for the breach." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_15.statement =
      "On withdrawal or dismissal of the allegation, or a finding of reasonable excuse, deem as time served the total of the suspended duration and, if subsection (12) applies, half of the period in which the conditional sentence order was actually running while the offender was detained under that subsection's order. The half is additional to the running period already served. The formula gives the additional deemed time in days using the established statutory periods. Use zero for the running-detention component when subsection (12) does not apply. It does not determine calendar boundaries or rounding." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_15.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_15.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_15.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_15.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_15.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_15, lookup] <;> grind

end CC_742_6_15

namespace CC_742_6_16

structure Findings where
  p1 : Bool -- On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove.
  p2 : Bool -- The case is exceptional and the order would serve the interests of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "On a balance of probabilities, the court is satisfied that the offender breached a condition without reasonable excuse, which the offender has the burden to prove." then x.p1 else
  if label = "The case is exceptional and the order would serve the interests of justice." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_16.statement =
      "On a balance-of-probabilities finding of breach without reasonable excuse, for which the offender bears proof of excuse, the court may in exceptional cases and in the interests of justice deem all or part of the subsection (10) suspended period served under the order. Subsection (17) supplies mandatory considerations for exercising this discretion." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_16.kind with
    | .power => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_16.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_16.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_16.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_16.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_16, lookup] <;> grind

end CC_742_6_16

namespace CC_742_6_17

structure Findings where
  p1 : Bool -- The court exercises discretion under subsection (16).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court exercises discretion under subsection (16)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17.statement =
      "In exercising discretion under subsection (16), the court must consider the factors in paragraphs (a) to (c). The provision specifies considerations rather than requiring any particular finding on those factors." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17, lookup] <;> grind

end CC_742_6_17

namespace CC_742_6_17_a

structure Findings where
  p1 : Bool -- The court exercises discretion under subsection (16).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court exercises discretion under subsection (16)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_a.statement =
      "In exercising subsection (16) discretion the court must consider the circumstances and seriousness of the breach." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_a.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_a, lookup] <;> grind

end CC_742_6_17_a

namespace CC_742_6_17_b

structure Findings where
  p1 : Bool -- The court exercises discretion under subsection (16).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court exercises discretion under subsection (16)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_b.statement =
      "In exercising subsection (16) discretion the court must consider whether refusing the order would cause undue hardship to the offender based on the person's circumstances." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_b.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_b, lookup] <;> grind

end CC_742_6_17_b

namespace CC_742_6_17_c

structure Findings where
  p1 : Bool -- The court exercises discretion under subsection (16).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court exercises discretion under subsection (16)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_c.statement =
      "In exercising subsection (16) discretion the court must consider how long the offender remained subject to conditions while the order's running was suspended and whether they complied with those conditions during that time." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_c.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_6_17_c, lookup] <;> grind

end CC_742_6_17_c

namespace CC_742_7_1

structure Findings where
  p1 : Bool -- The offender is subject to a conditional sentence order.
  p2 : Bool -- The offender is imprisoned as a result of a sentence for another offence.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is subject to a conditional sentence order." then x.p1 else
  if label = "The offender is imprisoned as a result of a sentence for another offence." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_1.statement =
      "A conditional sentence order stops running during the period of actual imprisonment on a sentence for another offence, regardless of when that other offence was committed." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_1.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_1, lookup] <;> grind

end CC_742_7_1

namespace CC_742_7_2

structure Findings where
  p1 : Bool -- A paragraph 742.6(9)(c) or (d) order commits the offender to custody.
  p2 : Bool -- The offender is serving another period of imprisonment when the order is made.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A paragraph 742.6(9)(c) or (d) order commits the offender to custody." then x.p1 else
  if label = "The offender is serving another period of imprisonment when the order is made." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_2.statement =
      "If the court orders custody under paragraph 742.6(9)(c) or (d), that custody must be served consecutively to any prison period the offender was serving when the order was made, unless the court considers consecutive service contrary to the interests of justice." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_2.kind with
    | .duty => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_2, lookup] <;> grind

end CC_742_7_2

namespace CC_742_7_3

structure Findings where
  p1 : Bool -- The offender is serving both the subsection (2) custodial period and another period of imprisonment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The offender is serving both the subsection (2) custodial period and another period of imprisonment." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_3.statement =
      "When the offender is serving both the subsection (2) custodial period and another prison period, deem them one imprisonment sentence for Code section 743.1 and Corrections and Conditional Release Act section 139 only. French directly joins the identified periods in the deeming clause. Reserve outcomes turning on disputed cross-sentence timing." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_3.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_3, lookup] <;> grind

end CC_742_7_3

namespace CC_742_7_4

structure Findings where
  p1 : Bool -- A period of the conditional sentence order is to be served in the community.
  p2 : Bool -- The offender is released from prison on parole, statutory release, earned remission or sentence expiry.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A period of the conditional sentence order is to be served in the community." then x.p1 else
  if label = "The offender is released from prison on parole, statutory release, earned remission or sentence expiry." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_4.statement =
      "Any portion of the conditional sentence order to be served in the community starts running again upon release from prison on parole, statutory release, earned remission or sentence expiry. The subsection does not supply the permission for those release routes." then
    match CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_4.kind with
    | .definition => CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_4.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcConditionalSentenceSupervisionBreach.rule_CC_742_7_4, lookup] <;> grind

end CC_742_7_4

end CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning

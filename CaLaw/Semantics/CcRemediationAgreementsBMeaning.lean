import CaLaw.Rules.CcRemediationAgreementsB

/-! cc-remediation-agreements-b. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcRemediationAgreementsBMeaning
open CaLaw.Rules

namespace CC_715_3_COURT

structure Findings where
  hasSuperiorCriminalCourt : Bool
  hasAppealCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_COURT.statement =
      "For this Part, court means a superior court of criminal jurisdiction but does not include a court of appeal." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_COURT.kind with
    | .definition => (if x.hasSuperiorCriminalCourt then (!x.hasAppealCourt) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_COURT.Findings) : Prop :=
  (x.hasSuperiorCriminalCourt = true) ∧ ¬ (x.hasAppealCourt = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_COURT] <;> grind

end CC_715_3_COURT

namespace CC_715_3_OFFENCE

structure Findings where
  hasListedInPartSchedule : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_OFFENCE.statement =
      "For this Part, offence means any offence listed in the Schedule to this Part." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_OFFENCE.kind with
    | .definition => x.hasListedInPartSchedule
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_OFFENCE.Findings) : Prop :=
  (x.hasListedInPartSchedule = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_OFFENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_OFFENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_OFFENCE] <;> grind

end CC_715_3_OFFENCE

namespace CC_715_3_ORG

structure Findings where
  hasOrganizationUnderSectionTwo : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_ORG.statement =
      "For this Part, organization has the same meaning as in section 2 but does not include a public body, trade union or municipality." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_ORG.kind with
    | .definition => x.hasOrganizationUnderSectionTwo
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_ORG.Findings) : Prop :=
  (x.hasOrganizationUnderSectionTwo = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_ORG.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_ORG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_ORG] <;> grind

end CC_715_3_ORG

namespace CC_715_3_REMEDIATION

structure Findings where
  hasAccusedOrganization : Bool
  hasProsecutor : Bool
  hasAgreementToStayOnCompliance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_REMEDIATION.statement =
      "For this Part, remediation agreement means an agreement between an organization accused of having committed an offence and a prosecutor to stay any proceedings related to that offence if the organization complies with the terms of the agreement." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_REMEDIATION.kind with
    | .definition => (if (if x.hasAccusedOrganization then x.hasProsecutor else false) then x.hasAgreementToStayOnCompliance else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_REMEDIATION.Findings) : Prop :=
  (x.hasAccusedOrganization = true) ∧ (x.hasProsecutor = true) ∧ (x.hasAgreementToStayOnCompliance = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_REMEDIATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_REMEDIATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_REMEDIATION] <;> grind

end CC_715_3_REMEDIATION

namespace CC_715_3_VICTIM

structure Findings where
  hasVictimUnderTwo : Bool
  hasOutsideCanada : Bool
  hasCorruptionOffenceThreeOrFour : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_VICTIM.statement =
      "For this Part, victim has the same meaning as in section 2 but, for an offence under section 3 or 4 of the Corruption of Foreign Public Officials Act, includes any person outside Canada." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_VICTIM.kind with
    | .definition => (if x.hasVictimUnderTwo then true else (if x.hasOutsideCanada then x.hasCorruptionOffenceThreeOrFour else false))
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_VICTIM.Findings) : Prop :=
  ((x.hasVictimUnderTwo = true) ∨ ((x.hasOutsideCanada = true) ∧ (x.hasCorruptionOffenceThreeOrFour = true)))

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_VICTIM.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_VICTIM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_3_VICTIM] <;> grind

end CC_715_3_VICTIM

namespace CC_715_38_1

structure Findings where
  p1 : Bool -- The prosecutor applies to the court.
  p2 : Bool -- The court is satisfied that the agreement continues to meet the conditions in subsection 715.37(6).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor applies to the court." then x.p1 else
  if label = "The court is satisfied that the agreement continues to meet the conditions in subsection 715.37(6)." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_1.statement =
      "On the prosecutor’s application, the court must approve by order a modification to a remediation agreement if satisfied that the agreement continues to meet subsection 715.37(6)’s conditions." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_1.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_1, lookup] <;> grind

end CC_715_38_1

namespace CC_715_38_2

structure Findings where
  hasAgreement : Bool
  hasModificationApproved : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_2.statement =
      "On approval, the modification is deemed to form part of the remediation agreement." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_2.kind with
    | .definition => (if x.hasAgreement then x.hasModificationApproved else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_2.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasModificationApproved = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_38_2] <;> grind

end CC_715_38_2

namespace CC_715_39_1

structure Findings where
  p1 : Bool -- The prosecutor applies for termination.
  p2 : Bool -- The court is satisfied that the organization breached a term of the agreement.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor applies for termination." then x.p1 else
  if label = "The court is satisfied that the organization breached a term of the agreement." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_1.statement =
      "On the prosecutor’s application, the court must terminate the agreement by order if satisfied that the organization has breached a term of the agreement." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_1.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_1, lookup] <;> grind

end CC_715_39_1

namespace CC_715_39_2

structure Findings where
  p1 : Bool -- The termination order under subsection 715.39(1) has been made.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The termination order under subsection 715.39(1) has been made." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_2.statement =
      "As soon as the termination order is made, proceedings stayed under subsection 715.37(7) may be recommenced by the prosecutor giving notice to the clerk of the court where the stay was entered, without a new information or a new indictment, as the case may be." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_2.kind with
    | .permission => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_2, lookup] <;> grind

end CC_715_39_2

namespace CC_715_39_3

structure Findings where
  p1 : Bool -- No notice is given by the earlier of one year after the order under subsection (1) or expiry of the period in which proceedings could have been commenced.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "No notice is given by the earlier of one year after the order under subsection (1) or expiry of the period in which proceedings could have been commenced." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_3.statement =
      "The proceedings are deemed never to have been commenced." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_3.kind with
    | .definition => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_39_3, lookup] <;> grind

end CC_715_39_3

namespace CC_715_4_1

structure Findings where
  p1 : Bool -- The prosecutor applies for a declaration.
  p2 : Bool -- The court is satisfied that the organization complied with the agreement.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor applies for a declaration." then x.p1 else
  if label = "The court is satisfied that the organization complied with the agreement." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_1.statement =
      "On the prosecutor’s application, the court must declare by order that the terms of the agreement were met if satisfied that the organization complied with the agreement." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_1.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_1, lookup] <;> grind

end CC_715_4_1

namespace CC_715_4_2A

structure Findings where
  p1 : Bool -- The court made an order under subsection 715.4(1) declaring that the agreement’s terms were met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court made an order under subsection 715.4(1) declaring that the agreement’s terms were met." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2A.statement =
      "The order stays proceedings against the organization for any offence to which the agreement applies." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2A.kind with
    | .applicationGate => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2A.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2A, lookup] <;> grind

end CC_715_4_2A

namespace CC_715_4_2B

structure Findings where
  p1 : Bool -- The court made an order under subsection 715.4(1) declaring that the agreement’s terms were met.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court made an order under subsection 715.4(1) declaring that the agreement’s terms were met." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2B.statement =
      "The proceedings are deemed never to have been commenced." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2B.kind with
    | .definition => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2B.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2B, lookup] <;> grind

end CC_715_4_2B

namespace CC_715_4_2C

structure Findings where
  p1 : Bool -- The order under subsection 715.4(1) declares that the agreement’s terms were met.
  p2 : Bool -- The proposed proceeding is against the organization for an offence to which the agreement applies.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The order under subsection 715.4(1) declares that the agreement’s terms were met." then x.p1 else
  if label = "The proposed proceeding is against the organization for an offence to which the agreement applies." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2C.statement =
      "No other proceedings may be initiated against the organization for the same offence." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2C.kind with
    | .prohibition => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2C.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2C.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2C.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2C.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_4_2C, lookup] <;> grind

end CC_715_4_2C

namespace CC_715_41_1A

structure Findings where
  p1 : Bool -- The application is made as soon as practicable after the deadline in paragraph 715.34(1)(p).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The application is made as soon as practicable after the deadline in paragraph 715.34(1)(p)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1A.statement =
      "As soon as practicable after the deadline in paragraph 715.34(1)(p), the prosecutor must apply in writing for a variation order under section 715.38, including to extend the deadline, an order terminating the agreement under section 715.39, or an order under section 715.4 declaring that its terms were met." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1A.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1A.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1A, lookup] <;> grind

end CC_715_41_1A

namespace CC_715_41_1B

structure Findings where
  p1 : Bool -- The prosecutor has applied under subsection (1).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor has applied under subsection (1)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1B.statement =
      "On the prosecutor’s application under subsection (1), the court may issue any of those orders as it considers appropriate." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1B.kind with
    | .power => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1B.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1B.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_1B, lookup] <;> grind

end CC_715_41_1B

namespace CC_715_41_2

structure Findings where
  hasAgreement : Bool
  hasTerminationOrder : Bool
  hasTermsMetOrder : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_2.statement =
      "The agreement is deemed to remain in force until a court issues an order terminating it or declaring that its terms were met." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_2.kind with
    | .definition => (if (if x.hasAgreement then (!x.hasTerminationOrder) else false) then (!x.hasTermsMetOrder) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_2.Findings) : Prop :=
  (x.hasAgreement = true) ∧ ¬ (x.hasTerminationOrder = true) ∧ ¬ (x.hasTermsMetOrder = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_41_2] <;> grind

end CC_715_41_2

namespace CC_715_42_1

structure Findings where
  hasCourtDecisionWithinPublicationDuty : Bool
  hasSubsectionTwoException : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_1.statement =
      "Subject to subsection (2), the court must publish as soon as practicable the approved remediation agreement; any order made under sections 715.37 to 715.41 and the reasons for making that order or the reasons for not making it; and any decision under subsection (2) or (5) and its reasons." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_1.kind with
    | .duty => (if x.hasCourtDecisionWithinPublicationDuty then (!x.hasSubsectionTwoException) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_1.Findings) : Prop :=
  (x.hasCourtDecisionWithinPublicationDuty = true) ∧ ¬ (x.hasSubsectionTwoException = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_1] <;> grind

end CC_715_42_1

namespace CC_715_42_2

structure Findings where
  p1 : Bool -- The court is satisfied that non-publication is necessary for the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is satisfied that non-publication is necessary for the proper administration of justice." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_2.statement =
      "The court may decide not to publish the agreement or any order or reasons referred to in paragraph (1)(b), in whole or in part, if satisfied that non-publication is necessary for the proper administration of justice." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_2.kind with
    | .power => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_2, lookup] <;> grind

end CC_715_42_2

namespace CC_715_42_3

structure Findings where
  p1 : Bool -- The court is deciding whether the proper administration of justice requires non-publication.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court is deciding whether the proper administration of justice requires non-publication." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_3.statement =
      "To decide whether the proper administration of justice requires non-publication, the court must consider society’s interest in encouraging offence reporting and victim participation; whether protection is needed for the identities of victims, persons not engaged in the wrongdoing, or persons who reported it to investigative authorities; prevention of adverse effects on ongoing investigations or prosecutions; whether effective alternatives are available; salutary and deleterious effects; and any other relevant factor." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_3.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_3, lookup] <;> grind

end CC_715_42_3

namespace CC_715_42_4

structure Findings where
  p1 : Bool -- The court has decided not to publish all or part of the agreement, order or reasons.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court has decided not to publish all or part of the agreement, order or reasons." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_4.statement =
      "The court may make its non-publication decision subject to appropriate conditions, including a condition about its duration." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_4.kind with
    | .power => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_4.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_4.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_4, lookup] <;> grind

end CC_715_42_4

namespace CC_715_42_5A

structure Findings where
  p1 : Bool -- A person applies for review of the court’s non-publication decision under subsection (2).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "A person applies for review of the court’s non-publication decision under subsection (2)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5A.statement =
      "On any person’s application, the court must review its non-publication decision to determine whether non-publication remains necessary for the proper administration of justice." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5A.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5A.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5A.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5A.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5A.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5A, lookup] <;> grind

end CC_715_42_5A

namespace CC_715_42_5B

structure Findings where
  p1 : Bool -- The court reviews a subsection (2) decision on a person’s application.
  p2 : Bool -- The court is satisfied non-publication is no longer necessary for the proper administration of justice.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court reviews a subsection (2) decision on a person’s application." then x.p1 else
  if label = "The court is satisfied non-publication is no longer necessary for the proper administration of justice." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5B.statement =
      "If satisfied that non-publication is no longer necessary, the court must publish the agreement, order or reasons, in whole or in part, as soon as practicable." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5B.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5B.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5B.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5B.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5B.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_42_5B, lookup] <;> grind

end CC_715_42_5B

namespace CC_715_43_1

structure Findings where
  p1 : Bool -- The Minister of Justice recommends the regulations.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister of Justice recommends the regulations." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_1.statement =
      "On the Minister of Justice’s recommendation, the Governor in Council may make regulations generally to carry out Part XXII.1, including respecting remediation-agreement forms and independent-monitor verification of compliance, including monitor qualifications, selection, conflict-of-interest notices, and reporting requirements." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_1.kind with
    | .power => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_1, lookup] <;> grind

end CC_715_43_1

namespace CC_715_43_2

structure Findings where
  p1 : Bool -- The Minister of Justice recommends the order.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister of Justice recommends the order." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_2.statement =
      "On the Minister of Justice’s recommendation, the Governor in Council may by order amend the Part’s Schedule by adding or deleting an offence to which a remediation agreement may apply." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_2.kind with
    | .power => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_2, lookup] <;> grind

end CC_715_43_2

namespace CC_715_43_3

structure Findings where
  p1 : Bool -- An offence is deleted from the Schedule by order.
  p2 : Bool -- A notice under section 715.33 about that offence was sent to the organization before the order took effect.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "An offence is deleted from the Schedule by order." then x.p1 else
  if label = "A notice under section 715.33 about that offence was sent to the organization before the order took effect." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_3.statement =
      "If the Governor in Council deletes an offence from the Schedule, Part XXII.1 continues to apply to an organization alleged to have committed that offence if notice under section 715.33 about the offence was sent to the organization before the order takes effect." then
    match CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_3.kind with
    | .saving => CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsB.rule_CC_715_43_3, lookup] <;> grind

end CC_715_43_3

end CaLaw.Semantics.CcRemediationAgreementsBMeaning

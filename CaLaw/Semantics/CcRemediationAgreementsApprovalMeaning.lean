import CaLaw.Rules.CcRemediationAgreementsApproval

/-! cc-remediation-agreements-approval. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning
open CaLaw.Rules

namespace cc_715_3_court

structure Findings where
  hasSuperiorCriminalCourt : Bool
  hasAppealCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_court.statement =
      "In Part XXII.1, court means a superior court of criminal jurisdiction, but not a court of appeal." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_court.kind with
    | .definition => (if x.hasSuperiorCriminalCourt then (!x.hasAppealCourt) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_court.Findings) : Prop :=
  (x.hasSuperiorCriminalCourt = true) ∧ ¬ (x.hasAppealCourt = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_court.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_court.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_court] <;> grind

end cc_715_3_court

namespace cc_715_3_offence

structure Findings where
  hasOffence : Bool
  hasListedInSchedule : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_offence.statement =
      "In Part XXII.1, offence means an offence listed in the schedule to that Part." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_offence.kind with
    | .definition => (if x.hasOffence then x.hasListedInSchedule else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_offence.Findings) : Prop :=
  (x.hasOffence = true) ∧ (x.hasListedInSchedule = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_offence.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_offence.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_offence] <;> grind

end cc_715_3_offence

namespace cc_715_3_organization

structure Findings where
  hasOrganisationUnderTwo : Bool
  hasPublicBody : Bool
  hasTradeUnion : Bool
  hasMunicipality : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_organization.statement =
      "In Part XXII.1, organization has the meaning in Criminal Code s. 2, except that it does not include a public body, trade union or municipality." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_organization.kind with
    | .definition => (if (if (if x.hasOrganisationUnderTwo then (!x.hasPublicBody) else false) then (!x.hasTradeUnion) else false) then (!x.hasMunicipality) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_organization.Findings) : Prop :=
  (x.hasOrganisationUnderTwo = true) ∧ ¬ (x.hasPublicBody = true) ∧ ¬ (x.hasTradeUnion = true) ∧ ¬ (x.hasMunicipality = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_organization.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_organization.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_organization] <;> grind

end cc_715_3_organization

namespace cc_715_3_agreement

structure Findings where
  hasProsecutorAndOrganisation : Bool
  hasComplianceForStay : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_agreement.statement =
      "In Part XXII.1, a remediation agreement is an agreement between an organization accused of an offence and a prosecutor to stay proceedings related to that offence if the organization complies with its terms." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_agreement.kind with
    | .definition => (if x.hasProsecutorAndOrganisation then x.hasComplianceForStay else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_agreement.Findings) : Prop :=
  (x.hasProsecutorAndOrganisation = true) ∧ (x.hasComplianceForStay = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_agreement.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_agreement.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_agreement] <;> grind

end cc_715_3_agreement

namespace cc_715_3_victim

structure Findings where
  hasRemediationContext : Bool
  hasVictimUnderTwo : Bool
  hasOutsideCanada : Bool
  hasCorruptionOffenceThreeOrFour : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_victim.statement =
      "In Part XXII.1, victim has the meaning in Criminal Code s. 2 and, for an offence under s. 3 or 4 of the Corruption of Foreign Public Officials Act, includes a person outside Canada." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_victim.kind with
    | .definition => (if x.hasRemediationContext then (if x.hasVictimUnderTwo then true else (if x.hasOutsideCanada then x.hasCorruptionOffenceThreeOrFour else false)) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_victim.Findings) : Prop :=
  (x.hasRemediationContext = true) ∧ ((x.hasVictimUnderTwo = true) ∨ ((x.hasOutsideCanada = true) ∧ (x.hasCorruptionOffenceThreeOrFour = true)))

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_victim.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_victim.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_victim] <;> grind

end cc_715_3_victim

namespace cc_715_3_2_third_party

structure Findings where
  p1 : Bool -- The third party is not referred to in Criminal Code s. 2.2
  p2 : Bool -- The court authorizes the third party to act
  p3 : Bool -- The victim requests it or the prosecutor considers it appropriate

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The third party is not referred to in Criminal Code s. 2.2" then x.p1 else
  if label = "The court authorizes the third party to act" then x.p2 else
  if label = "The victim requests it or the prosecutor considers it appropriate" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_2_third_party.statement =
      "May act on a victim's behalf when authorized by the court, if the victim requests it or the prosecutor considers it appropriate." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_2_third_party.kind with
    | .permission => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_2_third_party.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_2_third_party.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_2_third_party.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_2_third_party.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_3_2_third_party, lookup] <;> grind

end cc_715_3_2_third_party

namespace cc_715_34_1_a

structure Findings where
  hasAgreement : Bool
  hasFactsAndInvolvement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_a.statement =
      "Must include facts about the alleged offence and the organization's undertaking not to make or condone a public statement contradicting those facts." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_a.kind with
    | .duty => (if x.hasAgreement then x.hasFactsAndInvolvement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_a.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasFactsAndInvolvement = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_a] <;> grind

end cc_715_34_1_a

namespace cc_715_34_1_b

structure Findings where
  hasAgreement : Bool
  hasAdmissionOfResponsibility : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_b.statement =
      "Must include the organization's admission of responsibility for the act or omission forming the basis of the offence." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_b.kind with
    | .duty => (if x.hasAgreement then x.hasAdmissionOfResponsibility else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_b.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasAdmissionOfResponsibility = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_b] <;> grind

end cc_715_34_1_b

namespace cc_715_34_1_c

structure Findings where
  hasAgreement : Bool
  hasDisclosureObligation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_c.statement =
      "Must indicate the organization's obligation to provide later information that will assist in identifying persons involved in the act or omission or related wrongdoing, which it becomes aware of or can obtain through reasonable efforts after the agreement is entered into." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_c.kind with
    | .duty => (if x.hasAgreement then x.hasDisclosureObligation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_c.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasDisclosureObligation = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_c] <;> grind

end cc_715_34_1_c

namespace cc_715_34_1_d

structure Findings where
  hasAgreement : Bool
  hasCooperationObligation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_d.statement =
      "Must indicate the organization's obligation to cooperate, including by information or testimony, in resulting investigations, prosecutions or other proceedings in Canada or elsewhere if the prosecutor considers it appropriate." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_d.kind with
    | .duty => (if x.hasAgreement then x.hasCooperationObligation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_d.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasCooperationObligation = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_d] <;> grind

end cc_715_34_1_d

namespace cc_715_34_1_e

structure Findings where
  hasAgreement : Bool
  hasPropertyDispositionTerm : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_e.statement =
      "Must state how the organization must deal with property, a benefit or an advantage identified in the agreement that was obtained or derived directly or indirectly from the act or omission: forfeiture to Canada for disposal under the Seized Property Management Act, forfeiture to a province for disposal as the Attorney General directs, or another disposition as the prosecutor directs." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_e.kind with
    | .duty => (if x.hasAgreement then x.hasPropertyDispositionTerm else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_e.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasPropertyDispositionTerm = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_e.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_e.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_e] <;> grind

end cc_715_34_1_e

namespace cc_715_34_1_f

structure Findings where
  hasAgreement : Bool
  hasPenaltyTerm : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_f.statement =
      "Must indicate the organization's obligation to pay a penalty for each covered offence to the Receiver General or provincial treasurer, as applicable, and state the amount and payment terms." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_f.kind with
    | .duty => (if x.hasAgreement then x.hasPenaltyTerm else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_f.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasPenaltyTerm = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_f.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_f.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_f] <;> grind

end cc_715_34_1_f

namespace cc_715_34_1_g

structure Findings where
  hasAgreement : Bool
  hasReparationsOrRequiredExplanation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_g.statement =
      "Must indicate required victim reparations, including restitution consistent with Criminal Code s. 738(1)(a) or (b), or the prosecutor's reasons why reparations are inappropriate and any measure required instead." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_g.kind with
    | .duty => (if x.hasAgreement then x.hasReparationsOrRequiredExplanation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_g.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasReparationsOrRequiredExplanation = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_g.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_g.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_g] <;> grind

end cc_715_34_1_g

namespace cc_715_34_1_h

structure Findings where
  hasAgreement : Bool
  hasSurchargeTerm : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_h.statement =
      "Must indicate the organization's obligation to pay a victim surcharge for each covered offence, its amount and payment terms, except for an offence under s. 3 or 4 of the Corruption of Foreign Public Officials Act." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_h.kind with
    | .duty => (if x.hasAgreement then x.hasSurchargeTerm else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_h.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasSurchargeTerm = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_h.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_h.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_h] <;> grind

end cc_715_34_1_h

namespace cc_715_34_1_i

structure Findings where
  hasAgreement : Bool
  hasReportingTerm : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_i.statement =
      "Must indicate the organization's obligation to report to the prosecutor on implementation, how the report is made and other reporting terms." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_i.kind with
    | .duty => (if x.hasAgreement then x.hasReportingTerm else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_i.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasReportingTerm = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_i.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_i.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_i] <;> grind

end cc_715_34_1_i

namespace cc_715_34_1_j

structure Findings where
  hasAgreement : Bool
  hasLegalEffects : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_j.statement =
      "Must indicate the legal effects of the agreement." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_j.kind with
    | .duty => (if x.hasAgreement then x.hasLegalEffects else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_j.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasLegalEffects = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_j.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_j.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_j] <;> grind

end cc_715_34_1_j

namespace cc_715_34_1_k

structure Findings where
  hasAgreement : Bool
  hasGoodFaith : Bool
  hasAccuracyAndCompleteness : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_k.statement =
      "Must include the organization's acknowledgement that the agreement is made in good faith and the information supplied in negotiations is accurate and complete, and its commitment to continue supplying accurate and complete information while the agreement is in force." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_k.kind with
    | .duty => (if (if x.hasAgreement then x.hasGoodFaith else false) then x.hasAccuracyAndCompleteness else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_k.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasGoodFaith = true) ∧ (x.hasAccuracyAndCompleteness = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_k.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_k.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_k] <;> grind

end cc_715_34_1_k

namespace cc_715_34_1_l

structure Findings where
  hasAgreement : Bool
  hasPermittedUses : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_l.statement =
      "Must indicate permitted uses of information obtained as a result of the agreement, subject to the evidentiary rule in subsection 715.34(2)." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_l.kind with
    | .duty => (if x.hasAgreement then x.hasPermittedUses else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_l.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasPermittedUses = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_l.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_l.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_l] <;> grind

end cc_715_34_1_l

namespace cc_715_34_1_m

structure Findings where
  hasAgreement : Bool
  hasBreachWarning : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_m.statement =
      "Must warn that breach of any agreement term may lead the prosecutor to apply to terminate the agreement and recommence proceedings." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_m.kind with
    | .duty => (if x.hasAgreement then x.hasBreachWarning else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_m.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasBreachWarning = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_m.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_m.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_m] <;> grind

end cc_715_34_1_m

namespace cc_715_34_1_n

structure Findings where
  hasAgreement : Bool
  hasTaxNonDeduction : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_n.statement =
      "Must include an indication of the organization's obligation not to deduct for income tax purposes the costs of reparations or other measures referred to in paragraph 715.34(1)(g), or other costs incurred to fulfil the agreement terms." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_n.kind with
    | .duty => (if x.hasAgreement then x.hasTaxNonDeduction else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_n.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasTaxNonDeduction = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_n.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_n.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_n] <;> grind

end cc_715_34_1_n

namespace cc_715_34_1_o

structure Findings where
  hasAgreement : Bool
  hasVariationOrTerminationRight : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_o.statement =
      "Must indicate the prosecutor's right to vary or terminate the agreement with court approval." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_o.kind with
    | .duty => (if x.hasAgreement then x.hasVariationOrTerminationRight else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_o.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasVariationOrTerminationRight = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_o.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_o.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_o] <;> grind

end cc_715_34_1_o

namespace cc_715_34_1_p

structure Findings where
  hasAgreement : Bool
  hasComplianceDeadline : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_p.statement =
      "Must indicate the deadline by which the organization must meet the agreement terms." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_p.kind with
    | .duty => (if x.hasAgreement then x.hasComplianceDeadline else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_p.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasComplianceDeadline = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_p.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_p.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_1_p] <;> grind

end cc_715_34_1_p

namespace cc_715_34_2

structure Findings where
  p1 : Bool -- The agreement is approved by the court
  p2 : Bool -- The admission, confession or statement resulted from the agreement and relates to the act or omission

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The agreement is approved by the court" then x.p1 else
  if label = "The admission, confession or statement resulted from the agreement and relates to the act or omission" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_2.statement =
      "An admission, confession or statement accepting responsibility made by the organization as a result of an agreement approved by the court is not admissible against it, except for the statement of facts and admission of responsibility specified in paragraphs (1)(a) and (b)." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_2.kind with
    | .prohibition => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_2, lookup] <;> grind

end cc_715_34_2

namespace cc_715_34_3_a

structure Findings where
  hasAgreement : Bool
  hasComplianceMeasures : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_a.statement =
      "May include an indication of the organization's obligation to establish, implement or enhance compliance measures addressing deficiencies that may have allowed the act or omission, including internal controls and employee training." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_a.kind with
    | .permission => (if x.hasAgreement then x.hasComplianceMeasures else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_a.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasComplianceMeasures = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_a] <;> grind

end cc_715_34_3_a

namespace cc_715_34_3_b

structure Findings where
  hasAgreement : Bool
  hasIdentifiedAdministrationCosts : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_b.statement =
      "May include an indication of the organization's obligation to reimburse identified prosecutor administration costs that have been or will be incurred." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_b.kind with
    | .permission => (if x.hasAgreement then x.hasIdentifiedAdministrationCosts else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_b.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasIdentifiedAdministrationCosts = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_b] <;> grind

end cc_715_34_3_b

namespace cc_715_34_3_c

structure Findings where
  hasAgreement : Bool
  hasIndependentMonitorTerms : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_c.statement =
      "May indicate that an independent monitor, selected with prosecutor approval, verifies and reports on the organization's compliance, and state the organization's obligations to cooperate with and pay the monitor." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_c.kind with
    | .permission => (if x.hasAgreement then x.hasIndependentMonitorTerms else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_c.Findings) : Prop :=
  (x.hasAgreement = true) ∧ (x.hasIndependentMonitorTerms = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_34_3_c] <;> grind

end cc_715_34_3_c

namespace cc_715_35

structure Findings where
  hasMonitorCandidate : Bool
  hasPreviousOrCurrentRelationship : Bool
  hasActualOrPerceivedImpact : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_35.statement =
      "Must notify the prosecutor in writing of any previous or ongoing relationship, particularly with the organization or its representatives, that may have a real or perceived impact on the candidate's ability to provide independent verification." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_35.kind with
    | .duty => (if (if x.hasMonitorCandidate then x.hasPreviousOrCurrentRelationship else false) then x.hasActualOrPerceivedImpact else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_35.Findings) : Prop :=
  (x.hasMonitorCandidate = true) ∧ (x.hasPreviousOrCurrentRelationship = true) ∧ (x.hasActualOrPerceivedImpact = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_35.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_35.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_35] <;> grind

end cc_715_35

namespace cc_715_36_1

structure Findings where
  p1 : Bool -- The organization accepted the negotiation offer according to the s. 715.33 notice

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The organization accepted the negotiation offer according to the s. 715.33 notice" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_1.statement =
      "After the organization accepts the offer to negotiate under the s. 715.33 notice, the prosecutor must take reasonable steps to inform any victim or third party acting for the victim that a remediation agreement may be entered into." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_1.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_1, lookup] <;> grind

end cc_715_36_1

namespace cc_715_36_2

structure Findings where
  hasNoticeRegime : Bool
  hasReasonableApplication : Bool
  hasLikelyInterference : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_2.statement =
      "Must be construed and applied reasonably in the circumstances and so as not likely to interfere with the proper administration of justice, including prosecutorial discretion or timely negotiation and conclusion of an agreement." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_2.kind with
    | .definition => (if (if x.hasNoticeRegime then x.hasReasonableApplication else false) then (!x.hasLikelyInterference) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_2.Findings) : Prop :=
  (x.hasNoticeRegime = true) ∧ (x.hasReasonableApplication = true) ∧ ¬ (x.hasLikelyInterference = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_2] <;> grind

end cc_715_36_2

namespace cc_715_36_3

structure Findings where
  p1 : Bool -- The prosecutor elects not to inform a victim or third party under subsection (1)
  p2 : Bool -- The prosecutor applies to the court for approval

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor elects not to inform a victim or third party under subsection (1)" then x.p1 else
  if label = "The prosecutor applies to the court for approval" then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_3.statement =
      "If the prosecutor elects not to inform a victim or third party under subsection (1), the prosecutor must give the court, when applying for approval, reasons why informing them was inappropriate in the circumstances." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_3.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_3.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_36_3, lookup] <;> grind

end cc_715_36_3

namespace cc_715_37_1

structure Findings where
  p1 : Bool -- The prosecutor and organization agreed to the agreement terms

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor and organization agreed to the agreement terms" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_1.statement =
      "When the prosecutor and organization agree to the terms of a remediation agreement, the prosecutor must apply in writing to the court for an order approving it." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_1.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_1, lookup] <;> grind

end cc_715_37_1

namespace cc_715_37_2

structure Findings where
  hasRemediationAgreement : Bool
  hasCourtApproval : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_2.statement =
      "The agreement comes into force only subject to court approval." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_2.kind with
    | .applicationGate => (if x.hasRemediationAgreement then x.hasCourtApproval else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_2.Findings) : Prop :=
  (x.hasRemediationAgreement = true) ∧ (x.hasCourtApproval = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_2] <;> grind

end cc_715_37_2

namespace cc_715_37_3

structure Findings where
  hasApprovalInquiry : Bool
  hasRelevantFactors : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_3.statement =
      "To decide whether to approve the agreement, the court must consider the reparations, statement and other measure referred to in s. 715.34(1)(g), reasons under s. 715.36(3), any victim or community impact statement presented, and the victim surcharge under s. 715.34(1)(h)." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_3.kind with
    | .duty => (if x.hasApprovalInquiry then x.hasRelevantFactors else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_3.Findings) : Prop :=
  (x.hasApprovalInquiry = true) ∧ (x.hasRelevantFactors = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_3] <;> grind

end cc_715_37_3

namespace cc_715_37_4

structure Findings where
  hasImpactStatement : Bool
  hasSubsection722_6 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4.statement =
      "For a victim or community impact statement under subsection (3)(c), the rules in ss. 722 to 722.2 apply with necessary modifications, except subsection 722(6)." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4.kind with
    | .applicationGate => (if x.hasImpactStatement then (!x.hasSubsection722_6) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4.Findings) : Prop :=
  (x.hasImpactStatement = true) ∧ ¬ (x.hasSubsection722_6 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4] <;> grind

end cc_715_37_4

namespace cc_715_37_4_a

structure Findings where
  hasApprovalInquiry : Bool
  hasImpactStatement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_a.statement =
      "Must consider a victim or community impact statement, and any other evidence concerning a victim, when deciding whether to approve the agreement under subsection (6)." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_a.kind with
    | .duty => (if x.hasApprovalInquiry then x.hasImpactStatement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_a.Findings) : Prop :=
  (x.hasApprovalInquiry = true) ∧ (x.hasImpactStatement = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_a] <;> grind

end cc_715_37_4_a

namespace cc_715_37_4_b

structure Findings where
  hasApprovalInquiry : Bool
  hasInquiryUnder722 : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_b.statement =
      "Must make the inquiry referred to in subsection 722(2) at the application hearing." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_b.kind with
    | .duty => (if x.hasApprovalInquiry then x.hasInquiryUnder722 else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_b.Findings) : Prop :=
  (x.hasApprovalInquiry = true) ∧ (x.hasInquiryUnder722 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_b] <;> grind

end cc_715_37_4_b

namespace cc_715_37_4_c

structure Findings where
  hasImpactStatement : Bool
  hasClerkTransmissionDuty : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_c.statement =
      "Has the clerk's duty under s. 722.1 or s. 722.2(5) to make reasonable efforts to provide the organization or its counsel a copy of the statement as soon as feasible after obtaining it." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_c.kind with
    | .duty => (if x.hasImpactStatement then x.hasClerkTransmissionDuty else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_c.Findings) : Prop :=
  (x.hasImpactStatement = true) ∧ (x.hasClerkTransmissionDuty = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_4_c] <;> grind

end cc_715_37_4_c

namespace cc_715_37_5

structure Findings where
  p1 : Bool -- The prosecutor may select another percentage considered appropriate in the circumstances

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The prosecutor may select another percentage considered appropriate in the circumstances" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_5.statement =
      "For s. 715.34(1)(h), the surcharge is 30% of a penalty under paragraph (1)(f), or another percentage the prosecutor considers appropriate, and is payable to the treasurer of the province where the approval application is made." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_5.kind with
    | .definition => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_5.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_5.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_5.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_5, lookup] <;> grind

end cc_715_37_5

namespace cc_715_37_6

structure Findings where
  p1 : Bool -- The organization is charged with an offence covered by the agreement
  p2 : Bool -- The agreement is in the public interest
  p3 : Bool -- The terms are fair, reasonable and proportionate to the gravity of the offence

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The organization is charged with an offence covered by the agreement" then x.p1 else
  if label = "The agreement is in the public interest" then x.p2 else
  if label = "The terms are fair, reasonable and proportionate to the gravity of the offence" then x.p3 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_6.statement =
      "Must by order approve the agreement if satisfied that the organization is charged with a covered offence, the agreement is in the public interest, and its terms are fair, reasonable and proportionate to the gravity of the offence." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_6.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_6.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_6.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_6.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_6, lookup] <;> grind

end cc_715_37_6

namespace cc_715_37_7

structure Findings where
  p1 : Bool -- The court approved the remediation agreement

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The court approved the remediation agreement" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_7.statement =
      "As soon as practicable after approval, must direct the clerk or other proper court officer to enter on the record that proceedings against the organization for each covered offence are stayed by that direction; the entry must be made immediately, after which the proceedings are stayed." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_7.kind with
    | .duty => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_7.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_7.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_7.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_7, lookup] <;> grind

end cc_715_37_7

namespace cc_715_37_8

structure Findings where
  p1 : Bool -- The agreement is in force

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The agreement is in force" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_8.statement =
      "No other proceedings may be initiated against the organization for the same offence while the agreement is in force." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_8.kind with
    | .prohibition => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_8.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_8.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_8, lookup] <;> grind

end cc_715_37_8

namespace cc_715_37_9

structure Findings where
  p1 : Bool -- The agreement is in force

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The agreement is in force" then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_9.statement =
      "The English text says that the running of the limitation period is suspended while the agreement is in force; the French text says it is interrupted (interrompu). This records the source wording divergence without asserting that the two effects are equivalent." then
    match CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_9.kind with
    | .definition => CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_9.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_9.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_9.Findings) :
    reference x ↔ CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcRemediationAgreementsApproval.rule_cc_715_37_9, lookup] <;> grind

end cc_715_37_9

end CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning

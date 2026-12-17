import CaLaw.Semantics.OasPaymentConditions

/-!
# CaLaw.Semantics.OasPaymentFindings: Old Age Security payment rules on supplied findings

References and correspondence theorems for thirteen rules of the
oas-pension-payment block whose typed condition is a conjunction of
supplied findings: Old Age Security Act ss. 8(1) (commencement),
8(2.1), 9(1) and 9(3) (resumption), 9(5), 9.1(1) to (3), 9.2 and 9.3
(snapshot 855cdfc; see the interp-oas-* files in
semantic/interpretations).

Each theorem states that the findings the pinned text names are
exactly the findings the generated rule requires, no more and no
fewer. That is the whole of what is proved for these rules. Whether a
finding is true of a real person is not formalized.
-/
namespace CaLaw.Semantics.OasPaymentFindings

open CaLaw.Rules CaLaw.Rules.OasPensionPayment
open CaLaw.Semantics.OasPaymentConditions (found)

/-! ## Section 8(1): commencement of payment -/

/-- Reference only, first branch of subsection (1): the application for
    the pension has been approved. -/
def commencementReference (c : OasPensionCase) : Prop :=
  found c .applicationApproved

theorem commencement_iff (c : OasPensionCase) :
    commencementReference c ↔
      evalRuleOasPensionCond rule_OASPAY_8_1A c = true := by
  simp [commencementReference, found, evalRuleOasPensionCond, rule_OASPAY_8_1A,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 8(2.1): incarcerated persons -/

/-- Reference only: the person is one described in subsection 5(3), the
    application is approved while the person is incarcerated, the
    person is released, and the person notifies the Minister in
    writing before or after release. -/
def incarceratedCommencementReference (c : OasPensionCase) : Prop :=
  found c .describedInS5_3 ∧
    found c .applicationApprovedWhileIncarcerated ∧
    found c .releasedFromIncarceration ∧
    found c .notifiesMinisterInWritingBeforeOrAfterRelease

theorem incarceratedCommencement_iff (c : OasPensionCase) :
    incarceratedCommencementReference c ↔
      evalRuleOasPensionCond rule_OASPAY_8_2_1 c = true := by
  simp [incarceratedCommencementReference, found, evalRuleOasPensionCond, rule_OASPAY_8_2_1,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

/-! ## Section 9(1), (3) and (5): resumption and failure to comply -/

/-- Reference only, closing words of subsection (1): payment was
    suspended under that subsection and the pensioner returns to
    Canada. -/
def resumptionOnReturnReference (c : OasPensionCase) : Prop :=
  found c .pensionSuspendedUnderS9_1 ∧
    found c .pensionerReturnsToCanada

theorem resumptionOnReturn_iff (c : OasPensionCase) :
    resumptionOnReturnReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_1B c = true := by
  simp [resumptionOnReturnReference, found, evalRuleOasPensionCond, rule_OASPAY_9_1B,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, closing words of subsection (3): payment was
    suspended under that subsection and the pensioner resumes
    residence in Canada. -/
def resumptionOnResidenceReference (c : OasPensionCase) : Prop :=
  found c .pensionSuspendedUnderS9_3 ∧
    found c .pensionerResumesResidenceInCanada

theorem resumptionOnResidence_iff (c : OasPensionCase) :
    resumptionOnResidenceReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_3B c = true := by
  simp [resumptionOnResidenceReference, found, evalRuleOasPensionCond, rule_OASPAY_9_3B,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, first branch of subsection (5): the pensioner fails
    to comply with a provision of the Act or the regulations. -/
def nonComplianceReference (c : OasPensionCase) : Prop :=
  found c .pensionerFailsToComplyWithActOrRegulations

theorem nonCompliance_iff (c : OasPensionCase) :
    nonComplianceReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_5A c = true := by
  simp [nonComplianceReference, found, evalRuleOasPensionCond, rule_OASPAY_9_5A,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, second branch of subsection (5): the pension was
    suspended under that subsection and the pensioner has complied
    with those provisions. -/
def resumptionOnComplianceReference (c : OasPensionCase) : Prop :=
  found c .pensionSuspendedUnderS9_5 ∧
    found c .pensionerHasCompliedWithProvisions

theorem resumptionOnCompliance_iff (c : OasPensionCase) :
    resumptionOnComplianceReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_5B c = true := by
  simp [resumptionOnComplianceReference, found, evalRuleOasPensionCond, rule_OASPAY_9_5B,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 9.1(1) to (3): request that the pension cease -/

/-- Reference only, subsection (1): the request is made to the Minister
    in writing. -/
def cessationRequestReference (c : OasPensionCase) : Prop :=
  found c .requestMadeToMinisterInWriting

theorem cessationRequest_iff (c : OasPensionCase) :
    cessationRequestReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_1_1 c = true := by
  simp [cessationRequestReference, found, evalRuleOasPensionCond, rule_OASPAY_9_1_1,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (2): the Minister approves a request
    under subsection (1). -/
def cessationReference (c : OasPensionCase) : Prop :=
  found c .ministerApprovesRequestUnderS9_1_1

theorem cessation_iff (c : OasPensionCase) :
    cessationReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_1_2 c = true := by
  simp [cessationReference, found, evalRuleOasPensionCond, rule_OASPAY_9_1_2,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, subsection (3): the pension has ceased to be payable
    under subsection (2) and the request is made to the Minister in
    writing. -/
def reinstatementRequestReference (c : OasPensionCase) : Prop :=
  found c .pensionCeasedPayableUnderS9_1_2 ∧
    found c .requestMadeToMinisterInWriting

theorem reinstatementRequest_iff (c : OasPensionCase) :
    reinstatementRequestReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_1_3 c = true := by
  simp [reinstatementRequestReference, found, evalRuleOasPensionCond, rule_OASPAY_9_1_3,
    evalOasPensionCond, oasPensionFactHolds]

/-! ## Section 9.2: resumption after release -/

/-- Reference only: payment is suspended by virtue of subsection 5(3),
    the pensioner is released, and the pensioner notifies the Minister
    in writing before or after release. -/
def resumptionAfterReleaseReference (c : OasPensionCase) : Prop :=
  found c .pensionSuspendedByVirtueOfS5_3 ∧
    found c .releasedFromIncarceration ∧
    found c .notifiesMinisterInWritingBeforeOrAfterRelease

theorem resumptionAfterRelease_iff (c : OasPensionCase) :
    resumptionAfterReleaseReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_2_RESUME c = true := by
  simp [resumptionAfterReleaseReference, found, evalRuleOasPensionCond, rule_OASPAY_9_2_RESUME,
    evalOasPensionCond, oasPensionFactHolds, and_assoc]

/-! ## Section 9.3: cancellation of pension -/

/-- Reference only, subsection (1): payment of the pension has commenced
    and the request is made in the prescribed manner and within the
    prescribed time. -/
def cancellationRequestReference (c : OasPensionCase) : Prop :=
  found c .pensionPaymentCommenced ∧
    found c .cancellationRequestInPrescribedMannerAndTime

theorem cancellationRequest_iff (c : OasPensionCase) :
    cancellationRequestReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_3_1 c = true := by
  simp [cancellationRequestReference, found, evalRuleOasPensionCond, rule_OASPAY_9_3_1,
    evalOasPensionCond, oasPensionFactHolds]

/-- Reference only, opening words of subsection (2), shared by
    paragraphs (a) and (b): the request is granted and the amounts are
    repaid within the prescribed time. -/
def cancellationEffectReference (c : OasPensionCase) : Prop :=
  found c .cancellationRequestGranted ∧
    found c .amountsRepaidWithinPrescribedTime

theorem applicationDeemedNeverMade_iff (c : OasPensionCase) :
    cancellationEffectReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_3_2_a c = true := by
  simp [cancellationEffectReference, found, evalRuleOasPensionCond, rule_OASPAY_9_3_2_a,
    evalOasPensionCond, oasPensionFactHolds]

theorem pensionDeemedNotPayable_iff (c : OasPensionCase) :
    cancellationEffectReference c ↔
      evalRuleOasPensionCond rule_OASPAY_9_3_2_b c = true := by
  simp [cancellationEffectReference, found, evalRuleOasPensionCond, rule_OASPAY_9_3_2_b,
    evalOasPensionCond, oasPensionFactHolds]

end CaLaw.Semantics.OasPaymentFindings

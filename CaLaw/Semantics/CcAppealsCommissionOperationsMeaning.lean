import CaLaw.Rules.CcAppealsCommissionOperations

/-! cc-appeals-commission-operations. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcAppealsCommissionOperationsMeaning
open CaLaw.Rules

namespace CC_696_8

structure Findings where
  hasCommission : Bool
  hasApplicant : Bool
  hasPotentialApplicant : Bool
  hasAnywhereInCanada : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_8.statement =
      "The Commission must ensure that applicants and potential applicants can readily communicate with it from anywhere in Canada. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_8.kind with
    | .duty => (if (if x.hasCommission then (if x.hasApplicant then true else x.hasPotentialApplicant) else false) then x.hasAnywhereInCanada else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_8.Findings) : Prop :=
  (x.hasCommission = true) ∧ ((x.hasApplicant = true) ∨ (x.hasPotentialApplicant = true)) ∧ (x.hasAnywhereInCanada = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_8.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_8] <;> grind

end CC_696_8

namespace CC_696_81

structure Findings where
  hasCommission : Bool
  hasWebsiteMandate : Bool
  hasPublicMandateAndMiscarriageInformation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_81.statement =
      "The Commission must publish information about its mandate on its website and provide the public, including potential applicants, information about its mandate and miscarriages of justice." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_81.kind with
    | .duty => (if (if x.hasCommission then x.hasWebsiteMandate else false) then x.hasPublicMandateAndMiscarriageInformation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_81.Findings) : Prop :=
  (x.hasCommission = true) ∧ (x.hasWebsiteMandate = true) ∧ (x.hasPublicMandateAndMiscarriageInformation = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_81.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_81.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_81] <;> grind

end CC_696_81

namespace CC_696_82_1

structure Findings where
  hasCommission : Bool
  hasCarryingOutMandate : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_1.statement =
      "The Commission must carry out its mandate transparently." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_1.kind with
    | .duty => (if x.hasCommission then x.hasCarryingOutMandate else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_1.Findings) : Prop :=
  (x.hasCommission = true) ∧ (x.hasCarryingOutMandate = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_1] <;> grind

end CC_696_82_1

namespace CC_696_82_2

structure Findings where
  p1 : Bool -- The manner protects confidential information.
  p2 : Bool -- The manner is not likely to interfere with the proper administration of justice in relation to a matter the Commission directs to a court for a new trial or hearing or refers to a court of appeal for a hearing and determination.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The manner protects confidential information." then x.p1 else
  if label = "The manner is not likely to interfere with the proper administration of justice in relation to a matter the Commission directs to a court for a new trial or hearing or refers to a court of appeal for a hearing and determination." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_2.statement =
      "The Commission must publish its decisions on its website in a manner that protects confidential information and is not likely to interfere with the proper administration of justice in a matter it directs to a court for a new trial or hearing or refers to a court of appeal for a hearing and determination." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_2.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_82_2, lookup] <;> grind

end CC_696_82_2

namespace CC_696_83_1

structure Findings where
  hasCommission : Bool
  hasPolicyForWorkOrManagement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_1.statement =
      "The Commission may adopt policies generally to carry out its work and manage its affairs, including policies about its procedures and practices." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_1.kind with
    | .power => (if x.hasCommission then x.hasPolicyForWorkOrManagement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_1.Findings) : Prop :=
  (x.hasCommission = true) ∧ (x.hasPolicyForWorkOrManagement = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_1] <;> grind

end CC_696_83_1

namespace CC_696_83_2

structure Findings where
  p1 : Bool -- The policies address each subject listed in paragraphs 696.83(2)(a) to (e).

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The policies address each subject listed in paragraphs 696.83(2)(a) to (e)." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_2.statement =
      "The Commission must adopt policies respecting applications; each review-process stage; applications made on behalf of persons; notices and other information to applicants, representatives, attorneys general and other interested persons including victims; and Commission meetings." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_2.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_2, lookup] <;> grind

end CC_696_83_2

namespace CC_696_83_3

structure Findings where
  hasCommission : Bool
  hasAdoptedPolicy : Bool
  hasWebsitePublication : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_3.statement =
      "The Commission must publish its policies on its website." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_3.kind with
    | .duty => (if (if x.hasCommission then x.hasAdoptedPolicy else false) then x.hasWebsitePublication else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_3.Findings) : Prop :=
  (x.hasCommission = true) ∧ (x.hasAdoptedPolicy = true) ∧ (x.hasWebsitePublication = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_3] <;> grind

end CC_696_83_3

namespace CC_696_83_4

structure Findings where
  hasCommissionPolicy : Bool
  hasStatutoryInstrumentsActInquiry : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_4.statement =
      "The Statutory Instruments Act does not apply to policies adopted by the Commission. The Act is not encoded here." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_4.kind with
    | .exemption => (if x.hasCommissionPolicy then x.hasStatutoryInstrumentsActInquiry else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_4.Findings) : Prop :=
  (x.hasCommissionPolicy = true) ∧ (x.hasStatutoryInstrumentsActInquiry = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_4.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_83_4] <;> grind

end CC_696_83_4

namespace CC_696_84_1_a

structure Findings where
  p1 : Bool -- The direction is given in carrying out the Commission's mandate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The direction is given in carrying out the Commission's mandate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a.statement =
      "In carrying out its mandate, the Commission may direct employees to give applicants and potential applicants general information and guidance about applications and each stage of the review process. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a, lookup] <;> grind

end CC_696_84_1_a

namespace CC_696_84_1_a_1

structure Findings where
  p1 : Bool -- The direction is given in carrying out the Commission's mandate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The direction is given in carrying out the Commission's mandate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a_1.statement =
      "In carrying out its mandate, the Commission may direct employees to notify the Correctional Service of Canada and the Parole Board of Canada of the importance of ensuring applicants and potential applicants do not face barriers to or exclusion from programs, services or conditional-release processes because they applied for miscarriage-of-justice review. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a_1.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_a_1, lookup] <;> grind

end CC_696_84_1_a_1

namespace CC_696_84_1_b

structure Findings where
  p1 : Bool -- The contract is entered into in carrying out the Commission's mandate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The contract is entered into in carrying out the Commission's mandate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_b.statement =
      "In carrying out its mandate, the Commission may enter into contracts in its own name." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_b.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_b, lookup] <;> grind

end CC_696_84_1_b

namespace CC_696_84_1_c

structure Findings where
  p1 : Bool -- The support is provided in carrying out the Commission's mandate.
  p2 : Bool -- The support is for an applicant in need.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The support is provided in carrying out the Commission's mandate." then x.p1 else
  if label = "The support is for an applicant in need." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_c.statement =
      "In carrying out its mandate, the Commission may provide supports to applicants in need, including by contracting with service providers to provide those supports." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_c.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_c.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_c, lookup] <;> grind

end CC_696_84_1_c

namespace CC_696_84_1_d

structure Findings where
  p1 : Bool -- The contract is entered into in carrying out the Commission's mandate.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The contract is entered into in carrying out the Commission's mandate." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_d.statement =
      "In carrying out its mandate, the Commission may contract with persons whose technical or specialized knowledge assists the Commission's work." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_d.kind with
    | .power => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_1_d, lookup] <;> grind

end CC_696_84_1_d

namespace CC_696_84_2_a

structure Findings where
  hasApplicantInNeed : Bool
  hasCommunityServiceReferral : Bool
  hasCommunityServiceAccessAssistance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_a.statement =
      "For paragraph 696.84(1)(c), supports to applicants in need include directing them to community services for persons in need or helping them access those services." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_a.kind with
    | .definition => (if x.hasApplicantInNeed then (if x.hasCommunityServiceReferral then true else x.hasCommunityServiceAccessAssistance) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_a.Findings) : Prop :=
  (x.hasApplicantInNeed = true) ∧ ((x.hasCommunityServiceReferral = true) ∨ (x.hasCommunityServiceAccessAssistance = true))

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_a] <;> grind

end CC_696_84_2_a

namespace CC_696_84_2_b

structure Findings where
  hasApplicantInNeed : Bool
  hasTranslation : Bool
  hasInterpretation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_b.statement =
      "For paragraph 696.84(1)(c), supports to applicants in need include translation and interpretation services." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_b.kind with
    | .definition => (if x.hasApplicantInNeed then (if x.hasTranslation then true else x.hasInterpretation) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_b.Findings) : Prop :=
  (x.hasApplicantInNeed = true) ∧ ((x.hasTranslation = true) ∨ (x.hasInterpretation = true))

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_b] <;> grind

end CC_696_84_2_b

namespace CC_696_84_2_c

structure Findings where
  p1 : Bool -- The applicant is without means.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The applicant is without means." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_c.statement =
      "For paragraph 696.84(1)(c), supports to applicants in need include assisting applicants without means with necessities such as food and housing." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_c.kind with
    | .definition => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_c, lookup] <;> grind

end CC_696_84_2_c

namespace CC_696_84_2_d

structure Findings where
  p1 : Bool -- The applicant is without means.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The applicant is without means." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_d.statement =
      "For paragraph 696.84(1)(c), supports to applicants in need include assisting applicants without means to obtain legal assistance for making an application or providing a written response to an investigation report prepared by the Commission." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_d.kind with
    | .definition => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_d.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_d.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_d.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_d.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_84_2_d, lookup] <;> grind

end CC_696_84_2_d

namespace CC_696_85

structure Findings where
  hasCommissionOrEmployee : Bool
  hasHandlesInformationOrDocuments : Bool
  hasApplicableSecurityProcedures : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_85.statement =
      "The Commission and its employees must follow established procedures and practices for secure handling, storage, transportation and transmission of information or documents, including applicable Treasury Board policy or directive requirements." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_85.kind with
    | .duty => (if (if x.hasCommissionOrEmployee then x.hasHandlesInformationOrDocuments else false) then x.hasApplicableSecurityProcedures else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_85.Findings) : Prop :=
  (x.hasCommissionOrEmployee = true) ∧ (x.hasHandlesInformationOrDocuments = true) ∧ (x.hasApplicableSecurityProcedures = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_85.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_85.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_85] <;> grind

end CC_696_85

namespace CC_696_86

structure Findings where
  hasNecessaryStaff : Bool
  hasAppointmentUnderPublicServiceEmploymentAct : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_86.statement =
      "Employees necessary for the proper conduct of the Commission's work are to be appointed in accordance with the Public Service Employment Act; the provision does not identify the appointing actor. That Act is not encoded here." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_86.kind with
    | .duty => (if x.hasNecessaryStaff then x.hasAppointmentUnderPublicServiceEmploymentAct else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_86.Findings) : Prop :=
  (x.hasNecessaryStaff = true) ∧ (x.hasAppointmentUnderPublicServiceEmploymentAct = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_86.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_86.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_86] <;> grind

end CC_696_86

namespace CC_696_87_1

structure Findings where
  hasFiscalYearEnded : Bool
  hasChiefCommissioner : Bool
  hasReportToMinisterWithinFiveMonths : Bool
  hasRequiredContents : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_1.statement =
      "Within five months after each fiscal year ends, the Chief Commissioner must submit to the Minister a report for that fiscal year stating the number of applications received; applicant statistics disaggregated, to the extent possible, by gender identity, age, race, ethnic origin, language, disability, income and other identity factors considered in gender-based analysis; investigations started and completed; matters directed to courts for new trials or hearings; matters referred to courts of appeal; applications dismissed; outcomes of directed and referred matters; average time from application receipt to final decision; applicants in need receiving supports; amounts paid to support service providers, disaggregated by support type to the extent possible; and other activity information the Chief Commissioner considers relevant." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_1.kind with
    | .duty => (if (if (if x.hasFiscalYearEnded then x.hasChiefCommissioner else false) then x.hasReportToMinisterWithinFiveMonths else false) then x.hasRequiredContents else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_1.Findings) : Prop :=
  (x.hasFiscalYearEnded = true) ∧ (x.hasChiefCommissioner = true) ∧ (x.hasReportToMinisterWithinFiveMonths = true) ∧ (x.hasRequiredContents = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_1] <;> grind

end CC_696_87_1

namespace CC_696_87_2

structure Findings where
  p1 : Bool -- The Minister has received the report.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The Minister has received the report." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_2.statement =
      "The Minister must cause the report to be laid before each House of Parliament on one of its first 30 sitting days after the day on which the Minister received the report." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_2.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_2.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_2, lookup] <;> grind

end CC_696_87_2

namespace CC_696_87_3

structure Findings where
  p1 : Bool -- The annual report has been tabled.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The annual report has been tabled." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_3.statement =
      "After the annual report has been tabled, the Commission must publish it on its website." then
    match CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_3.kind with
    | .duty => CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_3.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_3.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_3.Findings) :
    reference x ↔ CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcAppealsCommissionOperations.rule_CC_696_87_3, lookup] <;> grind

end CC_696_87_3

end CaLaw.Semantics.CcAppealsCommissionOperationsMeaning

import CaLaw.Rules.AuthorityPeaceOfficers

/-! cc-authority-peace-officers. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.AuthorityPeaceOfficersMeaning
open CaLaw.Rules

namespace CC_25_2

structure Findings where
  hasExecutingUnderAuthority : Bool
  hasAssistingExecutor : Bool
  hasGoodFaith : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_2.statement =
      "Where a person is required or authorized by law to execute a process or to carry out a sentence, that person, or any person who assists them, is justified, if acting in good faith, in executing the process or carrying out the sentence, even though the process or sentence is defective or was issued or imposed without jurisdiction or in excess of jurisdiction. Extends pilot-cc's s. 25(1), (3), (4) and (5), relied on by reference. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_2.kind with
    | .permission => (if (if x.hasExecutingUnderAuthority then true else x.hasAssistingExecutor) then x.hasGoodFaith else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2.Findings) : Prop :=
  ((x.hasExecutingUnderAuthority = true) ∨ (x.hasAssistingExecutor = true)) ∧ (x.hasGoodFaith = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_2] <;> grind

end CC_25_2

namespace CC_25_1_1_CA

structure Findings where
  hasRcmpAndSafetyMinister : Bool
  hasProvincialPoliceAndPolicingMinister : Bool
  hasOtherOfficerAndEnforcementMinister : Bool
  hasMinisterPersonally : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_CA.statement =
      "In ss. 25.1 to 25.4, the competent authority for a public officer or senior official is, personally: (a) for a member of the Royal Canadian Mounted Police, the Minister of Public Safety and Emergency Preparedness; (b) for a member of a police service constituted under provincial law, the Minister responsible for policing in the province; (c) for any other public officer or senior official, the Minister responsible for the Act of Parliament the officer or official has the power to enforce." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_CA.kind with
    | .definition => (if (if (if x.hasRcmpAndSafetyMinister then true else x.hasProvincialPoliceAndPolicingMinister) then true else x.hasOtherOfficerAndEnforcementMinister) then x.hasMinisterPersonally else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_CA.Findings) : Prop :=
  ((x.hasRcmpAndSafetyMinister = true) ∨ (x.hasProvincialPoliceAndPolicingMinister = true) ∨ (x.hasOtherOfficerAndEnforcementMinister = true)) ∧ (x.hasMinisterPersonally = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_CA.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_CA.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_CA] <;> grind

end CC_25_1_1_CA

namespace CC_25_1_1_PO

structure Findings where
  hasPeaceOfficer : Bool
  hasPublicOfficerWithFederalPeacePowers : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_PO.statement =
      "In ss. 25.1 to 25.4, a public officer is a peace officer, or a public officer who has the powers of a peace officer under an Act of Parliament (peace officer and public officer in s. 2, relied on by reference)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_PO.kind with
    | .definition => (if x.hasPeaceOfficer then true else x.hasPublicOfficerWithFederalPeacePowers)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_PO.Findings) : Prop :=
  ((x.hasPeaceOfficer = true) ∨ (x.hasPublicOfficerWithFederalPeacePowers = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_PO.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_PO.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_PO] <;> grind

end CC_25_1_1_PO

namespace CC_25_1_1_SO

structure Findings where
  hasSeniorEnforcementResponsibility : Bool
  hasDesignatedUnderSubsectionFive : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_SO.statement =
      "In ss. 25.1 to 25.4, a senior official is a senior official responsible for law enforcement who is designated under s. 25.1(5)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_SO.kind with
    | .definition => (if x.hasSeniorEnforcementResponsibility then x.hasDesignatedUnderSubsectionFive else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_SO.Findings) : Prop :=
  (x.hasSeniorEnforcementResponsibility = true) ∧ (x.hasDesignatedUnderSubsectionFive = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_SO.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_SO.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_1_SO] <;> grind

end CC_25_1_1_SO

namespace CC_25_1_2

structure Findings where
  hasEffectiveEnforcement : Bool
  hasRuleOfLaw : Bool
  hasExpressJustificationLimits : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_2.statement =
      "Statement of principle: the provision declares that it is in the public interest to ensure that public officers may effectively carry out their law enforcement duties in accordance with the rule of law and, to that end, to expressly recognize in law a justification for public officers and persons acting at their direction to commit acts or omissions that would otherwise be offences (the recognition itself is s. 25.1(8) and (10)). A purpose provision, carried as kind definition (it states the reading the justification in s. 25.1(8) and (10) serves); it grants nothing itself." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_2.kind with
    | .definition => (if (if x.hasEffectiveEnforcement then x.hasRuleOfLaw else false) then x.hasExpressJustificationLimits else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_2.Findings) : Prop :=
  (x.hasEffectiveEnforcement = true) ∧ (x.hasRuleOfLaw = true) ∧ (x.hasExpressJustificationLimits = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_2] <;> grind

end CC_25_1_2

namespace CC_25_1_3

structure Findings where
  hasCompetentAuthority : Bool
  hasPublicOfficer : Bool
  hasOversightWhereRequired : Bool
  hasSeniorAdvice : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3.statement =
      "A competent authority may designate public officers for the purposes of ss. 25.1 to 25.4, subject to the civilian-oversight condition in s. 25.1(3.1) (for the RCMP and provincial police ministers) and the considerations in s. 25.1(4)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3.kind with
    | .power => (if (if (if x.hasCompetentAuthority then x.hasPublicOfficer else false) then x.hasOversightWhereRequired else false) then x.hasSeniorAdvice else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3.Findings) : Prop :=
  (x.hasCompetentAuthority = true) ∧ (x.hasPublicOfficer = true) ∧ (x.hasOversightWhereRequired = true) ∧ (x.hasSeniorAdvice = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3] <;> grind

end CC_25_1_3

namespace CC_25_1_3_1

structure Findings where
  hasRcmpOrProvincialMinister : Bool
  hasCivilianOversightAuthority : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3_1.statement =
      "The Minister of Public Safety and Emergency Preparedness (for the RCMP) and a provincial minister responsible for policing may not designate a public officer under s. 25.1(3) unless there is a public authority, composed of persons who are not peace officers, that may review the public officer's conduct. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3_1.kind with
    | .prohibition => (if x.hasRcmpOrProvincialMinister then (!x.hasCivilianOversightAuthority) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_1.Findings) : Prop :=
  (x.hasRcmpOrProvincialMinister = true) ∧ ¬ (x.hasCivilianOversightAuthority = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3_1] <;> grind

end CC_25_1_3_1

namespace CC_25_1_3_2

structure Findings where
  hasFederalCabinet : Bool
  hasProvincialCabinet : Bool
  hasDesignatedPersonOrBody : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3_2.statement =
      "The Governor in Council or a province's lieutenant governor in council, as the case may be, may designate a person or body as a public authority for s. 25.1(3.1), and the designation is conclusive evidence that the person or body is such a public authority." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3_2.kind with
    | .power => (if (if x.hasFederalCabinet then true else x.hasProvincialCabinet) then x.hasDesignatedPersonOrBody else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_2.Findings) : Prop :=
  ((x.hasFederalCabinet = true) ∨ (x.hasProvincialCabinet = true)) ∧ (x.hasDesignatedPersonOrBody = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_3_2] <;> grind

end CC_25_1_3_2

namespace CC_25_1_4

structure Findings where
  hasOrdinaryDesignation : Bool
  hasSeniorAdvice : Bool
  hasGeneralDutiesConsidered : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_4.statement =
      "The competent authority shall make designations under s. 25.1(3) on the advice of a senior official, and shall consider the nature of the public officer's law enforcement duties generally, rather than any particular investigation or enforcement activity. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_4.kind with
    | .duty => (if (if x.hasOrdinaryDesignation then x.hasSeniorAdvice else false) then x.hasGeneralDutiesConsidered else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_4.Findings) : Prop :=
  (x.hasOrdinaryDesignation = true) ∧ (x.hasSeniorAdvice = true) ∧ (x.hasGeneralDutiesConsidered = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_4.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_4] <;> grind

end CC_25_1_4

namespace CC_25_1_5

structure Findings where
  hasCompetentAuthority : Bool
  hasSeniorOfficial : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_5.statement =
      "A competent authority may designate senior officials for the purposes of ss. 25.1 to 25.4." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_5.kind with
    | .power => (if x.hasCompetentAuthority then x.hasSeniorOfficial else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_5.Findings) : Prop :=
  (x.hasCompetentAuthority = true) ∧ (x.hasSeniorOfficial = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_5.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_5] <;> grind

end CC_25_1_5

namespace CC_25_1_6

structure Findings where
  hasExigencyPreventsOrdinaryDesignation : Bool
  hasOtherwiseJustifiedInOfficialsOpinion : Bool
  hasAtMost48Hours : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_6.statement =
      "A senior official may designate a public officer for the purposes of ss. 25.1 to 25.4 for not more than 48 hours, if of the opinion that (a) by reason of exigent circumstances it is not feasible for the competent authority to designate under s. 25.1(3), and (b) in the circumstances the public officer would be justified in committing an act or omission that would otherwise be an offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_6.kind with
    | .power => (if (if x.hasExigencyPreventsOrdinaryDesignation then x.hasOtherwiseJustifiedInOfficialsOpinion else false) then x.hasAtMost48Hours else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6.Findings) : Prop :=
  (x.hasExigencyPreventsOrdinaryDesignation = true) ∧ (x.hasOtherwiseJustifiedInOfficialsOpinion = true) ∧ (x.hasAtMost48Hours = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_6] <;> grind

end CC_25_1_6

namespace CC_25_1_6_NOTIFY

structure Findings where
  hasSeniorOfficial : Bool
  hasMadeEmergencyDesignation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_6_NOTIFY.statement =
      "A senior official who makes an emergency designation under s. 25.1(6) shall without delay notify the competent authority of it. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_6_NOTIFY.kind with
    | .duty => (if x.hasSeniorOfficial then x.hasMadeEmergencyDesignation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6_NOTIFY.Findings) : Prop :=
  (x.hasSeniorOfficial = true) ∧ (x.hasMadeEmergencyDesignation = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6_NOTIFY.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6_NOTIFY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_6_NOTIFY] <;> grind

end CC_25_1_6_NOTIFY

namespace CC_25_1_7

structure Findings where
  hasOrdinaryDesignation : Bool
  hasEmergencyDesignation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_7.statement =
      "A designation under s. 25.1(3) or (6) may be made subject to conditions, including conditions limiting (a) its duration, (b) the nature of the conduct in whose investigation a public officer may be justified in committing, or directing another to commit, acts or omissions that would otherwise be offences, and (c) those acts or omissions." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_7.kind with
    | .power => (if x.hasOrdinaryDesignation then true else x.hasEmergencyDesignation)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_7.Findings) : Prop :=
  ((x.hasOrdinaryDesignation = true) ∨ (x.hasEmergencyDesignation = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_7.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_7] <;> grind

end CC_25_1_7

namespace CC_25_1_8

structure Findings where
  hasInvestigationOrEnforcement : Bool
  hasOrdinaryOrEmergencyDesignation : Bool
  hasReasonableProportionalBelief : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_8.statement =
      "A public officer is justified in committing an act or omission, or in directing its commission under s. 25.1(10), that would otherwise be an offence, if the officer (a) is engaged in investigating an offence under, or enforcing, an Act of Parliament, or investigating criminal activity, (b) is designated under s. 25.1(3) or (6), and (c) believes on reasonable grounds that the act or omission is reasonable and proportional to the offence or criminal activity investigated, having regard to the nature of the act or omission, the nature of the investigation and the reasonable availability of other means. Cut down by s. 25.1(9), (11) and (14); s. 25.1(12) and (13) save other protections and liabilities. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_8.kind with
    | .permission => (if (if x.hasInvestigationOrEnforcement then x.hasOrdinaryOrEmergencyDesignation else false) then x.hasReasonableProportionalBelief else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_8.Findings) : Prop :=
  (x.hasInvestigationOrEnforcement = true) ∧ (x.hasOrdinaryOrEmergencyDesignation = true) ∧ (x.hasReasonableProportionalBelief = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_8.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_8.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_8] <;> grind

end CC_25_1_8

namespace CC_25_1_9

structure Findings where
  hasLikelySeriousPropertyLossOrDamage : Bool
  hasDirectsCommission : Bool
  hasBaseRequirements : Bool
  hasPersonalWrittenAuthority : Bool
  hasQualifyingExigency : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_9.statement =
      "No public officer is justified in committing an act or omission that would otherwise be an offence and would be likely to result in loss of or serious damage to property, or in directing the commission of any act or omission under s. 25.1(10) (the property words qualify only the committing limb, in English and French), unless, besides meeting s. 25.1(8)(a) to (c), the officer (a) is personally authorized in writing by a senior official who believes on reasonable grounds that it is reasonable and proportional, or (b) believes on reasonable grounds that the grounds for that authorization exist but it is not feasible to obtain it, and that the act or omission is necessary to preserve the life or safety of any person, to prevent the compromise of the identity of an undercover officer, a confidential informant or a person acting covertly under a public officer's direction and control, or to prevent the imminent loss or destruction of evidence of an indictable offence. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_9.kind with
    | .prohibition => (if (if x.hasLikelySeriousPropertyLossOrDamage then true else x.hasDirectsCommission) then (!(if x.hasBaseRequirements then (if x.hasPersonalWrittenAuthority then true else x.hasQualifyingExigency) else false)) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_9.Findings) : Prop :=
  ((x.hasLikelySeriousPropertyLossOrDamage = true) ∨ (x.hasDirectsCommission = true)) ∧ (¬ ((x.hasBaseRequirements = true) ∧ ((x.hasPersonalWrittenAuthority = true) ∨ (x.hasQualifyingExigency = true))))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_9.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_9.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_9] <;> grind

end CC_25_1_9

namespace CC_25_1_10

structure Findings where
  hasOfficerDirection : Bool
  hasReasonableBeliefInAuthority : Bool
  hasReasonableBeliefAssistingEnforcement : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_10.statement =
      "A person who commits an act or omission that would otherwise be an offence is justified if (a) a public officer directs them to commit it and they believe on reasonable grounds that the officer has the authority to give that direction, and (b) they believe on reasonable grounds that it is for the purpose of assisting the officer in the officer's law enforcement duties. Cut down by s. 25.1(11) and (14). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_10.kind with
    | .permission => (if (if x.hasOfficerDirection then x.hasReasonableBeliefInAuthority else false) then x.hasReasonableBeliefAssistingEnforcement else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_10.Findings) : Prop :=
  (x.hasOfficerDirection = true) ∧ (x.hasReasonableBeliefInAuthority = true) ∧ (x.hasReasonableBeliefAssistingEnforcement = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_10.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_10] <;> grind

end CC_25_1_10

namespace CC_25_1_11

structure Findings where
  hasIntentionalOrNegligentDeathOrHarm : Bool
  hasWilfulJusticeObstruction : Bool
  hasSexualIntegrityViolation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_11.statement =
      "Nothing in s. 25.1 justifies (a) the intentional or criminally negligent causing of death or bodily harm to another person, (b) the wilful attempt in any manner to obstruct, pervert or defeat the course of justice, or (c) conduct that would violate the sexual integrity of an individual. Bodily harm (s. 2) is relied on by reference; the rest are named gaps. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_11.kind with
    | .prohibition => (if (if x.hasIntentionalOrNegligentDeathOrHarm then true else x.hasWilfulJusticeObstruction) then true else x.hasSexualIntegrityViolation)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_11.Findings) : Prop :=
  ((x.hasIntentionalOrNegligentDeathOrHarm = true) ∨ (x.hasWilfulJusticeObstruction = true) ∨ (x.hasSexualIntegrityViolation = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_11.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_11] <;> grind

end CC_25_1_11

namespace CC_25_1_12

structure Findings where
  hasExistingCanadianProtection : Bool
  hasExistingDefence : Bool
  hasExistingImmunity : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_12.statement =
      "Nothing in s. 25.1 affects the protection, defences and immunities of peace officers and other persons recognized under the law of Canada (among them s. 25 and the common law)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_12.kind with
    | .saving => (if (if x.hasExistingCanadianProtection then true else x.hasExistingDefence) then true else x.hasExistingImmunity)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_12.Findings) : Prop :=
  ((x.hasExistingCanadianProtection = true) ∨ (x.hasExistingDefence = true) ∨ (x.hasExistingImmunity = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_12.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_12.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_12] <;> grind

end CC_25_1_12

namespace CC_25_1_13

structure Findings where
  hasPublicOfficer : Bool
  hasEvidenceCollectionBreach : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_13.statement =
      "Nothing in s. 25.1 relieves a public officer of criminal liability for failing to comply with any other requirements that govern the collection of evidence." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_13.kind with
    | .saving => (if x.hasPublicOfficer then x.hasEvidenceCollectionBreach else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_13.Findings) : Prop :=
  (x.hasPublicOfficer = true) ∧ (x.hasEvidenceCollectionBreach = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_13.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_13.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_13] <;> grind

end CC_25_1_13

namespace CC_25_1_14

structure Findings where
  hasPartOneDrugOffence : Bool
  hasCoveredCannabisOffence : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_14.statement =
      "Nothing in s. 25.1 justifies a public officer, or a person acting at their direction, in committing an act or omission, or a public officer in directing one, that is an offence under Part I of the Controlled Drugs and Substances Act or its regulations, or under Division 1 of Part 1 of the Cannabis Act (those Acts are named gaps). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_14.kind with
    | .prohibition => (if x.hasPartOneDrugOffence then true else x.hasCoveredCannabisOffence)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_14.Findings) : Prop :=
  ((x.hasPartOneDrugOffence = true) ∨ (x.hasCoveredCannabisOffence = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_14.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_14.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_1_14] <;> grind

end CC_25_1_14

namespace CC_25_2_REPORT

structure Findings where
  hasOfficerCommitsUnderNine : Bool
  hasOfficerDirectsUnderNine : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_2_REPORT.statement =
      "Every public officer who commits, or directs another to commit, an act or omission under s. 25.1(9)(a) or (b) shall, as soon as is feasible after it, file a written report describing it with the appropriate senior official. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_2_REPORT.kind with
    | .duty => (if x.hasOfficerCommitsUnderNine then true else x.hasOfficerDirectsUnderNine)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2_REPORT.Findings) : Prop :=
  ((x.hasOfficerCommitsUnderNine = true) ∨ (x.hasOfficerDirectsUnderNine = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2_REPORT.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2_REPORT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_2_REPORT] <;> grind

end CC_25_2_REPORT

namespace CC_25_3_1

structure Findings where
  hasCompetentAuthority : Bool
  hasPriorReportingYear : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_3_1.statement =
      "Every competent authority shall publish or otherwise make public an annual report for the previous year that includes, for the public officers and senior officials it designated: (a) the number of emergency designations under s. 25.1(6); (b) the number of written authorizations under s. 25.1(9)(a); (c) the number of times acts and omissions were committed under s. 25.1(9)(b); (d) the nature of the conduct being investigated at those times; and (e) the nature of the acts or omissions committed. Subject to the limits in s. 25.3(2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_3_1.kind with
    | .duty => (if x.hasCompetentAuthority then x.hasPriorReportingYear else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_1.Findings) : Prop :=
  (x.hasCompetentAuthority = true) ∧ (x.hasPriorReportingYear = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_3_1] <;> grind

end CC_25_3_1

namespace CC_25_3_2

structure Findings where
  hasInvestigationRisk : Bool
  hasIdentityRisk : Bool
  hasSafetyRisk : Bool
  hasProceedingRisk : Bool
  hasContraryPublicInterest : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_3_2.statement =
      "The annual report shall not contain any information whose disclosure would (a) compromise or hinder an ongoing investigation of an offence under an Act of Parliament, (b) compromise the identity of an undercover public officer, a confidential informant or a person acting covertly under a public officer's direction and control, (c) endanger the life or safety of any person, (d) prejudice a legal proceeding, or (e) otherwise be contrary to the public interest. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_3_2.kind with
    | .prohibition => (if (if (if (if x.hasInvestigationRisk then true else x.hasIdentityRisk) then true else x.hasSafetyRisk) then true else x.hasProceedingRisk) then true else x.hasContraryPublicInterest)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_2.Findings) : Prop :=
  ((x.hasInvestigationRisk = true) ∨ (x.hasIdentityRisk = true) ∨ (x.hasSafetyRisk = true) ∨ (x.hasProceedingRisk = true) ∨ (x.hasContraryPublicInterest = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_3_2] <;> grind

end CC_25_3_2

namespace CC_25_4_1

structure Findings where
  hasCoveredActOrDirection : Bool
  hasResultingLossOrSeriousDamage : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_4_1.statement =
      "When a public officer commits, or directs another to commit, an act or omission under s. 25.1(9)(a) or (b), the senior official with whom the officer files the s. 25.2 report shall, as soon as is feasible after it is filed and no later than one year after the act or omission, notify in writing any person whose property was lost or seriously damaged as a result. Subject to a delay the competent authority authorizes under s. 25.4(2). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_4_1.kind with
    | .duty => (if x.hasCoveredActOrDirection then x.hasResultingLossOrSeriousDamage else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_1.Findings) : Prop :=
  (x.hasCoveredActOrDirection = true) ∧ (x.hasResultingLossOrSeriousDamage = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_4_1] <;> grind

end CC_25_4_1

namespace CC_25_4_2

structure Findings where
  hasDeferralAuthorised : Bool
  hasAuthoritySatisfiedAllRisksCleared : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_4_2.statement =
      "The competent authority may authorize the senior official not to notify the person under s. 25.4(1) until the competent authority is of the opinion that notification would not (a) compromise or hinder an ongoing investigation of an offence under an Act of Parliament, (b) compromise the identity of an undercover public officer, a confidential informant or a person acting covertly, (c) endanger the life or safety of any person, (d) prejudice a legal proceeding, or (e) otherwise be contrary to the public interest. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_4_2.kind with
    | .power => (if x.hasDeferralAuthorised then (!x.hasAuthoritySatisfiedAllRisksCleared) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_2.Findings) : Prop :=
  (x.hasDeferralAuthorised = true) ∧ ¬ (x.hasAuthoritySatisfiedAllRisksCleared = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_25_4_2] <;> grind

end CC_25_4_2

namespace CC_26

structure Findings where
  hasForceAuthorised : Bool
  hasExcess : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_26.statement =
      "Every one authorized by law to use force is criminally responsible for any excess, according to the nature and quality of the act that constitutes the excess. What counts as excess is a named gap (case law). Carried as a prohibition on force beyond the authorization; a liability reading is also possible. It limits every authorization to use force, among them the justifications in ss. 25(1), 27, 27.1, 30, 31 and 32 (no override words, so no edges). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_26.kind with
    | .prohibition => (if x.hasForceAuthorised then x.hasExcess else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_26.Findings) : Prop :=
  (x.hasForceAuthorised = true) ∧ (x.hasExcess = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_26.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_26.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_26] <;> grind

end CC_26

namespace CC_27_a

structure Findings where
  hasArrestableWithoutWarrant : Bool
  hasLikelyImmediateSeriousInjury : Bool
  hasReasonablyNecessaryForce : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_a.statement =
      "Every one is justified in using as much force as is reasonably necessary to prevent the commission of an offence (i) for which, if committed, the offender might be arrested without warrant, and (ii) that would be likely to cause immediate and serious injury to anyone's person or property. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_a.kind with
    | .permission => (if (if x.hasArrestableWithoutWarrant then x.hasLikelyImmediateSeriousInjury else false) then x.hasReasonablyNecessaryForce else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_a.Findings) : Prop :=
  (x.hasArrestableWithoutWarrant = true) ∧ (x.hasLikelyImmediateSeriousInjury = true) ∧ (x.hasReasonablyNecessaryForce = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_a.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_a] <;> grind

end CC_27_a

namespace CC_27_b

structure Findings where
  hasReasonableBeliefInCoveredOffence : Bool
  hasReasonablyNecessaryForce : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_b.statement =
      "Every one is justified in using as much force as is reasonably necessary to prevent anything being done that they believe, on reasonable grounds, would be an offence mentioned in s. 27(a) if it were done. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_b.kind with
    | .permission => (if x.hasReasonableBeliefInCoveredOffence then x.hasReasonablyNecessaryForce else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_b.Findings) : Prop :=
  (x.hasReasonableBeliefInCoveredOffence = true) ∧ (x.hasReasonablyNecessaryForce = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_b.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_b] <;> grind

end CC_27_b

namespace CC_27_1_1

structure Findings where
  hasOnCoveredAircraft : Bool
  hasReasonableBeliefImmediateSeriousInjury : Bool
  hasReasonablyNecessaryForce : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_1_1.statement =
      "Every person on an aircraft in flight is justified in using as much force as is reasonably necessary to prevent the commission of an offence against the Criminal Code or another Act of Parliament that the person believes on reasonable grounds would, if committed, be likely to cause immediate and serious injury to the aircraft or to any person or property in it. Where it applies: s. 27.1(2). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_1_1.kind with
    | .permission => (if (if x.hasOnCoveredAircraft then x.hasReasonableBeliefImmediateSeriousInjury else false) then x.hasReasonablyNecessaryForce else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_1.Findings) : Prop :=
  (x.hasOnCoveredAircraft = true) ∧ (x.hasReasonableBeliefImmediateSeriousInjury = true) ∧ (x.hasReasonablyNecessaryForce = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_1_1] <;> grind

end CC_27_1_1

namespace CC_27_1_2

structure Findings where
  hasInFlight : Bool
  hasCanadianAirspace : Bool
  hasRegisteredInCanada : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_1_2.statement =
      "Section 27.1 applies to any aircraft in flight in Canadian airspace, and to any aircraft registered in Canada under the Aeronautics Act regulations while in flight outside Canadian airspace (the Aeronautics Act is a named gap). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_1_2.kind with
    | .applicationGate => (if x.hasInFlight then (if x.hasCanadianAirspace then true else x.hasRegisteredInCanada) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_2.Findings) : Prop :=
  (x.hasInFlight = true) ∧ ((x.hasCanadianAirspace = true) ∨ (x.hasRegisteredInCanada = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_27_1_2] <;> grind

end CC_27_1_2

namespace CC_28_1

structure Findings where
  hasAuthorisedExecutor : Bool
  hasGoodFaith : Bool
  hasReasonableGrounds : Bool
  hasBelievesNamedPerson : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_1.statement =
      "A person authorized to execute a warrant to arrest who believes, in good faith and on reasonable grounds, that the person arrested is the person named in the warrant is protected from criminal responsibility for the arrest to the same extent as if that person were the person named. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_1.kind with
    | .exemption => (if (if (if x.hasAuthorisedExecutor then x.hasGoodFaith else false) then x.hasReasonableGrounds else false) then x.hasBelievesNamedPerson else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_1.Findings) : Prop :=
  (x.hasAuthorisedExecutor = true) ∧ (x.hasGoodFaith = true) ∧ (x.hasReasonableGrounds = true) ∧ (x.hasBelievesNamedPerson = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_1] <;> grind

end CC_28_1

namespace CC_28_2_a

structure Findings where
  hasAuthorisedExecution : Bool
  hasCalledToAssist : Bool
  hasBelievesNamedPerson : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_2_a.statement =
      "Where a person is authorized to execute a warrant to arrest, every one called on to assist who believes that the person whose arrest they assist in is the person named in the warrant is protected from criminal responsibility to the same extent as if that person were the person named. Unlike s. 28(1), the text asks only for belief (no good faith or reasonable grounds words). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_2_a.kind with
    | .exemption => (if (if x.hasAuthorisedExecution then x.hasCalledToAssist else false) then x.hasBelievesNamedPerson else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_a.Findings) : Prop :=
  (x.hasAuthorisedExecution = true) ∧ (x.hasCalledToAssist = true) ∧ (x.hasBelievesNamedPerson = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_2_a] <;> grind

end CC_28_2_a

namespace CC_28_2_b

structure Findings where
  hasAuthorisedExecution : Bool
  hasKeeperRequiredToDetain : Bool
  hasBelievesArrestUnderWarrant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_2_b.statement =
      "Where a person is authorized to execute a warrant to arrest, every keeper of a prison who is required to receive and detain a person they believe has been arrested under the warrant is protected from criminal responsibility to the same extent as if that person were the person named in the warrant. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_2_b.kind with
    | .exemption => (if (if x.hasAuthorisedExecution then x.hasKeeperRequiredToDetain else false) then x.hasBelievesArrestUnderWarrant else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_b.Findings) : Prop :=
  (x.hasAuthorisedExecution = true) ∧ (x.hasKeeperRequiredToDetain = true) ∧ (x.hasBelievesArrestUnderWarrant = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_28_2_b] <;> grind

end CC_28_2_b

namespace CC_29_1

structure Findings where
  hasExecutingProcessOrWarrant : Bool
  hasFeasibleToCarry : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_1.statement =
      "Every one who executes a process or warrant has a duty to have it with them, where it is feasible to do so (the feasibility words govern this duty), and to produce it when requested to do so. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_1.kind with
    | .duty => (if x.hasExecutingProcessOrWarrant then x.hasFeasibleToCarry else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_1.Findings) : Prop :=
  (x.hasExecutingProcessOrWarrant = true) ∧ (x.hasFeasibleToCarry = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_1] <;> grind

end CC_29_1

namespace CC_29_2

structure Findings where
  hasArrest : Bool
  hasFeasibleToNotify : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_2.statement =
      "Every one who arrests a person, with or without a warrant, has a duty to give that person notice, where it is feasible to do so, of (a) the process or warrant under which the arrest is made, or (b) the reason for the arrest. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_2.kind with
    | .duty => (if x.hasArrest then x.hasFeasibleToNotify else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_2.Findings) : Prop :=
  (x.hasArrest = true) ∧ (x.hasFeasibleToNotify = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_2] <;> grind

end CC_29_2

namespace CC_29_3

structure Findings where
  hasExecutorArrestorOrAssistant : Bool
  hasNonComplianceAlone : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_3.statement =
      "Failure to comply with s. 29(1) or (2) does not of itself deprive a person who executes a process or warrant, or makes an arrest, or those who assist them, of protection from criminal responsibility. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_3.kind with
    | .saving => (if x.hasExecutorArrestorOrAssistant then x.hasNonComplianceAlone else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_3.Findings) : Prop :=
  (x.hasExecutorArrestorOrAssistant = true) ∧ (x.hasNonComplianceAlone = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_3.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_29_3] <;> grind

end CC_29_3

namespace CC_30

structure Findings where
  hasWitness : Bool
  hasCommittingJoiningOrRenewing : Bool
  hasHandoverPurpose : Bool
  hasForceWithinLimit : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_30.statement =
      "Every one who witnesses a breach of the peace is justified in interfering to prevent its continuance or renewal, and may detain any person who commits it or is about to join in or renew it in order to give that person into the custody of a peace officer, if they use no more force than is reasonably necessary to prevent its continuance or renewal or than is reasonably proportioned to the danger to be apprehended from it (breach of the peace is a named gap). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_30.kind with
    | .permission => (if (if (if x.hasWitness then x.hasCommittingJoiningOrRenewing else false) then x.hasHandoverPurpose else false) then x.hasForceWithinLimit else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_30.Findings) : Prop :=
  (x.hasWitness = true) ∧ (x.hasCommittingJoiningOrRenewing = true) ∧ (x.hasHandoverPurpose = true) ∧ (x.hasForceWithinLimit = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_30.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_30.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_30] <;> grind

end CC_30

namespace CC_31_1

structure Findings where
  hasWitnessingOfficer : Bool
  hasLawfulAssistant : Bool
  hasFoundCommitting : Bool
  hasReasonableBeliefJoiningOrRenewing : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_31_1.statement =
      "Every peace officer who witnesses a breach of the peace, and every one lawfully assisting the officer, is justified in arresting any person found committing it or who they believe on reasonable grounds is about to join in or renew it. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_31_1.kind with
    | .permission => (if (if x.hasWitnessingOfficer then true else x.hasLawfulAssistant) then (if x.hasFoundCommitting then true else x.hasReasonableBeliefJoiningOrRenewing) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_1.Findings) : Prop :=
  ((x.hasWitnessingOfficer = true) ∨ (x.hasLawfulAssistant = true)) ∧ ((x.hasFoundCommitting = true) ∨ (x.hasReasonableBeliefJoiningOrRenewing = true))

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_31_1] <;> grind

end CC_31_1

namespace CC_31_2

structure Findings where
  hasPeaceOfficer : Bool
  hasDeliveredAsParticipant : Bool
  hasActualOrReasonablyBelievedWitness : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_31_2.statement =
      "Every peace officer is justified in receiving into custody any person given into their charge as having been a party to a breach of the peace by one who has, or who the officer believes on reasonable grounds has, witnessed it. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_31_2.kind with
    | .permission => (if (if x.hasPeaceOfficer then x.hasDeliveredAsParticipant else false) then x.hasActualOrReasonablyBelievedWitness else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_2.Findings) : Prop :=
  (x.hasPeaceOfficer = true) ∧ (x.hasDeliveredAsParticipant = true) ∧ (x.hasActualOrReasonablyBelievedWitness = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_31_2] <;> grind

end CC_31_2

namespace CC_32_1

structure Findings where
  hasPeaceOfficer : Bool
  hasGoodFaithReasonableNecessityBelief : Bool
  hasGoodFaithReasonableNonExcessBelief : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_1.statement =
      "Every peace officer is justified in using, or ordering the use of, as much force as the officer believes in good faith and on reasonable grounds (a) is necessary to suppress a riot and (b) is not excessive, having regard to the danger to be apprehended from the riot's continuance (riot, s. 64, is a named gap: not yet encoded). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_1.kind with
    | .permission => (if (if x.hasPeaceOfficer then x.hasGoodFaithReasonableNecessityBelief else false) then x.hasGoodFaithReasonableNonExcessBelief else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_1.Findings) : Prop :=
  (x.hasPeaceOfficer = true) ∧ (x.hasGoodFaithReasonableNecessityBelief = true) ∧ (x.hasGoodFaithReasonableNonExcessBelief = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_1] <;> grind

end CC_32_1

namespace CC_32_2

structure Findings where
  hasMilitaryObedienceDuty : Bool
  hasSuperiorRiotOrder : Bool
  hasManifestlyUnlawful : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_2.statement =
      "Every one bound by military law to obey a superior officer's command is justified in obeying any command the superior gives for the suppression of a riot, unless the order is manifestly unlawful (a question of law, s. 32(5)). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_2.kind with
    | .permission => (if (if x.hasMilitaryObedienceDuty then x.hasSuperiorRiotOrder else false) then (!x.hasManifestlyUnlawful) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_2.Findings) : Prop :=
  (x.hasMilitaryObedienceDuty = true) ∧ (x.hasSuperiorRiotOrder = true) ∧ ¬ (x.hasManifestlyUnlawful = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_2] <;> grind

end CC_32_2

namespace CC_32_3

structure Findings where
  hasPeaceOfficerRiotOrder : Bool
  hasGoodFaith : Bool
  hasManifestlyUnlawful : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_3.statement =
      "Every one is justified in obeying a peace officer's order to use force to suppress a riot if (a) they act in good faith and (b) the order is not manifestly unlawful (a question of law, s. 32(5)). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_3.kind with
    | .permission => (if (if x.hasPeaceOfficerRiotOrder then x.hasGoodFaith else false) then (!x.hasManifestlyUnlawful) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_3.Findings) : Prop :=
  (x.hasPeaceOfficerRiotOrder = true) ∧ (x.hasGoodFaith = true) ∧ ¬ (x.hasManifestlyUnlawful = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_3.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_3] <;> grind

end CC_32_3

namespace CC_32_4

structure Findings where
  hasReasonableGoodFaithBeliefSeriousMischiefBeforeAttendance : Bool
  hasReasonableNecessityBelief : Bool
  hasReasonableNonExcessBelief : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_4.statement =
      "Every one who believes in good faith and on reasonable grounds that serious mischief will result from a riot before a peace officer's attendance can be secured is justified in using as much force as they believe in good faith and on reasonable grounds (a) is necessary to suppress the riot and (b) is not excessive, having regard to the danger to be apprehended from its continuance. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_4.kind with
    | .permission => (if (if x.hasReasonableGoodFaithBeliefSeriousMischiefBeforeAttendance then x.hasReasonableNecessityBelief else false) then x.hasReasonableNonExcessBelief else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_4.Findings) : Prop :=
  (x.hasReasonableGoodFaithBeliefSeriousMischiefBeforeAttendance = true) ∧ (x.hasReasonableNecessityBelief = true) ∧ (x.hasReasonableNonExcessBelief = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_4.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_4] <;> grind

end CC_32_4

namespace CC_32_5

structure Findings where
  hasRiotOrder : Bool
  hasManifestIllegalityQuestion : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_5.statement =
      "For s. 32, whether an order is manifestly unlawful is a question of law." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_5.kind with
    | .definition => (if x.hasRiotOrder then x.hasManifestIllegalityQuestion else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_5.Findings) : Prop :=
  (x.hasRiotOrder = true) ∧ (x.hasManifestIllegalityQuestion = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_5.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_32_5] <;> grind

end CC_32_5

namespace CC_33_1

structure Findings where
  hasProclamation : Bool
  hasOffence68a : Bool
  hasOffence68b : Bool
  hasNonCompliance : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_1.statement =
      "Where the riot proclamation referred to in s. 67 has been made, or an offence under s. 68(a) or (b) has been committed, a peace officer, and a person lawfully required by the officer to assist, has a duty to disperse or arrest persons who do not comply with the proclamation (ss. 67 and 68 are named gaps: not yet encoded). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_1.kind with
    | .duty => (if (if (if x.hasProclamation then true else x.hasOffence68a) then true else x.hasOffence68b) then x.hasNonCompliance else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_1.Findings) : Prop :=
  ((x.hasProclamation = true) ∨ (x.hasOffence68a = true) ∨ (x.hasOffence68b = true)) ∧ (x.hasNonCompliance = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_1.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_1] <;> grind

end CC_33_1

namespace CC_33_2

structure Findings where
  hasOfficerOrRequiredAssistant : Bool
  hasDeathOrInjuryFromResistance : Bool
  hasPerformingDuty : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_2.statement =
      "No civil or criminal proceedings lie against a peace officer, or a person lawfully required by one to assist, for any death or injury that, by reason of resistance, is caused as a result of performing the s. 33(1) duty. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_2.kind with
    | .exemption => (if (if x.hasOfficerOrRequiredAssistant then x.hasDeathOrInjuryFromResistance else false) then x.hasPerformingDuty else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_2.Findings) : Prop :=
  (x.hasOfficerOrRequiredAssistant = true) ∧ (x.hasDeathOrInjuryFromResistance = true) ∧ (x.hasPerformingDuty = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_2.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_2] <;> grind

end CC_33_2

namespace CC_33_3

structure Findings where
  hasCodePower : Bool
  hasCodeDuty : Bool
  hasCodeFunction : Bool
  hasRiotSuppression : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_3.statement =
      "Nothing in s. 33 limits or affects any powers, duties or functions that the Criminal Code confers or imposes with respect to the suppression of riots." then
    match CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_3.kind with
    | .saving => (if (if (if x.hasCodePower then true else x.hasCodeDuty) then true else x.hasCodeFunction) then x.hasRiotSuppression else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_3.Findings) : Prop :=
  ((x.hasCodePower = true) ∨ (x.hasCodeDuty = true) ∨ (x.hasCodeFunction = true)) ∧ (x.hasRiotSuppression = true)

theorem correct (x : CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_3.Findings) :
    reference x ↔ CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.AuthorityPeaceOfficers.rule_CC_33_3] <;> grind

end CC_33_3

end CaLaw.Semantics.AuthorityPeaceOfficersMeaning

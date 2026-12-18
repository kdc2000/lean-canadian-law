import CaLaw.Rules.CcSummaryConvictionCommencement

/-! cc-summary-conviction-commencement. Correspondence before overrides, for the findings supplied.
For prose conditions, each input records satisfaction of the entire named
premise, including any internal alternatives or applicability qualifiers.
No finding here resolves a disputed fact or decides the ultimate outcome. -/
namespace CaLaw.Semantics.CcSummaryConvictionCommencementMeaning
open CaLaw.Rules

namespace CC_785_CLERK_OF_APPEAL_COURT

structure Findings where
  hasPartXXVII : Bool
  hasLocalClerkOfAppealCourt : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_CLERK_OF_APPEAL_COURT.statement =
      "For Part XXVII, clerk of the appeal court includes a local clerk of the appeal court." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_CLERK_OF_APPEAL_COURT.kind with
    | .definition => (if x.hasPartXXVII then x.hasLocalClerkOfAppealCourt else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_CLERK_OF_APPEAL_COURT.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ (x.hasLocalClerkOfAppealCourt = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_CLERK_OF_APPEAL_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_CLERK_OF_APPEAL_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_CLERK_OF_APPEAL_COURT] <;> grind

end CC_785_CLERK_OF_APPEAL_COURT

namespace CC_785_INFORMANT

structure Findings where
  hasPartXXVII : Bool
  hasLaysInformation : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_INFORMANT.statement =
      "For Part XXVII, the informant is the person who lays the information." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_INFORMANT.kind with
    | .definition => (if x.hasPartXXVII then x.hasLaysInformation else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMANT.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ (x.hasLaysInformation = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMANT.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMANT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_INFORMANT] <;> grind

end CC_785_INFORMANT

namespace CC_785_INFORMATION

structure Findings where
  hasPartXXVII : Bool
  hasCountInInformation : Bool
  hasComplaint : Bool
  hasJusticeAuthorizedToOrderUnderFederalLaw : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_INFORMATION.statement =
      "For Part XXVII, information includes a count in an information and a complaint in respect of which a justice is authorized by an Act of Parliament or an enactment made under one to make an order." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_INFORMATION.kind with
    | .definition => (if x.hasPartXXVII then (if x.hasCountInInformation then true else (if x.hasComplaint then x.hasJusticeAuthorizedToOrderUnderFederalLaw else false)) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMATION.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ ((x.hasCountInInformation = true) ∨ ((x.hasComplaint = true) ∧ (x.hasJusticeAuthorizedToOrderUnderFederalLaw = true)))

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMATION.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMATION.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_INFORMATION] <;> grind

end CC_785_INFORMATION

namespace CC_785_ORDER

structure Findings where
  hasPartXXVII : Bool
  hasMoneyOrder : Bool
  hasOtherOrder : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_ORDER.statement =
      "For Part XXVII, order means any order, including one for the payment of money." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_ORDER.kind with
    | .definition => (if x.hasPartXXVII then (if x.hasMoneyOrder then true else x.hasOtherOrder) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_ORDER.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ ((x.hasMoneyOrder = true) ∨ (x.hasOtherOrder = true))

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_ORDER.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_ORDER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_ORDER] <;> grind

end CC_785_ORDER

namespace CC_785_PROCEEDINGS

structure Findings where
  hasPartXXVII : Bool
  hasPunishableSummarilyUnderFederalLaw : Bool
  hasJusticeAuthorizedToMakeOrderUnderFederalLaw : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_PROCEEDINGS.statement =
      "For Part XXVII, proceedings are either for offences declared punishable on summary conviction by an Act of Parliament or an enactment made under one, or proceedings in which a justice is authorized by such an Act or enactment to make an order." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_PROCEEDINGS.kind with
    | .definition => (if x.hasPartXXVII then (if x.hasPunishableSummarilyUnderFederalLaw then true else x.hasJusticeAuthorizedToMakeOrderUnderFederalLaw) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROCEEDINGS.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ ((x.hasPunishableSummarilyUnderFederalLaw = true) ∨ (x.hasJusticeAuthorizedToMakeOrderUnderFederalLaw = true))

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROCEEDINGS.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROCEEDINGS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_PROCEEDINGS] <;> grind

end CC_785_PROCEEDINGS

namespace CC_785_PROSECUTOR

structure Findings where
  hasPartXXVII : Bool
  hasAttorneyGeneral : Bool
  hasRepresentativeOfAttorneyGeneral : Bool
  hasAttorneyGeneralIntervenes : Bool
  hasInformant : Bool
  hasRepresentativeOfInformant : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_PROSECUTOR.statement =
      "For Part XXVII, prosecutor means the Attorney General or, when the Attorney General does not intervene, the informant. It includes counsel or an agent acting for either." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_PROSECUTOR.kind with
    | .definition => (if x.hasPartXXVII then (if (if x.hasAttorneyGeneral then true else x.hasRepresentativeOfAttorneyGeneral) then true else (if (!x.hasAttorneyGeneralIntervenes) then (if x.hasInformant then true else x.hasRepresentativeOfInformant) else false)) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROSECUTOR.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ ((x.hasAttorneyGeneral = true) ∨ (x.hasRepresentativeOfAttorneyGeneral = true) ∨ (¬ (x.hasAttorneyGeneralIntervenes = true) ∧ ((x.hasInformant = true) ∨ (x.hasRepresentativeOfInformant = true))))

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROSECUTOR.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROSECUTOR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_PROSECUTOR] <;> grind

end CC_785_PROSECUTOR

namespace CC_785_SENTENCE

structure Findings where
  hasPartXXVII : Bool
  hasListedDeclaration : Bool
  hasListedOrder : Bool
  hasListedDisposition : Bool
  hasOtherListedSentenceCategory : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_SENTENCE.statement =
      "For Part XXVII, sentence includes declarations under subsection 199(3); orders under subsections 109(1) or 110(1), section 320.24, subsection 730(1) or 737(2.1) or (3), or sections 738, 739, 742.1 or 742.3; dispositions under sections 731 or 732 or subsections 732.2(3) or (5), 742.4(3) or 742.6(9); and orders under subsection 16(1) of the Controlled Drugs and Substances Act or subsection 94(1) of the Cannabis Act." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_SENTENCE.kind with
    | .definition => (if x.hasPartXXVII then (if (if (if x.hasListedDeclaration then true else x.hasListedOrder) then true else x.hasListedDisposition) then true else x.hasOtherListedSentenceCategory) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SENTENCE.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ ((x.hasListedDeclaration = true) ∨ (x.hasListedOrder = true) ∨ (x.hasListedDisposition = true) ∨ (x.hasOtherListedSentenceCategory = true))

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SENTENCE.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SENTENCE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_SENTENCE] <;> grind

end CC_785_SENTENCE

namespace CC_785_SUMMARY_CONVICTION_COURT

structure Findings where
  hasTerritorialJurisdiction : Bool
  hasExpressGrantToPerson : Bool
  hasExpressGrantToAnyone : Bool
  hasJustice : Bool
  hasProvincialCourtJudge : Bool
  hasGrantToMultipleJustices : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_SUMMARY_CONVICTION_COURT.statement =
      "For Part XXVII a summary conviction court is a person with jurisdiction in the territorial division where the subject matter is alleged to have arisen. Within that territory, the governing enactment’s express grant determines the authorized person under paragraph (a), read with the separate paragraph (c) rule for a grant to two or more justices. Under (b), a justice or provincial court judge qualifies where the enactment does not expressly give jurisdiction to any person or class. Under (c), a provincial court judge qualifies where the enactment gives jurisdiction to two or more justices." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_SUMMARY_CONVICTION_COURT.kind with
    | .definition => (if x.hasTerritorialJurisdiction then (if (if x.hasExpressGrantToPerson then true else (if (!x.hasExpressGrantToAnyone) then (if x.hasJustice then true else x.hasProvincialCourtJudge) else false)) then true else (if x.hasGrantToMultipleJustices then x.hasProvincialCourtJudge else false)) else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SUMMARY_CONVICTION_COURT.Findings) : Prop :=
  (x.hasTerritorialJurisdiction = true) ∧ ((x.hasExpressGrantToPerson = true) ∨ (¬ (x.hasExpressGrantToAnyone = true) ∧ ((x.hasJustice = true) ∨ (x.hasProvincialCourtJudge = true))) ∨ ((x.hasGrantToMultipleJustices = true) ∧ (x.hasProvincialCourtJudge = true)))

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SUMMARY_CONVICTION_COURT.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SUMMARY_CONVICTION_COURT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_SUMMARY_CONVICTION_COURT] <;> grind

end CC_785_SUMMARY_CONVICTION_COURT

namespace CC_785_TRIAL

structure Findings where
  hasPartXXVII : Bool
  hasComplaintHearing : Bool

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_TRIAL.statement =
      "For Part XXVII, trial includes the hearing of a complaint." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_TRIAL.kind with
    | .definition => (if x.hasPartXXVII then x.hasComplaintHearing else false)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_TRIAL.Findings) : Prop :=
  (x.hasPartXXVII = true) ∧ (x.hasComplaintHearing = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_TRIAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_TRIAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_785_TRIAL] <;> grind

end CC_785_TRIAL

namespace CC_786_1

structure Findings where
  p1 : Bool -- The matter falls within the section 785 proceedings definition.
  p2 : Bool -- No applicable law otherwise provides.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The matter falls within the section 785 proceedings definition." then x.p1 else
  if label = "No applicable law otherwise provides." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_1.statement =
      "Part XXVII applies to proceedings as defined for that Part, except where otherwise provided by law." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_1.kind with
    | .applicationGate => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_1, lookup] <;> grind

end CC_786_1

namespace CC_786_2

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.
  p2 : Bool -- The proceedings are outside the legacy offence class preserved by section 360 of S.C. 2019, c. 25.
  p3 : Bool -- Proceedings are instituted more than 12 calendar months after the subject matter arose.
  p4 : Bool -- The prosecutor and the defendant have not both agreed to depart from the filing limit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  if label = "The proceedings are outside the legacy offence class preserved by section 360 of S.C. 2019, c. 25." then x.p2 else
  if label = "Proceedings are instituted more than 12 calendar months after the subject matter arose." then x.p3 else
  if label = "The prosecutor and the defendant have not both agreed to depart from the filing limit." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2.statement =
      "The general limitation bars institution of proceedings more than 12 months after the subject matter arose, unless the prosecutor and the defendant agree. Section 360 of S.C. 2019, c. 25 preserves the six-month rule for the specified older offences." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2.kind with
    | .prohibition => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2, lookup] <;> grind

end CC_786_2

namespace CC_786_2_LEGACY

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.
  p2 : Bool -- The summary-conviction offence was committed before September 19, 2019.
  p3 : Bool -- Proceedings are instituted more than six calendar months after the subject matter arose.
  p4 : Bool -- The prosecutor and the defendant have not both agreed to depart from the filing limit.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  if label = "The summary-conviction offence was committed before September 19, 2019." then x.p2 else
  if label = "Proceedings are instituted more than six calendar months after the subject matter arose." then x.p3 else
  if label = "The prosecutor and the defendant have not both agreed to depart from the filing limit." then x.p4 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2_LEGACY.statement =
      "By S.C. 2019, c. 25, s. 360, a proceeding for a summary-conviction offence committed before September 19, 2019 must not be instituted more than six months after its subject matter arose unless the prosecutor and the defendant agree. The transition turns on the offence date and the clock runs from the subject matter." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2_LEGACY.kind with
    | .prohibition => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2_LEGACY.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2_LEGACY.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true) ∧ (x.p3 = true) ∧ (x.p4 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2_LEGACY.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2_LEGACY.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_786_2_LEGACY, lookup] <;> grind

end CC_786_2_LEGACY

namespace CC_787_1

structure Findings where
  p1 : Bool -- The person is convicted of an offence punishable on summary conviction.
  p2 : Bool -- No applicable law otherwise provides the punishment.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The person is convicted of an offence punishable on summary conviction." then x.p1 else
  if label = "No applicable law otherwise provides the punishment." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_1.statement =
      "Unless law otherwise provides, a person convicted of a summary-conviction offence is liable to a fine up to $5,000, imprisonment up to two years less one day, or both. This is the penalty in the pinned text. The statutory version and any lesser-punishment right under Charter s. 11(i) must be assessed for an offence crossing the amendment date." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_1.kind with
    | .penalty => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_1.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_1, lookup] <;> grind

end CC_787_1

namespace CC_787_2

structure Findings where
  p1 : Bool -- The law authorizes imposing the fine or making the order for payment.
  p2 : Bool -- The law does not provide for imprisonment upon the corresponding default.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The law authorizes imposing the fine or making the order for payment." then x.p1 else
  if label = "The law does not provide for imprisonment upon the corresponding default." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_2.statement =
      "Where a fine or payment order is authorized by law and the law does not provide for imprisonment upon default in payment of the fine or compliance with the order, as applicable, the court may order that the defendant be imprisoned in the event of the corresponding default. The term must not exceed two years less one day under the pinned text. Historical default imprisonment and case-specific restrictions remain reserved." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_2.kind with
    | .power => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_787_2, lookup] <;> grind

end CC_787_2

namespace CC_788_1

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_1.statement =
      "Proceedings under Part XXVII commence by laying an information in Form 2. The form identifies the territorial division, informant and offence and calls for a sworn and signed information. An informant without personal knowledge states their belief on reasonable grounds. The birthdate note is permissive. Section 789 supplies the separate information formalities." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_1.kind with
    | .duty => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_1, lookup] <;> grind

end CC_788_1

namespace CC_788_2_a

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_a.statement =
      "Despite any other law requiring an information to be laid before or tried by two or more justices, one justice acting before trial may receive the information." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_a.kind with
    | .power => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_a, lookup] <;> grind

end CC_788_2_a

namespace CC_788_2_b

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_b.statement =
      "Despite any other law requiring an information to be laid before or tried by two or more justices, one justice acting before trial may issue a summons or warrant with respect to the information." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_b.kind with
    | .power => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_b.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_b.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_b.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_b.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_b, lookup] <;> grind

end CC_788_2_b

namespace CC_788_2_c

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_c.statement =
      "Despite any other law requiring an information to be laid before or tried by two or more justices, one justice acting before trial may do all other things preliminary to the trial." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_c.kind with
    | .power => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_c.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_c.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_c.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_c.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_788_2_c, lookup] <;> grind

end CC_788_2_c

namespace CC_789_1_a

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_a.statement =
      "For proceedings subject to Part XXVII, the information must be in writing and under oath." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_a.kind with
    | .duty => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_a.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_a.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_a.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_a.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_a, lookup] <;> grind

end CC_789_1_a

namespace CC_789_1_b_MULTIPLE

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_MULTIPLE.statement =
      "One information in Part XXVII proceedings may charge more than one offence or relate to more than one matter of complaint. Each must be stated in a separate count when the information contains multiple offences or multiple matters of complaint." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_MULTIPLE.kind with
    | .permission => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_MULTIPLE.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_MULTIPLE.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_MULTIPLE.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_MULTIPLE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_MULTIPLE, lookup] <;> grind

end CC_789_1_b_MULTIPLE

namespace CC_789_1_b_COUNTS

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.
  p2 : Bool -- The information charges more than one offence or relates to more than one matter of complaint.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  if label = "The information charges more than one offence or relates to more than one matter of complaint." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_COUNTS.statement =
      "When a Part XXVII information charges multiple offences or relates to multiple matters of complaint, each offence or matter, as applicable, must be stated in a separate count." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_COUNTS.kind with
    | .duty => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_COUNTS.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_COUNTS.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_COUNTS.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_COUNTS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_1_b_COUNTS, lookup] <;> grind

end CC_789_1_b_COUNTS

namespace CC_789_2

structure Findings where
  p1 : Bool -- The proceeding is governed by Part XXVII.
  p2 : Bool -- A greater punishment for the offence may be imposed by reason of previous convictions.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The proceeding is governed by Part XXVII." then x.p1 else
  if label = "A greater punishment for the offence may be imposed by reason of previous convictions." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_2.statement =
      "An information for an offence for which a greater punishment may be imposed by reason of previous convictions must not refer to previous convictions." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_2.kind with
    | .prohibition => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_2.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_2.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_2.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_789_2, lookup] <;> grind

end CC_789_2

namespace CC_790_1

structure Findings where
  p1 : Bool -- The justice is the justice before whom proceedings commence or who issues process before or after the trial.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "The justice is the justice before whom proceedings commence or who issues process before or after the trial." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_1.statement =
      "Starting the proceedings before a justice, or that justice issuing process before or after the trial, does not by itself require that justice to be the justice, or one of the justices, before whom the trial is held." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_1.kind with
    | .saving => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_1.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_1.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_1.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_1, lookup] <;> grind

end CC_790_1

namespace CC_790_2_TRIAL

structure Findings where
  p1 : Bool -- Two or more justices have jurisdiction with respect to the proceeding.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Two or more justices have jurisdiction with respect to the proceeding." then x.p1 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_TRIAL.statement =
      "When two or more justices have jurisdiction with respect to the proceeding, they must be present and act together at the trial." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_TRIAL.kind with
    | .duty => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_TRIAL.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_TRIAL.Findings) : Prop :=
  (x.p1 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_TRIAL.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_TRIAL.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_TRIAL, lookup] <;> grind

end CC_790_2_TRIAL

namespace CC_790_2_AFTER

structure Findings where
  p1 : Bool -- Two or more justices have jurisdiction with respect to the proceeding.
  p2 : Bool -- The trial has taken place.

def lookup (x : Findings) (label : String) : Bool :=
  if label = "Two or more justices have jurisdiction with respect to the proceeding." then x.p1 else
  if label = "The trial has taken place." then x.p2 else
  false

def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_AFTER.statement =
      "After a trial in proceedings in which two or more justices have jurisdiction, one justice may perform any act required or authorized in connection with the proceedings." then
    match CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_AFTER.kind with
    | .power => CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_AFTER.conditions.all (lookup x)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_AFTER.Findings) : Prop :=
  (x.p1 = true) ∧ (x.p2 = true)

theorem correct (x : CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_AFTER.Findings) :
    reference x ↔ CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_AFTER.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.CcSummaryConvictionCommencement.rule_CC_790_2_AFTER, lookup] <;> grind

end CC_790_2_AFTER

end CaLaw.Semantics.CcSummaryConvictionCommencementMeaning

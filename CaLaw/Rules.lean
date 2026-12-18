/-!
# CaLaw.Rules: typed rules for the F6 rules-layer pilot

Hand-encoded rules for a bounded slice of two Acts (the Criminal
Code, C-46, and the Income Tax Act, I-3.3). Each rule records the
kind of norm the provision states, the provision it comes from, a
one-sentence statement in our words, the conditions the provision
attaches, its override edges, and a verbatim quote of the source
words. The quote is checked mechanically against the official XML
by tools/rules_pilot.py (executable layer); the checks in the
slice files themselves are kernel-proved with `decide`.

Representation choices, stated plainly (the pilot report in
CHARTER.md carries the full account):

- A rule is data, not a formula. The pilot tests whether the
  encoding is faithful (a second reader measures that), not
  whether legal reasoning can be automated over it.
- Overrides are edges, not deletions. A provision that says
  "subject to X", "notwithstanding Y", "for greater certainty"
  or "except ..." keeps its own rule, and the edge names the
  target provision and quotes the override words. A target that
  is not itself encoded in the slice (another Act, a whole Part,
  a fact rather than a provision) is carried with
  `targetEncoded = false`; the kernel check proves that every
  edge marked encoded does resolve to an encoded provision.
- Computation provisions (a tax rate schedule, the definition
  of taxable income) are carried as `definition` rules: they
  define the computed amount. Principle statements (the purpose
  of sentencing) are also carried as `definition` rules, of the
  purpose. The seven kinds are the ones the F6 brief named;
  where a provision strains them, the strain is recorded in the
  pilot report, not hidden.

Stage 1 extension (Canada Workers Benefit, Dec 9, 2026): the
pilot report named two missing kinds, and the tax Act's
computations named a third gap. The core now also carries an
`applicationGate` kind (a provision that fixes when another
rule applies), a `saving` kind (a provision that preserves a
status or a right against a rule that would otherwise remove
it), and, on every rule, three further fields with defaults
(so the pilot encodings compile unchanged): `formula`, a typed
arithmetic expression over exact amounts, for provisions that
compute; `amounts`, the rule's quantity constants (dollar
amounts, rates, counts of days, weeks or years) as exact
values; and `defLinks`, the encoded definitions the rule
depends on. Amounts are exact rationals carried as a
numerator/denominator pair: Lean core provides no arithmetic
instances for its own rational type, and the statute states
no rounding rule, so none is invented.

Stage 4a extension (design plan v2, Dec 11, 2026): the core
now also carries `Cond`, a typed condition over typed domain
structures (`Taxpayer`, `TaxYear`, `ResidencyStatus`), and a
further field on every rule, `cond`, optional and defaulting
to none like the stage 1 fields. A condition is a real Lean
predicate carried as data, in the pattern of `Expr`; there
is no string atom. Prose conditions stay in a rule's
`conditions` field until the rule is lifted, and a lifted
rule carries its `Cond` beside the prose.

Pilot-ita lift (Dec 11, 2026, Lift claim issue #670): the
`TaxpayerFact` vocabulary and the `Taxpayer` structure gain
the facts the pilot slice's condition sets turn on (the
s. 2(3) Canadian-source facts, the ss. 8(1) and 20(1)
deduction facts, the s. 104(2) multi-trust facts, and the
administration and anti-avoidance facts of ss. 152 to 245).
The new `Taxpayer` fields default to `false`, so the sample
taxpayers of blocks already lifted compile unchanged.
Surplus-income extension (Bankruptcy and Insolvency Act, s. 68,
first slice): the core also carries `InsolvencyMatter`,
`InsolvencyFact` and `InsolvencyCond`, and a further optional
field `insolvencyCond` defaulting to none. It does not change
`Cond`, `Taxpayer` or `cond`. Day-count leaves measure whole
days after a reference day and do not count that day.

Discharge extension (ss. 168.1, 168.2 and 176, first slice):
the same insolvency vocabulary gains fields and constructors
only. Month counts sit beside the day counts. No earlier
field, constructor, or equation is removed or rewritten.
-/

namespace CaLaw.Rules

/-- The kind of norm a provision states. The first seven are
    the F6 pilot's; `applicationGate` and `saving` are the
    stage 1 extension the pilot report called for. -/
inductive RuleKind where
  | duty
  | prohibition
  | permission
  | power
  | definition
  | penalty
  | exemption
  | applicationGate
  | saving
  deriving DecidableEq, Repr

/-- How one provision overrides, limits or clarifies another.
    `deeming` is the statutory fiction case: the provision
    directs that a thing be treated as another thing. -/
inductive OverrideKind where
  | subjectTo
  | notwithstanding
  | forGreaterCertainty
  | exception
  | deeming
  deriving DecidableEq, Repr

/-- One override edge out of a rule. `target` is the provision
    designation overridden (for example `"18(1)(a)"`), or, when
    the override aims outside the slice, the words that name
    the target (for example `"this Part"`). `words` quotes the
    override words in the source. `note` records anything the
    second reader needs to know about the edge. -/
structure OverrideEdge where
  kind : OverrideKind
  target : String
  targetEncoded : Bool
  words : String
  note : String
  deriving DecidableEq, Repr

/-- An exact quantity: `num / den` of the unit in play (dollars
    in a formula; a count of days, weeks or years in an
    `amounts` entry, where the entry's name carries the unit).
    Equality and order are by cross-multiplication, so values
    need no normalisation and every operation below reduces
    in the kernel. -/
structure Amount where
  num : Int
  den : Nat
  deriving DecidableEq, Repr

/-- A whole number of units as an amount. -/
def Amount.ofInt (n : Int) : Amount := ⟨n, 1⟩

/-- Cross-multiplication equality of amounts. -/
def amountEq (a b : Amount) : Bool := a.num * b.den == b.num * a.den

/-- Cross-multiplication less-than-or-equal on amounts. -/
def amountLe (a b : Amount) : Bool := a.num * b.den ≤ b.num * a.den

def amountAdd (a b : Amount) : Amount :=
  ⟨a.num * b.den + b.num * a.den, a.den * b.den⟩

def amountSub (a b : Amount) : Amount :=
  ⟨a.num * b.den - b.num * a.den, a.den * b.den⟩

def amountMul (a b : Amount) : Amount := ⟨a.num * b.num, a.den * b.den⟩

def amountMin (a b : Amount) : Amount := if amountLe a b then a else b

def amountMax (a b : Amount) : Amount := if amountLe a b then b else a

/-- The amount, if any, by which `a` exceeds `b`: the statute's
    own formula shape, floored at zero. -/
def amountExcess (a b : Amount) : Amount := amountMax (Amount.ofInt 0) (amountSub a b)

/-- A typed arithmetic expression over amounts, for provisions
    that compute. `rate r e` is the fraction `r` of `e`;
    `excess a b` is the amount, if any, by which `a` exceeds
    `b`. Variables are named amounts computed elsewhere (an
    individual's working income, adjusted net income, and so
    on); an environment supplies their values. -/
inductive Expr where
  | lit : Amount → Expr
  | var : String → Expr
  | add : Expr → Expr → Expr
  | sub : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  | rate : Amount → Expr → Expr
  | lesser : Expr → Expr → Expr
  | greater : Expr → Expr → Expr
  | excess : Expr → Expr → Expr
  deriving DecidableEq, Repr

/-- Look up a variable in an evaluation environment; an unbound
    variable is zero, and the encodings state the variables
    they use. -/
def lookupAmount (env : List (String × Amount)) (n : String) : Amount :=
  match env with
  | [] => Amount.ofInt 0
  | (k, v) :: rest => if k == n then v else lookupAmount rest n

/-- Evaluate an expression under an environment. -/
def evalExpr (env : List (String × Amount)) : Expr → Amount
  | .lit q => q
  | .var n => lookupAmount env n
  | .add a b => amountAdd (evalExpr env a) (evalExpr env b)
  | .sub a b => amountSub (evalExpr env a) (evalExpr env b)
  | .mul a b => amountMul (evalExpr env a) (evalExpr env b)
  | .rate r e => amountMul r (evalExpr env e)
  | .lesser a b => amountMin (evalExpr env a) (evalExpr env b)
  | .greater a b => amountMax (evalExpr env a) (evalExpr env b)
  | .excess a b => amountExcess (evalExpr env a) (evalExpr env b)

/-- A taxation year, identified by its calendar year. One
    of the typed domain structures of design plan rule 2:
    conditions are predicates over structures like this one,
    never over strings. -/
structure TaxYear where
  year : Nat
  deriving DecidableEq, Repr

/-- An individual's residency in Canada for a taxation
    year, at the grain the benefit provisions state it:
    resident throughout the year, or not. Finer statuses
    (deemed residence, part-year residence) arrive with the
    blocks that state them. -/
inductive ResidencyStatus where
  | residentThroughout
  | notResidentThroughout
  deriving DecidableEq, Repr

/-- A named yes-or-no fact about a taxpayer, of the kind a
    provision's conditions turn on. The vocabulary starts
    with the facts the Canada Workers Benefit eligibility
    conditions use; a block that needs a new fact adds a
    constructor here rather than encoding the fact as a
    string. Where a fact names a status another rule
    defines (an eligible spouse), the defining rule's own
    condition states the criteria. -/
inductive TaxpayerFact where
  | ineligibleIndividual
  | filesReturn
  | hasCohabitingSpouseOrPartner
  | isParentOfResidentChild
  | hasEligibleSpouse
  | hasEligibleDependant
  | mayDeductDisabilityAmount
  | spouseMayDeductDisabilityAmount
  -- The pilot-ita lift's facts (issue #670): s. 2(3)
  -- Canadian-source connection, ss. 8(1) and 20(1) deduction
  -- conditions, s. 18(1) purpose and travel conditions,
  -- s. 104(2) multi-trust deeming conditions, and the
  -- administration and anti-avoidance conditions of
  -- ss. 152(1) to 245(4).
  | employedInCanada
  | carriedOnBusinessInCanada
  | disposedOfTaxableCanadianProperty
  | amountListedInSectionEight
  | amountListedInSectionTwenty
  | amountApplicableToSource
  | outlayOrExpenseForIncomePurpose
  | expenseIsBusinessTravelAwayFromHome
  | multipleTrustsPropertyFromOnePerson
  | trustsIncomeAccruesToSameBeneficiary
  | trusteesDesignatedByMinister
  | assessedWithDueDispatch
  | withholdingDeterminedUnderPrescribedRules
  | remittedAtPrescribedTime
  | prescribedPayer
  | remittanceViaDesignatedFinancialInstitution
  | unreportedAmount500OrMore
  | priorFailureToReport500OrMore
  | liableToFalseStatementPenaltyForSameAmount
  | falseStatementKnowingOrGrosslyNegligent
  | penaltyIsGreaterOf100OrHalfTotal
  | recordsKeptAtRequiredPlace
  | recordsEnableTaxDetermination
  | inspectionAtReasonableTime
  | purposeRelatedToAdministrationOrEnforcement
  | dwellingHouseEntryWithoutConsentUnderWarrant
  | informationProvidedOrUsedKnowingly
  | proceedingsAreCriminalOrTaxAdministration
  | transactionIsAvoidanceTransaction
  | misuseOrAbuseOfListedProvisions
  | taxBenefitNotMainPurpose
  -- Added additively for ita-gst-credit (s. 122.5, Lift #686).
  -- Because s. 122.5 evaluates eligibility per (taxation year, specified
  -- month) pair, a `Taxpayer` value carrying these facts stands for one
  -- `(taxYear, specified month)` pair.
  /-- s. 122.5(1) "eligible individual": the taxpayer is a trust
      ("other than a trust" / "à l'exception d'une fiducie"). -/
  | isTrust
  /-- s. 122.5(1)(a): attained the age of 19 years before the
      specified month (distinct from `ageAtYearEnd`, since specified
      months fall after the taxation year). -/
  | attainedAge19BeforeSpecifiedMonth
  /-- s. 122.5(1)(b)(i) (FR: 122.5(1)b)): was, at any time before
      the specified month, a parent who resided with their child. -/
  | wasEverParentOfResidentChild
  /-- s. 122.5(1)(b)(ii) (FR: 122.5(1)c)): was, at any time before
      the specified month, married or in a common-law partnership. -/
  | wasEverMarriedOrCommonLaw
  /-- s. 122.5(2)(a): died before the specified month. -/
  | diedBeforeSpecifiedMonth
  /-- s. 122.5(2)(b): confined to a prison or similar institution for
      a period of at least 90 days that includes the first day of the
      specified month. -/
  | confinedInPrisonOrSimilarAtSpecifiedMonth
  /-- s. 122.5(2)(c): is at the beginning of the specified month a
      non-resident person. -/
  | isNonResidentAtSpecifiedMonth
  /-- s. 122.5(2)(c)(i): at the beginning of the specified month, is
      the cohabiting spouse or common-law partner of a person deemed
      under s. 250(1) to be resident in Canada throughout the taxation
      year that includes the first day of the specified month. -/
  | isCohabitingSpouseOfDeemedResident250
  /-- s. 122.5(2)(c)(ii): was resident in Canada at any time before
      the specified month. -/
  | wasResidentInCanadaBeforeSpecifiedMonth
  /-- s. 122.5(2)(d): is at the beginning of the specified month a
      person described in paragraph 149(1)(a) or (b). -/
  | describedIn149_1_a_or_b_AtSpecifiedMonth
  /-- s. 122.5(2)(e): is a person in respect of whom a special
      allowance under the Children's Special Allowances Act is payable
      for the specified month. -/
  | specialAllowancePayableInRespectOfPerson
  /-- s. 122.5(1) "qualified relation": has a qualified relation in
      relation to the specified month (presupposing that other person
      is not excluded by s. 122.5(2)). -/
  | hasQualifiedRelation
  /-- s. 122.5(1) "qualified dependant": has one or more qualified
      dependants in relation to the specified month (presupposing each
      is not excluded by s. 122.5(2)). -/
  | hasQualifiedDependant
  deriving DecidableEq, Repr

/-- A taxpayer in a taxation year: the typed domain
    structure the tax conditions are predicates over. The
    fields are the facts and measures the encoded
    provisions' conditions turn on; the amounts a
    computation needs stay in the `Expr` environments,
    not here. -/
structure Taxpayer where
  taxYear : TaxYear
  ageAtYearEnd : Nat
  residency : ResidencyStatus
  ineligibleIndividual : Bool
  filesReturn : Bool
  hasCohabitingSpouseOrPartner : Bool
  isParentOfResidentChild : Bool
  hasEligibleSpouse : Bool
  hasEligibleDependant : Bool
  mayDeductDisabilityAmount : Bool
  spouseMayDeductDisabilityAmount : Bool
  -- The pilot-ita lift's fields (issue #670). Each defaults
  -- to `false`, so a taxpayer record written before the lift
  -- (the Canada Workers Benefit samples) still compiles and
  -- still means what it meant: none of these facts holds.
  employedInCanada : Bool := false
  carriedOnBusinessInCanada : Bool := false
  disposedOfTaxableCanadianProperty : Bool := false
  amountListedInSectionEight : Bool := false
  amountListedInSectionTwenty : Bool := false
  amountApplicableToSource : Bool := false
  outlayOrExpenseForIncomePurpose : Bool := false
  expenseIsBusinessTravelAwayFromHome : Bool := false
  multipleTrustsPropertyFromOnePerson : Bool := false
  trustsIncomeAccruesToSameBeneficiary : Bool := false
  trusteesDesignatedByMinister : Bool := false
  assessedWithDueDispatch : Bool := false
  withholdingDeterminedUnderPrescribedRules : Bool := false
  remittedAtPrescribedTime : Bool := false
  prescribedPayer : Bool := false
  remittanceViaDesignatedFinancialInstitution : Bool := false
  unreportedAmount500OrMore : Bool := false
  priorFailureToReport500OrMore : Bool := false
  liableToFalseStatementPenaltyForSameAmount : Bool := false
  falseStatementKnowingOrGrosslyNegligent : Bool := false
  penaltyIsGreaterOf100OrHalfTotal : Bool := false
  recordsKeptAtRequiredPlace : Bool := false
  recordsEnableTaxDetermination : Bool := false
  inspectionAtReasonableTime : Bool := false
  purposeRelatedToAdministrationOrEnforcement : Bool := false
  dwellingHouseEntryWithoutConsentUnderWarrant : Bool := false
  informationProvidedOrUsedKnowingly : Bool := false
  proceedingsAreCriminalOrTaxAdministration : Bool := false
  transactionIsAvoidanceTransaction : Bool := false
  misuseOrAbuseOfListedProvisions : Bool := false
  taxBenefitNotMainPurpose : Bool := false
  isTrust : Bool := false
  attainedAge19BeforeSpecifiedMonth : Bool := false
  wasEverParentOfResidentChild : Bool := false
  wasEverMarriedOrCommonLaw : Bool := false
  diedBeforeSpecifiedMonth : Bool := false
  confinedInPrisonOrSimilarAtSpecifiedMonth : Bool := false
  isNonResidentAtSpecifiedMonth : Bool := false
  isCohabitingSpouseOfDeemedResident250 : Bool := false
  wasResidentInCanadaBeforeSpecifiedMonth : Bool := false
  describedIn149_1_a_or_b_AtSpecifiedMonth : Bool := false
  specialAllowancePayableInRespectOfPerson : Bool := false
  hasQualifiedRelation : Bool := false
  hasQualifiedDependant : Bool := false
  deriving DecidableEq, Repr

/-- Whether a named fact holds of a taxpayer. -/
def factHolds (t : Taxpayer) : TaxpayerFact → Bool
  | .ineligibleIndividual => t.ineligibleIndividual
  | .filesReturn => t.filesReturn
  | .hasCohabitingSpouseOrPartner => t.hasCohabitingSpouseOrPartner
  | .isParentOfResidentChild => t.isParentOfResidentChild
  | .hasEligibleSpouse => t.hasEligibleSpouse
  | .hasEligibleDependant => t.hasEligibleDependant
  | .mayDeductDisabilityAmount => t.mayDeductDisabilityAmount
  | .spouseMayDeductDisabilityAmount => t.spouseMayDeductDisabilityAmount
  | .employedInCanada => t.employedInCanada
  | .carriedOnBusinessInCanada => t.carriedOnBusinessInCanada
  | .disposedOfTaxableCanadianProperty =>
      t.disposedOfTaxableCanadianProperty
  | .amountListedInSectionEight => t.amountListedInSectionEight
  | .amountListedInSectionTwenty => t.amountListedInSectionTwenty
  | .amountApplicableToSource => t.amountApplicableToSource
  | .outlayOrExpenseForIncomePurpose => t.outlayOrExpenseForIncomePurpose
  | .expenseIsBusinessTravelAwayFromHome =>
      t.expenseIsBusinessTravelAwayFromHome
  | .multipleTrustsPropertyFromOnePerson =>
      t.multipleTrustsPropertyFromOnePerson
  | .trustsIncomeAccruesToSameBeneficiary =>
      t.trustsIncomeAccruesToSameBeneficiary
  | .trusteesDesignatedByMinister => t.trusteesDesignatedByMinister
  | .assessedWithDueDispatch => t.assessedWithDueDispatch
  | .withholdingDeterminedUnderPrescribedRules =>
      t.withholdingDeterminedUnderPrescribedRules
  | .remittedAtPrescribedTime => t.remittedAtPrescribedTime
  | .prescribedPayer => t.prescribedPayer
  | .remittanceViaDesignatedFinancialInstitution =>
      t.remittanceViaDesignatedFinancialInstitution
  | .unreportedAmount500OrMore => t.unreportedAmount500OrMore
  | .priorFailureToReport500OrMore => t.priorFailureToReport500OrMore
  | .liableToFalseStatementPenaltyForSameAmount =>
      t.liableToFalseStatementPenaltyForSameAmount
  | .falseStatementKnowingOrGrosslyNegligent =>
      t.falseStatementKnowingOrGrosslyNegligent
  | .penaltyIsGreaterOf100OrHalfTotal => t.penaltyIsGreaterOf100OrHalfTotal
  | .recordsKeptAtRequiredPlace => t.recordsKeptAtRequiredPlace
  | .recordsEnableTaxDetermination => t.recordsEnableTaxDetermination
  | .inspectionAtReasonableTime => t.inspectionAtReasonableTime
  | .purposeRelatedToAdministrationOrEnforcement =>
      t.purposeRelatedToAdministrationOrEnforcement
  | .dwellingHouseEntryWithoutConsentUnderWarrant =>
      t.dwellingHouseEntryWithoutConsentUnderWarrant
  | .informationProvidedOrUsedKnowingly =>
      t.informationProvidedOrUsedKnowingly
  | .proceedingsAreCriminalOrTaxAdministration =>
      t.proceedingsAreCriminalOrTaxAdministration
  | .transactionIsAvoidanceTransaction => t.transactionIsAvoidanceTransaction
  | .misuseOrAbuseOfListedProvisions => t.misuseOrAbuseOfListedProvisions
  | .taxBenefitNotMainPurpose => t.taxBenefitNotMainPurpose
  | .isTrust => t.isTrust
  | .attainedAge19BeforeSpecifiedMonth => t.attainedAge19BeforeSpecifiedMonth
  | .wasEverParentOfResidentChild => t.wasEverParentOfResidentChild
  | .wasEverMarriedOrCommonLaw => t.wasEverMarriedOrCommonLaw
  | .diedBeforeSpecifiedMonth => t.diedBeforeSpecifiedMonth
  | .confinedInPrisonOrSimilarAtSpecifiedMonth => t.confinedInPrisonOrSimilarAtSpecifiedMonth
  | .isNonResidentAtSpecifiedMonth => t.isNonResidentAtSpecifiedMonth
  | .isCohabitingSpouseOfDeemedResident250 => t.isCohabitingSpouseOfDeemedResident250
  | .wasResidentInCanadaBeforeSpecifiedMonth => t.wasResidentInCanadaBeforeSpecifiedMonth
  | .describedIn149_1_a_or_b_AtSpecifiedMonth => t.describedIn149_1_a_or_b_AtSpecifiedMonth
  | .specialAllowancePayableInRespectOfPerson => t.specialAllowancePayableInRespectOfPerson
  | .hasQualifiedRelation => t.hasQualifiedRelation
  | .hasQualifiedDependant => t.hasQualifiedDependant

/-- A typed condition: a provision's conditions carried as
    data over the typed domain structures, in the pattern
    of `Expr`. Stage 4a of the design plan. There is no
    string atom: a leaf is a named taxpayer fact, the
    residency status, or an age comparison, and conditions
    combine with `and`, `or` and `not`. A rule that has
    not been lifted carries no `Cond`; its conditions stay
    in its `conditions` field as prose, recorded as marked
    debt. -/
inductive Cond where
  | fact : TaxpayerFact → Cond
  | residentThroughout : Cond
  | ageAtLeast : Nat → Cond
  | ageBelow : Nat → Cond
  | and : Cond → Cond → Cond
  | or : Cond → Cond → Cond
  | not : Cond → Cond
  deriving DecidableEq, Repr

/-- Evaluate a typed condition against a taxpayer. -/
def evalCond (t : Taxpayer) : Cond → Bool
  | .fact f => factHolds t f
  | .residentThroughout => t.residency == .residentThroughout
  | .ageAtLeast n => n ≤ t.ageAtYearEnd
  | .ageBelow n => t.ageAtYearEnd < n
  | .and a b => evalCond t a && evalCond t b
  | .or a b => evalCond t a || evalCond t b
  | .not a => !evalCond t a

/-- Attributes of the accused or actor in a Criminal Code (C-46)
    scenario: one of the three Criminal Code typed domain structures
    named in Design Plan v2 rule 2 (`Accused`, `ActusReus`, `MensRea`).
    All fields default to `false` so case fixtures state only the
    facts relevant to the provision under test. -/
structure Accused where
  isCanadianCitizen : Bool := false
  owesAllegianceToCrown : Bool := false
  requiredOrAuthorizedByLaw : Bool := false
  isPeaceOfficer : Bool := false
  isLawfullyAssistingPeaceOfficer : Bool := false
  hasLawfulAuthority : Bool := false
  deriving DecidableEq, Repr

/-- Conduct, circumstance, value, and procedural elements of a
    Criminal Code (C-46) scenario (Design Plan v2 rule 2). Dollar
    values are carried as exact `Nat` amounts so statutory thresholds
    such as s. 380(1)(a)/(b) ($5,000) and s. 380(1.1) ($1,000,000)
    are decided by numeric comparison rather than opaque booleans. -/
structure ActusReus where
  drawnByNonMuscularPower : Bool := false
  isRailwayEquipment : Bool := false
  doneInCanada : Bool := false
  highTreasonAct : Bool := false
  treasonAct : Bool := false
  offenceCommittedInCommonPurpose : Bool := false
  counselledOtherToBeParty : Bool := false
  personCounselledIsParty : Bool := false
  forceNoMoreThanNecessary : Bool := false
  forceIntendedOrLikelyDeathOrGBH : Bool := false
  proceedingLawfullyToArrest : Bool := false
  offenceArrestableWithoutWarrant : Bool := false
  personTakesFlightToAvoidArrest : Bool := false
  lessViolentMeansUnavailable : Bool := false
  inmateEscapingPenitentiary : Bool := false
  actReasonableInCircumstances : Bool := false
  otherPersonLawEnforcementAct : Bool := false
  singleWitnessOnly : Bool := false
  corroboratedInMaterialParticular : Bool := false
  prohibitedHarassmentConduct : Bool := false
  conductReasonablyExpectedToCauseSafetyBelief : Bool := false
  byFraudulentMeans : Bool := false
  defraudsOfCoveredSubjectMatter : Bool := false
  isTestamentaryInstrument : Bool := false
  subjectMatterValueDollars : Nat := 0
  totalSubjectMatterValueDollars : Nat := 0
  prosecutedOnIndictment : Bool := false
  deriving DecidableEq, Repr

/-- Fault, purpose, knowledge, and reasonable-belief elements of a
    Criminal Code (C-46) scenario (Design Plan v2 rule 2). -/
structure MensRea where
  commonUnlawfulIntention : Bool := false
  knewOrOughtToKnowProbableConsequence : Bool := false
  actsOnReasonableGrounds : Bool := false
  believesForceNecessaryForPreservation : Bool := false
  believesForceNecessaryFromImminentOrFutureGBH : Bool := false
  believesInmatePosesDeathOrGBHThreat : Bool := false
  believesForceUsedOrThreatened : Bool := false
  purposeToDefendOrProtect : Bool := false
  believesOtherActingUnlawfully : Bool := false
  intentToHarass : Bool := false
  knowsWouldHarass : Bool := false
  recklessAsToHarassment : Bool := false
  deriving DecidableEq, Repr

/-- A Criminal Code case bundling the three typed domain structures
    (`Accused`, `ActusReus`, `MensRea`) against which lifted Criminal
    Code conditions evaluate. -/
structure CriminalCase where
  accused : Accused := {}
  actusReus : ActusReus := {}
  mensRea : MensRea := {}
  deriving DecidableEq, Repr

/-- Named typed yes-or-no facts over `CriminalCase` (no string atoms). -/
inductive CriminalFact where
  | isCanadianCitizen
  | owesAllegianceToCrown
  | requiredOrAuthorizedByLaw
  | isPeaceOfficer
  | isLawfullyAssistingPeaceOfficer
  | hasLawfulAuthority
  | drawnByNonMuscularPower
  | isRailwayEquipment
  | doneInCanada
  | highTreasonAct
  | treasonAct
  | offenceCommittedInCommonPurpose
  | counselledOtherToBeParty
  | personCounselledIsParty
  | forceNoMoreThanNecessary
  | forceIntendedOrLikelyDeathOrGBH
  | proceedingLawfullyToArrest
  | offenceArrestableWithoutWarrant
  | personTakesFlightToAvoidArrest
  | lessViolentMeansUnavailable
  | inmateEscapingPenitentiary
  | actReasonableInCircumstances
  | otherPersonLawEnforcementAct
  | singleWitnessOnly
  | corroboratedInMaterialParticular
  | prohibitedHarassmentConduct
  | conductReasonablyExpectedToCauseSafetyBelief
  | byFraudulentMeans
  | defraudsOfCoveredSubjectMatter
  | isTestamentaryInstrument
  | prosecutedOnIndictment
  | commonUnlawfulIntention
  | knewOrOughtToKnowProbableConsequence
  | actsOnReasonableGrounds
  | believesForceNecessaryForPreservation
  | believesForceNecessaryFromImminentOrFutureGBH
  | believesInmatePosesDeathOrGBHThreat
  | believesForceUsedOrThreatened
  | purposeToDefendOrProtect
  | believesOtherActingUnlawfully
  | intentToHarass
  | knowsWouldHarass
  | recklessAsToHarassment
  deriving DecidableEq, Repr

/-- Whether a named Criminal Code fact holds in a `CriminalCase`. -/
def criminalFactHolds (c : CriminalCase) : CriminalFact → Bool
  | .isCanadianCitizen => c.accused.isCanadianCitizen
  | .owesAllegianceToCrown => c.accused.owesAllegianceToCrown
  | .requiredOrAuthorizedByLaw => c.accused.requiredOrAuthorizedByLaw
  | .isPeaceOfficer => c.accused.isPeaceOfficer
  | .isLawfullyAssistingPeaceOfficer => c.accused.isLawfullyAssistingPeaceOfficer
  | .hasLawfulAuthority => c.accused.hasLawfulAuthority
  | .drawnByNonMuscularPower => c.actusReus.drawnByNonMuscularPower
  | .isRailwayEquipment => c.actusReus.isRailwayEquipment
  | .doneInCanada => c.actusReus.doneInCanada
  | .highTreasonAct => c.actusReus.highTreasonAct
  | .treasonAct => c.actusReus.treasonAct
  | .offenceCommittedInCommonPurpose => c.actusReus.offenceCommittedInCommonPurpose
  | .counselledOtherToBeParty => c.actusReus.counselledOtherToBeParty
  | .personCounselledIsParty => c.actusReus.personCounselledIsParty
  | .forceNoMoreThanNecessary => c.actusReus.forceNoMoreThanNecessary
  | .forceIntendedOrLikelyDeathOrGBH => c.actusReus.forceIntendedOrLikelyDeathOrGBH
  | .proceedingLawfullyToArrest => c.actusReus.proceedingLawfullyToArrest
  | .offenceArrestableWithoutWarrant => c.actusReus.offenceArrestableWithoutWarrant
  | .personTakesFlightToAvoidArrest => c.actusReus.personTakesFlightToAvoidArrest
  | .lessViolentMeansUnavailable => c.actusReus.lessViolentMeansUnavailable
  | .inmateEscapingPenitentiary => c.actusReus.inmateEscapingPenitentiary
  | .actReasonableInCircumstances => c.actusReus.actReasonableInCircumstances
  | .otherPersonLawEnforcementAct => c.actusReus.otherPersonLawEnforcementAct
  | .singleWitnessOnly => c.actusReus.singleWitnessOnly
  | .corroboratedInMaterialParticular => c.actusReus.corroboratedInMaterialParticular
  | .prohibitedHarassmentConduct => c.actusReus.prohibitedHarassmentConduct
  | .conductReasonablyExpectedToCauseSafetyBelief => c.actusReus.conductReasonablyExpectedToCauseSafetyBelief
  | .byFraudulentMeans => c.actusReus.byFraudulentMeans
  | .defraudsOfCoveredSubjectMatter => c.actusReus.defraudsOfCoveredSubjectMatter
  | .isTestamentaryInstrument => c.actusReus.isTestamentaryInstrument
  | .prosecutedOnIndictment => c.actusReus.prosecutedOnIndictment
  | .commonUnlawfulIntention => c.mensRea.commonUnlawfulIntention
  | .knewOrOughtToKnowProbableConsequence => c.mensRea.knewOrOughtToKnowProbableConsequence
  | .actsOnReasonableGrounds => c.mensRea.actsOnReasonableGrounds
  | .believesForceNecessaryForPreservation => c.mensRea.believesForceNecessaryForPreservation
  | .believesForceNecessaryFromImminentOrFutureGBH => c.mensRea.believesForceNecessaryFromImminentOrFutureGBH
  | .believesInmatePosesDeathOrGBHThreat => c.mensRea.believesInmatePosesDeathOrGBHThreat
  | .believesForceUsedOrThreatened => c.mensRea.believesForceUsedOrThreatened
  | .purposeToDefendOrProtect => c.mensRea.purposeToDefendOrProtect
  | .believesOtherActingUnlawfully => c.mensRea.believesOtherActingUnlawfully
  | .intentToHarass => c.mensRea.intentToHarass
  | .knowsWouldHarass => c.mensRea.knowsWouldHarass
  | .recklessAsToHarassment => c.mensRea.recklessAsToHarassment

/-- A typed condition over a Criminal Code `CriminalCase`, mirroring
    `Cond` for `Taxpayer`. No string atoms: leaves are typed
    `CriminalFact` values or exact `Nat` subject-matter value
    comparisons (`valueExceeds`, `valueAtMost`). -/
inductive CriminalCond where
  | fact : CriminalFact → CriminalCond
  | valueExceeds : Nat → CriminalCond
  | valueAtMost : Nat → CriminalCond
  | totalValueExceeds : Nat → CriminalCond
  | and : CriminalCond → CriminalCond → CriminalCond
  | or : CriminalCond → CriminalCond → CriminalCond
  | not : CriminalCond → CriminalCond
  deriving DecidableEq, Repr

/-- Evaluate a typed Criminal Code condition against a `CriminalCase`. -/
def evalCriminalCond (c : CriminalCase) : CriminalCond → Bool
  | .fact f => criminalFactHolds c f
  | .valueExceeds n => n < c.actusReus.subjectMatterValueDollars
  | .valueAtMost n => c.actusReus.subjectMatterValueDollars ≤ n
  | .totalValueExceeds n => n < c.actusReus.totalSubjectMatterValueDollars
  | .and a b => evalCriminalCond c a && evalCriminalCond c b
  | .or a b => evalCriminalCond c a || evalCriminalCond c b
  | .not a => !evalCriminalCond c a
/-- Parental benefit election under s. 23(1.1) or s. 152.05(1.1) of the
    Employment Insurance Act (E-5.6): standard weeks under subpara.
    12(3)(b)(i) / 152.14(1)(b)(i) (35 individual, 40 shared) or extended
    weeks under subpara. 12(3)(b)(ii) / 152.14(1)(b)(ii) (61 individual,
    69 shared). -/
inductive ParentalElection where
  | noElection
  | standard
  | extended
  deriving DecidableEq, Repr

/-- Issuer of a medical certificate for Employment Insurance caregiver
    special benefits (ss. 23.1(2)-(3), 23.2(1)-(2), 23.3(1)-(2)). -/
inductive MedicalCertIssuer where
  | noCertificate
  | medicalDoctor
  | nursePractitioner
  | prescribedPractitioner
  deriving DecidableEq, Repr

/-- Typed statutory facts for Employment Insurance special benefits
    (Employment Insurance Act, E-5.6, ss. 12(3)-(4.1), 21-24, 153.1).
    No string atoms: every fact is an explicit constructor grounded in
    both the English and French statutory text. -/
inductive EiSpecialFact where
  | qualifiesToReceiveBenefits
  | isInsuredPerson
  | qualifiesUnderS7
  | partIParentalClaimForSameChild
  | partVII1ParentalClaimForSameChild
  | ceasedWorkForIllnessInjuryOrQuarantine
  | unableToWorkForThatReason
  | sicknessBenefitsPayableUnderAct
  | provincialSicknessBenefitsPayable
  | sicknessBenefitsPayableForWeek
  | employerReducedPremiumPlanPayableForWeek
  | provesPregnancy
  | maternityBenefitsPayableUnderAct
  | provincialPregnancyBenefitsPayable
  | maternityBenefitsPayableForWeek
  | childBornOfPregnancyHospitalized
  | caringForNewbornChild
  | caringForChildPlacedForAdoption
  | makesParentalClaimUnderS23
  | parentalBenefitsPaidUnderS23ForSameChild
  | parentalBenefitsPaidUnderS152_05ForSameChild
  | twoMajorAttachmentClaimantsUnderS23ForSameChild
  | majorAttachmentClaimantUnderS23ForSameChild
  | individualClaimUnderS152_05ForSameChild
  | certifiesSignificantRiskOfDeathWithin26Weeks
  | certifiesFamilyCareOrSupportRequired
  | shorterCompassionateCarePeriodPrescribed
  | claimsCompassionateCareUnderS23_1
  | otherClaimsCompassionateCareUnderS23_1ForSameMember
  | otherClaimsCompassionateCareUnderS152_06ForSameMember
  | isFamilyMemberOfCriticallyIllChild
  | toCareOrSupportCriticallyIllChild
  | certifiesChildCriticallyIllAndNeedsCare
  | certSetsOutRequiredCarePeriod
  | prescribedCircumstancesForChildCert
  | claimsCriticallyIllChildUnderS23_2
  | otherChildClaimantServedOrServingWaitingPeriod
  | concurrentChildClaimantElectsWaitingPeriod
  | childClaimantMeetsPrescribedWaitingDeferral
  | otherClaimsCriticallyIllChildUnderS23_2ForSameChild
  | otherClaimsCriticallyIllChildUnderS152_061ForSameChild
  | isFamilyMemberOfCriticallyIllAdult
  | toCareOrSupportCriticallyIllAdult
  | certifiesAdultCriticallyIllAndNeedsCare
  | prescribedCircumstancesForAdultCert
  | claimsCriticallyIllAdultUnderS23_3
  | otherClaimsCriticallyIllAdultUnderS23_3ForSameAdult
  | otherClaimsCriticallyIllAdultUnderS152_062ForSameAdult
  | withinCriticallyIllAdultPeriodUnderS23_3_3
  | withinCriticallyIllAdultPeriodUnderS152_062_3
  | governorInCouncilApprovesRegulations
  | employedUnderApprovedWorkSharingAgreement
  deriving DecidableEq, Repr

/-- Typed claimant / case fixture for evaluating Employment Insurance
    special-benefit conditions. -/
structure EiSpecialClaimant where
  insurableHours : Nat := 0
  parentalElection : ParentalElection := .noElection
  certIssuer : MedicalCertIssuer := .noCertificate
  facts : List EiSpecialFact := []
  deriving DecidableEq, Repr

/-- Test whether a typed Employment Insurance special-benefit fact holds. -/
def eiSpecialFactHolds (c : EiSpecialClaimant) (f : EiSpecialFact) : Bool :=
  c.facts.contains f

/-- Typed condition AST for Employment Insurance special benefits
    (Employment Insurance Act, E-5.6, ss. 12(3)-(4.1), 21-24, 153.1).
    Additive to `Cond`; existing ITA rules and blocks are unchanged. -/
inductive EiSpecialCond where
  | hasFact : EiSpecialFact → EiSpecialCond
  | insurableHoursAtLeast : Nat → EiSpecialCond
  | insurableHoursBelow : Nat → EiSpecialCond
  | parentalElectionIs : ParentalElection → EiSpecialCond
  | certIssuedByDoctorOrNP : EiSpecialCond
  | and : EiSpecialCond → EiSpecialCond → EiSpecialCond
  | or : EiSpecialCond → EiSpecialCond → EiSpecialCond
  | not : EiSpecialCond → EiSpecialCond
  deriving DecidableEq, Repr

/-- Kernel-reducible evaluator for `EiSpecialCond`. -/
def evalEiSpecialCond (c : EiSpecialClaimant) : EiSpecialCond → Bool
  | .hasFact f => eiSpecialFactHolds c f
  | .insurableHoursAtLeast h => h ≤ c.insurableHours
  | .insurableHoursBelow h => c.insurableHours < h
  | .parentalElectionIs e => c.parentalElection == e
  | .certIssuedByDoctorOrNP =>
      c.certIssuer == .medicalDoctor || c.certIssuer == .nursePractitioner
  | .and a b => evalEiSpecialCond c a && evalEiSpecialCond c b
  | .or a b => evalEiSpecialCond c a || evalEiSpecialCond c b
  | .not a => !(evalEiSpecialCond c a)
/-- A federal benefits claimant / contributor scenario (Design Plan v2
    rule 2: typed domain structure for federal benefit regimes such as
    the Canada Pension Plan, Employment Insurance, and Old Age Security).
    All fields carry zero/false defaults so fixtures state only the facts
    relevant to the provision under test. One value is one scenario: `ageYears`
    is the age of the person that scenario's condition is about.

    The fields and constructors through `appliedForRetirementPension` are the
    vocabulary proposed for `cpp-retirement` (claim #798, PR #801). PR #801
    has not merged. This definition matches that proposal and then extends it
    strictly additively for `cpp-disability` (claim #804): `deemedDisabledYear`
    and the constructors that follow `appliedForRetirementPension`. No earlier
    field or constructor is removed or renamed. -/
structure BenefitClaimant where
  ageYears : Nat := 0
  commencementYear : Nat := 0
  benefitPayableYear : Nat := 0
  currentYear : Nat := 0
  monthsAfterDeath : Nat := 0
  daysAfterNotice : Nat := 0
  includedProvinces : Nat := 0
  consentingProvinces : Nat := 0
  includedPopulation : Nat := 0
  consentingPopulation : Nat := 0
  /-- Calendar year of the s. 42(2) deemed-disabled date. `0` means unset,
      not year 0: a CPP deemed-disabled year is never 0. -/
  deemedDisabledYear : Nat := 0
  isContributor : Bool := false
  benefitPayable : Bool := false
  isFormerDisabilityRecipient : Bool := false
  divisionApprovedUnder55Or55_1 : Bool := false
  divisionReducesRetirementPension : Bool := false
  divisionIncreasesAlreadyPayablePension : Bool := false
  divisionAfterAge65BeforeCommencement : Bool := false
  commencesInMonthOfAge65 : Bool := false
  ministerOfFinanceRecommends : Bool := false
  wasFamilyAllowanceRecipient : Bool := false
  earningsBelowAverageMonthly : Bool := false
  preservesBasicContributoryMonths : Bool := false
  applicationMade : Bool := false
  paymentApproved : Bool := false
  isDeathBenefit : Bool := false
  deceasedEntitledPriorToDeath : Bool := false
  appliedByEstateOrEligibleRepresentative : Bool := false
  isEstateApplicant : Bool := false
  cancellationRequestedInPrescribedMannerAndTime : Bool := false
  disabilityPensionCeasedByReversal : Bool := false
  disabilityPensionCeasedByRecovery : Bool := false
  ministerAllowedLongerPeriod : Bool := false
  appliedForRetirementPension : Bool := false
  /-- s. 42(1) "dependent child" (b)(ii): in part-time attendance at a school
      or university. What the regulations call a school or university stays
      inside this status. -/
  inPartTimeAttendanceAtSchoolOrUniversity : Bool := false
  /-- s. 42(1) "child" of the contributor. The adoption and parenting-time
      criteria of that definition stay inside this status. -/
  isChildOfContributor : Bool := false
  /-- s. 69: payment of a disability pension is approved. Not the s. 60(1)
      general `paymentApproved` gate, and not approval of another benefit. -/
  disabilityPensionPaymentApproved : Bool := false
  /-- s. 70(1)(c) / s. 70(2): the disability pension ceases because the
      beneficiary reaches age 65, rather than by recovery, retirement, or death. -/
  disabilityPensionCeasedByReachingAge65 : Bool := false
  /-- s. 70(3): has commenced to receive a retirement pension under the CPP
      or under a provincial pension plan. -/
  commencedReceivingRetirementPensionCppOrProvincial : Bool := false
  /-- s. 70(3) exception: s. 66.1, or a substantially similar provision of a
      provincial pension plan, applies. -/
  section66_1OrSimilarProvincialCancellationApplies : Bool := false
  /-- s. 70.01: payment of a post-retirement disability benefit is approved. -/
  postRetirementDisabilityBenefitPaymentApproved : Bool := false
  /-- s. 70.1(2): the person requests reinstatement of a disability pension
      or a post-retirement disability benefit. The regulation manner and the
      incorporated s. 60 subsections stay outside this status. -/
  requestsReinstatementUnder70_1 : Bool := false
  /-- s. 74(1): an application is made on behalf of a disabled contributor's
      child (by the child or by another person or agency). The orphan limb
      of s. 74(1) is the cpp-survivor-death block. -/
  applicationOnBehalfOfDisabledContributorsChild : Bool := false
  /-- s. 74(2): payment of a disabled contributor's child's benefit is approved. -/
  disabledContributorsChildBenefitPaymentApproved : Bool := false
  /-- s. 75(1): a disabled contributor's child's benefit is payable to a child
      of a disabled contributor. The orphan limb of s. 75(1) is the
      cpp-survivor-death block. -/
  disabledContributorsChildBenefitPayable : Bool := false
  /-- s. 74(1): the applicant is the disabled contributor's child. -/
  applicantIsDisabledContributorsChild : Bool := false
  /-- s. 74(1): the applicant is another person or agency to whom the
      child's benefit would, if the application were approved, be payable
      under Part II. Which Part II rules make it payable stays inside
      this status. -/
  applicantIsPersonOrAgencyToWhomChildBenefitWouldBePayable : Bool := false
  /-- Calendar year of the month the cpp-survivor-death-entitlement
      condition is about (a benefit month, a division, or a death).
      `0` means unset, not year 0. -/
  eventYear : Nat := 0
  /-- Whole years of base contributions counted by s. 44(3)(b). -/
  baseContributionYears : Nat := 0
  /-- The contributor is dead. -/
  contributorDeceased : Bool := false
  /-- s. 42(1) "survivor". Marriage or common-law partnership at death
      stays inside this status. -/
  isSurvivor : Bool := false
  /-- s. 42(1) "survivor with dependent children", including the
      prescribed meaning of "wholly or substantially". -/
  isSurvivorWithDependentChildren : Bool := false
  /-- Had reached 35 at the contributor's death (s. 44(1)(d)(i)(B)(I)). -/
  reached35AtContributorsDeath : Bool := false
  /-- Was a survivor with dependent children at the contributor's death. -/
  wasSurvivorWithDependentChildrenAtContributorsDeath : Bool := false
  /-- s. 42(2) disability test (CPP-42-2). The severe-and-prolonged
      criteria stay inside this status. -/
  isDisabled : Bool := false
  /-- Deemed, including under s. 44(3), to have made base contributions
      for at least the minimum qualifying period. -/
  baseContributionsForMinimumQualifyingPeriod : Bool := false
  /-- s. 42(1) "orphan". -/
  isOrphan : Bool := false
  /-- s. 44(3)(a): at least one third of the contributory-period years,
      excluding post-65 months at or under the basic exemption, and in
      no case fewer than three years. The year arithmetic stays inside
      this status. -/
  meetsOneThirdMinimumQualifyingPeriod : Bool := false
  /-- Minister is informed and satisfied of the conviction s. 44.1 names. -/
  ministerInformedAndSatisfiedOfConviction : Bool := false
  /-- Convicted of first or second degree murder or manslaughter of the
      contributor. Criminal Code s. 231 and the manslaughter offence
      stay inside this status (ss. 44.1(6) and (7)). -/
  convictedOfMurderOrManslaughterOfContributor : Bool := false
  /-- Would have been entitled to the death benefit under s. 71. -/
  wouldHaveBeenEntitledToDeathBenefitUnder71 : Bool := false
  /-- Received an adult sentence for that murder or manslaughter. -/
  receivedAdultSentenceForThatOffence : Bool := false
  claimingSurvivorsPension : Bool := false
  claimingDeathBenefit : Bool := false
  claimingOrphansBenefit : Bool := false
  /-- s. 44.1(2): conviction reversed, charges withdrawn, or proceedings
      stayed and not recommenced, and all appeal rights exhausted. -/
  convictionReversedWithdrawnOrStayedAndAppealsExhausted : Bool := false
  /-- s. 44.1(3): convicted outside Canada of an equivalent offence. -/
  convictedOutsideCanadaOfEquivalentOffence : Bool := false
  /-- s. 44.1(4): Minister is subsequently informed and satisfied. -/
  ministerSubsequentlyInformedAndSatisfiedOfConviction : Bool := false
  /-- Received a pension or benefit referred to in s. 44.1. -/
  receivedPensionOrBenefitUnder44_1 : Bool := false
  /-- s. 44.1(5): Minister is informed of the conviction, whenever that is. -/
  ministerInformedOfConviction : Bool := false
  convictedOfManslaughter : Bool := false
  /-- Released on a probation order under Criminal Code s. 731(1)(a).
      The prescribed conditions of the order stay inside this status. -/
  releasedOnProbationUnder731_1_a : Bool := false
  /-- A division of unadjusted pensionable earnings under s. 55.1(1)(b)
      between the contributor and the individual. The credit-split
      provisions are cpp-adjustments-admin. -/
  divisionUnderParagraph55_1_1_b : Bool := false
  /-- At the contributor's death, had cohabited in a new conjugal
      relationship for a continuous period of at least one year. -/
  cohabitedInNewConjugalRelationshipForAtLeastOneYearAtDeath : Bool := false
  remarriedWhenNoSurvivorsPensionPayable : Bool := false
  survivorsPensionBeingPaid : Bool := false
  remarried : Bool := false
  laterSpouseDiedAndPensionWouldBePayableOnApplication : Bool := false
  survivorsPensionDiscontinuedUnder63_2 : Bool := false
  marriageTerminatedOtherThanByDeath : Bool := false
  discontinuedPensionAgainPayable : Bool := false
  moreThanOneSurvivorsPensionWouldBePayableConcurrently : Bool := false
  contributorDiedWithinOneYearAfterMarriage : Bool := false
  /-- s. 63(7): the Minister is not satisfied the contributor could
      expect to survive at least one year after the marriage. -/
  ministerNotSatisfiedOfOneYearLifeExpectancy : Bool := false
  /-- s. 63(7.1): the two cohabitation periods aggregate to at least one year. -/
  aggregateCohabitationAtLeastOneYear : Bool := false
  applicationUnder63_3PendingOn63_1ComingIntoForce : Bool := false
  marriageTerminatedBefore63_1ComingIntoForce : Bool := false
  survivorsPensionPayableUnder63_1 : Bool := false
  remarriedAfter63_1ComingIntoForce : Bool := false
  pensionWouldHaveBeenPayableButFor63_1 : Bool := false
  pensionDiscontinuedUnder63_2Before63_1 : Bool := false
  notPaidSurvivorsPensionWhen63_1ComesIntoForce : Bool := false
  applicationUnder63_1_2Approved : Bool := false
  deriving DecidableEq, Repr

/-- Named typed yes-or-no facts over `BenefitClaimant` (no string atoms).
    Constructors through `appliedForRetirementPension` match PR #801.
    Constructors after that line are the cpp-disability extension. -/
inductive BenefitFact where
  | isContributor
  | benefitPayable
  | isFormerDisabilityRecipient
  | divisionApprovedUnder55Or55_1
  | divisionReducesRetirementPension
  | divisionIncreasesAlreadyPayablePension
  | divisionAfterAge65BeforeCommencement
  | commencesInMonthOfAge65
  | ministerOfFinanceRecommends
  | wasFamilyAllowanceRecipient
  | earningsBelowAverageMonthly
  | preservesBasicContributoryMonths
  | applicationMade
  | paymentApproved
  | isDeathBenefit
  | deceasedEntitledPriorToDeath
  | appliedByEstateOrEligibleRepresentative
  | isEstateApplicant
  | cancellationRequestedInPrescribedMannerAndTime
  | disabilityPensionCeasedByReversal
  | disabilityPensionCeasedByRecovery
  | ministerAllowedLongerPeriod
  | appliedForRetirementPension
  | inPartTimeAttendanceAtSchoolOrUniversity
  | isChildOfContributor
  | disabilityPensionPaymentApproved
  | disabilityPensionCeasedByReachingAge65
  | commencedReceivingRetirementPensionCppOrProvincial
  | section66_1OrSimilarProvincialCancellationApplies
  | postRetirementDisabilityBenefitPaymentApproved
  | requestsReinstatementUnder70_1
  | applicationOnBehalfOfDisabledContributorsChild
  | disabledContributorsChildBenefitPaymentApproved
  | disabledContributorsChildBenefitPayable
  | applicantIsDisabledContributorsChild
  | applicantIsPersonOrAgencyToWhomChildBenefitWouldBePayable
  -- cpp-survivor-death-entitlement (claim #943). Additive only.
  | contributorDeceased
  | isSurvivor
  | isSurvivorWithDependentChildren
  | reached35AtContributorsDeath
  | wasSurvivorWithDependentChildrenAtContributorsDeath
  | isDisabled
  | baseContributionsForMinimumQualifyingPeriod
  | isOrphan
  | meetsOneThirdMinimumQualifyingPeriod
  | ministerInformedAndSatisfiedOfConviction
  | convictedOfMurderOrManslaughterOfContributor
  | wouldHaveBeenEntitledToDeathBenefitUnder71
  | receivedAdultSentenceForThatOffence
  | claimingSurvivorsPension
  | claimingDeathBenefit
  | claimingOrphansBenefit
  | convictionReversedWithdrawnOrStayedAndAppealsExhausted
  | convictedOutsideCanadaOfEquivalentOffence
  | ministerSubsequentlyInformedAndSatisfiedOfConviction
  | receivedPensionOrBenefitUnder44_1
  | ministerInformedOfConviction
  | convictedOfManslaughter
  | releasedOnProbationUnder731_1_a
  | divisionUnderParagraph55_1_1_b
  | cohabitedInNewConjugalRelationshipForAtLeastOneYearAtDeath
  | remarriedWhenNoSurvivorsPensionPayable
  | survivorsPensionBeingPaid
  | remarried
  | laterSpouseDiedAndPensionWouldBePayableOnApplication
  | survivorsPensionDiscontinuedUnder63_2
  | marriageTerminatedOtherThanByDeath
  | discontinuedPensionAgainPayable
  | moreThanOneSurvivorsPensionWouldBePayableConcurrently
  | contributorDiedWithinOneYearAfterMarriage
  | ministerNotSatisfiedOfOneYearLifeExpectancy
  | aggregateCohabitationAtLeastOneYear
  | applicationUnder63_3PendingOn63_1ComingIntoForce
  | marriageTerminatedBefore63_1ComingIntoForce
  | survivorsPensionPayableUnder63_1
  | remarriedAfter63_1ComingIntoForce
  | pensionWouldHaveBeenPayableButFor63_1
  | pensionDiscontinuedUnder63_2Before63_1
  | notPaidSurvivorsPensionWhen63_1ComesIntoForce
  | applicationUnder63_1_2Approved
  deriving DecidableEq, Repr

/-- Whether a named federal-benefit fact holds of a `BenefitClaimant`. -/
def benefitFactHolds (c : BenefitClaimant) : BenefitFact → Bool
  | .isContributor => c.isContributor
  | .benefitPayable => c.benefitPayable
  | .isFormerDisabilityRecipient => c.isFormerDisabilityRecipient
  | .divisionApprovedUnder55Or55_1 => c.divisionApprovedUnder55Or55_1
  | .divisionReducesRetirementPension => c.divisionReducesRetirementPension
  | .divisionIncreasesAlreadyPayablePension => c.divisionIncreasesAlreadyPayablePension
  | .divisionAfterAge65BeforeCommencement => c.divisionAfterAge65BeforeCommencement
  | .commencesInMonthOfAge65 => c.commencesInMonthOfAge65
  | .ministerOfFinanceRecommends => c.ministerOfFinanceRecommends
  | .wasFamilyAllowanceRecipient => c.wasFamilyAllowanceRecipient
  | .earningsBelowAverageMonthly => c.earningsBelowAverageMonthly
  | .preservesBasicContributoryMonths => c.preservesBasicContributoryMonths
  | .applicationMade => c.applicationMade
  | .paymentApproved => c.paymentApproved
  | .isDeathBenefit => c.isDeathBenefit
  | .deceasedEntitledPriorToDeath => c.deceasedEntitledPriorToDeath
  | .appliedByEstateOrEligibleRepresentative => c.appliedByEstateOrEligibleRepresentative
  | .isEstateApplicant => c.isEstateApplicant
  | .cancellationRequestedInPrescribedMannerAndTime => c.cancellationRequestedInPrescribedMannerAndTime
  | .disabilityPensionCeasedByReversal => c.disabilityPensionCeasedByReversal
  | .disabilityPensionCeasedByRecovery => c.disabilityPensionCeasedByRecovery
  | .ministerAllowedLongerPeriod => c.ministerAllowedLongerPeriod
  | .appliedForRetirementPension => c.appliedForRetirementPension
  | .inPartTimeAttendanceAtSchoolOrUniversity => c.inPartTimeAttendanceAtSchoolOrUniversity
  | .isChildOfContributor => c.isChildOfContributor
  | .disabilityPensionPaymentApproved => c.disabilityPensionPaymentApproved
  | .disabilityPensionCeasedByReachingAge65 => c.disabilityPensionCeasedByReachingAge65
  | .commencedReceivingRetirementPensionCppOrProvincial => c.commencedReceivingRetirementPensionCppOrProvincial
  | .section66_1OrSimilarProvincialCancellationApplies => c.section66_1OrSimilarProvincialCancellationApplies
  | .postRetirementDisabilityBenefitPaymentApproved => c.postRetirementDisabilityBenefitPaymentApproved
  | .requestsReinstatementUnder70_1 => c.requestsReinstatementUnder70_1
  | .applicationOnBehalfOfDisabledContributorsChild => c.applicationOnBehalfOfDisabledContributorsChild
  | .disabledContributorsChildBenefitPaymentApproved => c.disabledContributorsChildBenefitPaymentApproved
  | .disabledContributorsChildBenefitPayable => c.disabledContributorsChildBenefitPayable
  | .applicantIsDisabledContributorsChild => c.applicantIsDisabledContributorsChild
  | .applicantIsPersonOrAgencyToWhomChildBenefitWouldBePayable =>
      c.applicantIsPersonOrAgencyToWhomChildBenefitWouldBePayable
  | .contributorDeceased => c.contributorDeceased
  | .isSurvivor => c.isSurvivor
  | .isSurvivorWithDependentChildren => c.isSurvivorWithDependentChildren
  | .reached35AtContributorsDeath => c.reached35AtContributorsDeath
  | .wasSurvivorWithDependentChildrenAtContributorsDeath =>
      c.wasSurvivorWithDependentChildrenAtContributorsDeath
  | .isDisabled => c.isDisabled
  | .baseContributionsForMinimumQualifyingPeriod =>
      c.baseContributionsForMinimumQualifyingPeriod
  | .isOrphan => c.isOrphan
  | .meetsOneThirdMinimumQualifyingPeriod => c.meetsOneThirdMinimumQualifyingPeriod
  | .ministerInformedAndSatisfiedOfConviction =>
      c.ministerInformedAndSatisfiedOfConviction
  | .convictedOfMurderOrManslaughterOfContributor =>
      c.convictedOfMurderOrManslaughterOfContributor
  | .wouldHaveBeenEntitledToDeathBenefitUnder71 =>
      c.wouldHaveBeenEntitledToDeathBenefitUnder71
  | .receivedAdultSentenceForThatOffence => c.receivedAdultSentenceForThatOffence
  | .claimingSurvivorsPension => c.claimingSurvivorsPension
  | .claimingDeathBenefit => c.claimingDeathBenefit
  | .claimingOrphansBenefit => c.claimingOrphansBenefit
  | .convictionReversedWithdrawnOrStayedAndAppealsExhausted =>
      c.convictionReversedWithdrawnOrStayedAndAppealsExhausted
  | .convictedOutsideCanadaOfEquivalentOffence =>
      c.convictedOutsideCanadaOfEquivalentOffence
  | .ministerSubsequentlyInformedAndSatisfiedOfConviction =>
      c.ministerSubsequentlyInformedAndSatisfiedOfConviction
  | .receivedPensionOrBenefitUnder44_1 => c.receivedPensionOrBenefitUnder44_1
  | .ministerInformedOfConviction => c.ministerInformedOfConviction
  | .convictedOfManslaughter => c.convictedOfManslaughter
  | .releasedOnProbationUnder731_1_a => c.releasedOnProbationUnder731_1_a
  | .divisionUnderParagraph55_1_1_b => c.divisionUnderParagraph55_1_1_b
  | .cohabitedInNewConjugalRelationshipForAtLeastOneYearAtDeath =>
      c.cohabitedInNewConjugalRelationshipForAtLeastOneYearAtDeath
  | .remarriedWhenNoSurvivorsPensionPayable => c.remarriedWhenNoSurvivorsPensionPayable
  | .survivorsPensionBeingPaid => c.survivorsPensionBeingPaid
  | .remarried => c.remarried
  | .laterSpouseDiedAndPensionWouldBePayableOnApplication =>
      c.laterSpouseDiedAndPensionWouldBePayableOnApplication
  | .survivorsPensionDiscontinuedUnder63_2 => c.survivorsPensionDiscontinuedUnder63_2
  | .marriageTerminatedOtherThanByDeath => c.marriageTerminatedOtherThanByDeath
  | .discontinuedPensionAgainPayable => c.discontinuedPensionAgainPayable
  | .moreThanOneSurvivorsPensionWouldBePayableConcurrently =>
      c.moreThanOneSurvivorsPensionWouldBePayableConcurrently
  | .contributorDiedWithinOneYearAfterMarriage =>
      c.contributorDiedWithinOneYearAfterMarriage
  | .ministerNotSatisfiedOfOneYearLifeExpectancy =>
      c.ministerNotSatisfiedOfOneYearLifeExpectancy
  | .aggregateCohabitationAtLeastOneYear => c.aggregateCohabitationAtLeastOneYear
  | .applicationUnder63_3PendingOn63_1ComingIntoForce =>
      c.applicationUnder63_3PendingOn63_1ComingIntoForce
  | .marriageTerminatedBefore63_1ComingIntoForce =>
      c.marriageTerminatedBefore63_1ComingIntoForce
  | .survivorsPensionPayableUnder63_1 => c.survivorsPensionPayableUnder63_1
  | .remarriedAfter63_1ComingIntoForce => c.remarriedAfter63_1ComingIntoForce
  | .pensionWouldHaveBeenPayableButFor63_1 => c.pensionWouldHaveBeenPayableButFor63_1
  | .pensionDiscontinuedUnder63_2Before63_1 =>
      c.pensionDiscontinuedUnder63_2Before63_1
  | .notPaidSurvivorsPensionWhen63_1ComesIntoForce =>
      c.notPaidSurvivorsPensionWhen63_1ComesIntoForce
  | .applicationUnder63_1_2Approved => c.applicationUnder63_1_2Approved

/-- A typed condition over a `BenefitClaimant`, mirroring `Cond` for
    `Taxpayer`. No string atoms: leaves are typed `BenefitFact` values
    or exact `Nat` comparisons for statutory age thresholds, calendar-year
    regime cutoffs, filing deadlines, and the CPP s. 46(8) two-thirds
    provinces and two-thirds population consent formula.
    `deemedDisabledYearAtLeast` is the cpp-disability extension: the
    calendar year of the s. 42(2) deemed-disabled date is at least `n`,
    and an unset year (`0`) does not satisfy it. -/
inductive BenefitCond where
  | fact : BenefitFact → BenefitCond
  | ageAtLeast : Nat → BenefitCond
  | ageBelow : Nat → BenefitCond
  | commencementYearAtLeast : Nat → BenefitCond
  | commencementYearBelow : Nat → BenefitCond
  | benefitPayableYearAtLeast : Nat → BenefitCond
  | commencedInPriorYear : BenefitCond
  | monthsAfterDeathAtMost : Nat → BenefitCond
  | daysAfterNoticeAtMost : Nat → BenefitCond
  | twoThirdsProvincesAndPopulationConsent : BenefitCond
  | deemedDisabledYearAtLeast : Nat → BenefitCond
  /-- cpp-survivor-death-entitlement: `eventYear` is at least `n`.
      An unset year (`0`) does not satisfy it. -/
  | eventYearAtLeast : Nat → BenefitCond
  /-- cpp-survivor-death-entitlement: `eventYear` is below `n`.
      An unset year (`0`) does not satisfy it. -/
  | eventYearBelow : Nat → BenefitCond
  /-- cpp-survivor-death-entitlement: s. 44(3)(b) base-contribution
      years are at least `n`. -/
  | baseContributionYearsAtLeast : Nat → BenefitCond
  | and : BenefitCond → BenefitCond → BenefitCond
  | or : BenefitCond → BenefitCond → BenefitCond
  | not : BenefitCond → BenefitCond
  deriving DecidableEq, Repr

/-- Evaluate a typed federal-benefits condition against a `BenefitClaimant`. -/
def evalBenefitCond (c : BenefitClaimant) : BenefitCond → Bool
  | .fact f => benefitFactHolds c f
  | .ageAtLeast n => n ≤ c.ageYears
  | .ageBelow n => c.ageYears < n
  | .commencementYearAtLeast n => n ≤ c.commencementYear
  | .commencementYearBelow n => 0 < c.commencementYear && c.commencementYear < n
  | .benefitPayableYearAtLeast n => n ≤ c.benefitPayableYear
  | .commencedInPriorYear => 0 < c.commencementYear && c.commencementYear < c.currentYear
  | .monthsAfterDeathAtMost n => c.monthsAfterDeath ≤ n
  | .daysAfterNoticeAtMost n => c.daysAfterNotice ≤ n
  | .twoThirdsProvincesAndPopulationConsent =>
      0 < c.includedProvinces &&
      2 * c.includedProvinces ≤ 3 * c.consentingProvinces &&
      0 < c.includedPopulation &&
      2 * c.includedPopulation ≤ 3 * c.consentingPopulation
  | .deemedDisabledYearAtLeast n => 0 < c.deemedDisabledYear && n ≤ c.deemedDisabledYear
  | .eventYearAtLeast n => 0 < c.eventYear && n ≤ c.eventYear
  | .eventYearBelow n => 0 < c.eventYear && c.eventYear < n
  | .baseContributionYearsAtLeast n => n ≤ c.baseContributionYears
  | .and a b => evalBenefitCond c a && evalBenefitCond c b
  | .or a b => evalBenefitCond c a || evalBenefitCond c b
  | .not a => !evalBenefitCond c a
set_option maxRecDepth 8192

/-- A province of Canada, as a typed value. The property
    slice (BIA s. 67(1)(b)) names the province where property
    is situated and the province where the bankrupt resides
    as two separate values of this type, so the two can
    differ. -/
inductive Province where
  | alberta
  | britishColumbia
  | manitoba
  | newBrunswick
  | newfoundlandAndLabrador
  | novaScotia
  | ontario
  | princeEdwardIsland
  | quebec
  | saskatchewan
  deriving DecidableEq, Repr

/-- One insolvency matter the surplus-income conditions are
    predicates over: the event that fixes the date of the
    bankruptcy, the amount asked about, and the acts and
    day counts s. 68 names. Day counts are whole days after
    the reference day. Day 0 is that day itself, and a
    count of zero means the act is not after that day.
    `daysAfterTrusteeInformedCreditor` is counted from the
    day the trustee informed the creditor of the amount
    fixed under subsection 68(4) or (5.1).
    `daysAfterThirtyDayPeriodEnds` is counted from the day
    the thirty-day period in subsection 68(7) ends.
    The fields after `onDayWouldHaveBeenAutomaticallyDischarged`
    are the discharge slice. They default, so a matter
    literal written for s. 68 still elaborates.
    `priorBankruptcies` counts earlier bankruptcies under
    the laws of Canada or of any prescribed jurisdiction.
    `monthsSinceDateOfBankruptcy` is whole months elapsed
    after the date of bankruptcy: 0 is that date, and n
    is the expiry of n months.     `monthsWhenOppositionFiled`
    and `monthsWhenSection68PaymentsRequired` are the
    month counts of those two acts. Month 0 on either is
    the date of bankruptcy.
    The fields after `conditionalOrderProvidesFurtherDividendOrSum`
    are the consumer-proposal slice (ss. 66.31 to 66.4).
    They default, so a matter literal written for s. 68 or
    for the discharge slice still elaborates.
    `paymentsInDefault` counts payments whose amount is in
    default. `monthsSinceAnyPaymentDefault` is whole months
    after the day of a default on any payment: 0 is that
    day. `daysSinceDeemedAnnulment` is whole days after the
    day of the deemed annulment: 0 is that day.
    `prescribedDaysAfterDeemedAnnulment` is the prescribed
    number of days for the notice in s. 66.31(6), or 0 when
    no number is prescribed and the statutory number in the
    condition is used. `prescribedDaysForAutomaticRevival`
    is the separate prescribed number for the revival period
    in that subsection, or 0 when the statutory number is used.
    The fields after `inspectorsHaveApprovedConsumerProposal`
    are the property slice (ss. 67, 95 and 96, machinery
    issue #885). They default, so a matter literal written
    for an earlier slice still elaborates. `propertySitus`
    and `debtorResidence` are the two provinces s. 67(1)(b)
    names, kept apart: neither is read off the other, and
    the applicable provincial exemption is its own fact
    (`propertyExemptUnderApplicableProvincialLaw`), never
    inferred from the two provinces matching.
    `transferMonthsBeforeInitialBankruptcyEvent` is whole
    months from a transfer to the date of the initial
    bankruptcy event, counted up: a transfer on the day
    exactly n months before that date counts n, and a
    transfer one day earlier counts n + 1, so a period that
    runs from n months before that date includes the first
    day and excludes the day before it. A transfer that is
    not before that date carries
    `transferOnOrAfterInitialEventOnOrBeforeBankruptcy`
    instead when it falls in the segment from that date to
    the date of the bankruptcy. The two flags are separate
    inputs; neither is computed from the other.
    `contributionMonthsBeforeDateOfBankruptcy` is counted
    the same way, from a contribution to the date of the
    bankruptcy, with `contributionBeforeDateOfBankruptcy`
    marking that the contribution is before that date at
    all. `considerationValue` and `fairMarketValue` are
    whole dollars, kept apart: what the debtor received
    and what the property or services were worth.
    Insolvency at the transfer, insolvency caused by the
    transfer, and intent to defraud, defeat or delay a
    creditor are three separate facts. -/
structure InsolvencyMatter where
  daysAfterTrusteeInformedCreditor : Nat
  daysAfterThirtyDayPeriodEnds : Nat
  bankruptcyOrderGranted : Bool
  assignmentFiled : Bool
  assignmentDeemed : Bool
  earnedOrReceivedBetweenBankruptcyAndDischarge : Bool
  revenueOfWhateverNature : Bool
  wrongfulDismissalDamages : Bool
  payEquitySettlement : Bool
  workersCompensationAmount : Bool
  giftLegacyInheritanceOrOtherWindfall : Bool
  trusteeFixedAnotherAmountUnder68_5_1 : Bool
  trusteeAndBankruptNotInAgreement : Bool
  sentWithoutDelay : Bool
  inPrescribedForm : Bool
  trusteeInformedCreditorOfFixedAmount : Bool
  creditorRequestedMediation : Bool
  trusteeSentMediationRequest : Bool
  officialReceiverRequestedApplication : Bool
  trusteeHasNotImplementedRecommendationUnder68_5 : Bool
  bankruptEntitledToReceiveMoneyFromPerson : Bool
  orderServedUnder68_13 : Bool
  bankruptIndividualRequiredToPayEstate : Bool
  oppositionToAutomaticDischargeFiled : Bool
  onDayWouldHaveBeenAutomaticallyDischarged : Bool
  priorBankruptcies : Nat := 0
  monthsSinceDateOfBankruptcy : Nat := 0
  monthsWhenOppositionFiled : Nat := 0
  monthsWhenSection68PaymentsRequired : Nat := 0
  individualBankrupt : Bool := false
  bankruptReferredToIn172_1_1 : Bool := false
  appliedToCourtForDischarge : Bool := false
  beforeWouldOtherwiseBeAutomaticallyDischarged : Bool := false
  superintendentOpposesAutomaticDischarge : Bool := false
  creditorOpposesAutomaticDischarge : Bool := false
  trusteeOpposesAutomaticDischarge : Bool := false
  orderGrantedOnTerms : Bool := false
  orderGrantedOnConditions : Bool := false
  orderGrantedOnConsentToJudgment : Bool := false
  termsConditionsOrJudgmentSatisfied : Bool := false
  conditionalOrderProvidesFurtherDividendOrSum : Bool := false
  paymentsInDefault : Nat := 0
  monthsSinceAnyPaymentDefault : Nat := 0
  daysSinceDeemedAnnulment : Nat := 0
  prescribedDaysAfterDeemedAnnulment : Nat := 0
  prescribedDaysForAutomaticRevival : Nat := 0
  consumerDebtorIsBankrupt : Bool := false
  consumerProposalMadeByBankrupt : Bool := false
  consumerProposalMade : Bool := false
  consumerProposalFiled : Bool := false
  consumerProposalApproved : Bool := false
  consumerProposalDeemedApproved : Bool := false
  consumerProposalWithdrawn : Bool := false
  consumerProposalRefusedByCreditors : Bool := false
  consumerProposalRefusedByCourt : Bool := false
  consumerProposalAnnulled : Bool := false
  consumerProposalDeemedAnnulled : Bool := false
  consumerProposalRevived : Bool := false
  consumerProposalFullyPerformed : Bool := false
  consumerProposalProvidesOtherwise : Bool := false
  amendmentPreviouslyFiled : Bool := false
  amendmentWithdrawn : Bool := false
  amendmentRefusedByCreditors : Bool := false
  amendmentRefusedByCourt : Bool := false
  administratorFilesAmendment : Bool := false
  paymentsMonthlyOrMoreFrequent : Bool := false
  courtPreviouslyOrderedOtherwise : Bool := false
  courtOrderedOtherwise : Bool := false
  administratorSentRevivalNotice : Bool := false
  noticeOfObjectionFiledInPeriod : Bool := false
  allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2 : Bool := false
  byReasonOnlyOfInsolvencyOrFiling : Bool := false
  byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial : Bool := false
  agreementIsLease : Bool := false
  applicantIsPartyToAnAgreement : Bool := false
  applicantIsPublicUtility : Bool := false
  applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship : Bool := false
  contractIsEligibleFinancialContract : Bool := false
  eligibleFinancialContractEnteredIntoBeforeFiling : Bool := false
  eligibleFinancialContractTerminatedOnOrAfterFiling : Bool := false
  actionInAccordanceWithContract : Bool := false
  netTerminationValuesOwedByConsumerDebtor : Bool := false
  wageAssignmentMadeBeforeFiling : Bool := false
  wagesEarnedAfterFiling : Bool := false
  assignmentExceedsAmountDueUnderProposal : Bool := false
  consumerDebtorAgreesToAssignment : Bool := false
  assignmentMadeUnder66_35_2 : Bool := false
  assignmentNoticeServedOnPersonOwing : Bool := false
  disciplineSoleGroundIsConsumerProposalFiling : Bool := false
  refusedOrNeglectedCounsellingUnder66_13_2_b : Bool := false
  thereAreInspectors : Bool := false
  inspectorsHaveApprovedConsumerProposal : Bool := false
  propertySitus : Option Province := none
  debtorResidence : Option Province := none
  personIsBankrupt : Bool := false
  propertyHeldInTrustForAnotherPerson : Bool := false
  propertyExemptUnderApplicableProvincialLaw : Bool := false
  paymentIsGstCreditPayment : Bool := false
  paymentMadeToBankruptInPrescribedCircumstances : Bool := false
  paymentNotPropertyUnder67_1_a_or_b : Bool := false
  paymentIsPrescribedEssentialNeedsPayment : Bool := false
  propertyInRegisteredOrPrescribedPlan : Bool := false
  propertyOfBankruptAtBankruptcyOrAcquiredBeforeDischarge : Bool := false
  includesIncomeTaxRefundForYearOfBankruptcy : Bool := false
  portionNotSubjectToOperationOfAct : Bool := false
  bankruptIsJudgmentDebtorNamedInFoaeaGarnisheeSummons : Bool := false
  moneyGarnishablePayableToBankruptUnderSummons : Bool := false
  powerExercisableByBankruptForOwnBenefitOverProperty : Bool := false
  statutoryProvisionDeemsPropertyHeldInTrustForHerMajesty : Bool := false
  propertyWouldNotBeRegardedAsHeldInTrustAbsentDeemingProvision : Bool := false
  amountsDeemedHeldInTrustUnderFederalProvisionOrQualifyingProvincialLaw : Bool := false
  provincialLawImposesTaxSimilarToIncomeTaxActTax : Bool := false
  amountsOfSameNatureAsIta227_4 : Bool := false
  provinceProvidesComprehensivePensionPlan : Bool := false
  provincialLawEstablishesProvincialPensionPlan : Bool := false
  amountsOfSameNatureAsCpp23_3Or4 : Bool := false
  actByInsolventPerson : Bool := false
  actInFavourOfArmsLengthCreditorOrPersonInTrustForCreditor : Bool := false
  actInFavourOfNonArmsLengthCreditorOrPersonInTrustForCreditor : Bool := false
  actWithViewToGivingCreditorPreferenceOverAnother : Bool := false
  actHasEffectOfGivingCreditorPreferenceOverAnother : Bool := false
  actIsReferredToIn95_1_a : Bool := false
  noEvidenceToContraryOnPreference : Bool := false
  actIsMarginDepositOrEligibleFinancialContractCollateralTransfer : Bool := false
  bodyActsAsIntermediaryForClearingMembersInSecuritiesTransactions : Bool := false
  personInBusinessOfEffectingSecuritiesTransactions : Bool := false
  personUsesClearingHouseAsIntermediary : Bool := false
  personIsSuretyOrGuarantorForDebtDueToCreditor : Bool := false
  paymentDepositOrTransferToClearingHouseUnderItsRules : Bool := false
  depositToAssureOrFulfilClearingMemberObligationsInSecuritiesTransactions : Bool := false
  trusteeAppliesUnderSection96 : Bool := false
  transactionIsTransferAtUndervalue : Bool := false
  transferMeets96_1_aOr96_1_b : Bool := false
  partyDealtAtArmsLengthWithDebtor : Bool := false
  debtorInsolventAtTimeOfTransfer : Bool := false
  debtorRenderedInsolventByTransfer : Bool := false
  debtorIntendedToDefraudDefeatOrDelayCreditor : Bool := false
  personNotDealingAtArmsLengthWithPartyToTransfer : Bool := false
  personReceivesOrCausesBenefitByReasonOfTransfer : Bool := false
  transferMonthsBeforeInitialBankruptcyEvent : Nat := 0
  transferBeforeInitialBankruptcyEvent : Bool := false
  transferOnOrAfterInitialEventOnOrBeforeBankruptcy : Bool := false
  contributionMonthsBeforeDateOfBankruptcy : Nat := 0
  contributionBeforeDateOfBankruptcy : Bool := false
  considerationValue : Nat := 0
  fairMarketValue : Nat := 0
  deriving DecidableEq, Repr

/-- A named yes-or-no fact about an insolvency matter.
    The first constructors are the surplus-income slice.
    The constructors from `individualBankrupt` on are the
    discharge slice. The constructors from
    `consumerDebtorIsBankrupt` on are the consumer-proposal
    slice. The constructors from `personIsBankrupt` on are
    the property slice (ss. 67, 95 and 96). A leaf is one
    of these constructors, never a string. -/
inductive InsolvencyFact where
  | bankruptcyOrderGranted
  | assignmentFiled
  | assignmentDeemed
  | earnedOrReceivedBetweenBankruptcyAndDischarge
  | revenueOfWhateverNature
  | wrongfulDismissalDamages
  | payEquitySettlement
  | workersCompensationAmount
  | giftLegacyInheritanceOrOtherWindfall
  | trusteeFixedAnotherAmountUnder68_5_1
  | trusteeAndBankruptNotInAgreement
  | sentWithoutDelay
  | inPrescribedForm
  | trusteeInformedCreditorOfFixedAmount
  | creditorRequestedMediation
  | trusteeSentMediationRequest
  | officialReceiverRequestedApplication
  | trusteeHasNotImplementedRecommendationUnder68_5
  | bankruptEntitledToReceiveMoneyFromPerson
  | orderServedUnder68_13
  | bankruptIndividualRequiredToPayEstate
  | oppositionToAutomaticDischargeFiled
  | onDayWouldHaveBeenAutomaticallyDischarged
  | individualBankrupt
  | bankruptReferredToIn172_1_1
  | appliedToCourtForDischarge
  | beforeWouldOtherwiseBeAutomaticallyDischarged
  | superintendentOpposesAutomaticDischarge
  | creditorOpposesAutomaticDischarge
  | trusteeOpposesAutomaticDischarge
  | orderGrantedOnTerms
  | orderGrantedOnConditions
  | orderGrantedOnConsentToJudgment
  | termsConditionsOrJudgmentSatisfied
  | conditionalOrderProvidesFurtherDividendOrSum
  | consumerDebtorIsBankrupt
  | consumerProposalMadeByBankrupt
  | consumerProposalMade
  | consumerProposalFiled
  | consumerProposalApproved
  | consumerProposalDeemedApproved
  | consumerProposalWithdrawn
  | consumerProposalRefusedByCreditors
  | consumerProposalRefusedByCourt
  | consumerProposalAnnulled
  | consumerProposalDeemedAnnulled
  | consumerProposalRevived
  | consumerProposalFullyPerformed
  | consumerProposalProvidesOtherwise
  | amendmentPreviouslyFiled
  | amendmentWithdrawn
  | amendmentRefusedByCreditors
  | amendmentRefusedByCourt
  | administratorFilesAmendment
  | paymentsMonthlyOrMoreFrequent
  | courtPreviouslyOrderedOtherwise
  | courtOrderedOtherwise
  | administratorSentRevivalNotice
  | noticeOfObjectionFiledInPeriod
  | allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2
  | byReasonOnlyOfInsolvencyOrFiling
  | byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial
  | agreementIsLease
  | applicantIsPartyToAnAgreement
  | applicantIsPublicUtility
  | applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship
  | contractIsEligibleFinancialContract
  | eligibleFinancialContractEnteredIntoBeforeFiling
  | eligibleFinancialContractTerminatedOnOrAfterFiling
  | actionInAccordanceWithContract
  | netTerminationValuesOwedByConsumerDebtor
  | wageAssignmentMadeBeforeFiling
  | wagesEarnedAfterFiling
  | assignmentExceedsAmountDueUnderProposal
  | consumerDebtorAgreesToAssignment
  | assignmentMadeUnder66_35_2
  | assignmentNoticeServedOnPersonOwing
  | disciplineSoleGroundIsConsumerProposalFiling
  | refusedOrNeglectedCounsellingUnder66_13_2_b
  | thereAreInspectors
  | inspectorsHaveApprovedConsumerProposal
  | personIsBankrupt
  | propertyHeldInTrustForAnotherPerson
  | propertyExemptUnderApplicableProvincialLaw
  | paymentIsGstCreditPayment
  | paymentMadeToBankruptInPrescribedCircumstances
  | paymentNotPropertyUnder67_1_a_or_b
  | paymentIsPrescribedEssentialNeedsPayment
  | propertyInRegisteredOrPrescribedPlan
  | propertyOfBankruptAtBankruptcyOrAcquiredBeforeDischarge
  | includesIncomeTaxRefundForYearOfBankruptcy
  | portionNotSubjectToOperationOfAct
  | bankruptIsJudgmentDebtorNamedInFoaeaGarnisheeSummons
  | moneyGarnishablePayableToBankruptUnderSummons
  | powerExercisableByBankruptForOwnBenefitOverProperty
  | statutoryProvisionDeemsPropertyHeldInTrustForHerMajesty
  | propertyWouldNotBeRegardedAsHeldInTrustAbsentDeemingProvision
  | amountsDeemedHeldInTrustUnderFederalProvisionOrQualifyingProvincialLaw
  | provincialLawImposesTaxSimilarToIncomeTaxActTax
  | amountsOfSameNatureAsIta227_4
  | provinceProvidesComprehensivePensionPlan
  | provincialLawEstablishesProvincialPensionPlan
  | amountsOfSameNatureAsCpp23_3Or4
  | actByInsolventPerson
  | actInFavourOfArmsLengthCreditorOrPersonInTrustForCreditor
  | actInFavourOfNonArmsLengthCreditorOrPersonInTrustForCreditor
  | actWithViewToGivingCreditorPreferenceOverAnother
  | actHasEffectOfGivingCreditorPreferenceOverAnother
  | actIsReferredToIn95_1_a
  | noEvidenceToContraryOnPreference
  | actIsMarginDepositOrEligibleFinancialContractCollateralTransfer
  | bodyActsAsIntermediaryForClearingMembersInSecuritiesTransactions
  | personInBusinessOfEffectingSecuritiesTransactions
  | personUsesClearingHouseAsIntermediary
  | personIsSuretyOrGuarantorForDebtDueToCreditor
  | paymentDepositOrTransferToClearingHouseUnderItsRules
  | depositToAssureOrFulfilClearingMemberObligationsInSecuritiesTransactions
  | trusteeAppliesUnderSection96
  | transactionIsTransferAtUndervalue
  | transferMeets96_1_aOr96_1_b
  | partyDealtAtArmsLengthWithDebtor
  | debtorInsolventAtTimeOfTransfer
  | debtorRenderedInsolventByTransfer
  | debtorIntendedToDefraudDefeatOrDelayCreditor
  | personNotDealingAtArmsLengthWithPartyToTransfer
  | personReceivesOrCausesBenefitByReasonOfTransfer
  deriving DecidableEq, Repr

/-- Whether a named insolvency fact holds of a matter. -/
def insolvencyFactHolds (m : InsolvencyMatter) : InsolvencyFact → Bool
  | .bankruptcyOrderGranted => m.bankruptcyOrderGranted
  | .assignmentFiled => m.assignmentFiled
  | .assignmentDeemed => m.assignmentDeemed
  | .earnedOrReceivedBetweenBankruptcyAndDischarge =>
      m.earnedOrReceivedBetweenBankruptcyAndDischarge
  | .revenueOfWhateverNature => m.revenueOfWhateverNature
  | .wrongfulDismissalDamages => m.wrongfulDismissalDamages
  | .payEquitySettlement => m.payEquitySettlement
  | .workersCompensationAmount => m.workersCompensationAmount
  | .giftLegacyInheritanceOrOtherWindfall =>
      m.giftLegacyInheritanceOrOtherWindfall
  | .trusteeFixedAnotherAmountUnder68_5_1 =>
      m.trusteeFixedAnotherAmountUnder68_5_1
  | .trusteeAndBankruptNotInAgreement =>
      m.trusteeAndBankruptNotInAgreement
  | .sentWithoutDelay => m.sentWithoutDelay
  | .inPrescribedForm => m.inPrescribedForm
  | .trusteeInformedCreditorOfFixedAmount =>
      m.trusteeInformedCreditorOfFixedAmount
  | .creditorRequestedMediation => m.creditorRequestedMediation
  | .trusteeSentMediationRequest => m.trusteeSentMediationRequest
  | .officialReceiverRequestedApplication =>
      m.officialReceiverRequestedApplication
  | .trusteeHasNotImplementedRecommendationUnder68_5 =>
      m.trusteeHasNotImplementedRecommendationUnder68_5
  | .bankruptEntitledToReceiveMoneyFromPerson =>
      m.bankruptEntitledToReceiveMoneyFromPerson
  | .orderServedUnder68_13 => m.orderServedUnder68_13
  | .bankruptIndividualRequiredToPayEstate =>
      m.bankruptIndividualRequiredToPayEstate
  | .oppositionToAutomaticDischargeFiled =>
      m.oppositionToAutomaticDischargeFiled
  | .onDayWouldHaveBeenAutomaticallyDischarged =>
      m.onDayWouldHaveBeenAutomaticallyDischarged
  | .individualBankrupt => m.individualBankrupt
  | .bankruptReferredToIn172_1_1 => m.bankruptReferredToIn172_1_1
  | .appliedToCourtForDischarge => m.appliedToCourtForDischarge
  | .beforeWouldOtherwiseBeAutomaticallyDischarged =>
      m.beforeWouldOtherwiseBeAutomaticallyDischarged
  | .superintendentOpposesAutomaticDischarge =>
      m.superintendentOpposesAutomaticDischarge
  | .creditorOpposesAutomaticDischarge =>
      m.creditorOpposesAutomaticDischarge
  | .trusteeOpposesAutomaticDischarge =>
      m.trusteeOpposesAutomaticDischarge
  | .orderGrantedOnTerms => m.orderGrantedOnTerms
  | .orderGrantedOnConditions => m.orderGrantedOnConditions
  | .orderGrantedOnConsentToJudgment =>
      m.orderGrantedOnConsentToJudgment
  | .termsConditionsOrJudgmentSatisfied =>
      m.termsConditionsOrJudgmentSatisfied
  | .conditionalOrderProvidesFurtherDividendOrSum =>
      m.conditionalOrderProvidesFurtherDividendOrSum
  | .consumerDebtorIsBankrupt => m.consumerDebtorIsBankrupt
  | .consumerProposalMadeByBankrupt => m.consumerProposalMadeByBankrupt
  | .consumerProposalMade => m.consumerProposalMade
  | .consumerProposalFiled => m.consumerProposalFiled
  | .consumerProposalApproved => m.consumerProposalApproved
  | .consumerProposalDeemedApproved => m.consumerProposalDeemedApproved
  | .consumerProposalWithdrawn => m.consumerProposalWithdrawn
  | .consumerProposalRefusedByCreditors => m.consumerProposalRefusedByCreditors
  | .consumerProposalRefusedByCourt => m.consumerProposalRefusedByCourt
  | .consumerProposalAnnulled => m.consumerProposalAnnulled
  | .consumerProposalDeemedAnnulled => m.consumerProposalDeemedAnnulled
  | .consumerProposalRevived => m.consumerProposalRevived
  | .consumerProposalFullyPerformed => m.consumerProposalFullyPerformed
  | .consumerProposalProvidesOtherwise => m.consumerProposalProvidesOtherwise
  | .amendmentPreviouslyFiled => m.amendmentPreviouslyFiled
  | .amendmentWithdrawn => m.amendmentWithdrawn
  | .amendmentRefusedByCreditors => m.amendmentRefusedByCreditors
  | .amendmentRefusedByCourt => m.amendmentRefusedByCourt
  | .administratorFilesAmendment => m.administratorFilesAmendment
  | .paymentsMonthlyOrMoreFrequent => m.paymentsMonthlyOrMoreFrequent
  | .courtPreviouslyOrderedOtherwise => m.courtPreviouslyOrderedOtherwise
  | .courtOrderedOtherwise => m.courtOrderedOtherwise
  | .administratorSentRevivalNotice => m.administratorSentRevivalNotice
  | .noticeOfObjectionFiledInPeriod => m.noticeOfObjectionFiledInPeriod
  | .allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2 =>
      m.allProvedAcceptedClaimsPaidOrExtinguishedUnder178_2
  | .byReasonOnlyOfInsolvencyOrFiling =>
      m.byReasonOnlyOfInsolvencyOrFiling
  | .byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial =>
      m.byReasonOnlyOfInsolvencyFilingOrPreFilingServicesOrMaterial
  | .agreementIsLease => m.agreementIsLease
  | .applicantIsPartyToAnAgreement => m.applicantIsPartyToAnAgreement
  | .applicantIsPublicUtility => m.applicantIsPublicUtility
  | .applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship =>
      m.applicantSatisfiesCourtOperationWouldLikelyCauseSignificantFinancialHardship
  | .contractIsEligibleFinancialContract =>
      m.contractIsEligibleFinancialContract
  | .eligibleFinancialContractEnteredIntoBeforeFiling =>
      m.eligibleFinancialContractEnteredIntoBeforeFiling
  | .eligibleFinancialContractTerminatedOnOrAfterFiling =>
      m.eligibleFinancialContractTerminatedOnOrAfterFiling
  | .actionInAccordanceWithContract => m.actionInAccordanceWithContract
  | .netTerminationValuesOwedByConsumerDebtor =>
      m.netTerminationValuesOwedByConsumerDebtor
  | .wageAssignmentMadeBeforeFiling => m.wageAssignmentMadeBeforeFiling
  | .wagesEarnedAfterFiling => m.wagesEarnedAfterFiling
  | .assignmentExceedsAmountDueUnderProposal =>
      m.assignmentExceedsAmountDueUnderProposal
  | .consumerDebtorAgreesToAssignment => m.consumerDebtorAgreesToAssignment
  | .assignmentMadeUnder66_35_2 => m.assignmentMadeUnder66_35_2
  | .assignmentNoticeServedOnPersonOwing =>
      m.assignmentNoticeServedOnPersonOwing
  | .disciplineSoleGroundIsConsumerProposalFiling =>
      m.disciplineSoleGroundIsConsumerProposalFiling
  | .refusedOrNeglectedCounsellingUnder66_13_2_b =>
      m.refusedOrNeglectedCounsellingUnder66_13_2_b
  | .thereAreInspectors => m.thereAreInspectors
  | .inspectorsHaveApprovedConsumerProposal =>
      m.inspectorsHaveApprovedConsumerProposal
  | .personIsBankrupt => m.personIsBankrupt
  | .propertyHeldInTrustForAnotherPerson => m.propertyHeldInTrustForAnotherPerson
  | .propertyExemptUnderApplicableProvincialLaw => m.propertyExemptUnderApplicableProvincialLaw
  | .paymentIsGstCreditPayment => m.paymentIsGstCreditPayment
  | .paymentMadeToBankruptInPrescribedCircumstances => m.paymentMadeToBankruptInPrescribedCircumstances
  | .paymentNotPropertyUnder67_1_a_or_b => m.paymentNotPropertyUnder67_1_a_or_b
  | .paymentIsPrescribedEssentialNeedsPayment => m.paymentIsPrescribedEssentialNeedsPayment
  | .propertyInRegisteredOrPrescribedPlan => m.propertyInRegisteredOrPrescribedPlan
  | .propertyOfBankruptAtBankruptcyOrAcquiredBeforeDischarge => m.propertyOfBankruptAtBankruptcyOrAcquiredBeforeDischarge
  | .includesIncomeTaxRefundForYearOfBankruptcy => m.includesIncomeTaxRefundForYearOfBankruptcy
  | .portionNotSubjectToOperationOfAct => m.portionNotSubjectToOperationOfAct
  | .bankruptIsJudgmentDebtorNamedInFoaeaGarnisheeSummons => m.bankruptIsJudgmentDebtorNamedInFoaeaGarnisheeSummons
  | .moneyGarnishablePayableToBankruptUnderSummons => m.moneyGarnishablePayableToBankruptUnderSummons
  | .powerExercisableByBankruptForOwnBenefitOverProperty => m.powerExercisableByBankruptForOwnBenefitOverProperty
  | .statutoryProvisionDeemsPropertyHeldInTrustForHerMajesty => m.statutoryProvisionDeemsPropertyHeldInTrustForHerMajesty
  | .propertyWouldNotBeRegardedAsHeldInTrustAbsentDeemingProvision => m.propertyWouldNotBeRegardedAsHeldInTrustAbsentDeemingProvision
  | .amountsDeemedHeldInTrustUnderFederalProvisionOrQualifyingProvincialLaw => m.amountsDeemedHeldInTrustUnderFederalProvisionOrQualifyingProvincialLaw
  | .provincialLawImposesTaxSimilarToIncomeTaxActTax => m.provincialLawImposesTaxSimilarToIncomeTaxActTax
  | .amountsOfSameNatureAsIta227_4 => m.amountsOfSameNatureAsIta227_4
  | .provinceProvidesComprehensivePensionPlan => m.provinceProvidesComprehensivePensionPlan
  | .provincialLawEstablishesProvincialPensionPlan => m.provincialLawEstablishesProvincialPensionPlan
  | .amountsOfSameNatureAsCpp23_3Or4 => m.amountsOfSameNatureAsCpp23_3Or4
  | .actByInsolventPerson => m.actByInsolventPerson
  | .actInFavourOfArmsLengthCreditorOrPersonInTrustForCreditor => m.actInFavourOfArmsLengthCreditorOrPersonInTrustForCreditor
  | .actInFavourOfNonArmsLengthCreditorOrPersonInTrustForCreditor => m.actInFavourOfNonArmsLengthCreditorOrPersonInTrustForCreditor
  | .actWithViewToGivingCreditorPreferenceOverAnother => m.actWithViewToGivingCreditorPreferenceOverAnother
  | .actHasEffectOfGivingCreditorPreferenceOverAnother => m.actHasEffectOfGivingCreditorPreferenceOverAnother
  | .actIsReferredToIn95_1_a => m.actIsReferredToIn95_1_a
  | .noEvidenceToContraryOnPreference => m.noEvidenceToContraryOnPreference
  | .actIsMarginDepositOrEligibleFinancialContractCollateralTransfer => m.actIsMarginDepositOrEligibleFinancialContractCollateralTransfer
  | .bodyActsAsIntermediaryForClearingMembersInSecuritiesTransactions => m.bodyActsAsIntermediaryForClearingMembersInSecuritiesTransactions
  | .personInBusinessOfEffectingSecuritiesTransactions => m.personInBusinessOfEffectingSecuritiesTransactions
  | .personUsesClearingHouseAsIntermediary => m.personUsesClearingHouseAsIntermediary
  | .personIsSuretyOrGuarantorForDebtDueToCreditor => m.personIsSuretyOrGuarantorForDebtDueToCreditor
  | .paymentDepositOrTransferToClearingHouseUnderItsRules => m.paymentDepositOrTransferToClearingHouseUnderItsRules
  | .depositToAssureOrFulfilClearingMemberObligationsInSecuritiesTransactions => m.depositToAssureOrFulfilClearingMemberObligationsInSecuritiesTransactions
  | .trusteeAppliesUnderSection96 => m.trusteeAppliesUnderSection96
  | .transactionIsTransferAtUndervalue => m.transactionIsTransferAtUndervalue
  | .transferMeets96_1_aOr96_1_b => m.transferMeets96_1_aOr96_1_b
  | .partyDealtAtArmsLengthWithDebtor => m.partyDealtAtArmsLengthWithDebtor
  | .debtorInsolventAtTimeOfTransfer => m.debtorInsolventAtTimeOfTransfer
  | .debtorRenderedInsolventByTransfer => m.debtorRenderedInsolventByTransfer
  | .debtorIntendedToDefraudDefeatOrDelayCreditor => m.debtorIntendedToDefraudDefeatOrDelayCreditor
  | .personNotDealingAtArmsLengthWithPartyToTransfer => m.personNotDealingAtArmsLengthWithPartyToTransfer
  | .personReceivesOrCausesBenefitByReasonOfTransfer => m.personReceivesOrCausesBenefitByReasonOfTransfer

/-- A typed insolvency condition. `withinDaysAfterTrusteeInformed n`
    holds when the act is on a day that is after the day the
    trustee informed the creditor and at most `n` days after
    it (`0 < days ≤ n`). The reference day itself does not
    count: a time expressed to begin after a specified day
    does not include that day. `withinDaysAfterThirtyDayPeriodEnds`
    is the same comparison counted from the day the thirty-day
    period ends. The month leaves are the discharge slice,
    beside those day counts, and they do not change them.
    `monthsSinceDateOfBankruptcyAtLeast n` holds when at
    least n months have expired after the date of bankruptcy
    (`months ≥ n`): n is the expiry, and n − 1 is not.
    `priorBankruptciesEq n` holds when the earlier-bankruptcy
    count is n. `oppositionFiledWithinMonths n` and
    `section68PaymentsRequiredWithinMonths n` hold when that
    act is recorded and its month count is after the date of
    bankruptcy and at most n (`0 < months ≤ n`). Month 0,
    the date itself, is outside a period that runs after
    that date; month n is still inside the n-month period.
    `oppositionFiledBeforeMonth n` holds when an opposition
    is recorded and its month count is strictly before n
    (`months < n`), which is "before the expiry of n months".
    The consumer-proposal leaves sit beside those, and they
    do not change them. `paymentsInDefaultAtLeast n` holds
    when the count of payments in default is at least n
    (`payments ≥ n`): three is the s. 66.31(1)(a) line, and
    two is not. `monthsSinceAnyPaymentDefaultAtLeast n`
    holds when at least n months have passed after the day
    of a default on any payment (`months ≥ n`).
    `withinDaysAfterDeemedAnnulment n` holds when the act
    is on a day after the day of the deemed annulment and
    at most the operative number of days after it
    (`0 < days ≤ bound`). The bound is n unless a prescribed
    number is recorded, in which case the prescribed number
    replaces n. The day of the deemed annulment itself does
    not count. `daysSinceDeemedAnnulmentAtLeast n` holds
    when at least the operative number of days have passed
    after that day (`days ≥ bound`): the bound is n unless
    `prescribedDaysForAutomaticRevival` is positive, in
    which case that number replaces n.
    The property-slice leaves sit beside those, and they
    do not change them. `propertySituatedInDebtorsResidenceProvince`
    holds when a situs and a residence are both recorded
    and they are the same province; it says nothing about
    exemption, which is the separate fact
    `propertyExemptUnderApplicableProvincialLaw`.
    `transferWithinMonthsBeforeInitialEvent n` holds when
    the transfer is in the segment from the date of the
    initial bankruptcy event to the date of the bankruptcy,
    or before that date by at most n of the counted months
    (`months ≤ n`): n is the last month inside, and
    n + 1 is outside. `transferMoreThanMonthsBeforeInitialEvent n`
    holds when the transfer is before that date by more
    than n counted months (`n < months`); the two together
    carve out the years between the one-year and five-year
    lines in s. 96(1)(b). `contributionWithinMonthsBeforeDateOfBankruptcy n`
    is the same comparison counted to the date of the
    bankruptcy. `considerationLessThanFairMarketValue`
    holds when the consideration value is strictly below
    the fair market value (`consideration < value`).
    There is no string atom. -/
inductive InsolvencyCond where
  | fact : InsolvencyFact → InsolvencyCond
  | withinDaysAfterTrusteeInformed : Nat → InsolvencyCond
  | withinDaysAfterThirtyDayPeriodEnds : Nat → InsolvencyCond
  | monthsSinceDateOfBankruptcyAtLeast : Nat → InsolvencyCond
  | priorBankruptciesEq : Nat → InsolvencyCond
  | oppositionFiledWithinMonths : Nat → InsolvencyCond
  | oppositionFiledBeforeMonth : Nat → InsolvencyCond
  | section68PaymentsRequiredWithinMonths : Nat → InsolvencyCond
  | paymentsInDefaultAtLeast : Nat → InsolvencyCond
  | monthsSinceAnyPaymentDefaultAtLeast : Nat → InsolvencyCond
  | withinDaysAfterDeemedAnnulment : Nat → InsolvencyCond
  | daysSinceDeemedAnnulmentAtLeast : Nat → InsolvencyCond
  | propertySituatedInDebtorsResidenceProvince : InsolvencyCond
  | transferWithinMonthsBeforeInitialEvent : Nat → InsolvencyCond
  | transferMoreThanMonthsBeforeInitialEvent : Nat → InsolvencyCond
  | contributionWithinMonthsBeforeDateOfBankruptcy : Nat → InsolvencyCond
  | considerationLessThanFairMarketValue : InsolvencyCond
  | and : InsolvencyCond → InsolvencyCond → InsolvencyCond
  | or : InsolvencyCond → InsolvencyCond → InsolvencyCond
  | not : InsolvencyCond → InsolvencyCond
  deriving DecidableEq, Repr

/-- Evaluate a typed insolvency condition against a matter. -/
def evalInsolvencyCond (m : InsolvencyMatter) : InsolvencyCond → Bool
  | .fact f => insolvencyFactHolds m f
  | .withinDaysAfterTrusteeInformed n =>
      (0 < m.daysAfterTrusteeInformedCreditor)
        && (m.daysAfterTrusteeInformedCreditor ≤ n)
  | .withinDaysAfterThirtyDayPeriodEnds n =>
      (0 < m.daysAfterThirtyDayPeriodEnds)
        && (m.daysAfterThirtyDayPeriodEnds ≤ n)
  | .monthsSinceDateOfBankruptcyAtLeast n =>
      n ≤ m.monthsSinceDateOfBankruptcy
  | .priorBankruptciesEq n => m.priorBankruptcies == n
  | .oppositionFiledWithinMonths n =>
      insolvencyFactHolds m .oppositionToAutomaticDischargeFiled
        && (0 < m.monthsWhenOppositionFiled)
        && (m.monthsWhenOppositionFiled ≤ n)
  | .oppositionFiledBeforeMonth n =>
      insolvencyFactHolds m .oppositionToAutomaticDischargeFiled
        && (m.monthsWhenOppositionFiled < n)
  | .section68PaymentsRequiredWithinMonths n =>
      insolvencyFactHolds m .bankruptIndividualRequiredToPayEstate
        && (0 < m.monthsWhenSection68PaymentsRequired)
        && (m.monthsWhenSection68PaymentsRequired ≤ n)
  | .paymentsInDefaultAtLeast n => n ≤ m.paymentsInDefault
  | .monthsSinceAnyPaymentDefaultAtLeast n =>
      n ≤ m.monthsSinceAnyPaymentDefault
  | .withinDaysAfterDeemedAnnulment n =>
      let bound :=
        if m.prescribedDaysAfterDeemedAnnulment == 0 then n
        else m.prescribedDaysAfterDeemedAnnulment
      (0 < m.daysSinceDeemedAnnulment) && (m.daysSinceDeemedAnnulment ≤ bound)
  | .daysSinceDeemedAnnulmentAtLeast n =>
      let bound :=
        if m.prescribedDaysForAutomaticRevival == 0 then n
        else m.prescribedDaysForAutomaticRevival
      bound ≤ m.daysSinceDeemedAnnulment
  | .propertySituatedInDebtorsResidenceProvince =>
      match m.propertySitus, m.debtorResidence with
      | some p, some q => p == q
      | _, _ => false
  | .transferWithinMonthsBeforeInitialEvent n =>
      m.transferOnOrAfterInitialEventOnOrBeforeBankruptcy
        || (m.transferBeforeInitialBankruptcyEvent
          && (m.transferMonthsBeforeInitialBankruptcyEvent ≤ n))
  | .transferMoreThanMonthsBeforeInitialEvent n =>
      m.transferBeforeInitialBankruptcyEvent
        && (n < m.transferMonthsBeforeInitialBankruptcyEvent)
  | .contributionWithinMonthsBeforeDateOfBankruptcy n =>
      m.contributionBeforeDateOfBankruptcy
        && (m.contributionMonthsBeforeDateOfBankruptcy ≤ n)
  | .considerationLessThanFairMarketValue =>
      m.considerationValue < m.fairMarketValue
  | .and a b => evalInsolvencyCond m a && evalInsolvencyCond m b
  | .or a b => evalInsolvencyCond m a || evalInsolvencyCond m b
  | .not a => !evalInsolvencyCond m a

/-- The use a proof of claim is put to, under the Bankruptcy and
    Insolvency Act (B-3), ss. 108 and 124. A proof admitted for
    voting is not, by that admission alone, a proved claim that
    shares in a distribution. This is the narrow claim module
    of machinery issue #884 for block bia-claims-priorities. -/
inductive ProofUse where
  | voting
  | distribution
  deriving DecidableEq, Repr

/-- Who makes a proof of claim, under s. 124(3): the creditor
    itself, or a person the creditor authorizes. -/
inductive ProofActor where
  | creditor
  | authorizedRepresentative
  deriving DecidableEq, Repr

/-- One proof-of-claim situation, typed for ss. 108 and 124.
    `representativeStatesAuthority` and
    `representativeStatesMeansOfKnowledge` are the two things
    s. 124(3) requires an authorized person to state; they are
    separate fields because either one can be missing alone.
    Every field defaults, so a case literal names only the
    facts it sets. -/
structure ClaimProofCase where
  proofUse : ProofUse := .voting
  proofActor : ProofActor := .creditor
  chairInDoubtAboutAdmission : Bool := false
  proofAdmitted : Bool := false
  claimProved : Bool := false
  proofDeliveredToTrustee : Bool := false
  proofInPrescribedForm : Bool := false
  representativeStatesAuthority : Bool := false
  representativeStatesMeansOfKnowledge : Bool := false
  proofContainsStatementOfAccount : Bool := false
  proofSpecifiesVouchersOrEvidence : Bool := false
  deriving DecidableEq, Repr

/-- A typed proof-of-claim condition, for ss. 108 and 124.
    `proofDeliveredInPrescribedForm` holds when the proof was
    delivered to the trustee and is in the prescribed form
    (s. 124(2)). `representativeInformationStated` holds only
    for an authorized representative who states both the
    authority and the means of knowledge (s. 124(3)); a direct
    proof by the creditor does not carry that predicate.
    `representativeRequirementMet` is the s. 124(3) rule
    itself: it holds for a direct proof, and for a
    representative proof only when the representative
    information is stated. `proofEvidenceComplete` holds when
    the proof contains or refers to a statement of account and
    specifies the vouchers or other evidence (s. 124(4)).
    `entitledToDistribution` holds only when the claim is
    proved and the use is distribution (s. 124(1)): a proof
    admitted only for voting does not satisfy it. There is no
    string atom. -/
inductive ClaimProofCond where
  | useIsVoting
  | useIsDistribution
  | actorIsCreditor
  | actorIsAuthorizedRepresentative
  | chairInDoubtAboutAdmission
  | proofAdmitted
  | claimProved
  | proofDeliveredInPrescribedForm
  | representativeInformationStated
  | representativeRequirementMet
  | proofEvidenceComplete
  | entitledToDistribution
  | and : ClaimProofCond → ClaimProofCond → ClaimProofCond
  | or : ClaimProofCond → ClaimProofCond → ClaimProofCond
  | not : ClaimProofCond → ClaimProofCond
  deriving DecidableEq, Repr

/-- Evaluate a typed proof-of-claim condition against a case. -/
def evalClaimProofCond (c : ClaimProofCase) : ClaimProofCond → Bool
  | .useIsVoting => c.proofUse == .voting
  | .useIsDistribution => c.proofUse == .distribution
  | .actorIsCreditor => c.proofActor == .creditor
  | .actorIsAuthorizedRepresentative =>
      c.proofActor == .authorizedRepresentative
  | .chairInDoubtAboutAdmission => c.chairInDoubtAboutAdmission
  | .proofAdmitted => c.proofAdmitted
  | .claimProved => c.claimProved
  | .proofDeliveredInPrescribedForm =>
      c.proofDeliveredToTrustee && c.proofInPrescribedForm
  | .representativeInformationStated =>
      c.proofActor == .authorizedRepresentative
        && c.representativeStatesAuthority
        && c.representativeStatesMeansOfKnowledge
  | .representativeRequirementMet =>
      (c.proofActor == .creditor)
        || (c.proofActor == .authorizedRepresentative
          && c.representativeStatesAuthority
          && c.representativeStatesMeansOfKnowledge)
  | .proofEvidenceComplete =>
      c.proofContainsStatementOfAccount
        && c.proofSpecifiesVouchersOrEvidence
  | .entitledToDistribution =>
      c.claimProved && c.proofUse == .distribution
  | .and a b => evalClaimProofCond c a && evalClaimProofCond c b
  | .or a b => evalClaimProofCond c a || evalClaimProofCond c b
  | .not a => !evalClaimProofCond c a

/-- Statutory loss or carryover class under s. 111(1) of the Income Tax Act (I-3.3). -/
inductive LossKind where
  | nonCapitalLoss          -- s. 111(1)(a): 20 preceding / 3 following
  | rife                    -- s. 111(1)(a.1): indefinite preceding only
  | netCapitalLoss          -- s. 111(1)(b): indefinite preceding / 3 following
  | restrictedFarmLoss      -- s. 111(1)(c): 20 preceding / 3 following
  | farmLoss                -- s. 111(1)(d): 20 preceding / 3 following
  | limitedPartnershipLoss  -- s. 111(1)(e): indefinite preceding only
  deriving DecidableEq, Repr

/-- Signed taxation-year offset of a loss relative to the year of claim.
    `preceding y` and `following y` require `1 ≤ y` in evaluation so a zero
    argument cannot masquerade as a prior or subsequent taxation year. -/
inductive LossYearOffset where
  | sameYear
  | preceding (years : Nat)
  | following (years : Nat)
  deriving DecidableEq, Repr

/-- Typed statutory facts for Income Tax Act loss carryovers, ordering, and
    loss restriction events (I-3.3, ss. 111, 111.1, 251.2(3), 256(8)).
    No string atoms: every fact is an explicit constructor grounded in both
    English and French statutory text. -/
inductive LossFact where
  -- s. 111(1) caps
  | withinRifeExcessPlusReceivedCapacityCap
  | withinFarmingBusinessIncomeCap
  | withinNetAtRiskAmountCap
  -- s. 111(2) year of death
  | taxpayerDiedInTaxationYear
  | computingYearOfDeath
  | computingImmediatelyPrecedingYearOfDeath
  -- s. 111(3) non-duplication and FIFO ordering prohibition triggers
  -- (`earlierYearSameClassLossesRemainUndeducted` means earlier-year
  -- deductible losses of the same class under s. 111(3)(b)(i)-(v))
  | claimedAmountExceedsUndeductedBalance
  | earlierYearSameClassLossesRemainUndeducted
  -- ss. 111(4)-(5.5) loss restriction events
  | subjectToLossRestrictionEvent
  | lossCrossesLreBoundary
  | isBusinessLossPortion
  | businessCarriedOnForProfitThroughout
  | withinSameOrSimilarBusinessIncome
  | preLreUccExceedsFmvPlusCcaOrTerminalLoss
  | becomesOrCeasesToBeTaxExemptAtLre
  | mainReasonForLreIsToTriggerWriteDown
  -- ss. 111(9), 111(12), 111.1(1)-(2)
  | notResidentInCanadaDuringYearOrPart
  | owesForeignCurrencyDebt
  | repaymentWouldYieldCapitalGainOrLoss
  | taxpayerIsIndividual
  | gainPortionDeductedUnderS110_61
  | gainPortionDeductedUnderS110_62
  -- s. 251.2(3)(a)-(f) exempt trust equity acquisitions
  | trustExceptionParaA_AffiliatedOrDeath
  | trustExceptionParaB_VariationAffiliated
  | trustExceptionParaC_CleanAcquirerTransfer
  | trustExceptionParaD_SameControllerTransfer
  | trustExceptionParaE_PreMarch21_2013Agreement
  | trustExceptionParaF_InvestmentFund
  -- s. 256(8)(a)-(e) anti-avoidance deemed exercise of para. 251(5)(b) share right
  | acquiredPara251_5_bShareRight
  | mainPurposeAvoidLossLimit_256_8_a
  | mainPurposeAvoidAntiAvoidance_256_8_b
  | mainPurposeAvoidItcDef_256_8_c
  | mainPurposeAvoidS251_1_256_8_d
  | mainPurposeAffectS80_256_8_e
  deriving DecidableEq, Repr

/-- Typed case fixture for evaluating Income Tax Act loss carryover and
    loss restriction event conditions. -/
structure LossCase where
  lossKind : LossKind := .nonCapitalLoss
  yearOffset : LossYearOffset := .sameYear
  facts : List LossFact := []
  deriving DecidableEq, Repr

/-- Test whether a typed ITA loss carryover fact holds. -/
def lossFactHolds (c : LossCase) (f : LossFact) : Bool :=
  c.facts.contains f

/-- Typed condition AST for Income Tax Act loss carryovers and loss
    restriction events (I-3.3, ss. 111, 111.1, 251.2(3), 256(8)).
    Additive to `Cond`; existing ITA blocks are unchanged. -/
inductive LossCond where
  | lossKindIs : LossKind → LossCond
  | offsetPrecedingAny : LossCond
  | offsetPrecedingAtMost : Nat → LossCond
  | offsetFollowingAtMost : Nat → LossCond
  | hasFact : LossFact → LossCond
  | and : LossCond → LossCond → LossCond
  | or : LossCond → LossCond → LossCond
  | not : LossCond → LossCond
  deriving DecidableEq, Repr

/-- Kernel-reducible evaluator for `LossCond`. -/
def evalLossCond (c : LossCase) : LossCond → Bool
  | .lossKindIs k => c.lossKind == k
  | .offsetPrecedingAny =>
      match c.yearOffset with
      | .preceding y => 1 ≤ y
      | _ => false
  | .offsetPrecedingAtMost maxY =>
      match c.yearOffset with
      | .preceding y => 1 ≤ y && y ≤ maxY
      | _ => false
  | .offsetFollowingAtMost maxY =>
      match c.yearOffset with
      | .following y => 1 ≤ y && y ≤ maxY
      | _ => false
  | .hasFact f => lossFactHolds c f
  | .and a b => evalLossCond c a && evalLossCond c b
  | .or a b => evalLossCond c a || evalLossCond c b
  | .not a => !(evalLossCond c a)
/-- Taxpayer or person entity kind for Income Tax Act Part I administration
    rules (ss. 150(1), 150(1.1), 162(7), 165(1)): distinguishes individuals,
    graduated rate estates, other estates/trusts, corporations, corporate
    registered charities (s. 150(1.1)(a)), charitable trusts that are
    registered charities (filing under s. 150(1)(c) as trusts, exempt under
    s. 162(7), not covered by s. 150(1.1)(a)), and partnerships. -/
inductive AdminEntityKind where
  | individual
  | graduatedRateEstate
  | otherEstateOrTrust
  | corporation
  | registeredCharityCorp
  | registeredCharityTrust
  | partnership
  deriving DecidableEq, Repr

/-- Typed statutory facts for Income Tax Act Part I administration, filing,
    assessment, interest, penalties, refunds, objections, Tax Court appeals,
    taxpayer relief, record retention, and information requirements
    (I-3.3, ss. 150, 152, 158, 161-166.1, 169, 220, 230, 231.2).
    No string atoms: every fact is an explicit constructor grounded in
    both the English and French statutory text. -/
inductive AdminFact where
  -- Filing duties and exceptions (ss. 150(1), 150(1.1), 150(2))
  | exemptUnderS150_1_1
  | corpMeetsS150_1_aTrigger
  | designatedPersonUnderS150_1_e
  | s150_1_2OverrideApplies
  | registeredCharityThroughoutYear
  | partITaxPayableForYear
  | residentWithGainOrCapitalDisposition
  | nonResidentWithNonExcludedGainOrTcpDisposition
  | positiveHbpOrLlpBalanceAtYearEnd
  | ministerSentDemandForReturn
  -- Assessments and reassessments (ss. 152(2), 152(4), 158)
  | ministerExaminedReturn
  | withinNormalReassessmentPeriod
  | ministerNotifyingNoTaxPayable
  | s152_4_a_MisrepFraudOrWaiver
  | s152_4_b_to_b95_ExtendedException
  | s152_4_c_or_c1_AdditionalWaiver
  | s152_4_d_ProvincialReassessment
  | ministerMailedNoticeOfAssessmentPayable
  -- Interest and penalties (ss. 161(1), 162(1), 162(2), 162(7), 163(1.1))
  | afterBalanceDueDay
  | totalTaxesPayableExceedAmountsPaidAndApplied
  | failedToFileAsRequiredByS150_1
  | priorS162_1Or2PenaltyIn3PrecedingYears
  | failedToFileRequiredInfoReturn
  | failedToComplyWithStatutoryDuty
  | otherPenaltyProvisionAppliesOutsideCarveout
  | liableToPenaltyUnderS163_1
  -- Refunds (s. 164(1)(b) mandatory duty)
  | returnFiledWithin3YearsOfYearEnd
  | noticeOfAssessmentSent
  | writtenRefundApplicationWithinS152_4Excl4a
  -- Objections, extensions, and Tax Court appeals (ss. 165(1), 165(3), 166.1(1), 166.1(7), 169(1))
  | noticeOfObjectionInWritingWithReasonsAndFacts
  | assessmentIsForTaxationYear
  | withinOneYearAfterFilingDueDate
  | ministerReceivedNoticeOfObjectionUnderS165
  | timeExpiredWithoutS165ObjectionOrS245_6Request
  | extensionAppWithinOneYearOfExpiry
  | unableToActOrInstructWithinLimit
  | hadBonaFideIntentionWithinLimit
  | justAndEquitableToGrantExtension
  | extensionAppMadeAsSoonAsPermitted
  | servedNoticeOfObjectionUnderS165
  | ministerConfirmedOrReassessed
  | ministerNotifiedDispositionOfObjection
  -- Taxpayer relief, records, and information requirements (ss. 220(3.1), 230(4), 231.2(1))
  | ministerActsOnOwnInitiative
  | taxpayerOrPartnershipAppliedForRelief
  | requiredByS230ToKeepRecords
  | relatesToUnnamedPersons
  | hasS231_2_3JudicialAuthorization
  | purposeIsActAdminOrEnforcement
  | purposeIsListedInternationalAgreement
  | purposeIsTaxTreaty
  deriving DecidableEq, Repr

/-- Typed case fixture for evaluating Income Tax Act Part I administration
    conditions. `ministerActionYearsAfterYearEnd` counts calendar years after
    tax year / fiscal period end when the Minister acts on own initiative under
    s. 220(3.1); `reliefApplicationYearsAfterYearEnd` counts calendar years
    after year end when the taxpayer or partnership makes the s. 220(3.1)
    application (which the Minister may decide after year 10). -/
structure AdminCase where
  entityKind : AdminEntityKind := .individual
  daysSinceAssessmentNotice : Nat := 999
  daysSinceConfirmationNotice : Nat := 999
  completeDaysElapsedSinceObjection : Nat := 0
  ministerActionYearsAfterYearEnd : Nat := 99
  reliefApplicationYearsAfterYearEnd : Nat := 99
  facts : List AdminFact := []
  deriving DecidableEq, Repr

/-- Test whether a typed ITA administration fact holds. -/
def adminFactHolds (c : AdminCase) (f : AdminFact) : Bool :=
  c.facts.contains f

/-- Typed condition AST for Income Tax Act Part I administration rules
    (I-3.3, ss. 150, 152, 158, 161-166.1, 169, 220, 230, 231.2).
    Additive to `Cond`; existing ITA blocks are unchanged. -/
inductive AdminCond where
  | entityKindIs : AdminEntityKind → AdminCond
  | hasFact : AdminFact → AdminCond
  | daysSinceAssessmentNoticeAtMost : Nat → AdminCond
  | daysSinceConfirmationNoticeAtMost : Nat → AdminCond
  | completeDaysElapsedSinceObjectionAtLeast : Nat → AdminCond
  | ministerActionYearsAtMost : Nat → AdminCond
  | reliefApplicationYearsAtMost : Nat → AdminCond
  | and : AdminCond → AdminCond → AdminCond
  | or : AdminCond → AdminCond → AdminCond
  | not : AdminCond → AdminCond
  deriving DecidableEq, Repr

/-- Kernel-reducible evaluator for `AdminCond`. -/
def evalAdminCond (c : AdminCase) : AdminCond → Bool
  | .entityKindIs k => c.entityKind == k
  | .hasFact f => adminFactHolds c f
  | .daysSinceAssessmentNoticeAtMost d => c.daysSinceAssessmentNotice ≤ d
  | .daysSinceConfirmationNoticeAtMost d => c.daysSinceConfirmationNotice ≤ d
  | .completeDaysElapsedSinceObjectionAtLeast d => d ≤ c.completeDaysElapsedSinceObjection
  | .ministerActionYearsAtMost y => c.ministerActionYearsAfterYearEnd ≤ y
  | .reliefApplicationYearsAtMost y => c.reliefApplicationYearsAfterYearEnd ≤ y
  | .and a b => evalAdminCond c a && evalAdminCond c b
  | .or a b => evalAdminCond c a || evalAdminCond c b
  | .not a => !(evalAdminCond c a)
/-- Schedule II prescribed CCA classes encoded in `ita-cca` (ITR s. 1100(1)(a)
    subparagraphs (i), (viii), (x), (xii), (xii.1), (xxxvi), (xxxix), (xl))
    plus `otherClass` for remaining Schedule II classes. -/
inductive CcaScheduleIIClass where
  | class1
  | class8
  | class10
  | class12
  | class14_1
  | class50
  | class53
  | class54
  | otherClass
  deriving DecidableEq, Repr

/-- Typed statutory facts for Capital Cost Allowance across the Income Tax Act
    (I-3.3, ss. 13, 20) and Income Tax Regulations (C.R.C., c. 945, ss. 1100-1101).
    No string atoms: every fact is an explicit constructor grounded in both
    English and French statutory and regulatory text. -/
inductive CcaFact where
  -- s. 20(1)(a) CCA permission
  | allowedByPartXIRegulation
  | applicableToBusinessOrPropertySource
  -- ss. 20(16), 20(16.1), 13(1), 13(2) terminal loss and recapture
  | uccAtoD1ExceedsEtoKAtYearEnd
  | noLongerOwnsAnyPropertyOfClass
  | uccEtoKExceedsAtoD1AtYearEnd
  | isPassengerVehicleCostExceedingThreshold
  | designatedImmediateExpensingPropertyUnder1104_3_1
  | formerPropertyDeemedOwnedUnderS13_4_3
  | similarPropertyAcquiredWithin24m
  | similarPropertyOwnedAtYearEnd
  | ceasedCarryingOnClass14_1Business
  -- s. 13(4) replacement property deferral
  | formerPropertyDispositionProducesFOrG
  | electsS13_4InAcquisitionYearReturn
  | involuntaryDispositionUnder13_21_b_to_d
  | acquiredReplacementWithin24mWindow
  | isFormerBusinessProperty
  | acquiredReplacementWithin12mWindow
  -- ss. 13(7), 13(7.1), 13(7.2) change of use and government assistance
  | changeOfUseOrMixedUseUnderS13_7_a_to_d
  | s80ReducedCapitalCost
  | deductedItcListedInS13_7_1
  | receivedOrEntitledToPublicAssistance
  | assistanceExcludedUnderS13_7_1_a_to_b2
  | isTrustBeneficiary
  | isPartnershipMember
  | receivedOrEntitledToPublicAssistanceForEntityDepreciableProperty
  -- ss. 13(26)-(29), 13(34) available for use and goodwill
  | isCertifiedProduction
  | propertyAvailableForUse
  | isBuildingOrPartOfBuilding
  | isPrincipalRentBuilding
  | acquiredInParticularYearOrLaterS13_29
  | propertyPartOfProject
  | electsS13_29InPrescribedForm
  | carriesOnParticularBusiness
  -- ITR ss. 1100, 1101
  | propertyInScheduleIIClassEnumeratedIn1100_1_a
  | deductionUnderExcludedShortYearProvision
  | classIncludesRentalPropertyOwnedByTaxpayer
  | classIsLeasingPropertyOwnedByTaxpayer
  | multiplePropertiesInSameScheduleIIClass
  | oneAcquiredForABusiness
  | anotherAcquiredForDifferentBusinessOrProperty
  deriving DecidableEq, Repr

/-- Typed case fixture for evaluating Capital Cost Allowance conditions across
    the Income Tax Act and Income Tax Regulations. `taxationYearMonths` counts
    months in the taxation year for ITR s. 1100(3) short-year proration with
    partial months rounded up so any valid stub year (including one shorter
    than one month) satisfies `1 ≤ m < 12`, while `0` is guarded as invalid. -/
structure CcaCase where
  scheduleIIClass : CcaScheduleIIClass := .otherClass
  taxationYearMonths : Nat := 12
  facts : List CcaFact := []
  deriving DecidableEq, Repr

/-- Test whether a typed CCA statutory or regulatory fact holds. -/
def ccaFactHolds (c : CcaCase) (f : CcaFact) : Bool :=
  c.facts.contains f

/-- Typed condition AST for Capital Cost Allowance (`ita-cca`, I-3.3 ss. 13, 20
    and C.R.C., c. 945 ss. 1100-1101). Additive to `Cond`; existing blocks are
    unchanged. -/
inductive CcaCond where
  | scheduleIIClassIs : CcaScheduleIIClass → CcaCond
  | taxationYearMonthsBelow : Nat → CcaCond
  | hasFact : CcaFact → CcaCond
  | and : CcaCond → CcaCond → CcaCond
  | or : CcaCond → CcaCond → CcaCond
  | not : CcaCond → CcaCond
  deriving DecidableEq, Repr

/-- Kernel-reducible evaluator for `CcaCond`. -/
def evalCcaCond (c : CcaCase) : CcaCond → Bool
  | .scheduleIIClassIs cls => c.scheduleIIClass == cls
  | .taxationYearMonthsBelow m => 1 ≤ c.taxationYearMonths && c.taxationYearMonths < m
  | .hasFact f => ccaFactHolds c f
  | .and a b => evalCcaCond c a && evalCcaCond c b
  | .or a b => evalCcaCond c a || evalCcaCond c b
  | .not a => !(evalCcaCond c a)
/-- Foreign affiliate surplus bucket prescribed under Income Tax Regulations
    Part LIX (ss. 5900–5907) for dividends received from a foreign affiliate
    (ITA ss. 91(5) and 113(1)(a), (a.1), (b), (c), (d)). `noSurplus` represents
    a dividend portion not prescribed to be paid out of any of the four
    surplus accounts (or a non-foreign-affiliate case). -/
inductive ForeignSurplusBucket where
  | noSurplus
  | exemptSurplus
  | hybridSurplus
  | taxableSurplus
  | preAcquisitionSurplus
  deriving DecidableEq, Repr

/-- Atomic statutory facts for the Income Tax Act (`I-3.3`) international
    regime: Part XIII non-resident withholding tax (ss. 212–218.3) and
    foreign affiliate rules (ss. 90–95, 113). Each constructor corresponds
    to a statutory element in the verbatim English and French Act texts. -/
inductive IntlFact where
  | payeeIsNonResident
  | payerIsCanadianResidentOrDeemed
  | payerIsCanadianResidentCorp
  | payerIsNonResident
  | payerIsPartnership
  | payeeIsPartnership
  | payeeIsCanadianPartnership
  | isForPartXIII
  | isForSection216
  | paymentInS212_1Paragraph
  | isTaxableDividend
  | isCapitalGainsDividend
  | isCapitalDividend
  | isMotionPictureFilmRight
  | isTelevisionReproductionRight
  | isSolelyCanadianNewsProgram
  | relatesToCanadianUseOrReproduction
  | isNonResidentIndividualActor
  | isCorpRelatedToNonResidentActor
  | paidForCanadianFilmVideoActingServices
  | deductibleUnderS96_1_fg
  | s212_13Applies
  | deductibleFromNonTreatyProtectedCanadianSource
  | deductibleUnderS216PartI
  | nonResidentDisposesSubjectCorpSharesToCanadianPurchaser
  | nonArmsLengthWithPurchaser
  | nonArmsLengthSolelyDueToS251_5_bRight
  | subjectConnectedWithPurchaserAfterDisposition
  | s212_1_sub1GateMet
  | taxPayableUnderS212
  | partIWouldRequireInclusionUnderS214_3
  | payerPaysCreditsOrProvidesAmount
  | taxPayableUnderPartXIII
  | taxWouldBePayableIgnoringS94_3_a_viiiAndS216_1_1
  | payerFailedToWithholdUnderS215
  | payerPaidTaxUnderS215_6
  | receivedCanadianRealPropertyRent
  | receivedCanadianTimberRoyalty
  | filedPartIReturnInPrescribedForm
  | filedS216_4Undertaking
  | hasS217CanadianBenefits
  | filedPartIReturn
  | electedS217InReturn
  | payeeIsNonResidentInvestor
  | holdsCanadianPropertyMutualFundInvestment
  | paidAssessableDistribution
  | taxpayerIsCanadianResident
  | taxpayerIsCanadianResidentCorp
  | receivedDividendOnOwnedNonResidentCorpShare
  | s15_2Applies
  | specifiedDebtorReceivedLoanOrIndebted
  | creditorIsForeignAffiliate
  | creditorIsPartnershipWithForeignAffiliateMember
  | ownsShareOfCfa
  | cfaYearEndsInTaxpayerYear
  | hasS91_1IncomeInclusion
  | receivedDividendOnCurrentOrFormerCfaShare
  | ownsShareOfForeignAffiliate
  | foreignAffiliateShareDisposedByCanadianCorp
  | foreignAffiliateShareDisposedByAnotherForeignAffiliate
  | electedS93_1InPrescribedManner
  | electedAmountNotExceedingGain
  | receivedDividendOnOwnedForeignAffiliateShare
  | paidNonBusinessIncomeTaxOnTaxableSurplusDividend
  deriving DecidableEq, Repr

/-- Typed case record for evaluating ITA international (`I-3.3`, Part XIII
    and foreign affiliate) conditions.
    - `monthsAfterYearEnd`: smallest `n` such that the return is filed on or
      before the day `n` months after taxation year-end (`0` = filed on
      year-end; `6` = on or before the 6-month limit for ss. 216(1) with a
      s. 216(4) undertaking and 217(2); `24` = on or before the 2-year limit
      for s. 216(1) without a s. 216(4) undertaking).
    - `fapiInclusionYearsAgo`: years elapsed since the s. 91(1) FAPI inclusion
      (`0` = current taxation year; `1..5` = the 5 immediately preceding
      taxation years under s. 91(4); `≥ 6` = outside the lookback window). -/
structure IntlCase where
  surplusBucket : ForeignSurplusBucket := .noSurplus
  monthsAfterYearEnd : Nat := 0
  fapiInclusionYearsAgo : Nat := 0
  facts : List IntlFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic international-tax fact holds for a case. -/
def intlFactHolds (c : IntlCase) (f : IntlFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for ITA international provisions (`ita-international`,
    `I-3.3` Part XIII ss. 212–218.3 and foreign affiliates ss. 90–95, 113). -/
inductive IntlCond where
  | hasFact : IntlFact → IntlCond
  | hasSurplusBucket : ForeignSurplusBucket → IntlCond
  | monthsAfterYearEndAtMost : Nat → IntlCond
  | fapiInclusionYearsAgoAtMost : Nat → IntlCond
  | and : IntlCond → IntlCond → IntlCond
  | or : IntlCond → IntlCond → IntlCond
  | not : IntlCond → IntlCond
  deriving DecidableEq, Repr

/-- Evaluate a typed ITA international condition against an `IntlCase`. -/
def evalIntlCond (c : IntlCase) : IntlCond → Bool
  | .hasFact f => intlFactHolds c f
  | .hasSurplusBucket b => c.surplusBucket == b
  | .monthsAfterYearEndAtMost n => c.monthsAfterYearEnd ≤ n
  | .fapiInclusionYearsAgoAtMost n => c.fapiInclusionYearsAgo ≤ n
  | .and a b => evalIntlCond c a && evalIntlCond c b
  | .or a b => evalIntlCond c a || evalIntlCond c b
  | .not a => !evalIntlCond c a
/-! Canada Pension Plan contributions (Part I). `Cond` tests a
taxpayer's age and whether the taxpayer was resident throughout
the year. It has no calendar-year test, and a contribution
condition is about a year, a dollar amount, a count of working
days, or a fact about an employer, a province, a sect, or an
appeal. Those facts are not benefit-claimant facts, so they are
not added to `Taxpayer` or to a benefits scenario. This block
adds its own scenario, in the same additive pattern: one
structure, named facts, comparisons, and `and` / `or` / `not`.
No constructor carries a string. -/

/-- One contributions scenario: the year a provision speaks of,
the cash remuneration and working days in that year, and the
yes-or-no facts the Part I conditions turn on. A field that a
scenario does not use stays at its default. `year = 0` is not a
calendar year under this Act; every year test fails on it. -/
structure ContributionCase where
  year : Nat := 0
  cashRemuneration : Nat := 0
  workingDays : Nat := 0
  noticeGivenAsInParagraph3_1_b : Bool := false
  legislatureProvidedForPlanAndAssumptionInTime : Bool := false
  agreementUnderSubsection4_3InForce : Bool := false
  employmentInParagraph6_2_aIndustries : Bool := false
  termsProvideForCashRemuneration : Bool := false
  employmentOfACasualNature : Bool := false
  otherwiseThanForEmployersTradeOrBusiness : Bool := false
  employmentBySpouseOrCommonLawPartner : Bool := false
  remunerationDeductibleUnderIncomeTaxAct : Bool := false
  memberOfReligiousOrderWithVowOfPerpetualPoverty : Bool := false
  remunerationPaidDirectlyOrByMemberToTheOrder : Bool := false
  noCashRemunerationPaid : Bool := false
  employedPersonIsChildOfEmployer : Bool := false
  employedPersonIsMaintainedByEmployer : Bool := false
  employmentInCanadaByEmployerEmployingPersonsInCanada : Bool := false
  employerExemptUnderReciprocalAgreement : Bool := false
  earningsNotIncludedInIncomeUnderIncomeTaxAct : Bool := false
  residentInCanadaForItaDuringYear : Bool := false
  hasContributorySelfEmployedEarnings : Bool := false
  sectExistedInCanadaOn1966Jan1 : Bool := false
  sectMaintainedTenetsSince1966Jan1 : Bool := false
  sectIsReligiousOrganizationOpposingInsuranceBenefits : Bool := false
  sectMakesReasonableProvisionForDependentMembers : Bool := false
  sectAppliedInPrescribedFormForCertification : Bool := false
  electionMadeUnderSubsection13_3 : Bool := false
  isIndianAsDefinedInIndianAct : Bool := false
  withinExtentProvidedByRegulations : Bool := false
  prescribedRegulatoryConditionsMet : Bool := false
  excessPaymentFromClericalAdministrativeOrSystemError : Bool := false
  employerElectedBeforeEndOfThirdYear : Bool := false
  employeeRepaidOrArrangedBeforeEndOfThirdYear : Bool := false
  noCorrectingReturnFiledBeforeElection : Bool := false
  ministerSpecifiedConditionsMet : Bool := false
  appealAddressedToAssistantDirectorAndDeliveredOrMailed : Bool := false
  deriving DecidableEq, Repr

/-- A named yes-or-no fact about a contributions scenario.
    Each constructor is one statutory fact. A status another
    rule defines keeps its criteria on that rule. -/
inductive ContributionFact where
  /-- s. 3(2): notice in writing as described in paragraph (b)
      of the definition in subsection 3(1) was given. -/
  | noticeGivenAsInParagraph3_1_b
  /-- s. 3(2): the legislature provided by law for the plan
      described in that paragraph and for the assumption of the
      obligations, not later than twelve months before the first
      day of the third year following the notice year. -/
  | legislatureProvidedForPlanAndAssumptionInTime
  /-- s. 4(3): an agreement under that subsection is in force
      for the employment. s. 4(2) applies subject to it. -/
  | agreementUnderSubsection4_3InForce
  /-- s. 6(2)(a): employment in agriculture or an agricultural
      enterprise, horticulture, fishing, hunting, trapping,
      forestry, logging or lumbering. -/
  | employmentInParagraph6_2_aIndustries
  /-- s. 6(2)(a), the working-day limb: the employment is on
      terms providing for payment of cash remuneration. -/
  | termsProvideForCashRemuneration
  /-- s. 6(2)(b): the employment is of a casual nature. -/
  | employmentOfACasualNature
  /-- s. 6(2)(b): the employment is otherwise than for the
      purpose of the employer's trade or business. -/
  | otherwiseThanForEmployersTradeOrBusiness
  /-- s. 6(2)(d): the person is employed by their spouse or
      common-law partner. -/
  | employmentBySpouseOrCommonLawPartner
  /-- s. 6(2)(d), the "unless" limb: the remuneration paid to
      the person may be deducted under the Income Tax Act in
      computing the income of the spouse or common-law partner.
      Excepted employment under (d) is that employment when this
      fact does not hold. -/
  | remunerationDeductibleUnderIncomeTaxAct
  /-- s. 6(2)(e): the person is a member of a religious order
      who has taken a vow of perpetual poverty. -/
  | memberOfReligiousOrderWithVowOfPerpetualPoverty
  /-- s. 6(2)(e): the member's remuneration is paid to the
      order, either directly or by the member. -/
  | remunerationPaidDirectlyOrByMemberToTheOrder
  /-- s. 6(2)(f): no cash remuneration is paid for the
      employment. This is not the s. 6(2)(a) dollar test. -/
  | noCashRemunerationPaid
  /-- s. 6(2)(f): the person employed is the child of the
      employer. -/
  | employedPersonIsChildOfEmployer
  /-- s. 6(2)(f): the person employed is maintained by the
      employer. -/
  | employedPersonIsMaintainedByEmployer
  /-- s. 6(2)(h): the employment is in Canada by an employer
      who employs persons in Canada. -/
  | employmentInCanadaByEmployerEmployingPersonsInCanada
  /-- s. 6(2)(h): under a reciprocal agreement between Canada
      and another country, the employer is exempt from liability
      to make the contributions this Act imposes on an employer. -/
  | employerExemptUnderReciprocalAgreement
  /-- s. 6(2)(j.1): the earnings from the employment are not
      included in computing income for purposes of the Income
      Tax Act. -/
  | earningsNotIncludedInIncomeUnderIncomeTaxAct
  /-- s. 10(1): the individual is resident in Canada for the
      purposes of the Income Tax Act during the year. This is
      not `Cond.residentThroughout`. -/
  | residentInCanadaForItaDuringYear
  /-- s. 10(1): the individual has contributory self-employed
      earnings for the year. What that amount is is s. 13. -/
  | hasContributorySelfEmployedEarnings
  /-- s. 11(6)(a)(iii), first limb: the sect was in existence
      in Canada on January 1, 1966. -/
  | sectExistedInCanadaOn1966Jan1
  /-- s. 11(6)(a)(iii), second limb: the sect has maintained
      the tenets, teachings and practices of subparagraphs (i)
      and (ii) since that date. -/
  | sectMaintainedTenetsSince1966Jan1
  /-- s. 11(6)(a)(i): the sect is a religious organization that
      has established tenets and teachings opposing acceptance
      of benefits from private or public insurance that provides
      for payments on death, disability, old age or retirement. -/
  | sectIsReligiousOrganizationOpposingInsuranceBenefits
  /-- s. 11(6)(a)(ii): the sect does, as a practice, make
      provisions for the support of dependent members that are
      reasonable in view of their general level of living. -/
  | sectMakesReasonableProvisionForDependentMembers
  /-- s. 11(6)(b): the religious sect or a division of it has
      applied to the Minister in prescribed form for
      certification. The enacted English says "to him"; the
      Minister is the person subsection (6) addresses. -/
  | sectAppliedInPrescribedFormForCertification
  /-- s. 13(3.1) and (3.2): the person or their representative
      has made an election under subsection 13(3). -/
  | electionMadeUnderSubsection13_3
  /-- The person is an Indian as defined in the Indian Act.
      s. 14(c) and s. 6(2)(j.1) both use that status. What
      counts as an Indian is fixed by the Indian Act. -/
  | isIndianAsDefinedInIndianAct
  /-- s. 14(c): the income is included to the extent the
      regulations provide. The dollar quantum of that extent
      is fixed by the regulations, not by this fact. -/
  | withinExtentProvidedByRegulations
  /-- s. 14(c): the conditions prescribed by those regulations
      are met. -/
  | prescribedRegulatoryConditionsMet
  /-- s. 21.01(1): the excess payment was paid as a result of
      a clerical, administrative or system error. -/
  | excessPaymentFromClericalAdministrativeOrSystemError
  /-- s. 21.01(1)(a)(i): before the end of the third year after
      the calendar year of the deduction, the employer elects
      to have the section apply. -/
  | employerElectedBeforeEndOfThirdYear
  /-- s. 21.01(1)(a)(ii): before that same time, the employee
      has repaid, or arranged to repay, the employer. -/
  | employeeRepaidOrArrangedBeforeEndOfThirdYear
  /-- s. 21.01(1)(b): the employer has not filed an information
      return correcting for the excess payment before the
      election. -/
  | noCorrectingReturnFiledBeforeElection
  /-- s. 21.01(1)(c): any additional conditions specified by
      the Minister are met. -/
  | ministerSpecifiedConditionsMet
  /-- s. 27.2(2): the appeal is addressed to the Assistant
      Director of Appeals in a Tax Services Office of the
      Canada Revenue Agency and delivered or mailed to that
      office. -/
  | appealAddressedToAssistantDirectorAndDeliveredOrMailed
  deriving DecidableEq, Repr

/-- Whether a named contributions fact holds of a scenario. -/
def contributionFactHolds (c : ContributionCase) : ContributionFact → Bool
  | .noticeGivenAsInParagraph3_1_b => c.noticeGivenAsInParagraph3_1_b
  | .legislatureProvidedForPlanAndAssumptionInTime =>
      c.legislatureProvidedForPlanAndAssumptionInTime
  | .agreementUnderSubsection4_3InForce => c.agreementUnderSubsection4_3InForce
  | .employmentInParagraph6_2_aIndustries => c.employmentInParagraph6_2_aIndustries
  | .termsProvideForCashRemuneration => c.termsProvideForCashRemuneration
  | .employmentOfACasualNature => c.employmentOfACasualNature
  | .otherwiseThanForEmployersTradeOrBusiness =>
      c.otherwiseThanForEmployersTradeOrBusiness
  | .employmentBySpouseOrCommonLawPartner =>
      c.employmentBySpouseOrCommonLawPartner
  | .remunerationDeductibleUnderIncomeTaxAct =>
      c.remunerationDeductibleUnderIncomeTaxAct
  | .memberOfReligiousOrderWithVowOfPerpetualPoverty =>
      c.memberOfReligiousOrderWithVowOfPerpetualPoverty
  | .remunerationPaidDirectlyOrByMemberToTheOrder =>
      c.remunerationPaidDirectlyOrByMemberToTheOrder
  | .noCashRemunerationPaid => c.noCashRemunerationPaid
  | .employedPersonIsChildOfEmployer => c.employedPersonIsChildOfEmployer
  | .employedPersonIsMaintainedByEmployer =>
      c.employedPersonIsMaintainedByEmployer
  | .employmentInCanadaByEmployerEmployingPersonsInCanada =>
      c.employmentInCanadaByEmployerEmployingPersonsInCanada
  | .employerExemptUnderReciprocalAgreement =>
      c.employerExemptUnderReciprocalAgreement
  | .earningsNotIncludedInIncomeUnderIncomeTaxAct =>
      c.earningsNotIncludedInIncomeUnderIncomeTaxAct
  | .residentInCanadaForItaDuringYear => c.residentInCanadaForItaDuringYear
  | .hasContributorySelfEmployedEarnings => c.hasContributorySelfEmployedEarnings
  | .sectExistedInCanadaOn1966Jan1 => c.sectExistedInCanadaOn1966Jan1
  | .sectMaintainedTenetsSince1966Jan1 => c.sectMaintainedTenetsSince1966Jan1
  | .sectIsReligiousOrganizationOpposingInsuranceBenefits =>
      c.sectIsReligiousOrganizationOpposingInsuranceBenefits
  | .sectMakesReasonableProvisionForDependentMembers =>
      c.sectMakesReasonableProvisionForDependentMembers
  | .sectAppliedInPrescribedFormForCertification =>
      c.sectAppliedInPrescribedFormForCertification
  | .electionMadeUnderSubsection13_3 => c.electionMadeUnderSubsection13_3
  | .isIndianAsDefinedInIndianAct => c.isIndianAsDefinedInIndianAct
  | .withinExtentProvidedByRegulations => c.withinExtentProvidedByRegulations
  | .prescribedRegulatoryConditionsMet => c.prescribedRegulatoryConditionsMet
  | .excessPaymentFromClericalAdministrativeOrSystemError =>
      c.excessPaymentFromClericalAdministrativeOrSystemError
  | .employerElectedBeforeEndOfThirdYear => c.employerElectedBeforeEndOfThirdYear
  | .employeeRepaidOrArrangedBeforeEndOfThirdYear =>
      c.employeeRepaidOrArrangedBeforeEndOfThirdYear
  | .noCorrectingReturnFiledBeforeElection =>
      c.noCorrectingReturnFiledBeforeElection
  | .ministerSpecifiedConditionsMet => c.ministerSpecifiedConditionsMet
  | .appealAddressedToAssistantDirectorAndDeliveredOrMailed =>
      c.appealAddressedToAssistantDirectorAndDeliveredOrMailed

/-- A typed contributions condition. Year tests are calendar
    years (`yearAtLeast` is "that year and each subsequent
    year", `yearAfter` is "each year after", `yearEq` is "for
    the year"). Dollar and day tests are strict "less than",
    in whole dollars and whole working days. Year 0 fails
    every year test. There is no string atom. -/
inductive ContributionCond where
  | fact : ContributionFact → ContributionCond
  | yearAtLeast : Nat → ContributionCond
  | yearAfter : Nat → ContributionCond
  | yearEq : Nat → ContributionCond
  | cashBelow : Nat → ContributionCond
  | workingDaysBelow : Nat → ContributionCond
  | and : ContributionCond → ContributionCond → ContributionCond
  | or : ContributionCond → ContributionCond → ContributionCond
  | not : ContributionCond → ContributionCond
  deriving DecidableEq, Repr

/-- Evaluate a contributions condition against a scenario.
    Year 0 is unset and fails `yearAtLeast`, `yearAfter` and
    `yearEq`. Cash of 0 and working days of 0 are real
    amounts: both are less than the s. 6(2)(a) thresholds. -/
def evalContributionCond (c : ContributionCase) : ContributionCond → Bool
  | .fact f => contributionFactHolds c f
  | .yearAtLeast n => 0 < c.year && n ≤ c.year
  | .yearAfter n => 0 < c.year && n < c.year
  | .yearEq n => 0 < c.year && c.year == n
  | .cashBelow n => c.cashRemuneration < n
  | .workingDaysBelow n => c.workingDays < n
  | .and a b => evalContributionCond c a && evalContributionCond c b
  | .or a b => evalContributionCond c a || evalContributionCond c b
  | .not a => !evalContributionCond c a
/-! Corporate tax (Income Tax Act ss. 123 to 125). `Cond` is a
predicate over an individual taxpayer. A corporation rule turns
on corporate status, a day count, a taxation-year date, or a
dollar comparison. Those are not benefit, insolvency, or
contribution facts, so they are not added to `Taxpayer`. This
block adds its own scenario, in the same additive pattern: one
structure, named facts, comparisons, and `and` / `or` / `not`.
No constructor carries a string. -/

/-- Which s. 123.1 branch supplies the amount subtracted from
    the tax base. `.unset` matches nothing. `.ccpc125`,
    `.mutualFund` and `.other` are the three cases in
    paragraphs (b), (c) and (d). -/
inductive SurtaxBranch where
  | unset
  | ccpc125
  | mutualFund
  | other
  deriving DecidableEq, Repr

/-- Gregorian day number, days since 1970-01-01 (that date is
    0). Howard Hinnant's civil-from-days algorithm, public
    domain, restricted to dates on or after 1970-01-01. A
    component outside that range yields 0, which is not a
    taxation-year date under the tests below. The slice pins
    the boundary dates with `decide`. -/
def civilDay (y m d : Nat) : Nat :=
  if y < 1970 ∨ m < 1 ∨ m > 12 ∨ d < 1 ∨ d > 31 then
    0
  else
    let yAdj := if m ≤ 2 then y - 1 else y
    let era := yAdj / 400
    let yoe := yAdj % 400
    let mp := if m > 2 then m - 3 else m + 9
    let doy := (153 * mp + 2) / 5 + d - 1
    let doe := yoe * 365 + yoe / 4 - yoe / 100 + doy
    era * 146097 + doe - 719468

/-- One corporate scenario. Dollar fields are whole dollars.
    `branchAmountCents` and `mutualFundLeastCents` are cents,
    so the 15% comparison in s. 123.1(b) is exact. A date
    field left at 0 is unset. A numeric field left at 0 is a
    real zero: an assignment of 0 and a business limit of 0
    are real amounts. `surtaxWindowDays` is the count the
    scenario claims; the condition checks it against the
    dates. -/
structure CorpCase where
  yearStartY : Nat := 0
  yearStartM : Nat := 0
  yearStartD : Nat := 0
  yearEndY : Nat := 0
  yearEndM : Nat := 0
  yearEndD : Nat := 0
  otherYearStartY : Nat := 0
  otherYearStartM : Nat := 0
  otherYearStartD : Nat := 0
  otherYearEndY : Nat := 0
  otherYearEndM : Nat := 0
  otherYearEndD : Nat := 0
  fiscalEndY : Nat := 0
  fiscalEndM : Nat := 0
  fiscalEndD : Nat := 0
  daysInTaxationYear : Nat := 0
  surtaxWindowDays : Nat := 0
  assignedAmount : Nat := 0
  incomeAmountA : Nat := 0
  deductiblePortionB : Nat := 0
  businessLimit : Nat := 0
  leastOf125_1 : Nat := 0
  amount125_1_b : Nat := 0
  branchAmountCents : Nat := 0
  mutualFundLeastCents : Nat := 0
  surtaxBranch : SurtaxBranch := .unset
  otherwiseProvided : Bool := false
  investmentCorporationThroughoutYear : Bool := false
  nonResidentOwnedInvestmentCorporationThroughoutYear : Bool := false
  ccpcToWhichSubsection125_1Applies : Bool := false
  mutualFundCorporation : Bool := false
  secondHasSpecifiedCorporateIncomeDirectlyToFirst : Bool := false
  prescribedFormFiledByFirstCorporation : Bool := false
  prescribedFormFiledBySecondCorporation : Bool := false
  firstCorporationIsCcpc : Bool := false
  secondCorporationIsCcpc : Bool := false
  isCcpc : Bool := false
  personIsMemberOfThePartnership : Bool := false
  assigneeIsDesignatedMember : Bool := false
  personDescribedInDesignatedMemberParagraphB : Bool := false
  prescribedFormFiledByDesignatedMember : Bool := false
  prescribedFormFiledByThePerson : Bool := false
  deriving DecidableEq, Repr

/-- A named yes-or-no fact about a corporate scenario. Each
    constructor is one statutory fact. A status another rule
    defines keeps its criteria on that rule. -/
inductive CorpFact where
  /-- s. 123(1): some other provision provides otherwise
      (`sauf disposition contraire`). The rate condition is
      the negation. The words name no target, so this is not
      an override edge. -/
  | otherwiseProvided
  /-- s. 123.1: the corporation was throughout the year an
      investment corporation (`société de placement`). -/
  | investmentCorporationThroughoutYear
  /-- s. 123.1: the corporation was throughout the year a
      non-resident-owned investment corporation
      (`société de placement appartenant à des non-résidents`). -/
  | nonResidentOwnedInvestmentCorporationThroughoutYear
  /-- s. 123.1(b): the corporation is a Canadian-controlled
      private corporation to which subsection 125(1) applies.
      What 125(1) requires stays on that rule. -/
  | ccpcToWhichSubsection125_1Applies
  /-- s. 123.1(c): the corporation is a mutual fund
      corporation (`société de placement à capital variable`).
      The text does not say "throughout the year". -/
  | mutualFundCorporation
  /-- s. 125(3.2)(a): the second corporation has, for its
      taxation year, income referred to in subparagraph (a)(i)
      of specified corporate income from services or property
      provided directly to the first corporation. The defined
      term is wider ("directly or indirectly"); this fact is
      the direct limb only. -/
  | secondHasSpecifiedCorporateIncomeDirectlyToFirst
  /-- s. 125(3.2)(d)(i): the first corporation files the
      prescribed form in its return. -/
  | prescribedFormFiledByFirstCorporation
  /-- s. 125(3.2)(d)(ii): the second corporation files the
      prescribed form in its return. Both filings are
      required (`à la fois`). -/
  | prescribedFormFiledBySecondCorporation
  /-- s. 125(3.2), the assigning corporation: it is a
      Canadian-controlled private corporation. -/
  | firstCorporationIsCcpc
  /-- s. 125(3.2), the corporation that receives the
      assignment: it is a Canadian-controlled private
      corporation. -/
  | secondCorporationIsCcpc
  /-- s. 125(5)(b): the corporation is a Canadian-controlled
      private corporation. -/
  | isCcpc
  /-- s. 125(8): the person is a member of the partnership
      in the taxation year. -/
  | personIsMemberOfThePartnership
  /-- s. 125(8): the assignee is a designated member of the
      partnership. The definition's own criteria stay on
      s. 125(7). -/
  | assigneeIsDesignatedMember
  /-- s. 125(8)(a): the person is described in paragraph (b)
      of the definition designated member in subsection (7),
      in respect of the designated member in that member's
      taxation year. Paragraph (b)'s own criteria stay on
      s. 125(7). -/
  | personDescribedInDesignatedMemberParagraphB
  /-- s. 125(8)(c)(i): the designated member files the
      prescribed form in its return. -/
  | prescribedFormFiledByDesignatedMember
  /-- s. 125(8)(c)(ii): the person files the prescribed form
      in the person's return. Both filings are required. -/
  | prescribedFormFiledByThePerson
  deriving DecidableEq, Repr

/-- Whether a named corporate fact holds of a scenario. -/
def corpFactHolds (c : CorpCase) : CorpFact → Bool
  | .otherwiseProvided => c.otherwiseProvided
  | .investmentCorporationThroughoutYear =>
      c.investmentCorporationThroughoutYear
  | .nonResidentOwnedInvestmentCorporationThroughoutYear =>
      c.nonResidentOwnedInvestmentCorporationThroughoutYear
  | .ccpcToWhichSubsection125_1Applies =>
      c.ccpcToWhichSubsection125_1Applies
  | .mutualFundCorporation => c.mutualFundCorporation
  | .secondHasSpecifiedCorporateIncomeDirectlyToFirst =>
      c.secondHasSpecifiedCorporateIncomeDirectlyToFirst
  | .prescribedFormFiledByFirstCorporation =>
      c.prescribedFormFiledByFirstCorporation
  | .prescribedFormFiledBySecondCorporation =>
      c.prescribedFormFiledBySecondCorporation
  | .firstCorporationIsCcpc => c.firstCorporationIsCcpc
  | .secondCorporationIsCcpc => c.secondCorporationIsCcpc
  | .isCcpc => c.isCcpc
  | .personIsMemberOfThePartnership => c.personIsMemberOfThePartnership
  | .assigneeIsDesignatedMember => c.assigneeIsDesignatedMember
  | .personDescribedInDesignatedMemberParagraphB =>
      c.personDescribedInDesignatedMemberParagraphB
  | .prescribedFormFiledByDesignatedMember =>
      c.prescribedFormFiledByDesignatedMember
  | .prescribedFormFiledByThePerson => c.prescribedFormFiledByThePerson

/-- The amount, if any, by which `left` exceeds `right`, in
    the same unit. A right-hand side that is greater yields 0.
    s. 123.1(b) uses this for "the amount, if any, by which". -/
def excessIfAny (left right : Nat) : Nat :=
  if right ≤ left then left - right else 0

/-- s. 123.1(b) in cents: 15% of the least of the
    s. 125(1)(a) to (c) amounts, minus the s. 125.1(1)(b)
    amount, floored at zero by "if any" / `excédent éventuel`.
    Inputs are whole dollars. -/
def branchBCents (least para : Nat) : Nat :=
  excessIfAny (15 * least) (100 * para)

/-- Days of the taxation year strictly after 1985-06-30 and
    strictly before 1987-01-01, that is the inclusive range
    1985-07-01 through 1986-12-31. An unset or inverted year
    contributes no days. -/
def countedSurtaxDays (c : CorpCase) : Nat :=
  let s := civilDay c.yearStartY c.yearStartM c.yearStartD
  let e := civilDay c.yearEndY c.yearEndM c.yearEndD
  let loBound := civilDay 1985 7 1
  let hiBound := civilDay 1986 12 31
  if s == 0 then 0
  else if e == 0 then 0
  else if e < s then 0
  else
    let lo := max s loBound
    let hi := min e hiBound
    if lo ≤ hi then hi + 1 - lo else 0

/-- The claimed s. 123.1 day count is the statutory count for
    the scenario's taxation year. -/
def surtaxWindowMatches (c : CorpCase) : Bool :=
  let s := civilDay c.yearStartY c.yearStartM c.yearStartD
  let e := civilDay c.yearEndY c.yearEndM c.yearEndD
  s != 0 && e != 0 && s ≤ e && c.surtaxWindowDays == countedSurtaxDays c

/-- Paragraphs (b), (c) and (d) of s. 123.1 name three cases.
    The text does not rank (b) against (c) when both "in the
    case of" phrases hold, so the overlap matches nothing.
    Paragraph (d) is "in any other case" / `dans les autres cas`.
    The branch amount has to be the amount that case states:
    the s. 123.1(b) excess, the s. 123.1(c) least, or nil. -/
def surtaxBranchMatches (c : CorpCase) : Bool :=
  match c.surtaxBranch with
  | .unset => false
  | .ccpc125 =>
      c.ccpcToWhichSubsection125_1Applies &&
      !c.mutualFundCorporation &&
      c.branchAmountCents == branchBCents c.leastOf125_1 c.amount125_1_b
  | .mutualFund =>
      !c.ccpcToWhichSubsection125_1Applies &&
      c.mutualFundCorporation &&
      c.branchAmountCents == c.mutualFundLeastCents
  | .other =>
      !c.ccpcToWhichSubsection125_1Applies &&
      !c.mutualFundCorporation &&
      c.branchAmountCents == 0

/-- `day` falls on a day of the inclusive span from `sy-sm-sd`
    through `ey-em-ed`. Unset or inverted spans fail. -/
def dayOnOrBetween (y m d sy sm sd ey em ed : Nat) : Bool :=
  let day := civilDay y m d
  let start := civilDay sy sm sd
  let stop := civilDay ey em ed
  day != 0 && start != 0 && stop != 0 && start ≤ day && day ≤ stop

/-- A typed corporate condition. Comparisons read the
    scenario. There is no string atom. `daysInYearBelow 357`
    is "less than 51 weeks" (51 × 7 = 357): 356 holds and 357
    does not. -/
inductive CorpCond where
  | fact : CorpFact → CorpCond
  | daysInYearBelow : Nat → CorpCond
  | assignedWithinBusinessLimit : CorpCond
  | assignedDoesNotExceedAMinusB : CorpCond
  | firstYearEndsInSecond : CorpCond
  | fiscalPeriodEndsInDesignatedMemberYear : CorpCond
  | surtaxBranchMatches : CorpCond
  | surtaxWindowMatches : CorpCond
  | and : CorpCond → CorpCond → CorpCond
  | or : CorpCond → CorpCond → CorpCond
  | not : CorpCond → CorpCond
  deriving DecidableEq, Repr

/-- Evaluate a corporate condition against a scenario.
    `assignedDoesNotExceedAMinusB` is `assigned + B ≤ A`, so
    a negative A − B (B greater than A) rejects every
    assignment, including zero. It does not apply the s. 257
    nil floor; that floor is a formula question and is not
    decided here. -/
def evalCorpCond (c : CorpCase) : CorpCond → Bool
  | .fact f => corpFactHolds c f
  | .daysInYearBelow n => c.daysInTaxationYear < n
  | .assignedWithinBusinessLimit => c.assignedAmount ≤ c.businessLimit
  | .assignedDoesNotExceedAMinusB =>
      c.assignedAmount + c.deductiblePortionB ≤ c.incomeAmountA
  | .firstYearEndsInSecond =>
      dayOnOrBetween c.yearEndY c.yearEndM c.yearEndD
        c.otherYearStartY c.otherYearStartM c.otherYearStartD
        c.otherYearEndY c.otherYearEndM c.otherYearEndD
  | .fiscalPeriodEndsInDesignatedMemberYear =>
      dayOnOrBetween c.fiscalEndY c.fiscalEndM c.fiscalEndD
        c.yearStartY c.yearStartM c.yearStartD
        c.yearEndY c.yearEndM c.yearEndD
  | .surtaxBranchMatches => surtaxBranchMatches c
  | .surtaxWindowMatches => surtaxWindowMatches c
  | .and a b => evalCorpCond c a && evalCorpCond c b
  | .or a b => evalCorpCond c a || evalCorpCond c b
  | .not a => !evalCorpCond c a
/-- Required hours of insurable employment in the qualifying period under
    Employment Insurance Act (E-5.6) s. 7(2) TABLE, indexed by the applicable
    regional rate of unemployment expressed in tenths of a percent
    (e.g., `60` = 6.0%, `61` = 6.1%, `130` = 13.0%, `131` = 13.1%). -/
def eiRequiredHours (regionalRateTenths : Nat) : Nat :=
  if regionalRateTenths ≤ 60 then 700
  else if regionalRateTenths ≤ 70 then 665
  else if regionalRateTenths ≤ 80 then 630
  else if regionalRateTenths ≤ 90 then 595
  else if regionalRateTenths ≤ 100 then 560
  else if regionalRateTenths ≤ 110 then 525
  else if regionalRateTenths ≤ 120 then 490
  else if regionalRateTenths ≤ 130 then 455
  else 420

/-- An Employment Insurance claimant scenario (Design Plan v2 rule 2:
    typed domain structure for Employment Insurance Act E-5.6).
    All fields carry zero/false defaults so fixtures state only the facts
    relevant to the provision under test. -/
structure EiClaimant where
  regionalRateTenths : Nat := 0
  insurableHoursInQualifyingPeriod : Nat := 0
  violationCount : Nat := 0
  violationWeeksBeforeClaim : Nat := 0
  waitingPeriodWeeksServed : Nat := 0
  dependentChildrenCount : Nat := 0
  weeksBeforeExpiryOrLayoff : Nat := 0
  isInsuredPerson : Bool := false
  qualifiesUnderSection7Or7_1 : Bool := false
  hadInterruptionOfEarnings : Bool := false
  canadaUsArticleVIDeterminationRequiresOtherRights : Bool := false
  qualifyingPeriodUnder8_1_a : Bool := false
  provedNonEmploymentWeekUnder8_2_a_to_d : Bool := false
  madeInitialClaim : Bool := false
  provedNonEntitlementUnder10_10_a_to_d : Bool := false
  benefitPeriodEstablished : Bool := false
  isSpecialBenefitReasonUnder12_3 : Bool := false
  lowIncomeFamilyCriteriaEstablished : Bool := false
  provedCapableAvailableUnableToObtain : Bool := false
  provedIllnessInjuryQuarantineOtherwiseAvailable : Bool := false
  provedJuryService : Bool := false
  hasEarningsInWaitingPeriod : Bool := false
  hasEarningsInNonWaitingUnemploymentWeek : Bool := false
  notEntitledForWorkingDaysInWaitingPeriod : Bool := false
  attendingReferredCourseOrActivity : Bool := false
  actedWithoutGoodCauseSinceInterruption : Bool := false
  conductWithin27_1_a_to_d : Bool := false
  disqualifiedUnderSection27 : Bool := false
  lostEmploymentForMisconduct : Bool := false
  voluntarilyLeftWithoutJustCause : Bool := false
  requalifiedHoursSinceLoss : Bool := false
  disentitledUnderSections31To33 : Bool := false
  suspendedForMisconduct : Bool := false
  requalifiedHoursWithAnotherEmployerSinceSuspension : Bool := false
  voluntarilyTookLeaveWithoutJustCause : Bool := false
  employerAuthorizedLeaveAndAgreedResumptionDay : Bool := false
  hasSetTermOrLayoffNotice : Bool := false
  lostOrCannotResumeDueToLabourDispute : Bool := false
  workStoppageEnded : Bool := false
  regularlyEngagedElsewhereInInsurableEmployment : Bool := false
  prescribedExceptionApplies : Bool := false
  isPrisonInmate : Bool := false
  isOutsideCanada : Bool := false
  initialClaimMadePerSection50AndRegs : Bool := false
  provedQualificationToReceiveBenefits : Bool := false
  weeklyClaimMadePerSection50AndRegs : Bool := false
  provedWeeklyEligibilityAndNoDisentitlement : Bool := false
  failedSection50ConditionOrRequirement : Bool := false
  deriving DecidableEq, Repr

/-- Named typed yes-or-no facts over `EiClaimant` (no string atoms). -/
inductive EiFact where
  | isInsuredPerson
  | qualifiesUnderSection7Or7_1
  | hadInterruptionOfEarnings
  | canadaUsArticleVIDeterminationRequiresOtherRights
  | qualifyingPeriodUnder8_1_a
  | provedNonEmploymentWeekUnder8_2_a_to_d
  | madeInitialClaim
  | provedNonEntitlementUnder10_10_a_to_d
  | benefitPeriodEstablished
  | isSpecialBenefitReasonUnder12_3
  | lowIncomeFamilyCriteriaEstablished
  | provedCapableAvailableUnableToObtain
  | provedIllnessInjuryQuarantineOtherwiseAvailable
  | provedJuryService
  | hasEarningsInWaitingPeriod
  | hasEarningsInNonWaitingUnemploymentWeek
  | notEntitledForWorkingDaysInWaitingPeriod
  | attendingReferredCourseOrActivity
  | actedWithoutGoodCauseSinceInterruption
  | conductWithin27_1_a_to_d
  | disqualifiedUnderSection27
  | lostEmploymentForMisconduct
  | voluntarilyLeftWithoutJustCause
  | requalifiedHoursSinceLoss
  | disentitledUnderSections31To33
  | suspendedForMisconduct
  | requalifiedHoursWithAnotherEmployerSinceSuspension
  | voluntarilyTookLeaveWithoutJustCause
  | employerAuthorizedLeaveAndAgreedResumptionDay
  | hasSetTermOrLayoffNotice
  | lostOrCannotResumeDueToLabourDispute
  | workStoppageEnded
  | regularlyEngagedElsewhereInInsurableEmployment
  | prescribedExceptionApplies
  | isPrisonInmate
  | isOutsideCanada
  | initialClaimMadePerSection50AndRegs
  | provedQualificationToReceiveBenefits
  | weeklyClaimMadePerSection50AndRegs
  | provedWeeklyEligibilityAndNoDisentitlement
  | failedSection50ConditionOrRequirement
  deriving DecidableEq, Repr

/-- Whether a named Employment Insurance fact holds of an `EiClaimant`. -/
def eiFactHolds (c : EiClaimant) : EiFact → Bool
  | .isInsuredPerson => c.isInsuredPerson
  | .qualifiesUnderSection7Or7_1 => c.qualifiesUnderSection7Or7_1
  | .hadInterruptionOfEarnings => c.hadInterruptionOfEarnings
  | .canadaUsArticleVIDeterminationRequiresOtherRights => c.canadaUsArticleVIDeterminationRequiresOtherRights
  | .qualifyingPeriodUnder8_1_a => c.qualifyingPeriodUnder8_1_a
  | .provedNonEmploymentWeekUnder8_2_a_to_d => c.provedNonEmploymentWeekUnder8_2_a_to_d
  | .madeInitialClaim => c.madeInitialClaim
  | .provedNonEntitlementUnder10_10_a_to_d => c.provedNonEntitlementUnder10_10_a_to_d
  | .benefitPeriodEstablished => c.benefitPeriodEstablished
  | .isSpecialBenefitReasonUnder12_3 => c.isSpecialBenefitReasonUnder12_3
  | .lowIncomeFamilyCriteriaEstablished => c.lowIncomeFamilyCriteriaEstablished
  | .provedCapableAvailableUnableToObtain => c.provedCapableAvailableUnableToObtain
  | .provedIllnessInjuryQuarantineOtherwiseAvailable => c.provedIllnessInjuryQuarantineOtherwiseAvailable
  | .provedJuryService => c.provedJuryService
  | .hasEarningsInWaitingPeriod => c.hasEarningsInWaitingPeriod
  | .hasEarningsInNonWaitingUnemploymentWeek => c.hasEarningsInNonWaitingUnemploymentWeek
  | .notEntitledForWorkingDaysInWaitingPeriod => c.notEntitledForWorkingDaysInWaitingPeriod
  | .attendingReferredCourseOrActivity => c.attendingReferredCourseOrActivity
  | .actedWithoutGoodCauseSinceInterruption => c.actedWithoutGoodCauseSinceInterruption
  | .conductWithin27_1_a_to_d => c.conductWithin27_1_a_to_d
  | .disqualifiedUnderSection27 => c.disqualifiedUnderSection27
  | .lostEmploymentForMisconduct => c.lostEmploymentForMisconduct
  | .voluntarilyLeftWithoutJustCause => c.voluntarilyLeftWithoutJustCause
  | .requalifiedHoursSinceLoss => c.requalifiedHoursSinceLoss
  | .disentitledUnderSections31To33 => c.disentitledUnderSections31To33
  | .suspendedForMisconduct => c.suspendedForMisconduct
  | .requalifiedHoursWithAnotherEmployerSinceSuspension => c.requalifiedHoursWithAnotherEmployerSinceSuspension
  | .voluntarilyTookLeaveWithoutJustCause => c.voluntarilyTookLeaveWithoutJustCause
  | .employerAuthorizedLeaveAndAgreedResumptionDay => c.employerAuthorizedLeaveAndAgreedResumptionDay
  | .hasSetTermOrLayoffNotice => c.hasSetTermOrLayoffNotice
  | .lostOrCannotResumeDueToLabourDispute => c.lostOrCannotResumeDueToLabourDispute
  | .workStoppageEnded => c.workStoppageEnded
  | .regularlyEngagedElsewhereInInsurableEmployment => c.regularlyEngagedElsewhereInInsurableEmployment
  | .prescribedExceptionApplies => c.prescribedExceptionApplies
  | .isPrisonInmate => c.isPrisonInmate
  | .isOutsideCanada => c.isOutsideCanada
  | .initialClaimMadePerSection50AndRegs => c.initialClaimMadePerSection50AndRegs
  | .provedQualificationToReceiveBenefits => c.provedQualificationToReceiveBenefits
  | .weeklyClaimMadePerSection50AndRegs => c.weeklyClaimMadePerSection50AndRegs
  | .provedWeeklyEligibilityAndNoDisentitlement => c.provedWeeklyEligibilityAndNoDisentitlement
  | .failedSection50ConditionOrRequirement => c.failedSection50ConditionOrRequirement

/-- A typed condition over an `EiClaimant`, mirroring `Cond` for `Taxpayer`.
    No string atoms: leaves are typed `EiFact` values or exact `Nat`
    comparisons including the s. 7(2) regional unemployment rate entrance
    table (`meetsRegionalHoursTable`), `260`-week violation lookback,
    `1`-week waiting period, dependent children threshold, and `3`-week
    term-expiry/layoff window. -/
inductive EiCond where
  | fact : EiFact → EiCond
  | meetsRegionalHoursTable : EiCond
  | violationWithinWeeks : Nat → EiCond
  | waitingPeriodWeeksAtLeast : Nat → EiCond
  | dependentChildrenAtLeast : Nat → EiCond
  | weeksBeforeExpiryAtMost : Nat → EiCond
  | and : EiCond → EiCond → EiCond
  | or : EiCond → EiCond → EiCond
  | not : EiCond → EiCond
  deriving DecidableEq, Repr

/-- Evaluate a typed Employment Insurance condition against an `EiClaimant`. -/
def evalEiCond (c : EiClaimant) : EiCond → Bool
  | .fact f => eiFactHolds c f
  | .meetsRegionalHoursTable => eiRequiredHours c.regionalRateTenths ≤ c.insurableHoursInQualifyingPeriod
  | .violationWithinWeeks n => 0 < c.violationCount && c.violationWeeksBeforeClaim ≤ n
  | .waitingPeriodWeeksAtLeast n => n ≤ c.waitingPeriodWeeksServed
  | .dependentChildrenAtLeast n => n ≤ c.dependentChildrenCount
  | .weeksBeforeExpiryAtMost n => c.hasSetTermOrLayoffNotice && c.weeksBeforeExpiryOrLayoff ≤ n
  | .and a b => evalEiCond c a && evalEiCond c b
  | .or a b => evalEiCond c a || evalEiCond c b
  | .not a => !evalEiCond c a
/-- Immigration / citizenship status of a student under Canada Student
    Financial Assistance Act (S-22.7) s. 2(1) "qualifying student" para. (a). -/
inductive StudentStatus where
  | canadianCitizen
  | registeredIndian
  | permanentResident
  | protectedPerson
  | otherStatus
  deriving DecidableEq, Repr

/-- Designated rural or remote community professions eligible for student
    loan forgiveness under S-22.7 s. 9.2(1) paragraphs (a) through (m). -/
inductive RuralProfession where
  | familyPhysician
  | nurse
  | nursePractitioner
  | earlyChildhoodEducator
  | dentist
  | dentalHygienist
  | pharmacist
  | midwife
  | teacher
  | socialWorker
  | psychologist
  | personalSupportWorker
  | physiotherapist
  | otherProfession
  deriving DecidableEq, Repr

/-- Terms whose definitions in the Canada Student Financial Assistance Act
    (`S-22.7`, s. 2(2)) are assigned by the regulations (`csfa-repayment`
    block's 19 encoded s. 2(2) regulatory-pointer definitions, plus
    `otherTerm` for terms outside this list). -/
inductive CsfaRegDefinedTerm where
  | otherTerm
  | borrower
  | studentLoan
  | fullTimeStudent
  | partTimeStudent
  | loanYear
  | familyPhysician
  | nurse
  | nursePractitioner
  | earlyChildhoodEducator
  | dentist
  | dentalHygienist
  | pharmacist
  | midwife
  | teacher
  | socialWorker
  | psychologist
  | personalSupportWorker
  | physiotherapist
  | underservedRuralOrRemoteCommunity
  deriving DecidableEq, Repr

/-- Statutory category of a student loan under S-22.7: guaranteed/prescribed
    loans under para. 15(1)(j) (ss. 10, 11) vs. direct federal loans made
    under a s. 6.1 agreement (ss. 10.1, 11.1, 16.01). -/
inductive StudentLoanType where
  | prescribedUnder15_1_j
  | directAgreementUnder6_1
  | otherLoan
  deriving DecidableEq, Repr

/-- A Canada Student Financial Assistance Act (S-22.7) case scenario
    (Design Plan v2 rule 2). All fields carry safe defaults so fixtures
    state only the facts relevant to the provision under test. -/
structure StudentLoanCase where
  status : StudentStatus := .otherStatus
  profession : RuralProfession := .otherProfession
  loanType : StudentLoanType := .otherLoan
  isPrivyCouncilMember : Bool := false
  designatedAsMinisterByGIC : Bool := false
  isBankActFinancialInstitution : Bool := false
  isOtherCorporation : Bool := false
  partyToSection5Agreement : Bool := false
  isFormOrFormInformation : Bool := false
  prescribedByMinister : Bool := false
  prescribedByRegulations : Bool := false
  qualifiedOrEnrolledAtDEI : Bool := false
  intendsToAttendIfFinanciallyPossible : Bool := false
  designatedUnder3_1 : Bool := false
  specifiedUnderCSLA : Bool := false
  meetsPrescribedForgivenessConditions : Bool := false
  beginsWorkInUnderservedRuralOrRemoteCommunity : Bool := false
  forgivenessGrantedUnder9_2_1 : Bool := false
  effectiveDayIsPrescribedDay : Bool := false
  agreementForPurposesOf9_2_1 : Bool := false
  counterpartyIsLender : Bool := false
  agreementToPurchaseLenderLoan : Bool := false
  borrowerDied : Bool := false
  borrowerDiedBefore10_2InForce : Bool := false
  borrowerDiedBefore10_1InForce : Bool := false
  obligationsTerminatedUnder10_1 : Bool := false
  lenderRightsTerminatedUnder11 : Bool := false
  ministerSatisfiedSeverePermanentDisability : Bool := false
  borrowerMinorWhenLoanMade : Bool := false
  applicantIsQualifyingStudent : Bool := false
  applicantIsBorrower : Bool := false
  waiverToAvoidUndueHardship : Bool := false
  waiverOfSubmissionTimeRequirement : Bool := false
  waiverOfFormOrMannerRequirement : Bool := false
  ministerSatisfiedDeniedDueToAdminError : Bool := false
  deriving DecidableEq, Repr

/-- Named typed yes-or-no facts over `StudentLoanCase` (no string atoms). -/
inductive CsfaFact where
  | isPrivyCouncilMember
  | designatedAsMinisterByGIC
  | isBankActFinancialInstitution
  | isOtherCorporation
  | partyToSection5Agreement
  | isFormOrFormInformation
  | prescribedByMinister
  | prescribedByRegulations
  | qualifiedOrEnrolledAtDEI
  | intendsToAttendIfFinanciallyPossible
  | designatedUnder3_1
  | specifiedUnderCSLA
  | meetsPrescribedForgivenessConditions
  | beginsWorkInUnderservedRuralOrRemoteCommunity
  | forgivenessGrantedUnder9_2_1
  | effectiveDayIsPrescribedDay
  | agreementForPurposesOf9_2_1
  | counterpartyIsLender
  | agreementToPurchaseLenderLoan
  | borrowerDied
  | borrowerDiedBefore10_2InForce
  | borrowerDiedBefore10_1InForce
  | obligationsTerminatedUnder10_1
  | lenderRightsTerminatedUnder11
  | ministerSatisfiedSeverePermanentDisability
  | borrowerMinorWhenLoanMade
  | applicantIsQualifyingStudent
  | applicantIsBorrower
  | waiverToAvoidUndueHardship
  | waiverOfSubmissionTimeRequirement
  | waiverOfFormOrMannerRequirement
  | ministerSatisfiedDeniedDueToAdminError
  deriving DecidableEq, Repr

/-- Whether a named CSFA fact holds of a `StudentLoanCase`. -/
def csfaFactHolds (c : StudentLoanCase) : CsfaFact → Bool
  | .isPrivyCouncilMember => c.isPrivyCouncilMember
  | .designatedAsMinisterByGIC => c.designatedAsMinisterByGIC
  | .isBankActFinancialInstitution => c.isBankActFinancialInstitution
  | .isOtherCorporation => c.isOtherCorporation
  | .partyToSection5Agreement => c.partyToSection5Agreement
  | .isFormOrFormInformation => c.isFormOrFormInformation
  | .prescribedByMinister => c.prescribedByMinister
  | .prescribedByRegulations => c.prescribedByRegulations
  | .qualifiedOrEnrolledAtDEI => c.qualifiedOrEnrolledAtDEI
  | .intendsToAttendIfFinanciallyPossible => c.intendsToAttendIfFinanciallyPossible
  | .designatedUnder3_1 => c.designatedUnder3_1
  | .specifiedUnderCSLA => c.specifiedUnderCSLA
  | .meetsPrescribedForgivenessConditions => c.meetsPrescribedForgivenessConditions
  | .beginsWorkInUnderservedRuralOrRemoteCommunity => c.beginsWorkInUnderservedRuralOrRemoteCommunity
  | .forgivenessGrantedUnder9_2_1 => c.forgivenessGrantedUnder9_2_1
  | .effectiveDayIsPrescribedDay => c.effectiveDayIsPrescribedDay
  | .agreementForPurposesOf9_2_1 => c.agreementForPurposesOf9_2_1
  | .counterpartyIsLender => c.counterpartyIsLender
  | .agreementToPurchaseLenderLoan => c.agreementToPurchaseLenderLoan
  | .borrowerDied => c.borrowerDied
  | .borrowerDiedBefore10_2InForce => c.borrowerDiedBefore10_2InForce
  | .borrowerDiedBefore10_1InForce => c.borrowerDiedBefore10_1InForce
  | .obligationsTerminatedUnder10_1 => c.obligationsTerminatedUnder10_1
  | .lenderRightsTerminatedUnder11 => c.lenderRightsTerminatedUnder11
  | .ministerSatisfiedSeverePermanentDisability => c.ministerSatisfiedSeverePermanentDisability
  | .borrowerMinorWhenLoanMade => c.borrowerMinorWhenLoanMade
  | .applicantIsQualifyingStudent => c.applicantIsQualifyingStudent
  | .applicantIsBorrower => c.applicantIsBorrower
  | .waiverToAvoidUndueHardship => c.waiverToAvoidUndueHardship
  | .waiverOfSubmissionTimeRequirement => c.waiverOfSubmissionTimeRequirement
  | .waiverOfFormOrMannerRequirement => c.waiverOfFormOrMannerRequirement
  | .ministerSatisfiedDeniedDueToAdminError => c.ministerSatisfiedDeniedDueToAdminError

/-- Whether a `StudentStatus` satisfies S-22.7 s. 2(1) "qualifying student" para. (a). -/
def isQualifyingStudentStatus : StudentStatus → Bool
  | .otherStatus => false
  | _ => true

/-- Whether a `RuralProfession` is one of the 13 enumerated professions
    in S-22.7 s. 9.2(1)(a)-(m). -/
def isEligibleRuralProfession : RuralProfession → Bool
  | .otherProfession => false
  | _ => true

/-- A typed condition over a `StudentLoanCase` (no string atoms). -/
inductive CsfaCond where
  | fact : CsfaFact → CsfaCond
  | hasQualifyingStudentStatus : CsfaCond
  | hasEligibleRuralProfession : CsfaCond
  | hasLoanType : StudentLoanType → CsfaCond
  | and : CsfaCond → CsfaCond → CsfaCond
  | or : CsfaCond → CsfaCond → CsfaCond
  | not : CsfaCond → CsfaCond
  deriving DecidableEq, Repr

/-- Evaluate a typed CSFA condition against a `StudentLoanCase`. -/
def evalCsfaCond (c : StudentLoanCase) : CsfaCond → Bool
  | .fact f => csfaFactHolds c f
  | .hasQualifyingStudentStatus => isQualifyingStudentStatus c.status
  | .hasEligibleRuralProfession => isEligibleRuralProfession c.profession
  | .hasLoanType lt => c.loanType == lt
  | .and a b => evalCsfaCond c a && evalCsfaCond c b
  | .or a b => evalCsfaCond c a || evalCsfaCond c b
  | .not a => !evalCsfaCond c a
/-- Relative taxation-year offset of a listed-personal-property (LPP) loss
    carried under ITA s. 41(2)(b) (`7` taxation years immediately preceding
    and `3` taxation years immediately following the taxation year).
    Zero-guarded: `priorYears 0` and `subsequentYears 0` are outside the
    carried-loss window (current-year LPP losses are netted in para. 41(2)(a)). -/
inductive LppLossYearOffset where
  | currentYear
  | priorYears : Nat → LppLossYearOffset
  | subsequentYears : Nat → LppLossYearOffset
  deriving DecidableEq, Repr

/-- Atomic statutory facts for the Income Tax Act (`I-3.3`) capital gains
    core block (`ita-capital-gains-core`: ss. 38, 39(1)/(1.1), 40(1)-(2),
    41(2), 46(1), 54, 54.1, 248(1), 257). Each constructor corresponds to
    an enacted statutory element in the verbatim English and French Act texts. -/
inductive CapGainFact where
  | expresslyOtherwiseProvided
  | isNonMoneyProperty
  | isMoney
  | contraryIntentionEvident
  | specificallyOtherwiseProvided
  | determinedByAlgebraicFormula
  | formulaResultWouldBeNegative
  | otherwiseProvided
  | ownedByTaxpayer
  | usedPrimarilyForPersonalUseOfListedPersons
  | isDebtFromPersonalUsePropertyDisposition
  | isOptionToAcquirePersonalUseProperty
  | isPartnershipPropertyUsedPrimarilyForPersonalUse
  | qualifyingHousingPropertyOwnedInYear
  | isIndividualOtherThanPersonalTrust
  | designatedByIndividualWithoutFamilyConflict
  | isPersonalTrust
  | meetsTrustDesignationRulesS54_c1
  | ordinarilyInhabitedUnderParaAOrA1
  | hasActiveS45_2OrS45_3Election
  | isEnumeratedProceedsOfDispositionItem
  | isDamageCompensationOrInsurance
  | expendedOnRepairWithinReasonableTime
  | excludedAsDeemedDividendUnderParaJOrK
  | hasLossFromDisposition
  | substitutedPropertyHeldAtEndOfPeriod
  | superficialLossExceptionApplies
  | notOrdinarilyInhabitedDueToEmploymentRelocation
  | employerUnrelatedToTaxpayerAndSpouse
  | subsequentlyOrdinarilyInhabitedBeforeYearAfterTermination
  | taxpayerDiesDuringEmployment
  | giftOfListedSecurityToQualifiedDonee
  | estateS70GiftOfListedSecurityToQualifiedDonee
  | exchangeOfConvertibleShareForListedSecurity
  | receivedNoOtherConsiderationOnExchange
  | giftsExchangedSecurityToQualifiedDonee
  | isQualifiedDonee
  | isPrivateFoundation
  | isEcologicalGiftProperty
  | isDirectGiftDisposition
  | isEstateS70GiftUnderS118_1_5_1
  | isPartnershipInterest
  | isPrescribedPartnershipInterest
  | wouldBeS38_a1_iiiExchangeIfShare
  | gainDeterminedUnderSubdivisionC
  | notIncludedInIncomeUnderS3WithoutCapitalGainExclusion
  | isExcludedPropertyUnderS39_1_a
  | lossDeterminedUnderSubdivisionC
  | notDeductibleInIncomeUnderS3WithoutAbilExclusion
  | isDepreciableProperty
  | isExcludedPropertyUnderS39_1_b
  | hasCapitalLossFromPost1977Disposition
  | s50_1Applies
  | disposedAtArmsLength
  | isSmallBusinessCorpShare
  | isQualifyingCcpcDebt
  | taxpayerIsCorporation
  | debtorCorpNonArmsLength
  | isIndividualOtherThanTrust
  | fromPost1971ForeignCurrencyFluctuation
  | wouldOtherwiseBeS39_1CapitalGainOrLoss
  | expresslyOtherwiseProvidedInPartI
  | disposedInTaxationYear
  | disposedBeforeTaxationYear
  | claimedPriorYearS40_1_a_iiiReserve
  | proceedsPayableAfterYearEnd
  | claimedInPrescribedFormWithReturn
  | claimedInReturn
  | disposedToTaxpayersChild
  | childResidentInCanadaBeforeDisposition
  | isCanadianFarmOrFishingLandOrDepreciableProperty
  | isFamilyFarmOrFishingCorpShareOrPartnershipInterest
  | isQualifiedSmallBusinessCorpShare
  | nonResidentOrTaxExemptAtYearEndOrNextYear
  | purchaserCorpControlledByTaxpayer
  | purchaserCorpUnderCommonControl
  | purchaserCorpControlsTaxpayer
  | purchaserPartnershipWhereTaxpayerMajorityInterestPartner
  | taxpayerIsIndividual
  | wasPrincipalResidenceAfterAcquisitionDate
  | isFarmLandIncludingPrincipalResidence
  | electedS40_2_c_iiInPrescribedManner
  | isForeignAffiliateExcludedPropertyForSurplus
  | isSuperficialLoss
  | isLossOnDebtOrRightToReceiveAmount
  | debtAcquiredForNonExemptIncomeOrArmsLengthCapitalSale
  | isPersonalUseProperty
  | isListedPersonalProperty
  | isS50_2Debt
  | disposedToRegisteredPlanTrustWhereTaxpayerBeneficiary
  | disposedToRrspTrust
  | taxpayerOrSpouseIsRrspAnnuitant
  | becomesRrspAnnuitantAfterYearEnd
  | lppLossNotPreviouslyDeducted
  | earlierLppLossesDeductedFirst
  | lppClaimWithinParaANetGain
  | disposedOfPersonalUseProperty
  | isExcludedPropertyDisposedInGiftCircumstances
  deriving DecidableEq, Repr

/-- Typed case record for evaluating ITA capital gains core (`I-3.3`)
    conditions.
    - `prElectionPrecedingYears`: number of preceding taxation years for which
      the property would already have been a principal residence solely under
      para. (b) (`s. 45(2)/(3)` election, excluding years deemed out by s. 54.1); para. (d) requires `< 4` (fails at `≥ 4`).
    - `absDaysToSubstitutedAcquisition`: absolute calendar days between the
      disposition and acquisition of the substituted property (`0..30` falls
      within the 61-day `[-30, +30]` superficial-loss window of s. 54).
    - `relocationDistanceKm`: extra distance in kilometres by which the former
      housing unit is farther from the new place of employment than the
      subsequent residence (`≥ 40` satisfies s. 54.1(2)).
    - `giftDaysAfterExchange`: calendar days elapsed between the share exchange
      and the gift to a qualified donee (`≤ 30` satisfies s. 38(a.1)(iii)(B)).
    - `rrspAnnuitantDaysAfterYearEnd`: calendar days elapsed after taxation
      year-end when the taxpayer or spouse/partner becomes an RRSP annuitant
      (`≤ 60` satisfies s. 40(2)(g)(iv)(B)).
    - `lppLossOffset`: year offset of the claimed LPP loss (`priorYears 1..7`
      or `subsequentYears 1..3` under s. 41(2)(b)). -/
structure CapGainCase where
  prElectionPrecedingYears : Nat := 0
  absDaysToSubstitutedAcquisition : Nat := 0
  relocationDistanceKm : Nat := 0
  giftDaysAfterExchange : Nat := 0
  rrspAnnuitantDaysAfterYearEnd : Nat := 0
  lppLossOffset : LppLossYearOffset := .currentYear
  facts : List CapGainFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic capital-gains fact holds for a case. -/
def capGainFactHolds (c : CapGainCase) (f : CapGainFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for ITA capital gains core (`ita-capital-gains-core`,
    `I-3.3` ss. 38–41, 46, 54, 54.1, 248, 257). -/
inductive CapGainCond where
  | hasFact : CapGainFact → CapGainCond
  | prElectionPrecedingYearsBelow : Nat → CapGainCond
  | absDaysToSubstitutedAcquisitionAtMost : Nat → CapGainCond
  | relocationDistanceKmAtLeast : Nat → CapGainCond
  | giftDaysAfterExchangeAtMost : Nat → CapGainCond
  | rrspAnnuitantDaysAfterYearEndAtMost : Nat → CapGainCond
  | lppLossPriorYearsAtMost : Nat → CapGainCond
  | lppLossSubsequentYearsAtMost : Nat → CapGainCond
  | and : CapGainCond → CapGainCond → CapGainCond
  | or : CapGainCond → CapGainCond → CapGainCond
  | not : CapGainCond → CapGainCond
  deriving DecidableEq, Repr

/-- Evaluate a typed ITA capital gains core condition against a `CapGainCase`. -/
def evalCapGainCond (c : CapGainCase) : CapGainCond → Bool
  | .hasFact f => capGainFactHolds c f
  | .prElectionPrecedingYearsBelow n => c.prElectionPrecedingYears < n
  | .absDaysToSubstitutedAcquisitionAtMost n => c.absDaysToSubstitutedAcquisition ≤ n
  | .relocationDistanceKmAtLeast n => n ≤ c.relocationDistanceKm
  | .giftDaysAfterExchangeAtMost n => c.giftDaysAfterExchange ≤ n
  | .rrspAnnuitantDaysAfterYearEndAtMost n => c.rrspAnnuitantDaysAfterYearEnd ≤ n
  | .lppLossPriorYearsAtMost n =>
      match c.lppLossOffset with
      | .priorYears k => 1 ≤ k && k ≤ n
      | _ => false
  | .lppLossSubsequentYearsAtMost n =>
      match c.lppLossOffset with
      | .subsequentYears k => 1 ≤ k && k ≤ n
      | _ => false
  | .and a b => evalCapGainCond c a && evalCapGainCond c b
  | .or a b => evalCapGainCond c a || evalCapGainCond c b
  | .not a => !evalCapGainCond c a

/-- The 13 designated rural/remote professions eligible for Canada Student Loan
    forgiveness under S-22.7 s. 9.2(1)(a)–(m), plus `otherProfession` for
    non-listed occupations. -/
inductive CsfaRuralProfession where
  | otherProfession
  | familyPhysician
  | nurse
  | nursePractitioner
  | earlyChildhoodEducator
  | dentist
  | dentalHygienist
  | pharmacist
  | midwife
  | teacher
  | socialWorker
  | psychologist
  | personalSupportWorker
  | physiotherapist
  deriving DecidableEq, Repr

/-- Atomic statutory facts for the Canada Student Financial Assistance Act
    repayment block (`csfa-repayment`, `S-22.7` ss. 2, 7–9.4, 20.1). Each
    constructor corresponds to an enacted statutory element in the verbatim
    English and French Act texts. -/
inductive CsfaRepayFact where
  | memberOfPrivyCouncilForCanada
  | designatedByGovernorInCouncilAsMinister
  | bankActFinancialInstitution
  | otherCorporation
  | partyToS5AgreementWithMinister
  | isFormOrFormInformation
  | prescribedByMinister
  | prescribedByRegulations
  | usedInCsfaAct
  | loanYearBeforeS2InForce
  | isBorrowerOnStudentLoan
  | interestAccruedOnLoan
  | inPeriodOfStudiesAsFtOrPtStudent
  | loanMadeToFullTimeStudent
  | ceasedFullTimeStudent
  | loanMadeToPartTimeStudent
  | ceasedAllStudiesFtAndPt
  | loanPrescribedUnderS15_1_j
  | agreementWithLenderForInterest
  | agreementWithProvinceForProvincialLoanInterest
  | borrowerReferredToInS15_1_k2Reg
  | s9_1AgreementExists
  | isPrivacyActS3PersonalInfo
  | underControlOfPrivacyActGovInstitution
  | informationRequested
  | forS15_1_k1_k2_k3RegPurpose
  | meetsS9_2PrescribedConditions
  | beginsWorkInUnderservedRuralOrRemoteCommunity
  | forgivenessGrantedUnderS9_2_1
  | isPrescribedEffectiveDay
  | forS9_2_1Purposes
  | counterpartyIsLender
  | agreementForPurchaseOfLendersStudentLoan
  | loanReferredToInFormerS7_1_a
  | ceasedFullTimeWithin6MonthsBeforeS325InForce
  | loanReferredToInFormerS7_1_b
  | ceasedAllStudiesWithin6MonthsBeforeS325InForce
  | onOrAfterS325InForce
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Canada Student Financial Assistance Act
    repayment (`S-22.7`, `csfa-repayment`) conditions.
    - `yyyymmdd`: Gregorian calendar date encoded as `YYYYMMDD` (e.g.
      `20230401` for April 1, 2023; `20200330` for March 30, 2020). Zero is
      guarded as invalid in `dateBefore`.
    - `monthsAfterCessation`: calendar months elapsed after the month in which
      the borrower ceased full-time study (or all study for part-time loans):
      `0` = month of cessation, `6` = sixth month after cessation (ss. 7(2),
      20.1), `7` = seventh month after cessation (s. 8).
    - `regTerm`: s. 2(2) regulatory-pointer term under evaluation.
    - `profession`: borrower's rural/remote occupation under s. 9.2(1)(a)–(m). -/
structure CsfaRepayCase where
  yyyymmdd : Nat := 0
  monthsAfterCessation : Nat := 0
  regTerm : CsfaRegDefinedTerm := .otherTerm
  profession : CsfaRuralProfession := .otherProfession
  facts : List CsfaRepayFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic CSFA repayment fact holds for a case. -/
def csfaRepayFactHolds (c : CsfaRepayCase) (f : CsfaRepayFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for the CSFA repayment block (`csfa-repayment`,
    `S-22.7` ss. 2, 7–9.4, 20.1). -/
inductive CsfaRepayCond where
  | hasFact : CsfaRepayFact → CsfaRepayCond
  | hasRegTerm : CsfaRegDefinedTerm → CsfaRepayCond
  | hasProfession : CsfaRuralProfession → CsfaRepayCond
  | dateOnOrAfter : Nat → CsfaRepayCond
  | dateBefore : Nat → CsfaRepayCond
  | dateBetween : Nat → Nat → CsfaRepayCond
  | monthsAfterCessationAtMost : Nat → CsfaRepayCond
  | and : CsfaRepayCond → CsfaRepayCond → CsfaRepayCond
  | or : CsfaRepayCond → CsfaRepayCond → CsfaRepayCond
  | not : CsfaRepayCond → CsfaRepayCond
  deriving DecidableEq, Repr

/-- Evaluate a typed CSFA repayment condition against a `CsfaRepayCase`. -/
def evalCsfaRepayCond (c : CsfaRepayCase) : CsfaRepayCond → Bool
  | .hasFact f => csfaRepayFactHolds c f
  | .hasRegTerm t => c.regTerm == t
  | .hasProfession p => c.profession == p
  | .dateOnOrAfter d => d ≤ c.yyyymmdd
  | .dateBefore d => 0 < c.yyyymmdd && c.yyyymmdd < d
  | .dateBetween lo hi => lo ≤ c.yyyymmdd && c.yyyymmdd ≤ hi
  | .monthsAfterCessationAtMost n => c.monthsAfterCessation ≤ n
  | .and a b => evalCsfaRepayCond c a && evalCsfaRepayCond c b
  | .or a b => evalCsfaRepayCond c a || evalCsfaRepayCond c b
  | .not a => !evalCsfaRepayCond c a
/-- Atomic statutory facts for the Income Tax Act (`I-3.3`) Scientific Research
    and Experimental Development (SR&ED) and Investment Tax Credit block
    (`ita-sred`: ss. 37, 127, 127.1). Each constructor corresponds to an
    enacted statutory element in the verbatim English and French Act texts. -/
inductive SredFact where
  | carriedOnBusinessInCanadaInYear
  | taxpayerIsCorporation
  | relatedToOtherCorpIgnoringS251_5_b
  | otherCorpActivelyEngagedInBusinessAtExpenditureTime
  | forPara37_1_bPurposes
  | expenditureInRespectOfProperty
  | expenditureInCourseOfCanadianBusiness
  | forSredInExclusiveEconomicZoneAirspaceOrSeabed
  | hasS37_1_5DeterminedAmount
  | employeeResidentInCanadaWhenExpenseIncurred
  | outsideCanadaSredDirectlyUndertakenRelatedToBusiness
  | solelyInSupportOfCanadianSred
  | currentNatureExpenditureInYear
  | outsideCanadaSredRelatedToBusiness
  | directlyUndertakenByOrOnBehalfOfTaxpayer
  | deemedMadeInCanadaByS37_1_4
  | paidToApprovedOutsideCanadaInstitution
  | entitledToExploitSredResults
  | expenditureToAcquireRightsInOrArisingOutOfSred
  | otherwiseDeductibleUnderS37
  | otherwiseDeductibleUnderS110_1Or118_1
  | amountClaimedUnderS37_1
  | reasonablyAttributableToPara37_1_bProperty
  | subjectToLossRestrictionEventBeforeYearEnd
  | determinedInRespectOfBusiness
  | excludedBuildingExpenditureUnderS37_8_e
  | forS37_2OutsideCanada
  | usesTraditionalMethodUnderS37_8_a_ii_A
  | electedProxyMethodInPrescribedFormUnderS37_10
  | forClauses37_8_a_ii_AOrB
  | profitBasedRemunerationOrBonusForSpecifiedEmployee
  | forPara37_1_5_a
  | reasonablyBelievesNotSubjectToForeignIncomeOrProfitsTax
  | specifiedEmployeeSalaryExceeds5xYmpeProRata
  | employsSpecifiedEmployeeInCalendarYear
  | associatedWithAnotherCorpInSameCalendarYear
  | individualAlsoSpecifiedEmployeeOfAssociatedCorp
  | allAssociatedCorpsFiledS37_9_3Agreement
  | allAssociatedGroupMembersFiledS37_9_3Agreement
  | satisfiesS37_9_4FilingRules
  | allocatedTotalWithin5xYmpeProRataCap
  | agreementInPrescribedForm
  | accompaniedByCertifiedAuthorizingResolutionOrDocument
  | forS37_9_2_Or_9_3_Or_9_5Purposes
  | individualRelatedToParticularCorp
  | partnershipWithRelatedOrAssociatedMajorityPartner
  | limitedPartnershipWithRelatedOrAssociatedGeneralPartner
  | electedProxyMethodUnderS37_8_a_ii_B
  | filedOnFirstS37_11FormFilingDay
  | expenditureClaimedUnderS37InPost1995Year
  | formContainsPrescribedExpenditureInfo
  | formContainsClaimPreparerInfo
  | filedPrescribedFormInAccordanceWithS37_11
  | workPerformedForNonArmsLengthPersonOrPartnership
  | workWouldBeSredIfPerformedByRecipient
  | isS37_1_a_iOrS37_1_bOrSharedUseOrProxyAmount
  | isS37_1_a_i01ToIiiContractExpenditure
  | isPrescribedExpenditure
  | isNonArmsLengthPerformedNonSalaryExpenditure
  | isPaidToNonTaxableSupplierNonDirect
  | hasQualifiedExpenditureOrS127_13_d_Adjustment
  | hasS127_13_eTransferIn
  | filedPrescribedFormForS127_13_e
  | hasProvincialSredDeduction
  | incomeIsExemptUnderPartI
  | filedPrescribedItcFormWithin12Months
  | hasTaxOtherwisePayableUnderPartI
  | hasEligibleItcForYearOrCarryover
  | isCooperativeCorpUnderS136_2
  | withheldPatronageAmountUnderS135_3
  | trustIsGraduatedRateEstate
  | trustDeemedByS143
  | portionReasonablyAttributableToBeneficiary
  | portionDesignatedToOtherBeneficiary
  | ccpcOrEcpcThroughoutYear
  | isCcpcInParticularYear
  | associatedWithOtherCcpcInYear
  | otherwiseProvidedInS127
  | associatedOnlyDueToPara256_1_2_a
  | hasCommonShareholder
  | hasNonCommonShareholderOnEitherSide
  | ministerSatisfiedS127_10_23
  | allAssociatedCcpcsFiledPrescribedAgreement
  | allocatedExpenditureLimitWithinCap
  | isEligibleCanadianPublicCorpInYear
  | transferorAndTransfereeFiledS127_13Agreement
  | sredPerformedWhileNonArmsLength
  | transferredAmountAddedUnderS127_13
  | costWasQualifiedExpenditureInItc
  | convertedOrDisposedWithoutPriorCommercialUse
  | qualifiedExpenditureSubjectToS127_13Agreement
  | memberOfPartnershipAtFiscalPeriodEnd
  | purchaserIsPartnership
  | acquiredInS127_33Circumstances
  | purchaserNonArmsLengthWithOriginalUser
  | exemptUnderS149
  | filedS127_1PrescribedFormWithQualifyingOrAmendedReturn
  | priorYearCombinedTaxableIncomeWithinQil
  | isQualifyingCorporation
  | isIndividualOtherThanTrust
  | isTrustAllBeneficiariesQualifyingOrIndividual
  | isExcludedCorporation
  | ministerSatisfiedNotOtherwiseAssociated
  | ministerSatisfiedNonCommonShareholderNotForS127_1_2_2Or127_10_22
  deriving DecidableEq, Repr

/-- Typed case record for evaluating ITA SR&ED (`I-3.3`, ss. 37, 127, 127.1)
    conditions.
    - `yyyymmdd`: Gregorian date encoded as `YYYYMMDD` (`> 20080225` for
      s. 37(1.5) outside-Canada SR&ED salary; `> 19980223` for ss. 127(27),
      127(29), and 127(34) ITC recapture).
    - `monthsAfterFilingDueDate`: smallest `n` such that the prescribed form
      is filed on or before the day `n` months after the filing-due date
      (`≤ 12` satisfies s. 37(11) and s. 127(9) SR&ED pool `B`).
    - `daysAfterYearEnd`: calendar days elapsed after the transferor's
      taxation year-end when contract payment / expenditure is paid (`≤ 180`
      satisfies s. 127(13)(c)).
    - `acquisitionYearsAgo`: years elapsed since acquisition of the property
      (`0` = current year, `1..10` = 10 preceding taxation years under
      ss. 127(27), 127(29), and 127(34); `≥ 11` = outside lookback window).
    - `taxationYearWeeks`: length of the CCPC's taxation year in whole weeks
      (zero-guarded: `1 ≤ taxationYearWeeks < 51` triggers s. 127.1(4) short-year
      annualization). -/
structure SredCase where
  yyyymmdd : Nat := 0
  monthsAfterFilingDueDate : Nat := 0
  daysAfterYearEnd : Nat := 0
  acquisitionYearsAgo : Nat := 0
  taxationYearWeeks : Nat := 52
  facts : List SredFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic SR&ED fact holds for a case. -/
def sredFactHolds (c : SredCase) (f : SredFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for ITA SR&ED (`ita-sred`, `I-3.3` ss. 37, 127, 127.1).
    Each rule's `sredCond` evaluates to `true` when that rule's operative legal effect
    (inclusion, exclusion, sanction, deeming, or eligibility gate) is triggered. -/
inductive SredCond where
  | hasFact : SredFact → SredCond
  | dateAfter : Nat → SredCond
  | monthsAfterFilingDueDateAtMost : Nat → SredCond
  | daysAfterYearEndAtMost : Nat → SredCond
  | acquisitionYearsAgoAtMost : Nat → SredCond
  | taxationYearWeeksBelow : Nat → SredCond
  | and : SredCond → SredCond → SredCond
  | or : SredCond → SredCond → SredCond
  | not : SredCond → SredCond
  deriving DecidableEq, Repr

/-- Evaluate a typed ITA SR&ED condition against a `SredCase`. -/
def evalSredCond (c : SredCase) : SredCond → Bool
  | .hasFact f => sredFactHolds c f
  | .dateAfter d => d < c.yyyymmdd
  | .monthsAfterFilingDueDateAtMost n => c.monthsAfterFilingDueDate ≤ n
  | .daysAfterYearEndAtMost n => c.daysAfterYearEnd ≤ n
  | .acquisitionYearsAgoAtMost n => c.acquisitionYearsAgo ≤ n
  | .taxationYearWeeksBelow n => 1 ≤ c.taxationYearWeeks && c.taxationYearWeeks < n
  | .and a b => evalSredCond c a && evalSredCond c b
  | .or a b => evalSredCond c a || evalSredCond c b
  | .not a => !evalSredCond c a
/-- Atomic legal facts for the Old Age Security Act (`O-9`) Part IV
    general, reconsideration, appeal, payment, recovery, penalty, and
    inspection block (`oas-general-recovery`, ss. 2, 26.1–47). -/
inductive OgrFact where
  | cohabitingInConjugalRelationship
  | spouseOrCommonLawPartnerDied
  | becameSpouseOrPartnerOfAnotherAfterDeath
  | applicationRequirementWaivedByMinister
  | cpiAdjustedToNewTimeOrContentBasis
  | dissatisfiedWithBenefitDecisionOrAmount
  | requestInPrescribedFormAndManner
  | withinMinisterAllowedLongerPeriod
  | penaltyAssessedUnderS44_1
  | dissatisfiedWithPenaltyDecisionOrAmount
  | reconsiderationRequestReceivedUnderS27_1
  | dissatisfiedWithMinisterS27_1Decision
  | sstAppealGroundChallengesIncomeDecision
  | referralProceedsPerRegulations
  | incomeGroundReferredAndDecidedByTaxCourt
  | sstMadeDecisionRespectingBenefit
  | withinFederalCourtsJrPeriod
  | crownJrProceedingsPending
  | applicationMadeOnBehalfOfPerson
  | ministerSatisfiedIncapableOnActualAppDay
  | applicationMadeByOrOnBehalfOfPerson
  | ministerSatisfiedOnEvidenceOfPriorIncapacity
  | incapableBeforeActualAppDay
  | ceasedToBeIncapableBeforeActualAppDay
  | appliedWithinCappedIncapacityPeriod
  | appliedWithinOneMonthAfterCessationMonth
  | deceasedWouldHaveBeenEntitledToPensionBeforeDeath
  | appliedWithinOneYearAfterDeath
  | applicationMadeUnderS29_1
  | personDiedAndSurvivorEntitledToAllowanceOnJointApp
  | disappearedRaisingPresumptionOfDeathBeyondReasonableDoubt
  | presumptionOfDeathCertIssuedUnderS31_1
  | ministerSatisfiedNewEvidenceShowsDifferentDeathDate
  | presumptionOfDeathCertIssuedUnderS31
  | ministerSatisfiedNewEvidenceShowsPersonAlive
  | ministerSatisfiedDeniedBenefitDueToErroneousAdviceOrAdminError
  | informationNecessaryForActAdministration
  | provincialOrMunicipalAuthorityPaidAdvanceOrWelfare
  | wouldNotHaveBeenPaidIfOasPaid
  | oasBenefitSubsequentlyPayableForPeriod
  | deductionPerPrescribedTerms
  | dvaBenefitReceivedAfterS36_3InForce
  | consentedInWritingOnOrBeforeDvaReceipt
  | receivedUnentitledBenefitPayment
  | receivedExcessBenefitPayment
  | amountPayableToDebtorOrEstateUnderMinisterActOrProgram
  | deductedAndRetainedInPrescribedManner
  | debtUnrecovered
  | ministerOpinesDebtorAvoidingPayment
  | debtCertificateProducedToFederalCourt
  | debtCertificateRegisteredInFederalCourt
  | courtDocumentEvidencesRegisteredDebtCertificate
  | recordedPerProvincialLawAsJudgment
  | ministerKnowsOrSuspectsThirdPartyIndebtedToDebtor
  | noticeServedPersonallyOrByConfirmedDelivery
  | actOrRegsProvideForPersonalService
  | serverAffidavitStatesChargeOfRecordsAndKnowledge
  | serverAffidavitStatesPersonalServiceOnNamedDay
  | serverAffidavitIdentifiesTrueCopyExhibit
  | remissionUncollectibleForeseeableFuture
  | remissionCollectionCostsEqualOrExceed
  | remissionUndueHardship
  | remissionErroneousAdviceOrAdminError
  | convictedOfOasOrCriminalCodeOffenceForBenefit
  | officerAuthorizedByMinisterForOaths
  | actingInCourseOfEmployment
  | provinceProvidesSimilarOrSupplementalBenefits
  | approvedByGovernorInCouncil
  | foreignCountryLawProvidesOldAgeOrOtherBenefits
  | orderLaidBeforeParliamentUnderS42_1
  | revocationMotionFiledWithSpeaker
  | motionForHouseOfCommons
  | motionForSenate
  | revocationMotionFiledUnderS42_2
  | consideredPerHouseRules
  | likeMotionEarlierTakenUpInOtherHouse
  | motionTakenUpUnderS42_3
  | debateConcluded
  | debateReachedFifthHour
  | motionUnderS42_3Adopted
  | concurrenceRequestReceivedUnderS42_5
  | revocationMotionAdoptedByIntroducingHouse
  | revocationMotionConcurredInByOtherHouse
  | revocationMotionRejectedByIntroducingHouse
  | concurrenceRefusedByOtherHouse
  | eachHouseEnactedNegativeResolutionRules
  | knowinglyMadeFalseOrMisleadingStatement
  | madeStatementFalseByNonDisclosure
  | obtainedBenefitByFalsePretences
  | isChequePayee
  | negotiatesOrAttemptsToNegotiateCheque
  | entitledToCheque
  | penaltyImposedUnderS44_1ForActOrOmission
  | ministerAwareOfFactsEstablishingViolation
  | penaltyAct_a_falseStatement
  | penaltyAct_a1_failCorrectInaccuracy
  | penaltyAct_b_nonDisclosure
  | penaltyAct_c_failDeclareIncome
  | penaltyAct_d_unreturnedUnentitledOrExcess
  | penaltyAct_e_participatedOrAcquiesced
  | prosecutionInitiatedForActOrOmission
  | penaltyRescindNewFacts
  | penaltyRescindMaterialMistakeOrUnknownFact
  | penaltyRescindUncollectibleForeseeableFuture
  | penaltyRescindUndueHardship
  | atReasonableTime
  | forActAdministrationOrEnforcementPurpose
  | premisesIsDwellingHouse
  | occupantConsentedToEntry
  | hasDwellingHouseWarrantUnderS44_2_4
  | ministerExParteApplicationOnOath
  | reasonableGroundsDwellingIsS44_2_2Place
  | dwellingEntryNecessaryForAct
  | entryRefusedOrReasonableGroundsWillBeRefused
  | documentAccessRefusedOrExpectedRefused
  | noticeStipulatesReasonableTime
  | s44_2_6RequirementOnThirdPartyForUnnamedPersons
  | hasJudicialAuthorizationUnderS44_2_8
  | unnamedPersonOrGroupAscertainable
  | requirementToVerifyActCompliance
  | noticeServedUnderS44_2_6
  | hearingReviewApplicationUnderS44_2_10
  | documentInspectedExaminedOrProvidedUnderS44_2
  | certifiedCopyMadeUnderS44_2_12
  | parliamentInSession
  | afterFiscalYearTermination
  | afterNextSessionCommencement
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Old Age Security Act (`O-9`) Part IV
    conditions (`oas-general-recovery`, ss. 2, 26.1–47).
    - `cohabitationMonths`: continuous conjugal cohabitation in complete months
      (s. 2 common-law partner: `≥ 12`).
    - `monthsBeforeDeemedApp`: months before deemed application month (s. 26.1: `> 11`).
    - `daysAfterWrittenNotice`: days elapsed after written notice (s. 27.1(1)/(1.1): `≤ 90`).
    - `incapacityPeriodDays`: length of prior incapacity period in days (zero-guarded:
      `1 ≤ d < 30` engages s. 28.1(2)(c)(ii)).
    - `yyyymmdd`: Gregorian date as `YYYYMMDD` (s. 28.1(4): `≥ 19950101`).
    - `deductionCents` / `offsetBaseCents`: OAS deduction and underlying provincial/DVA
      payment in cents (ss. 36(2)/(3): `offsetBaseCents > 0 ∧ deductionCents ≤ offsetBaseCents`).
    - `daysAfterDefault`: days elapsed after debt default (s. 37(2.2)(b): `≥ 30`).
    - `sittingDaysAfterTabling`: sitting days since s. 41 order laid before Parliament
      (s. 42(2): `≥ 30`).
    - `revocationMotionSittingDay`: sitting day on which revocation motion was filed
      (zero-guarded: `1 ≤ d < 20` is before the 20th sitting day under s. 42(2)).
    - `commonsMotionSignatories` / `senateMotionSignatories`: signatories on a s. 42(2)
      revocation motion (`≥ 50` MPs in Commons; `≥ 20` Senators in Senate).
    - `yearsSinceMinisterAware`: integer years elapsed since Minister became aware
      (s. 44(3): `≤ 5` vs `> 5`; s. 44.1(3)(b): `> 5` matching FR *plus de cinq ans*).
    - `penaltyCents`: administrative monetary penalty in cents (s. 44.1(2): `≤ 1000000` = $10,000).
    - `daysAfterNoticeService`: days elapsed after s. 44.2(6) notice service (s. 44.2(10): `≤ 15`). -/
structure OgrCase where
  cohabitationMonths : Nat := 0
  monthsBeforeDeemedApp : Nat := 0
  daysAfterWrittenNotice : Nat := 0
  incapacityPeriodDays : Nat := 0
  yyyymmdd : Nat := 0
  deductionCents : Nat := 0
  offsetBaseCents : Nat := 0
  daysAfterDefault : Nat := 0
  sittingDaysAfterTabling : Nat := 0
  revocationMotionSittingDay : Nat := 0
  commonsMotionSignatories : Nat := 0
  senateMotionSignatories : Nat := 0
  yearsSinceMinisterAware : Nat := 0
  penaltyCents : Nat := 0
  daysAfterNoticeService : Nat := 0
  facts : List OgrFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic OAS Part IV fact holds for a case. -/
def ogrFactHolds (c : OgrCase) (f : OgrFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Old Age Security Act (`O-9`) Part IV
    (`oas-general-recovery`, ss. 2, 26.1–47). Each rule's `ogrCond` evaluates to
    `true` when that rule's operative legal effect is triggered. -/
inductive OgrCond where
  | hasFact : OgrFact → OgrCond
  | cohabitationMonthsAtLeast : Nat → OgrCond
  | monthsBeforeDeemedAppAbove : Nat → OgrCond
  | daysAfterWrittenNoticeAtMost : Nat → OgrCond
  | incapacityPeriodDaysBelow : Nat → OgrCond
  | dateOnOrAfter : Nat → OgrCond
  | deductionWithinOffsetCap : OgrCond
  | daysAfterDefaultAtLeast : Nat → OgrCond
  | sittingDaysAfterTablingAtLeast : Nat → OgrCond
  | revocationMotionFiledBeforeSittingDay : Nat → OgrCond
  | commonsSignatoriesAtLeast : Nat → OgrCond
  | senateSignatoriesAtLeast : Nat → OgrCond
  | yearsSinceMinisterAwareAtMost : Nat → OgrCond
  | yearsSinceMinisterAwareAbove : Nat → OgrCond
  | penaltyCentsAtMost : Nat → OgrCond
  | daysAfterNoticeServiceAtMost : Nat → OgrCond
  | and : OgrCond → OgrCond → OgrCond
  | or : OgrCond → OgrCond → OgrCond
  | not : OgrCond → OgrCond
  deriving DecidableEq, Repr

/-- Evaluate a typed OAS Part IV condition against a case. -/
def evalOgrCond (c : OgrCase) : OgrCond → Bool
  | .hasFact f => ogrFactHolds c f
  | .cohabitationMonthsAtLeast n => n ≤ c.cohabitationMonths
  | .monthsBeforeDeemedAppAbove n => n < c.monthsBeforeDeemedApp
  | .daysAfterWrittenNoticeAtMost n => c.daysAfterWrittenNotice ≤ n
  | .incapacityPeriodDaysBelow n => 1 ≤ c.incapacityPeriodDays && c.incapacityPeriodDays < n
  | .dateOnOrAfter ymd => ymd ≤ c.yyyymmdd
  | .deductionWithinOffsetCap => 0 < c.offsetBaseCents && c.deductionCents ≤ c.offsetBaseCents
  | .daysAfterDefaultAtLeast n => n ≤ c.daysAfterDefault
  | .sittingDaysAfterTablingAtLeast n => n ≤ c.sittingDaysAfterTabling
  | .revocationMotionFiledBeforeSittingDay n => 1 ≤ c.revocationMotionSittingDay && c.revocationMotionSittingDay < n
  | .commonsSignatoriesAtLeast n => n ≤ c.commonsMotionSignatories
  | .senateSignatoriesAtLeast n => n ≤ c.senateMotionSignatories
  | .yearsSinceMinisterAwareAtMost n => c.yearsSinceMinisterAware ≤ n
  | .yearsSinceMinisterAwareAbove n => n < c.yearsSinceMinisterAware
  | .penaltyCentsAtMost n => c.penaltyCents ≤ n
  | .daysAfterNoticeServiceAtMost n => c.daysAfterNoticeService ≤ n
  | .and a b => evalOgrCond c a && evalOgrCond c b
  | .or a b => evalOgrCond c a || evalOgrCond c b
  | .not a => !evalOgrCond c a
/-- Atomic legal facts for the Employment Insurance Act (`E-5.6`) Part IV
    insurable earnings, premiums, refunds, assessments, and appeals block
    (`ei-premiums-earnings`). -/
inductive EiPremFact where
  | subjectToS70TimingRule
  | applicableRateSetUnderS66Or66_32
  | subjectToS69AndS70
  | earningsPaidAfterEmploymentYear
  | forDeterminingInsurableEarningsAndPremiumsOnly
  | employerPaysRemunerationForInsurableEmployment
  | insurableEarningsReachedYearlyMaxForEmployer
  | planCoversEmployerInsuredPersons
  | planEstablishedUnderProvincialLaw
  | qualifyingWageLossBenefitPayments
  | paymentsReduceSpecialBenefits
  | paymentsUnderProvincialLawReduceCorrespondingBenefits
  | partOfS69_1Or2SchemeWithGicApproval
  | goodCauseThroughoutDelay
  | subjectToPrescribedConditions
  | employerIsPrescribedPersonAtPrescribedTime
  | appliesForS82_3Only
  | writtenS90RulingNoDeductionRequired
  | rulingBasedOnMateriallyIncorrectEmployerInfo
  | laterS91Or103DecisionDeductionRequired
  | reversalCommunicatedToEmployer
  | subsequentPaymentToSameInsuredPerson
  | amountNotRemittedAtRequiredTime
  | receivedByDueDay
  | paidInRequiredManner
  | priorS82_9PenaltyPayableInYear
  | knowingOrGrosslyNegligentFailure
  | excessRemunerationFromClericalAdminOrSystemError
  | employerElectsAndEmployeeRepaysWithin3Years
  | correctingInfoReturnFiledBeforeElection
  | additionalMinisterConditionsMet
  | immediateEmployerSuccessionUnderS82_1
  | corporateEmployerFailedS82_1
  | employerMisrepresentationOrFraudInPartIV
  | includesAllRecordsBooksAccountsVouchers
  | writtenMinisterEarlyDisposalPermission
  | keepsS87RecordsElectronically
  | subjectToS90RulingOrS91Appeal
  | requesterIsCommission
  | rulingRequestMadeAboutInsuredPerson
  | deductedEmployeePremiumNotRemitted
  | s86_2Applies
  | propertyEqualInValueToDeemedTrust
  | biaSs81_1And81_2ExceptedFromPriorityOverride
  | deemedTrustAmountNotRemittedWhenAndAsRequired
  | s86_2_1DeemedTrustApplies
  | coversS86_3ParasAAndBCertifiedAmounts
  | representativeDistributesControlledPropertyWithoutCert
  | assessedAmountWithinDistributedValueCap
  | ministerExParteApplicationOnOath
  | dwellingWarrantThreeStatutoryConditionsMet
  | unnamedTargetAscertainable
  | verifiesPartIVCompliance
  | reasonableGroundsTargetMayHaveFailedCompliance
  | infoNotOtherwiseMoreReadilyAvailable
  | subjectToAppropriateJudgeConditions
  | documentInspectedAuditedExaminedOrProvidedUnderS88
  | jointRecommendationOfMinisters
  | gicConsidersInPublicInterest
  | commissionSetS66Rate
  | commissionSetS66RateBySept14
  | combinesS61AndS63_1_aPaymentsChargedUnderPartIII
  | baseIsEstimatedQualifyingInsurableEarningsInMainEstimates
  | designatedByMinisterForOaths
  | employmentInSpecifiedEiStatutoryProvisions
  | actingInCourseOfSpecifiedEmployment
  | mnrCertificateUnderS98_1
  | historicalS79Uia1971CertificateAfterJan1_1972
  | courtActionPendingOnFeb10_1988
  | courtDecisionGivenOnOrBeforeFeb10_1988
  | employeePremiumOverpaymentOrNoInsurableEmployment
  | writtenApplicationToMinister
  | appealDecisionUnderS91_92Or103
  | applicantSatisfiesMinisterOfExcessOrUnnecessaryAmount
  | amountDeemedNotDeductedUnderS82_01
  | selfEmployedUnderPartVII_1
  | hasInsurableEarnings
  | subjectToS96_8Cap
  | deductiblePremiumEarningsPaidInYear
  | s96_13_1Excluded
  | craOfficerHasChargeOfRecords
  | craOfficerKnowsFactsOfCase
  | affidavitStatesRegisteredMailingOnNamedDayWithAddress
  | affidavitExhibitsRegCertAndNoticeCopy
  | affidavitStatesPersonalServiceOnNamedDay
  | affidavitExhibitsTrueCopyOfNotice
  | partIVOrRegsRequireDocument
  | carefulSearchFoundNoFiling
  | carefulExamShowsParticularFilingDay
  | annexedDocOrCopyMadeByEmployerOrMinister
  | craOfficerKnowsAgencyPractice
  | examShowsAssessmentNoticeCommunicatedOnDay
  | carefulSearchFoundNoTimelyAppeal
  | examShowsReceiverGeneralDidNotReceivePremium
  | contraryEvidenceProduced
  | contravenedS108_1_aOrBReg
  | summaryConviction
  | convictedForS82_1OrS108RegContravention
  | sameContravention
  | penaltyAssessedOrDemandedBeforeInformation
  | underOtherPersonControlSupervisionOrPaidByThem
  | worksOnOtherPersonLicensedPremisesWithConcurrence
  | deemingForPremiumPaymentInAdditionToActualEmployer
  | ministerConsidersRegImpossibleToApply
  | ministerOwnInitiativeOrEmployerRequest
  | associatedEmployersUnderS96_9
  | gicApproval
  | amountOwingUnderActOutsidePartsIVAndVII
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Employment Insurance Act (`E-5.6`) Part IV
    conditions (`ei-premiums-earnings`).
    - `monthsElapsed`: months elapsed after prescribed time / decision / missed payment.
    - `daysBeforeDueDate`: days remitted before due date (s. 82(3.1): `≥ 1`).
    - `daysLate`: days remitted after due date (s. 82(9): `1..3`, `4..5`, `6..7`, `> 7`).
    - `calendarYear`: relevant calendar year (s. 82.01: `> 2015`; s. 82.1: `> 2003`).
    - `yearsElapsed`: years elapsed after relevant year / subject-matter.
    - `mmdd`: calendar month-day as `MMDD` (zero-guarded `101 ≤ mmdd`; s. 90(2): `< 630`; s. 66.32: `≤ 930`).
    - `daysAfterNotice`: days after notice, service, or communication.
    - `earningsCents` / `netEarningsCents` / `computedRefundCents` / `baseEmployerPremiumCents` / `interestCents`:
      CAD amounts in integer cents.
    - `employeeAge`: employee age in whole years (s. 96(8.2)/(8.3): `18 ≤ age < 25`).
    - `insuredShareTwelfths`: insured persons' share of reduction in twelfths (s. 69(1): `≥ 5`). -/
structure EiPremCase where
  monthsElapsed : Nat := 0
  daysBeforeDueDate : Nat := 0
  daysLate : Nat := 0
  calendarYear : Nat := 0
  yearsElapsed : Nat := 0
  mmdd : Nat := 0
  daysAfterNotice : Nat := 0
  earningsCents : Nat := 0
  netEarningsCents : Nat := 0
  computedRefundCents : Nat := 0
  baseEmployerPremiumCents : Nat := 0
  employeeAge : Nat := 0
  interestCents : Nat := 0
  insuredShareTwelfths : Nat := 0
  facts : List EiPremFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic EI premiums fact holds for a case. -/
def eiPremFactHolds (c : EiPremCase) (f : EiPremFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Employment Insurance Act (`E-5.6`) Part IV
    (`ei-premiums-earnings`). Each rule's `eiPremCond` evaluates to `true` when
    that rule's operative legal effect is triggered. -/
inductive EiPremCond where
  | hasFact : EiPremFact → EiPremCond
  | insuredShareTwelfthsAtLeast : Nat → EiPremCond
  | monthsElapsedAtMost : Nat → EiPremCond
  | daysBeforeDueDateAtLeast : Nat → EiPremCond
  | daysLateInRange : Nat → Nat → EiPremCond
  | daysLateAbove : Nat → EiPremCond
  | calendarYearAbove : Nat → EiPremCond
  | yearsElapsedAbove : Nat → EiPremCond
  | yearsElapsedAtMost : Nat → EiPremCond
  | mmddBefore : Nat → EiPremCond
  | mmddAtMost : Nat → EiPremCond
  | daysAfterNoticeAtMost : Nat → EiPremCond
  | earningsCentsAtMost : Nat → EiPremCond
  | earningsCentsAbove : Nat → EiPremCond
  | netEarningsCentsBelow : Nat → EiPremCond
  | computedRefundCentsAbove : Nat → EiPremCond
  | baseEmployerPremiumCentsBelow : Nat → EiPremCond
  | baseEmployerPremiumCentsInRange : Nat → Nat → EiPremCond
  | baseEmployerPremiumCentsAtMost : Nat → EiPremCond
  | employeeAgeInRange : Nat → Nat → EiPremCond
  | interestCentsAtLeast : Nat → EiPremCond
  | and : EiPremCond → EiPremCond → EiPremCond
  | or : EiPremCond → EiPremCond → EiPremCond
  | not : EiPremCond → EiPremCond
  deriving DecidableEq, Repr

/-- Evaluate a typed EI Part IV condition against a case. -/
def evalEiPremCond (c : EiPremCase) : EiPremCond → Bool
  | .hasFact f => eiPremFactHolds c f
  | .insuredShareTwelfthsAtLeast n => n ≤ c.insuredShareTwelfths
  | .monthsElapsedAtMost n => c.monthsElapsed ≤ n
  | .daysBeforeDueDateAtLeast n => n ≤ c.daysBeforeDueDate
  | .daysLateInRange lo hi => lo ≤ c.daysLate && c.daysLate ≤ hi
  | .daysLateAbove n => n < c.daysLate
  | .calendarYearAbove y => y < c.calendarYear
  | .yearsElapsedAbove n => n < c.yearsElapsed
  | .yearsElapsedAtMost n => c.yearsElapsed ≤ n
  | .mmddBefore n => 101 ≤ c.mmdd && c.mmdd < n
  | .mmddAtMost n => 101 ≤ c.mmdd && c.mmdd ≤ n
  | .daysAfterNoticeAtMost n => c.daysAfterNotice ≤ n
  | .earningsCentsAtMost n => c.earningsCents ≤ n
  | .earningsCentsAbove n => n < c.earningsCents
  | .netEarningsCentsBelow n => c.netEarningsCents < n
  | .computedRefundCentsAbove n => n < c.computedRefundCents
  | .baseEmployerPremiumCentsBelow n => c.baseEmployerPremiumCents < n
  | .baseEmployerPremiumCentsInRange lo hi => lo ≤ c.baseEmployerPremiumCents && c.baseEmployerPremiumCents < hi
  | .baseEmployerPremiumCentsAtMost n => c.baseEmployerPremiumCents ≤ n
  | .employeeAgeInRange lo hi => lo ≤ c.employeeAge && c.employeeAge < hi
  | .interestCentsAtLeast n => n ≤ c.interestCents
  | .and a b => evalEiPremCond c a && evalEiPremCond c b
  | .or a b => evalEiPremCond c a || evalEiPremCond c b
  | .not a => !evalEiPremCond c a
/-- Payment quarter start month (`YYYYMM` or quarter selector) for `oas-allowance`. -/
inductive OasPaymentQuarter where
  | april
  | july
  | october
  | january
  | unspecified
  deriving DecidableEq, Repr

/-- Payment quarter selector for `oas-gis` (`O-9` Part II, s. 2 adjustment quarters). -/
inductive OasGisQuarter where
  | april
  | july
  | october
  | january
  | unspecified
  deriving DecidableEq, Repr

/-- Atomic legal facts for the Old Age Security Act (`O-9`) Part III
    Allowance and Allowance for the Survivor block (`oas-allowance`, ss. 2, 19–26). -/
inductive OasAllowFact where
  | cohabitingInConjugalRelationship
  | computedUnderIta
  | adjustedByS2IncomeParagraphs
  | paraCDeductionsLimitedToIncludedAmounts
  | isSpeciallyQualifiedIndividual
  | pensionOrAllowancePayableByMarch1996
  | pensionOrAllowancePayableByJan2001
  | residedInCanadaAsCitizenOrPrBefore19960307
  | isSpouseOfPensioner
  | isCommonLawPartnerOfPensioner
  | isFormerCommonLawPartnerOfPensioner
  | separatedFromPensioner
  | residentInCanadaDayBeforeApproval
  | soleReasonForSeparationIsIncarcerationS5_3Or19_6_f
  | soleReasonForSeparationIsPensionerIncarceratedS5_3
  | citizenOrLegallyResidentDayBeforeApproval
  | citizenOrLegallyResidentDayBeforeCeasingResidence
  | jointAppOrS30AppMadeForPaymentPeriod
  | paymentApprovedUnderPartIII
  | pensionerIsIncarceratedS5_3
  | appMadeForEarlierPaymentPeriod
  | requirementWaivedUnderS19_4_1
  | appRequiredForSubsequentMonthsInPeriod
  | ministerRequiredAppUnderS19_4_3
  | personDied
  | becameSpouseOrPartnerOfAnother
  | meetsS19_1Conditions
  | supplementPayableToPensionerForMonth
  | absentFromCanadaThroughoutMonth
  | irpaSponsorUndertakingInEffect
  | commonLawPartnerNotFormerSpouseBeforeS19_6_e
  | monthBeforeS19_6_eInForce
  | firstMonthOfIncarceration
  | incarceratedInPenitentiary
  | incarceratedInProvincialPrisonWithDesdS41Agreement
  | supplementPayableIfSqfWereOne
  | supplementPayableAbsentS5_3Preclusion
  | qualifiedImmediatelyBeforeS19_6_2Or21_9_1InForce
  | prescribedEventUnderRegsOccurred
  | allowanceSuspendedUnderS19_6_f
  | notifiedMinisterInWritingBeforeOrAfterRelease
  | continuesEligibleForAllowance
  | s19_4AppMadeForPaymentPeriod
  | ministerSatisfiedLivingApartNoFaultAtAppTime
  | allowancePayableUnderS19OrS21
  | beneficiaryFailedToComplyWithActOrRegs
  | paymentSuspendedUnderS20
  | beneficiaryCompliedWithProvisions
  | survivorAppliedForPaymentPeriod
  | jointS19AppMadeBeforeDeathForDeathOrNextPeriod
  | monthInJointAppPaymentPeriod
  | requirementWaivedUnderS21_5_1
  | ministerRequiredAppUnderS21_5_3
  | monthAfterLaterOfSurvivorAndAge60Month
  | wasFormerWidowBeforeS21_7_1
  | monthBeforeS21_7_1InForce
  | ceasedToBeSurvivor
  | allowanceSuspendedUnderS21_9_d
  | s21_5Applies
  | monthInJointAppPeriodAfterPensionerDeath
  | otherwiseEntitledToS21OnSpouseOrPartnerDeath
  | ministerSatisfiedConvictedOfMurderOrManslaughterOfPartner
  | convictionReversedOrWithdrawnOrStayedUnrecommenced
  | allAppealRightsExhausted
  | ministerSatisfiedOfReversalAndExhaustion
  | s21_1_2ConditionsMet
  | convictedByForeignCourtOfEquivalentHomicideOffence
  | receivedS21_1Allowance
  | deemedNotEntitledUnderS21_1_4
  | convictedOfManslaughter
  | releasedOnCriminalCodeS731_1_aProbation
  | s22_1SpouseOnlyPeriodApplies
  | forS22_3AllowanceCalculation
  | pensionerIncarceratedS5_3ExcludingFirstAndReleaseMonth
  | s19_8DirectionUncancelledLivingApartAfterFirstMonth
  | hasMonthlySurvivorIncomeAndRoundedThreshold
  | hasMonthlyJointIncomeAndRoundedThreshold
  | partIIIAppApprovedOrWaivedForMonth
  | hasRoundedResidualJointIncome
  | noPensionPayableForMonth
  | hasRoundedMonthlyIncome
  | hasRoundedResidualSurvivorIncome
  | cpiFirstAdjustmentQuarterLowerThanSecond
  | s19AllowanceSuspendedOrTerminatedForMonth
  | partIIIAllowancePlusSuppLessThanPartIISuppDueToMji
  | forS22_5OrS22_6Purposes
  | pensionerReferredToInS22_2
  | spouseOrPartnerReferredToInS22_3
  | survivorReferredToInS22_4
  | hasRoundedExcessC
  | cpiRatioSuppliedForQuarter
  | appApprovedAfterReceiptMonthEnd
  | requirementWaivedUnderPartIII
  | attainedAge60BeforeReceiptDay
  | effectiveDateNotBeforeLaterOf1YrPriorAndAge60
  | personDescribedInS19_6_fOrS21_9_d
  | appApprovedWhileIncarcerated
  | appReceivedOrWaivedUnderPartIII
  | applicantRequestsBasisParticulars
  | ministerDeterminesNoAllowancePayable
  | approvedAfterFirstPayableMonthEnd
  | s14AndS15InfoAlreadySubmittedForPartIISupp
  deriving DecidableEq, Repr

/-- Atomic legal facts for the Old Age Security Act (`O-9`) Part II
    Guaranteed Income Supplement block (`oas-gis`, ss. 2, 2.1, 10–18.2). -/
inductive OasGisFact where
  | cohabitingInConjugalRelationship
  | singleCombinedAmountAcrossAllEmployments
  | itaS121AndS126_7InputsSupplied
  | computedUnderItaWithS2Adjustments
  | isSpeciallyQualifiedIndividual
  | pensionOrAllowancePayableByMarch1996
  | pensionOrAllowancePayableByJan2001
  | residedInCanadaAsCitizenOrPrBefore19960307
  | calculatedUnderS7
  | increasedUnderS7_1Deferral
  | recipientIsPensioner
  | monthInPaymentPeriod
  | pensionerAppliedForSupplement
  | supplementApprovedUnderPartII
  | allowanceCeasedDueToAge65
  | ministerSatisfiedQualifiedUnderS11AtAge65
  | ministerIntendsToWaiveUnderS11_3_1
  | inaccuraciesInS11_3_2Info
  | notifiedMinisterInWritingOfDecline
  | ministerNotifiesInWritingOfAppRequirement
  | supplementAppMadeForEarlierPaymentPeriod
  | requirementWaivedUnderS11_4
  | appRequiredForSubsequentMonthsInPeriod
  | pensionPayableForMonth
  | absentFromCanadaThroughoutMonth
  | notResidentInCanadaThroughoutMonth
  | irpaSponsorUndertakingInEffect
  | qualifiedBeforeS11_8_aInForce
  | prescribedEventUnderRegsOccurred
  | describedInS12_1_aOrS12_1_b_i
  | hadPensionerSpouseDayBeforeQuarter
  | monthOnOrAfterSpouseFirstPensionMonth
  | describedInS12_1_b_ii
  | cpiFirstAdjustmentQuarterLowerThanSecond
  | mbiRoundedToMultipleOf2
  | bothIndividualsArePensionerSpousesOrPartners
  | aggregateCouplePensionsAndSuppLessThanSingleCounterfactual
  | describedInS12_6_bOrC
  | hadNonPensionerSpouseDayBeforePeriod
  | hadPensionerSpouseDayBeforePeriod
  | monthBeforeSpouseFirstPensionMonth
  | bRoundedToMultipleOf4
  | describedInS12_1_aNoSpouse
  | describedInS12_1_aSpouseNoBenefit
  | describedInS12_1_b_i
  | cRoundedDownToMultipleOf4
  | appliesToS12_1_1OrS12_1_2_a
  | incomeInfoMadeAvailableUnderAct
  | appWaivedUnderS11_3_1OrS11_4
  | incomeEstimatedUnderS14_1_1
  | ceasedEmploymentOrBusinessInCurrentPeriod
  | filedWithinTwoPaymentPeriodsAfterCurrent
  | filedInAdditionToS14_1OrS15_2_aStatement
  | ceasedEmploymentOrBusinessInLastMonthOfYearEndingInPeriod
  | sufferedPensionIncomeLossInCurrentPeriod
  | ceasedInPriorYearOrBetweenYearAndPeriod
  | filedWithinOnePaymentPeriodAfterCurrent
  | sufferedPensionLossInPriorYearOrBetweenYearAndPeriod
  | estimatedIncomeStatementFiledUnderS14_2To4
  | monthBeforeMonthFollowingCessationMonth
  | monthBeforePensionLossMonth
  | noSpouseBeforeLastPaidOrAppliedPeriod
  | hasSpouseBeforeCurrentPeriod
  | hasOrHadSpouseInPeriodOrPriorMonth
  | spouseFiledIncomeStatement
  | spouseAppliedForSupplement
  | spouseIncomeEstimatedUnderS14_1_1
  | s15_1InfoSubmittedInJointS19_4App
  | spousalIncomeInfoMadeAvailableUnderAct
  | hasSpouseOrCommonLawPartner
  | inaccuraciesInS15_2_3Info
  | supplementAppMadeForPeriod
  | ministerSatisfiedInvoluntarilyLivingApartAtAppTime
  | afterMinisterInvestigation
  | spouseIncarceratedS5_3DuringPrecedingMonth
  | monthOfSpouseRelease
  | ceasedCommonLawPartnerNotByDeath
  | priorS15_3DirectionMade
  | subsequentS15_2SpousalStatementOrApp
  | priorS15_3_aDirectionMade
  | otherS15_3DirectionReasonExists
  | acquiredSpouseDuringMonth
  | ceasedToMeetS15_3_bConditions
  | ceasedToBeSeparatedUnderS15_4_1
  | monthAfterTriggerMonth
  | ceasedToHaveSpouseInPeriod
  | monthAfterCessationMonth
  | ceasedCommonLawPartnerByDeathInPeriod
  | monthAfterDeathMonth
  | separatedFromSpouseOrPartner
  | ceasedToHaveSpouseOrPartner
  | hadSpouseAtMonthStartWithoutPriorMonthSpouse
  | applicantRequestsBasisParticulars
  | ministerDeterminesNoSupplementPayable
  | approvedAfterFirstPayableMonthEnd
  | pensionerRequestedSupplementCessationInWriting
  | ministerApprovedCessationRequest
  | cancellationInPrescribedManner
  | cancellationWithinPrescribedTimeAfterCommencement
  | cancellationRequestGranted
  | supplementAndAllowanceRepaidWithinPrescribedTime
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Old Age Security Act (`O-9`) Part III
    conditions (`oas-allowance`, ss. 2, 19–26).
    - `cohabitationMonths`: continuous conjugal cohabitation in months (s. 2: `≥ 12`).
    - `paymentQuarter`: quarter selector for s. 2 first/second adjustment quarters.
    - `yyyymm`: benefit month encoded as `YYYYMM` (zero-guarded `≥ 190001` on `<` checks).
    - `paymentQuarterStartYyyymm`: payment quarter start month as `YYYYMM`.
    - `separationYyyymmdd`: separation start date as `YYYYMMDD` (s. 19(1): `> 19990630`).
    - `monthsSinceSeparation`: months before payment month (s. 19(1): `≤ 3`).
    - `ageYears`: applicant age in whole years (ss. 19(1)(b), 21(1)(a): `60 ≤ age < 65`; s. 21(8): `≥ 65`).
    - `canadaResYearsAfter18`: aggregate residence years in Canada after age 18 (`< 10`, `≥ 10`, `≥ 20`).
    - `monthsBeforeAppOrWaiver`: months before application receipt/deemed/waiver month (`> 11`).
    - `consecutiveAbsenceMonthsPrior`: consecutive months outside Canada before benefit month (`≥ 6`).
    - `prisonSentenceDays`: provincial prison sentence length in days (`> 90`).
    - `becameSurvivorYyyymmdd`: date person became survivor as `YYYYMMDD` (zero-guarded `< 19980101`).
    - `monthlyIncomeCents` / `incomeThresholdCents`: monthly (joint or survivor) income and
      rounded 4/3 pension-equivalent threshold in cents (ss. 22(3)/(4)). -/
structure OasAllowCase where
  cohabitationMonths : Nat := 0
  paymentQuarter : OasPaymentQuarter := .unspecified
  yyyymm : Nat := 0
  paymentQuarterStartYyyymm : Nat := 0
  separationYyyymmdd : Nat := 0
  monthsSinceSeparation : Nat := 0
  ageYears : Nat := 0
  canadaResYearsAfter18 : Nat := 0
  monthsBeforeAppOrWaiver : Nat := 0
  consecutiveAbsenceMonthsPrior : Nat := 0
  prisonSentenceDays : Nat := 0
  becameSurvivorYyyymmdd : Nat := 0
  monthlyIncomeCents : Nat := 0
  incomeThresholdCents : Nat := 0
  facts : List OasAllowFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic OAS Part III fact holds for a case. -/
def oasAllowFactHolds (c : OasAllowCase) (f : OasAllowFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Old Age Security Act (`O-9`) Part III
    (`oas-allowance`, ss. 2, 19–26). Each rule's `oasAllowCond` evaluates to
    `true` when that rule's operative legal effect is triggered. -/
inductive OasAllowCond where
  | hasFact : OasAllowFact → OasAllowCond
  | cohabitationMonthsAtLeast : Nat → OasAllowCond
  | paymentQuarterIsSpecified : OasAllowCond
  | yyyymmAfter : Nat → OasAllowCond
  | yyyymmBefore : Nat → OasAllowCond
  | paymentQuarterStartEq : Nat → OasAllowCond
  | paymentQuarterStartAfter : Nat → OasAllowCond
  | separationDateAfter : Nat → OasAllowCond
  | monthsSinceSeparationAtMost : Nat → OasAllowCond
  | ageInRange : Nat → Nat → OasAllowCond
  | ageAtLeast : Nat → OasAllowCond
  | canadaResYearsBelow : Nat → OasAllowCond
  | canadaResYearsAtLeast : Nat → OasAllowCond
  | monthsBeforeAppOrWaiverAbove : Nat → OasAllowCond
  | consecutiveAbsenceMonthsAtLeast : Nat → OasAllowCond
  | prisonSentenceDaysAbove : Nat → OasAllowCond
  | becameSurvivorDateBefore : Nat → OasAllowCond
  | monthlyIncomeIsZero : OasAllowCond
  | monthlyIncomePositiveAtMostThreshold : OasAllowCond
  | monthlyIncomeAboveThreshold : OasAllowCond
  | and : OasAllowCond → OasAllowCond → OasAllowCond
  | or : OasAllowCond → OasAllowCond → OasAllowCond
  | not : OasAllowCond → OasAllowCond
  deriving DecidableEq, Repr

/-- Evaluate a typed OAS Part III condition against a case. -/
def evalOasAllowCond (c : OasAllowCase) : OasAllowCond → Bool
  | .hasFact f => oasAllowFactHolds c f
  | .cohabitationMonthsAtLeast n => n ≤ c.cohabitationMonths
  | .paymentQuarterIsSpecified => c.paymentQuarter != .unspecified
  | .yyyymmAfter ym => ym < c.yyyymm
  | .yyyymmBefore ym => 190001 ≤ c.yyyymm && c.yyyymm < ym
  | .paymentQuarterStartEq ym => c.paymentQuarterStartYyyymm == ym
  | .paymentQuarterStartAfter ym => ym < c.paymentQuarterStartYyyymm
  | .separationDateAfter ymd => ymd < c.separationYyyymmdd
  | .monthsSinceSeparationAtMost n => c.monthsSinceSeparation ≤ n
  | .ageInRange lo hi => lo ≤ c.ageYears && c.ageYears < hi
  | .ageAtLeast n => n ≤ c.ageYears
  | .canadaResYearsBelow n => c.canadaResYearsAfter18 < n
  | .canadaResYearsAtLeast n => n ≤ c.canadaResYearsAfter18
  | .monthsBeforeAppOrWaiverAbove n => n < c.monthsBeforeAppOrWaiver
  | .consecutiveAbsenceMonthsAtLeast n => n ≤ c.consecutiveAbsenceMonthsPrior
  | .prisonSentenceDaysAbove n => n < c.prisonSentenceDays
  | .becameSurvivorDateBefore ymd => 19000101 ≤ c.becameSurvivorYyyymmdd && c.becameSurvivorYyyymmdd < ymd
  | .monthlyIncomeIsZero => c.monthlyIncomeCents == 0
  | .monthlyIncomePositiveAtMostThreshold => 0 < c.monthlyIncomeCents && c.monthlyIncomeCents ≤ c.incomeThresholdCents
  | .monthlyIncomeAboveThreshold => c.incomeThresholdCents < c.monthlyIncomeCents
  | .and a b => evalOasAllowCond c a && evalOasAllowCond c b
  | .or a b => evalOasAllowCond c a || evalOasAllowCond c b
  | .not a => !evalOasAllowCond c a

/-- Typed case record for evaluating Old Age Security Act (`O-9`) Part II
    Guaranteed Income Supplement conditions (`oas-gis`, ss. 2, 2.1, 10–18.2).
    - `cohabitationMonths`: continuous conjugal cohabitation in months (s. 2: `≥ 12`).
    - `paymentQuarter`: quarter selector for s. 2 first/second adjustment quarters.
    - `yyyymm`: benefit month as `YYYYMM` (zero-guarded `≥ 190001` on `<` / range checks).
    - `paymentQuarterStartYyyymm`: payment quarter start month as `YYYYMM`.
    - `paymentPeriodStartYyyymm` / `paymentPeriodEndYyyymm`: payment period boundaries as `YYYYMM`.
    - `canadaResYearsAfter18`: aggregate residence years in Canada after age 18 (s. 2 SQI: `< 10`).
    - `ageYears`: person's age in whole years (zero-guarded `1 ≤ age < 65` vs `≥ 65`).
    - `daysNoticeBeforeMonth`: written notice lead time in days (ss. 11(5)/(6): `≥ 15`).
    - `monthsBeforeAppOrWaiver`: months prior to app/deemed/waiver month (s. 11(7)(a): `> 11`).
    - `consecutiveAbsenceMonthsPrior`: consecutive months outside Canada prior to month (s. 11(7)(c): `≥ 6`).
    - `monthsSinceCeasedResidence`: months since ceasing Canadian residence (s. 11(7)(d): `≥ 6`).
    - `separationMonths`: continuous spousal separation months exclusive of separation month (s. 15(4.1): `≥ 3`)
      or months after common-law cessation (s. 15(4.2): `> 3`).
    - `actualIncomeCents` / `shownIncomeCents`: actual vs shown base calendar year income in cents (s. 18). -/
structure OasGisCase where
  cohabitationMonths : Nat := 0
  paymentQuarter : OasGisQuarter := .unspecified
  yyyymm : Nat := 0
  paymentQuarterStartYyyymm : Nat := 0
  paymentPeriodStartYyyymm : Nat := 0
  paymentPeriodEndYyyymm : Nat := 0
  canadaResYearsAfter18 : Nat := 0
  ageYears : Nat := 0
  daysNoticeBeforeMonth : Nat := 0
  monthsBeforeAppOrWaiver : Nat := 0
  consecutiveAbsenceMonthsPrior : Nat := 0
  monthsSinceCeasedResidence : Nat := 0
  separationMonths : Nat := 0
  actualIncomeCents : Nat := 0
  shownIncomeCents : Nat := 0
  facts : List OasGisFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic OAS Part II GIS fact holds for a case. -/
def oasGisFactHolds (c : OasGisCase) (f : OasGisFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Old Age Security Act (`O-9`) Part II
    (`oas-gis`, ss. 2, 2.1, 10–18.2). Each rule's `oasGisCond` evaluates to
    `true` when that rule's operative legal effect is triggered. -/
inductive OasGisCond where
  | hasFact : OasGisFact → OasGisCond
  | cohabitationMonthsAtLeast : Nat → OasGisCond
  | paymentQuarterIsSpecified : OasGisCond
  | yyyymmBefore : Nat → OasGisCond
  | yyyymmInRange : Nat → Nat → OasGisCond
  | yyyymmAfter : Nat → OasGisCond
  | paymentQuarterStartEq : Nat → OasGisCond
  | paymentQuarterStartAfter : Nat → OasGisCond
  | paymentPeriodStartAfter : Nat → OasGisCond
  | paymentPeriodEndBefore : Nat → OasGisCond
  | canadaResYearsBelow : Nat → OasGisCond
  | ageYearsAtLeast : Nat → OasGisCond
  | ageYearsBelow : Nat → OasGisCond
  | daysNoticeBeforeMonthAtLeast : Nat → OasGisCond
  | monthsBeforeAppOrWaiverAbove : Nat → OasGisCond
  | consecutiveAbsenceMonthsAtLeast : Nat → OasGisCond
  | monthsSinceCeasedResidenceAtLeast : Nat → OasGisCond
  | separationMonthsAtLeast : Nat → OasGisCond
  | separationMonthsAbove : Nat → OasGisCond
  | actualIncomeDiffersFromShown : OasGisCond
  | actualIncomeAboveShown : OasGisCond
  | shownIncomeAboveActual : OasGisCond
  | and : OasGisCond → OasGisCond → OasGisCond
  | or : OasGisCond → OasGisCond → OasGisCond
  | not : OasGisCond → OasGisCond
  deriving DecidableEq, Repr

/-- Evaluate a typed OAS Part II GIS condition against a case. -/
def evalOasGisCond (c : OasGisCase) : OasGisCond → Bool
  | .hasFact f => oasGisFactHolds c f
  | .cohabitationMonthsAtLeast n => n ≤ c.cohabitationMonths
  | .paymentQuarterIsSpecified => c.paymentQuarter != .unspecified
  | .yyyymmBefore ym => 190001 ≤ c.yyyymm && c.yyyymm < ym
  | .yyyymmInRange lo hi => lo ≤ c.yyyymm && c.yyyymm < hi
  | .yyyymmAfter ym => ym < c.yyyymm
  | .paymentQuarterStartEq ym => c.paymentQuarterStartYyyymm == ym
  | .paymentQuarterStartAfter ym => ym < c.paymentQuarterStartYyyymm
  | .paymentPeriodStartAfter ym => ym < c.paymentPeriodStartYyyymm
  | .paymentPeriodEndBefore ym => 190001 ≤ c.paymentPeriodEndYyyymm && c.paymentPeriodEndYyyymm < ym
  | .canadaResYearsBelow n => c.canadaResYearsAfter18 < n
  | .ageYearsAtLeast n => n ≤ c.ageYears
  | .ageYearsBelow n => 1 ≤ c.ageYears && c.ageYears < n
  | .daysNoticeBeforeMonthAtLeast n => n ≤ c.daysNoticeBeforeMonth
  | .monthsBeforeAppOrWaiverAbove n => n < c.monthsBeforeAppOrWaiver
  | .consecutiveAbsenceMonthsAtLeast n => n ≤ c.consecutiveAbsenceMonthsPrior
  | .monthsSinceCeasedResidenceAtLeast n => n ≤ c.monthsSinceCeasedResidence
  | .separationMonthsAtLeast n => n ≤ c.separationMonths
  | .separationMonthsAbove n => n < c.separationMonths
  | .actualIncomeDiffersFromShown => c.actualIncomeCents != c.shownIncomeCents
  | .actualIncomeAboveShown => c.shownIncomeCents < c.actualIncomeCents
  | .shownIncomeAboveActual => c.actualIncomeCents < c.shownIncomeCents
  | .and a b => evalOasGisCond c a && evalOasGisCond c b
  | .or a b => evalOasGisCond c a || evalOasGisCond c b
  | .not a => !evalOasGisCond c a

/-- Atomic statutory facts for `eta-charging-place-of-supply` (Excise Tax Act,
    `E-15`, Part IX ss. 123, 142-144.1, 165-168, 221, Schedules VIII & IX). -/
inductive EtaPosFact where
  | isBusinessActivity
  | isOfficeOrEmployment
  | isItaCapitalProperty
  | isItrSch2Class12_14_14_1_or_44
  | isBusinessCarriedOnByPerson
  | isAdventureInNatureOfTrade
  | isNoReopByIndivTrustOrIndivPartnership
  | involvesMakingExemptSupplies
  | isSupplyOfRealPropertyOfPerson
  | isExemptSupply
  | isFormalMeetingNotOpenToPublic
  | principalPurposeAmusementOrRec
  | principalPurposeContestsOrChance
  | principalPurposeTransactBusinessAtPublicTradeShow
  | principalPurposeTransactBusinessOutsideTradeShow
  | isRealPropLeaseLicenceByConventionSponsorOrOrg
  | usedExclusivelyAsConventionSite
  | isPropertyOfS259DesignatedMunicipality
  | intendedForDesignatedActivitiesNotExclNonDesignated
  | hasS259NonCreditableTaxChargedEvent
  | isAllowanceCreditOrInstrument
  | isPrescribedExcludedEmissionInstrument
  | issuedByOrOnBehalfOfRegulator
  | usableUnderGhgOrPrescribedScheme
  | representsSpecificCo2eQuantity
  | isPrescribedEmissionProperty
  | isFinancialInstitution
  | isAllOrSubstantiallyAllUse
  | isAllOfUse
  | isFloatingPlatformWithAffixedResidentialBldg
  | isFreestandingApplianceOrFurniture
  | isSelfPropelledOrReadilyAdaptable
  | isCompletedMoveableResidentialBldg
  | isTravelTrailerMotorHomeOrRecVehicle
  | beginsOnParticularDayInCalendarMonth
  | nextMonthHasSameCalendarDay
  | endsOnDayBeforeSameCalendarDay
  | endsOnLastDayOfNextMonth
  | isInSchedule8ProvinceOrArea
  | isOffshoreArea
  | offshoreActivitiesCarriedOn
  | hasHarmonizationAgreement
  | isPrescribedParticipatingProvince
  | isFixedPlaceOfBusinessMakingSupplies
  | isFixedPlaceOfAgentInCanadaMakingSupplies
  | isIndependentBrokerOrCommissionAgent
  | isPropertyAnyKind
  | isMoney
  | acquiredExclusivelyForConvention
  | isTransportationService
  | isCharteredAttendeeShuttle
  | isEntertainment
  | isFoodBeverageOrCatering
  | appliedForS167_2_1OrS252_4
  | suppliedForSeparateConsiderationFromAdmission
  | acquiredExclusivelyForConventionPromotion
  | isResComplexLimbA
  | isResComplexLimbB
  | isResComplexLimbC
  | isResComplexLimbD
  | isResComplexLimbE
  | isHotelMotelOrSimilarPremises
  | isAnythingSupplied
  | isEmployeeServiceToEmployer
  | isParticipatingProvince
  | hasPrescribedRateForProvince
  | usesPrescribedRate
  | usesSchedule8Rate
  | isSaleOfTpp
  | tppDeliveredOrMadeAvailableInCanada
  | isNonSaleTppSupply
  | tppPossessionOrUseInCanada
  | isIppSupply
  | ippMayBeUsedInCanada
  | ippRelatesToCanadianPropertyOrService
  | isRealPropertyOrRealPropService
  | realPropertySituatedInCanada
  | isPrescribedServiceS142_1f
  | isOtherService
  | servicePerformedInWholeOrPartInCanada
  | tppDeliveredOrMadeAvailableOutsideCanada
  | tppPossessionOrUseOutsideCanada
  | ippMayNotBeUsedInCanada
  | ippRelatesToForeignPropertyOrService
  | realPropertySituatedOutsideCanada
  | isPrescribedServiceS142_2f
  | servicePerformedWhollyOutsideCanada
  | isFloatingHome
  | isMobileHomeNotAffixedToLand
  | isPersonalPropertyOrServiceMadeInCanadaByNonResident
  | madeInCourseOfBusinessCarriedOnInCanada
  | supplierRegisteredUnderSubdivDAtSupplyTime
  | isQualifyingTppSupplyS211_1AndRequiredRegS211_22
  | isAdmissionNotAcquiredFromAnotherPerson
  | supplyMadeInCanada
  | supplyMadeInProvinceUnderSch9
  | supplyMadeInAnyParticipatingProvince
  | agreementEnteredPropertyNeverDeliveredOrServiceNeverPerformed
  | sch9RefersToOrdinaryLocationOfProperty
  | supplierAndRecipientAgreeOnOrdinaryLocation
  | tppDeliveredOrMadeAvailableInProvince
  | isSpecifiedMotorVehicle
  | motorVehicleRegRequiredInProvince
  | propertyOrdinaryLocationInProvince
  | shippedOrTransferredToCarrierForProvinceDestination
  | sentByMailOrCourierToProvinceAddress
  | s136_1_1aDeemsMultipleSupplies
  | absentS136_1_1aSupplyMadeInProvince
  | ippRelatesToRealPropTppOrServices
  | allOrSubstAllCanadianSubjectInProvince
  | placeOfNegotiationInProvince
  | allOrSubstAllSubjectOutsideProvince
  | allOrSubstAllCanadianRightsUsableOnlyInProvince
  | ippUsableOtherwiseThanExclusivelyOutsideProvince
  | notCapturedBySch9PriorSection2
  | canadianSubjectPrimarilyInParticipatingProvinces
  | placeOfNegotiationOutsideCanada
  | allOrSubstAllSubjectInCanada
  | ippUsableOtherwiseThanExclusivelyInCanada
  | realPropertySituatedInProvince
  | allOrSubstAllCanadianRealPropInProvince
  | allOrSubstAllRealPropOutsideProvince
  | canadianRealPropPrimarilyInParticipatingProvinces
  | allOrSubstAllRealPropInCanada
  | allOrSubstAllCanadianServiceInProvince
  | allOrSubstAllServiceOutsideProvince
  | canadianServicePrimarilyInParticipatingProvinces
  | allOrSubstAllServiceInCanada
  | isSch6P7S1Stopover
  | isPlaceOutsideCanada
  | isNonAirContinuousJourneyOfIndivOrGroup
  | originAndTerminationInCanada
  | isPassengerTransportInContinuousJourney
  | firstTicketSpecifiesOrigin
  | originInProvince
  | terminationAndAllStopoversInCanada
  | isOnBoardTppSaleOrNonPassengerServiceToIndiv
  | transferredOrWhollyPerformedOnParticipatingToParticipatingLeg
  | suppliedBySamePersonWithPassengerTransport
  | isBaggageTransportService
  | isUnaccompaniedChildSupervisionService
  | isTicketingOrReservationServiceBySamePassengerSupplier
  | freightDestinationInProvince
  | isCanadaPostAuthorizedStampOrPrepaidItem
  | bearsBusinessReplyIndicia
  | deliveredInProvinceToRecipient
  | usedAsEvidenceOfPostageForMailDelivery
  | madePursuantToBillOfLading
  | mailDestinationInParticipatingProvince
  | isCanadaPostMeterImpressionMailService
  | isCanadaPostPermitImprintMailService
  | considerationChargedToRecipientTelecomFacilityAccount
  | allAccountTelecomFacilitiesOrdinarilyInProvince
  | initiatingTelecomFacilityInProvince
  | isSoleAccessTelecomChannelS3
  | isMakingTelecomFacilitiesAvailable
  | allTelecomFacilitiesOrdinarilyInProvince
  | invoiceSentToAddressInProvince
  | telecomEmittedInProvince
  | telecomReceivedInProvince
  | billingLocationInProvince
  | billingLocationInEmittedOrReceivedProvince
  | isTaxableSupply
  | isZeroRatedSupplySch6
  | supplyMadeInNsOrNlOffshoreArea
  | supplierMakesSupplyInOffshoreActivity
  | recipientAcquiresForOffshoreActivity
  | telecomPaidByCoinsInPayphone
  | tppOrServicePaidBySingleCoinInMechanicalDevice
  | tppDispensedOrServiceRenderedByDevice
  | multipleTaxableSuppliesInOneInvoiceOrAgreement
  | taxImposedAtSameRateOrRates
  | div2TaxIncludesFractionOfCent
  | considerationDueOrPaidWhileSmallSupplierNonRegistrant
  | isTaxableSaleOfRealProperty
  | isMunicipalityCapitalPersonalPropertySale
  | isDesignatedMunicipalityCapitalDesigMuniPropSale
  | isSupplyOfBusinessOrPartEstablishedOrAcquired
  | recipientAcquiresAllOrSubstAllNecessaryProperty
  | supplierIsRegistrant
  | recipientIsRegistrant
  | jointElectionInPrescribedFormS167_1
  | s167ElectionFiledTimelyOrByMinisterDay
  | isTaxableServiceRenderedBySupplier
  | isTaxableLeaseLicenceArrangement
  | deceasedHeldPropertyForBusinessImmediatelyBeforeDeath
  | estateSuppliesUnderWillOrSuccessionToIndivRegistrant
  | beneficiaryReceivesForCommercialActivities
  | estateAndBeneficiaryJointlyElectS167_2
  | considerationPartAttributableToGoodwill
  | supplyMadeInCanadaUnderAgreement
  | madeByCanadianResidentCorpRelatedToRecipient
  | bankActS534OrderMadeInPostAssentYear
  | supplyMadeBeforeOneYearAfterS534Order
  | supplyMadeBeforeOneYearAfterRoyalAssent
  | recipientIsNonResident
  | recipientIsOrAppliedToBeAuthorizedForeignBank
  | acquiredForEstablishingForeignBankBranchInCanada
  | jointElectionInAccordanceWithS167_11_7
  | jointElectionUnderS167_11_2
  | isTaxableService
  | s167_1aAppliesToQualifyingSupply
  | previouslyRelievedUnderS167_11_3
  | isTaxableNonCapitalIpp
  | taxWouldHaveBeenPayableAbsentS167_11_3
  | propertyWasCapitalPropertyOfSupplier
  | acquiredAsCapitalPropertyOfRecipient
  | propertyUsedBySupplierOtherwiseThanAsCapital
  | noTaxPayableByReasonOfS167_11_3
  | lastAcquisitionWasQualifyingSupply
  | lastSupplyWasQualifyingSupply
  | priorActionInSupplierPeriodBeforeQualifyingSupply
  | taxPaidDespiteS167_11_3Relief
  | deductionTakenInFilingReportingPeriod
  | assessmentSolelyForElectedQualifyingSupply
  | assessmentWithin4YearsOfLaterOfFilingOrSupply
  | filedInPrescribedFormAndInfoS167_11_7
  | filedByRegistrantReturnDueDate
  | filedWithinOneMonthOfPeriodEnd
  | filedWithinOneYearOfRoyalAssent
  | filedByMinisterDeterminedDay
  | supplyMadeWithinOneYearOfFirstElectedQualifyingSupply
  | recipientMadeS167_1_1ElectionOnOrBeforeFilingDay
  | sponsorSuppliesConventionAdmissionToNonResident
  | sponsorLeasesRealPropToNonResidentExclForConventionPromo
  | considerationPaidOrDueOnMoreThanOneDay
  | considerationNotPaidOrDueByEndOfFollowingMonth
  | isStandardTppSale
  | tppOwnershipOrPossessionTransferred
  | isApprovalOrConsignmentTppSale
  | recipientAcquiredOwnership
  | recipientSuppliedToThirdParty
  | isWrittenConstructionAgreementRealProperty
  | isWrittenConstructionAgreementShipOrVessel
  | workSubstantiallyCompleted
  | isContinuousConduitUtilitySupply
  | supplierInvoicesPeriodically
  | isResidentialCondoUnit
  | possessionTransferredBeforeCondoReg
  | timingIsOwnershipOr60DaysPostReg
  | timingIsOwnershipOrPossession
  | taxPayableUnderS168_3OrS168_5
  | considerationValueNotAscertainableOnDay
  | recipientRetainsPartPendingFullPerformance
  | retainedPursuantToFederalOrProvincialAct
  | retainedPursuantToWrittenRealPropOrVesselConstructionAgmt
  | isCombinedSupplyUnallocatedConsideration
  | isDepositOtherThanS137ContainerDeposit
  | isPrescribedSupplier
  | supplierNonResidentOrS132_2Only
  | recipientRegisteredUnderSubdivD
  | recipientIsIndividual
  | isResidentialComplex
  | isCemeteryOrBurialPlot
  | sch5Part1S2ElectionMade
  | isPrescribedRecipient
  | isTaxableSupplyOfEmissionAllowance
  | isCarrierTppTransportService
  | shipperProvidedSch6P7S7Declaration
  | carrierKnewOrShouldKnowNotForExport
  | carrierKnewOrShouldKnowNotContinuousOutbound
  | carrierKnewOrShouldKnowDiversionToCanada
  deriving DecidableEq, Repr

/-- Typed case facts for `eta-charging-place-of-supply` predicates. -/
structure EtaPosCase where
  facts : List EtaPosFact := []
  leaseDays : Nat := 0
  leaseMonths : Nat := 0
  foreignStayHours : Nat := 0
  mailConsiderationCents : Nat := 0
  depositCents : Nat := 0
  maxCoinCents : Nat := 0
  supplierCommUsePct : Nat := 0
  recipientCommUsePct : Nat := 0
  supplyDateYmd : Nat := 0
  vesselDurationMonths : Nat := 0
  possessionYear : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition predicates for `eta-charging-place-of-supply`. -/
inductive EtaPosCond where
  | fact : EtaPosFact → EtaPosCond
  | leaseDaysLt : Nat → EtaPosCond
  | leaseMonthsLe : Nat → EtaPosCond
  | foreignStayHoursLt : Nat → EtaPosCond
  | mailConsiderationCentsGe : Nat → EtaPosCond
  | depositCentsLe : Nat → EtaPosCond
  | maxCoinCentsLe : Nat → EtaPosCond
  | ippCommercialUseDropGt : Nat → EtaPosCond
  | supplyDateGt : Nat → EtaPosCond
  | supplyDateLt : Nat → EtaPosCond
  | vesselDurationMonthsGt : Nat → EtaPosCond
  | possessionYearGt : Nat → EtaPosCond
  | and : EtaPosCond → EtaPosCond → EtaPosCond
  | or : EtaPosCond → EtaPosCond → EtaPosCond
  | not : EtaPosCond → EtaPosCond
  deriving DecidableEq, Repr

/-- Evaluate an `EtaPosCond` predicate against an `EtaPosCase`. -/
def evalEtaPosCond (c : EtaPosCase) : EtaPosCond → Bool
  | .fact f => c.facts.contains f
  | .leaseDaysLt n => c.leaseDays < n
  | .leaseMonthsLe n => c.leaseMonths ≤ n
  | .foreignStayHoursLt n => c.foreignStayHours < n
  | .mailConsiderationCentsGe n => n ≤ c.mailConsiderationCents
  | .depositCentsLe n => c.depositCents ≤ n
  | .maxCoinCentsLe n => c.maxCoinCents ≤ n
  | .ippCommercialUseDropGt n => c.recipientCommUsePct + n < c.supplierCommUsePct
  | .supplyDateGt n => n < c.supplyDateYmd
  | .supplyDateLt n => c.supplyDateYmd < n
  | .vesselDurationMonthsGt n => n < c.vesselDurationMonths
  | .possessionYearGt n => n < c.possessionYear
  | .and a b => evalEtaPosCond c a && evalEtaPosCond c b
  | .or a b => evalEtaPosCond c a || evalEtaPosCond c b
  | .not a => !evalEtaPosCond c a
/-- Atomic statutory facts for `ita-anti-avoidance` (Income Tax Act,
    `I-3.3`, GAAR, attribution, non-arm's-length transfers, income splitting,
    benefit conferral, ss. 56, 67-69, 74.1-74.5, 103, 245-246). -/
inductive ItaAaFact where
  | isAvoidanceTransactionS245_3
  | misuseOrAbuseGateSatisfiedS245_4
  | resultsInTaxBenefitAlone
  | partOfSeriesResultingInTaxBenefit
  | obtainingTaxBenefitNotOneOfMainPurposes
  | resultsInMisuseOfEnactment
  | resultsInAbuseOfProvisionsAsWhole
  | significantlyLackingEconomicSubstance
  | opportunityForGainAndRiskUnchanged
  | expectedTaxBenefitExceedsNonTaxReturn
  | entireOrAlmostEntirePurposeTaxBenefit
  | otherEconomicSubstanceLackFactor
  | s245_2AppliesToAvoidanceTransaction
  | personDisclosedUnderS237_3Or237_4
  | reasonableToConcludeS245_2WouldNotApply
  | reliedOnPublishedAdminGuidance
  | reliedOnCourtDecisions
  | gaarNoticeOrS152_1_11SentToOtherPerson
  | requestMadeInWriting
  | requestReceivedUnderS245_6
  | reasonablyRelatesToS245_6Transaction
  | personConfersBenefitOnTaxpayer
  | amountOtherwiseIncludedUnderPartI
  | wouldBeIncludedIfPaidDirectlyToResident
  | partiesDealAtArmsLength
  | transactionIsBonaFide
  | enteredIntoAsPartOfOtherTransaction
  | enteredIntoToEffectObligationPayment
  | receivedLoanOrDebtFromNonArmsLengthCreditorOrTrust
  | mainReasonTaxReductionByIncomeSplitting
  | creditorResidentAndNonArmsLengthDuringPeriod
  | interestChargedAtLeastPrescribedOrArmsLengthRate
  | priorYearsInterestPaidWithin30Days
  | propertyUsedToRepayAcquisitionLoan
  | outlayOrExpenseOtherwiseDeductible
  | exceedsReasonableInCircumstances
  | considerationForPropertyDisposition
  | considerationForServices
  | considerationForRestrictiveCovenant
  | expressContraryProvisionApplies
  | acquiredNonArmsLengthAboveFmv
  | disposedNonArmsLengthGiftOrNoChangeTrustBelowFmv
  | acquiredByGiftBequestInheritanceOrNoChangeTrust
  | propertyIsS70_3RightOrThing
  | actualProceedsGeFmv
  | nonArmsLengthBelowMarketUseAgreementExisted
  | corporatePropertyAppropriatedToShareholderBelowFmv
  | fmvSaleWouldIncreaseIncomeOrReduceLoss
  | corporatePropertyAppropriatedToShareholderOnWindingUp
  | disposedBelowFmvAsPartOfSeries
  | mainPurposeUnaffiliatedDeductionBenefit
  | mainPurposeTaxExemptionOnSubsequentDisposition
  | necessaryToGiveEffectToS69_11
  | corporateAmalgamationOrMergerFormsNewEntity
  | taxpayerComesIntoExistenceDuringSeries
  | transferredOrLentPropertyToSpouseOrClp
  | isCppOrProvincialPensionAssignment
  | individualResidentInCanadaDuringPeriod
  | recipientIsSpouseOrClpDuringPeriod
  | transferredOrLentPropertyToMinor
  | isCcbOrUccbAmount
  | recipientNonArmsLength
  | recipientIsNieceOrNephew
  | individualLentTransferredPropertyToPerson
  | lentOrTransferredPropUsedToRepayOtherPropDebt
  | lentOrTransferredPropUsedToReduceOtherPropPayable
  | dispositionsDuringSpousalAttributionPeriod
  | amountDeemedGainOrLossUnderAttributionRule
  | isEmigrationDispositionS128_1_4b
  | s74_2_3JointElectionFiled
  | transferredOrLentPropertyToTrust
  | designatedPersonBeneficiallyInterestedInTrust
  | transferredOrLentPropertyToCorporation
  | mainPurposeReduceIncomeAndBenefitDesignatedPerson
  | designatedPersonIsModifiedSpecifiedShareholder
  | corporationIsSmallBusinessCorporation
  | onlyInterestIsBeneficialInterestInTrustShares
  | trustTermsBarReceiptOrUseWhileDesignatedPerson
  | noReceiptUseOrS104_6Or12DeductionOccurred
  | transferredFmvLeConsiderationFmv
  | considerationIncludesIndebtedness
  | isSpousalTransfer
  | transferorElectedOutOfS73_1
  | livingSeparateAndApartDueToBreakdown
  | isS74_1IncomeAttributionContext
  | isS74_2CapitalGainAttributionContext
  | s74_5_3JointElectionFiled
  | designatedPersonIsSpouseOrClp
  | backToBackOrConditionalThirdPartyLoanOrTransfer
  | obligatedUnderGuaranteeForThirdPartyLoanToSpecifiedPerson
  | mainReasonReducePartITaxOnPropertyIncomeAndGains
  | isDeductibleSpousalRrspPremium
  | isRdspContribution
  | isDeductiblePaymentIncludedInRecipientIncome
  | isTfsaOrFhsaTransferWithoutExcessAmount
  | amountIncludedInSpecifiedIndividualSplitIncome
  | membersAgreedToShareInSpecifiedProportion
  | principalReasonTaxReductionOrPostponement
  | nonArmsLengthPartnersAgreedToShare
  | agreedShareNotReasonable
  | anotherTaxpayerBeneficiallyInterestedInTrust
  deriving DecidableEq, Repr

/-- Typed case facts for `ita-anti-avoidance` predicates. -/
structure ItaAaCase where
  facts : List ItaAaFact := []
  days : Nat := 0
  years : Nat := 0
  ageYears : Nat := 0
  incomeDerivedAt : Nat := 0
  propertyUsedAt : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition predicates for `ita-anti-avoidance`. -/
inductive ItaAaCond where
  | fact : ItaAaFact → ItaAaCond
  | daysLe : Nat → ItaAaCond
  | yearsLt : Nat → ItaAaCond
  | ageLt : Nat → ItaAaCond
  | incomeDerivedAfterUseTime : ItaAaCond
  | and : ItaAaCond → ItaAaCond → ItaAaCond
  | or : ItaAaCond → ItaAaCond → ItaAaCond
  | not : ItaAaCond → ItaAaCond
  deriving DecidableEq, Repr

/-- Evaluate an `ItaAaCond` predicate against an `ItaAaCase`. -/
def evalItaAaCond (c : ItaAaCase) : ItaAaCond → Bool
  | .fact f => c.facts.contains f
  | .daysLe n => c.days ≤ n
  | .yearsLt n => c.years < n
  | .ageLt n => c.ageYears < n
  | .incomeDerivedAfterUseTime => c.propertyUsedAt < c.incomeDerivedAt
  | .and a b => evalItaAaCond c a && evalItaAaCond c b
  | .or a b => evalItaAaCond c a || evalItaAaCond c b
  | .not a => !evalItaAaCond c a
/-- Atomic statutory facts for `ita-partnerships-trusts` (Income Tax Act,
    `I-3.3`, Subdivision J Partnerships & Subdivision K Trusts, ss. 96-108). -/
inductive ItaPtFact where
  | taxpayerIsPartner
  | taxpayerCeasedToBePartnerInFiscalPeriod
  | principalActivityBusinessInCanada
  | membersAgreedToAllocateShare
  | retiringPartnerOfThisPartnership
  | retiringPartnerOfPredecessorWithAllocationAgreement
  | recipientIsRetiringPartnerSpouseEstateHeirsOrS96_1_3Person
  | isSiftPartnershipLiableUnderPartIX1
  | hasS96_1_1IncomeShareRight
  | disposesOfRightInTaxationYear
  | amountIncludedUnderS96_1_1OrS96_1_2
  | hasS96_1_1RightAtDeath
  | partnershipCarriesOnBusinessInCanada
  | deemedMemberUnderS96_1_1a
  | fiscalPeriodEndsInTaxationYear
  | fractionCCannotBeDetermined
  | fiscalPeriodEndedBeforeOrIncludes2000TransitionDates
  | periodEndedOrBeganBefore20000228
  | periodBeganIn20000228To20001017
  | deemedFractionIsThreeFourths
  | deemedFractionIsTwoThirds
  | deemedFractionIsOneHalf
  | individualTransferredOrLentPropertyToPerson
  | propertyOrSubstitutedPropertyIsPartnershipInterest
  | personWasSpecifiedMemberInFiscalPeriod
  | isLimitedPartnerInYear
  | taxpayerIsPartnership
  | lossFromNonFarmingBusinessOrProperty
  | isLimitedPartnerAtParticularTime
  | acquiredInterestFromNonPartnershipTransferor
  | isExemptPartnershipInterestS96_2_5
  | appliesAtTimeOrWithin3YearsAfter
  | liabilityLimitedByGoverningLaw
  | llpShieldOnlyForOthersFault
  | entitledToS96_2_2dBenefit
  | existenceReasonLimitingLiabilityNotEffectiveBusiness
  | dispositionArrangementToAvoidS96_2_4
  | isPrescribedPartnershipInterest
  | activeBusinessOrRentalSinceBefore19860226
  | substantialPost19860225CapitalOrDebtIncrease
  | meetsS96_2_5SafeHarbourAToC
  | amountOwingRepaid
  | partOfSeriesOfLoansAndRepayments
  | taxpayerContributedCapitalToPartnership
  | partnershipOrNonArmsLengthMakesLoanOrRepaysCapital
  | isEnumeratedPartnershipElectionS96_3
  | executedOnBehalfOfAllFiscalPeriodMembers
  | taxpayerHasAuthorityToActForPartnership
  | isS97_2OrS98_3Election
  | madeByS96_4Deadline
  | madeInPrescribedForm
  | penaltyEstimatePaidWhenMade
  | ministerConsidersJustAndEquitable
  | isAmendmentOfS97_2Election
  | isLateOrAmendedS97_2ElectionUnderS96_5Or5_1
  | isLateS98_3ElectionUnderS96_5Or5_1
  | penaltyAssessedUnderS96_7
  | canadianResidentBecomesPartnerOrMemberBecomesResident
  | noMemberResidentInCanadaImmediatelyBefore
  | mainReasonPartnerResidentInCanadaIsAvoidS96_8
  | upperTierPartnershipIsMemberOfLowerTierPartnership
  | transferorIsPartnerImmediatelyAfter
  | isCapitalOrResourcePropertyOrInventory
  | isExcludedS10_1EligibleDerivative
  | isCanadianPartnershipImmediatelyAfter
  | allMembersJointlyElectTimelyS96_4
  | validS97_2ElectionApplies
  | seriesIncludesControlAcqWindUpAnd88_1dBump
  | dispositionAfterSubsidiaryControlAcquisition
  | propertyIs88_1dClauseAToCOrHoldingPartnership
  | subsidiaryIsOrHoldsInterestInTaxpayer
  | isDepreciableProperty
  | capitalCostExceedsProceedsOfDisposition
  | transferorIsIndividual
  | costIncludedInS8_1rOrSToolDeduction
  | partnershipWouldCeaseToExist
  | allPropertyNotYetDistributed
  | partnershipContinuedUnderS98_1
  | atEndOfPartnershipFiscalPeriod
  | s53_2DeductionsExceedCostPlusS53_1Additions
  | acquiringTaxpayerWasPartnerImmediatelyBefore
  | canadianPartnershipCeasesToExist
  | allPropertyDistributedToFormerMembersEqually
  | s98_5Applies
  | s85_3Applies
  | isNonDepreciableCapitalProperty
  | s98_3RolloverApplies
  | s98_5RolloverApplies
  | singleFormerMemberCarriesOnBusinessAlone
  | proprietorContinuesUsingReceivedPartnershipProperty
  | allPropertyTransferredToSuccessorCanadianPartnership
  | newPartnershipOnlyHasPredecessorMembers
  | isRightOtherThanS96_1_1IncomeShare
  | holdsResidualInterestUnderS98_1
  | originalPartnershipCeasedOrWouldHaveButForS98_1
  | taxpayerHeldS98_1_1aRightsAtTime
  | otherPartnershipMembersAgreeToSatisfyRights
  | acquisitionByVirtueOfIndividualDeath
  | s98_1AppliedImmediatelyBeforeDeath
  | taxpayerIsIndividual
  | s249_1_4AppliesToPartnership
  | isS99_2Election
  | individualResidentInCanadaAtDeemedEnd
  | individualElectsItarMultiFiscalPeriod
  | taxpayerDisposesOfPartnershipInterest
  | interestAcquiredByS100_1_1aToD
  | s100_1_2DeMinimisApplies
  | s100_1_3CanadianPeExceptionApplies
  | acquirerIsS149TaxExempt
  | acquirerIsNonResident
  | acquirerIsS100_1_1cLookThroughPartnership
  | acquirerIsS100_1_1dLookThroughNonMftTrust
  | acquirerIsDiscretionaryTrust
  | propertyUsedInCanadianPeBeforeAndAfter
  | purposeOfDilutionOrAlterationIsAvoidS100_1
  | sameSeriesIncludesS100_1_1aToDAcquisitionOrAlteration
  | triggeredByS100_1_4
  | interestPassesToNewCorpOnAmalgamationOrMerger
  | predecessorRelatedToNewCorp
  | propertyWasPartnershipInterestBeforeDeath
  | taxpayerIsOrBecomesPartner
  | partnershipHoldsCorporateShareDirectlyOrIndirectly
  | previouslyDisposedInterestOrAcquiredS100_3Right
  | paymentMadeAfterPriorDispositionOrAcquisition
  | amountWouldBeS53_1eIvContribution
  | paidPursuantToLegalObligation
  | partnerAtEndOfFarmlandDispositionYear
  | lossNotDeductibleUnderS31
  | lossNotDeductedInThatOrPrecedingYear
  | withinS101cAndDCaps
  | membersAgreedToShareInSpecifiedProportion
  | principalReasonIsTaxReductionOrPostponement
  | nonArmsLengthPartnersAgreedToShare
  | agreedShareIsNotReasonable
  | trustOrEstateReferenceApplies
  | isBareTrustAgentForAllBeneficiaries
  | isExceptionProvisionForBareTrust
  | isS108_1ParaAToE1Trust
  | beneficiallyInterestedSolelyViaS104_1_1aToE
  | isTrustForS104_4
  | isNonExemptNonDepreciableCapPropOrInventoryLand
  | isPost1971SpousalOrClpTrust
  | isAlterEgoTrustPost1999
  | electedOutOfAlterEgoInFirstReturn
  | isJointSpousalOrClpTrustPost1999
  | isQualifyingPre1972SpousalTrust
  | isLiabilityFinancedCapitalDistToAvoidDeathTax
  | isPreEmigrationS73_1TransferAndCeasedResidence
  | isS73Or107_4IndividualNoChangeBeneficialTransfer
  | is21YearDeemedDispositionDay
  | isS104_4DeemedDispositionDay
  | isNonExemptDepreciablePropertyOfTrust
  | trustHoldsNisaFundNo2UnderS70_6_1b
  | spouseOrClpDiesOnDay
  | trustOwnsNonExemptResourceProperty
  | qualifyingPropertyTransferredTrustToTrustUnder107_2Or107_4Or248_1f
  | isExemptMatchingCategoryTrustTransferWhileAlive
  | isSpecializedTrustS104_6aToA4
  | beneficiaryIsDesignatedBeneficiaryS210_3
  | trustResidentInCanadaThroughoutYear
  | trustDeemedResidentUnderS94_3
  | isPartXIIIAmountPayableToNonResidentBeneficiary
  | treatyLimitationEstablishedToMinister
  | isEstateArisingOnIndividualDeath
  | paymentIsGiftDeductedUnderS118_1
  | isPersonalTrust
  | mainPurposePropertyPctExceedsIncomePct
  | acquiredRightToTrustInterestOrProperty
  | mainPurposeOfAcquisitionAvoidS104_7_1
  | disposesRightNotByExerciseOrDisposesInterestOrProp
  | hasS104_14PreferredBeneficiaryDesignations
  | isNonParaAS108_1TrustWithAmountPayable
  | isEbpTrustEmployerBeneficiaryPaidInYear
  | trustNotExemptUnderS149_1ThroughoutYear
  | designatedInTrustPartIReturn
  | withinS104_13_1Limit
  | withinS104_13_2Limit
  | isS104_13_1Or13_2Designation
  | deathIsMeasuringDeathUnderS104_4aA1OrA4
  | trustAndPreferredBeneficiaryJointlyElect
  | withinS104_15AllocableAmount
  | isSpousalOrAlterEgoOrJointTrustWithMeasuringAlive
  | preferredBeneficiaryIsMeasuringBeneficiary
  | interestSolelyContingentOnCapitalBeneficiaryDeath
  | siftTrustHasNonDeductibleDistributionsAmount
  | amountBecamePayableToBeneficiaryInYear
  | incomeNotPayableInYear
  | rightVestedNonDiscretionarily
  | hasFutureConditionOtherThanSurvivalToMaxAge
  | taxpayerIsBeneficiaryInTrustYear
  | reasonablyPartOfBeneficiaryTrustIncome
  | withinTotalTaxableCanadianDividendsReceived
  | nonTaxableDividendFromCanadianCorp
  | beneficiaryResidentInCanada
  | trustIsMutualFundTrustThroughoutYear
  | withinNetTaxableCapitalGains
  | filedReturnFor19940222Year
  | solelyDueToS110_6_25To27ElectionOrRevocation
  | filedWithAmendedReturnAtSameTime
  | s104_21_01ActionAffectsS104_21_2
  | makesAndFilesMatchingS104_21_2Action
  | actionUnderS104_21Or21_2PerS104_21_01
  | isPersonalOrS7_2Trust
  | trustDesignatesUnderS104_21
  | deemedQffpGainUnderS104_21_2bIiA
  | trustCompliesWithS104_21_22
  | deemedQsbcGainUnderS104_21_2bIiB
  | trustCompliesWithS104_21_24
  | excludedAlreadyInS104_21_21Qffp
  | trustComputesNetTaxableCapitalGains
  | withinTrustForeignSourceIncome
  | beneficiaryHasS104_22ForeignSourceDesignation
  | trustIsGraduatedRateEstate
  | amountPaidInYearToBeneficiary
  | beneficiaryEntitledToEnforcePaymentInYear
  | trustResidentInCanada
  | greReceivesPensionOrForeignRetirementBenefit
  | designatedSolelyToThisBeneficiaryInReturn
  | beneficiaryIsSpouseOrClp
  | beneficiaryIsInfirmDependantChildOrGrandchild
  | beneficiaryIsChildOrGrandchild
  | benefitWouldBeS60jAmountForBeneficiary
  | greReceivesNonPeriodicDpspDeathLumpSum
  | deceasedWasParticipatingEmployerEmployee
  | includedInTrustIncomeUnderS147_10AndDesignated
  | greReceivesDeathBenefitInRecognitionOfService
  | amountDeemedPaidUnderS210_2_3
  | receivedBenefitFromOrUnderTrust
  | valueOtherwiseRequiredInIncome
  | valueDeductedUnderS53_2h
  | trustPaidOutOfIncomeForPropertyUpkeepOrTaxes
  | propertyRequiredMaintainedForBeneficiaryUse
  | incomeInterestAmountIncludedUnderS106_2Or104_13
  | deductedUnderS112_1Or138_6
  | acquiredFromImmediatePriorBeneficiary
  | nonNilCostUnderS128_1_1cOr4c
  | taxpayerDisposesOfIncomeInterest
  | trustDistributesPropertyToBeneficiary
  | inSatisfactionOfIncomeInterest
  | isPersonalOrPrescribedTrust
  | disposesOfCapitalInterestForGain
  | interestEverAcquiredForConsideration
  | trustIsNonResidentAtDisposition
  | taxpayerIsMutualFundTrust
  | disposesOfCapitalInterest
  | hasRelevantPriorS104_19Or20Dividends
  | partnerIsPartnershipOrMft
  | capitalInterestIsCapitalProperty
  | elected1994S110_6_19OnInterestAndTrustDidNot
  | nonNilCostUnderPre1993S48Or111_4eOr128_1
  | s10InventoryValuationOfCapitalInterest
  | isSiftTrustWindUpEvent
  | distributionInSatisfactionOfCapitalInterest
  | s107_2RolloverApplies
  | trustElectsInPrescribedFormS107_2_001
  | propertyIsTaxableCanadianProperty
  | propertyIsCanadianPeBusinessCapPropOrInventory
  | beneficiaryElectsInPrescribedFormS107_2_002
  | qualifiesAsPersonalTrustPrincipalResidence
  | trustElectsInReturnS107_2_01
  | s107_3_1Or88_1Or132_2Applies
  | makesS107_2_1DistributionsInYear
  | electsInPrescribedFormS107_2_11
  | isCanadianDollarCashDistribution
  | s107_2_11ElectionMadePost20001220Pre2003
  | beneficiaryProceedsDeterminedUnderS107_2_1e
  | fromS39_1FlowThroughEntityTrust
  | propertyIsMoney
  | timelyPrescribedElectionS107_2_2
  | s88_1Applies
  | isSingleClassShareOfTaxableCanadianCorp
  | trustIsSiftWindUpEntity
  | triggeredByS107_3
  | isPara104_4aTrust
  | recipientIsMeasuringBeneficiary
  | distributionOnOrBeforeDeathReacquisitionOrCessation
  | propertyIsExcludedProperty
  | s75_2Or94_8_2AttributionAppliedWithoutFmvDisp
  | recipientIsContributorOrS73_1Eligible
  | contributorInExistenceAtDistribution
  | pre20021221S107_4QualifyingDispByCorpOrPartnership
  | beneficiaryIsThatCorpOrPartnership
  | recipientIsNonResidentOrNonCanadianPartnership
  | isNroSharesOrS128_1_4bProperty
  | s107_2DisappliedSolelyByS107_5OnTcp
  | vendorWouldOtherwiseHaveLoss
  | lossAccruedWhileHeldByTrust
  | neitherVendorNorAffiliatedHeldCapitalInterest
  | isElhtEmployeeEbpOrParaA1Trust
  | isRcaTrust
  | isBeneficiaryUnderQet
  | propertyOfQetTransferredForInterest
  | trustCeasesToBeQet
  | trustIsQetDuringTaxationYear
  | transferorIsPersonOrPartnership
  | noChangeInBeneficialOwnership
  | proceedsNotOtherwiseDetermined
  | transfereeTrustResidentInCanada
  | transferorIsTrust
  | noOtherBeneficiaryRightS104_1_1
  | prohibitedNonParaAE1ToParaAE1Transfer
  | partOfProhibitedS107_4_1gSeries
  | prohibitedPost19991217Consideration
  | s73_1AppliesOrWouldApply
  | sameSpecialTrustTypeIfListedS107_4_1j
  | noConsiderationForTrustSplit
  | identicalBeneficiaryValuePerProperty
  | isSameAnnuitantFhsaRrspRrifTransfer
  | isPara107_4_2aTransferWithShareAndMoney
  | substitutesForFractionalShareInterest
  | valueNotExceedingFractionalShareFmv
  | isQualifyingDispositionS107_4_1
  | capitalInterestVestedIndefeasibly
  | interestsOrdinarilyDisposedAtNetAssetFmv
  | computingTrustAccumulatingIncome
  | isBeneficiaryRightUnderTrust
  | isRightToEnforcePayment
  | acquiredPre2000AndDisposedPre200003
  | isIncomeInterestInTrust
  | forS107_3_1Or107_4OrForeignAffiliateTrust
  | assumedDebtApplicableToDistributedProperty
  | distributionConditionalOnDebtAssumption
  | computingEligibleTaxableCapitalGains
  | ownedByTrustAtEndOf2016AndDistributedAfter2016
  | isEligiblePrTrustUnderS54c1Iii1Post2016
  | wouldQualifyAsPrincipalResidenceIgnoringIii1
  | isBeneficiaryRightToIncomeUnderPersonalTrust
  | createdByWillOfPre1972Decedent
  | createdInterVivosPre19710618
  | spouseExclusiveIncomeAndNoOtherUseThroughoutPeriod
  | beneficiaryAtTrustYearEndResidentInCanada
  | isDtcEligibleS118_3
  | isInfirmDependantS118_6
  | pre104_14IncomeLeS118_1_1F
  | isSettlorOrQualifyingFamilyMember
  | isTestamentaryTrust
  | soleCreatorContributedMajorityFmv
  | jointSpouseClpCreatorsContributedMajorityFmv
  | aroseOnAndAsConsequenceOfIndividualDeath
  | disqualifiedUnderS108_1TestamentaryTrustAToD
  | isInterVivosOrTestamentaryTrust
  | isS108_1ParaFToHTrust
  | forS104_4To15Or105To107Context
  | forS104_4To15OnlyContext
  | isQualifyingRenovationExpenditureS118_04Or041Or122_92
  | isDeathYearTaxPaymentUnderS104_13_4bJointElection
  | isInterVivosUnitTrust
  | passiveOrRealEstateUndertakingWithClosedEndTests
  | isPre1994GrandfatheredRealEstateUnitTrust
  | isInterestRateHedgeOnS108_2bIiiDebt
  | isTrustLawIncomeContext
  | trustCreatedByTaxpayer
  | safeHarbourDeathDutiesOrTrustTaxes
  | safeHarbourPrincipalResidenceOccupation
  | beneficiaryIncomeInclusionOrTrustDeductionUnderPartI
  | termsOfTrustVaried
  | acquiredSolelyInSatisfactionOfEnforcePaymentRight
  | allPropertyTransferInterestsAcquiredByOneOrRelatedPersons
  deriving DecidableEq, Repr

/-- Typed case facts for `ita-partnerships-trusts` predicates. -/
structure ItaPtCase where
  facts : List ItaPtFact := []
  dateYmd : Nat := 0
  year : Nat := 0
  months : Nat := 0
  days : Nat := 0
  ageYears : Nat := 0
  survivalAgeYears : Nat := 0
  pct : Nat := 0
  amountCents : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition predicates for `ita-partnerships-trusts`. -/
inductive ItaPtCond where
  | fact : ItaPtFact → ItaPtCond
  | dateGt : Nat → ItaPtCond
  | dateGe : Nat → ItaPtCond
  | yearGt : Nat → ItaPtCond
  | yearLt : Nat → ItaPtCond
  | monthsLe : Nat → ItaPtCond
  | daysLe : Nat → ItaPtCond
  | ageGe : Nat → ItaPtCond
  | ageLt : Nat → ItaPtCond
  | survivalAgeLe : Nat → ItaPtCond
  | pctLe : Nat → ItaPtCond
  | pctGe : Nat → ItaPtCond
  | amountCentsGt : Nat → ItaPtCond
  | amountCentsLe : Nat → ItaPtCond
  | and : ItaPtCond → ItaPtCond → ItaPtCond
  | or : ItaPtCond → ItaPtCond → ItaPtCond
  | not : ItaPtCond → ItaPtCond
  deriving DecidableEq, Repr

/-- Evaluate an `ItaPtCond` predicate against an `ItaPtCase`. -/
def evalItaPtCond (c : ItaPtCase) : ItaPtCond → Bool
  | .fact f => c.facts.contains f
  | .dateGt n => n < c.dateYmd
  | .dateGe n => n ≤ c.dateYmd
  | .yearGt n => n < c.year
  | .yearLt n => c.year < n
  | .monthsLe n => c.months ≤ n
  | .daysLe n => c.days ≤ n
  | .ageGe n => n ≤ c.ageYears
  | .ageLt n => c.ageYears < n
  | .survivalAgeLe n => c.survivalAgeYears ≤ n
  | .pctLe n => c.pct ≤ n
  | .pctGe n => n ≤ c.pct
  | .amountCentsGt n => n < c.amountCents
  | .amountCentsLe n => c.amountCents ≤ n
  | .and a b => evalItaPtCond c a && evalItaPtCond c b
  | .or a b => evalItaPtCond c a || evalItaPtCond c b
  | .not a => !evalItaPtCond c a
/-- Atomic statutory facts for `ita-income-basics` (Income Tax Act, `I-3.3`,
    ss. 3, 5-9, 56, 60, 62, 63, 248). -/
inductive ItaIbFact where
  | relocationForBusinessEmploymentOrFullTimePostSecondary
  | ordinarilyResidedAtOldBeforeAndNewAfter
  | absentFromButResidentInCanada
  | bothOldAndNewResidencesInCanada
  | isQualifyingMovingExpenseAToH
  | isMealsAndLodgingNearResidenceParaC
  | isOldResidenceCarryingCostsParaG
  | oldResidenceVacantUnrentedAndListedForSale
  | isEligibleChild
  | isDtcEligibleS118_3
  | tierIs11000
  | tierIs8000
  | tierIs5000
  | servicesProvidedInCanadaForEligibleChild
  | purposeIsWorkBusinessOrResearch
  | purposeIsQualifyingSchoolProgram
  | providerIsResidentOfCanada
  | providerIsParentOrSupportingPerson
  | providerIsRelatedPersonUnder18
  | providerIsS118DependantOfTaxpayerOrSupporting
  | isExcludedMedicalClothingTransportEducationOrBoardExpense
  | isChildOfTaxpayerOrSpouseClp
  | isDependentChildForSupport
  | childIncomeLeS118_1_1F
  | isDependentWithMentalOrPhysicalInfirmity
  | personOtherThanTaxpayer
  | isParentOfChild
  | isSpouseOrClpOfTaxpayer
  | deductedS118ForChild
  | residedWithTaxpayerDuringYear
  | residedWithTaxpayerAfterYearEnd
  | computingPartIIncomeUnderS3
  | benefitReceivedOrEnjoyedInYear
  | inCourseOfOrByVirtueOfEmployment
  | derivedFromExceptedEmployerPlanOrCarveOut
  | receivedAsAllowanceInYear
  | isExceptedAllowanceS6_1bItoIx
  | autoMadeAvailableByEmployerForEmployment
  | employerContributedToGroupSicknessOrAccidentPlan
  | attributableToPara6_1fTaxableBenefits
  | periodicLossOfEmploymentIncomePaymentReceived
  | fromListedEmployerContributedInsurancePlan
  | receivedOutOfOrOnDispositionOfEbp
  | isExcludedEbpPortionS6_1gItoIv
  | receivedBenefitUnderSalaryDeferralArrangement
  | receivedByOrFromSdaTrust
  | receivedAwardOrReimbursementForS8_1Amount
  | otherwiseIncludedOrCountedInS8_1Claim
  | s6_1eStandbyChargeDetermined
  | employerPaysNonEmploymentAutoOperatingCosts
  | autoOperatingCostsRepaidToPayor
  | isAutoOperatingBenefitInCourseOfEmployment
  | s6_1kAppliesOrWouldApplyButForRepayment
  | lifeInsuredUnderGroupTermLifePolicyInYear
  | receivedBoardLodgingOrTransportAtSpecialOrRemoteSite
  | meetsS6_6SpecialOrRemoteSiteConditions
  | qualifyingPersonAgreedToSellOrIssueSecuritiesToEmployee
  | employeeAcquiredSecuritiesUnderAgreement
  | agreementMadeByCcpc
  | shareOfCcpcOrNonArmsLengthCcpc
  | employeeAtArmsLengthImmediatelyAfterAgreement
  | benefitNotReceivedByVirtueOfEmployment
  | holdsQualifyingClergyOrderOrMinisterRole
  | employedSellingPropertyOrNegotiatingContracts
  | requiredByContractToPayOwnExpenses
  | ordinarilyRequiredDutiesAwayFromEmployerPlace
  | remuneratedByCommissionsOrSalesVolume
  | receivedNonTaxableTravelAllowanceS6_1bV
  | requiredByContractToPayTravelExpenses
  | isMotorVehicleExpense
  | receivedNonTaxableTravelAllowanceS6_1bVToVii
  | claimsDeductionUnderS8_1eFOrG
  | requiredByContractToPayMotorVehicleExpenses
  | receivedNonTaxableMotorVehicleAllowanceS6_1b
  | claimsDeductionUnderS8_1f
  | paidOrIncludedQualifyingS8_1iDuesOrExpenses
  | reimbursedOrEntitledToReimbursement
  | deductionAllowedUnderS8_1fHOrH1
  | interestOnVehicleOrAircraftUsedInDuties
  | employedAsTradespersonInYear
  | isEligibleTradespersonS8_14
  | isDeductionUnderS8_1cFHh1OrIiiIii
  | employerConfirmedInPrescribedForm
  | confirmationFiledWithReturn
  | expenseForHomeWorkSpace
  | workSpaceIsPrincipalPlaceOfDuties
  | workSpaceUsedExclusivelyForEmployment
  | workSpaceUsedRegularlyForMeetingCustomers
  | receivedListedPensionOrRetiringAllowanceS56_1a
  | supportAmountReceivedWhileLivingSeparateAndApart
  | receivedAnnuityPaymentInYear
  | isExcludedAnnuityS56_1d
  | receivedScholarshipFellowshipBursaryOrQualifyingPrize
  | isExcludedS56_1qBusinessEmploymentOrPrescribedPrize
  | receivedResearchGrantInYear
  | isMeansNeedsOrIncomeTestedSocialAssistance
  | receivedByTaxpayerInYear
  | residedWithSpouseOrClpWhenReceived
  | taxpayerIncomeLtSpouseIncome
  | receivedBySpouseOrClpInYear
  | spouseIncomeLtTaxpayerIncome
  | otherwiseRequiredIncludedInIncome
  | receivedRcaAmountInRespectOfEmployment
  | requiredIncludedInOtherPersonIncomeS12_1n3
  | transferredRightToNonArmsLengthBeforeYearEnd
  | amountWouldOtherwiseBeIncludedInIncome
  | isCppOrProvincialPensionAssignment
  | relatesToCanadianResidencePeriod
  | incomeIsFromProperty
  | alsoTransferredOrAssignedProperty
  | isUccbBenefitPaidUnderS4
  | hasCohabitingSpouseOrClpAtYearEnd
  | madeS56_6_1Designation
  | spouseIncomeGeTaxpayerIncome
  | spouseIncomeGtTaxpayerIncome
  | designatedToTaxpayerUnderS56_6_1
  | annuityPaymentIncludedUnderS56_1d
  | supportAmountPaidWhileLivingSeparateAndApart
  | isNonRppForeignServicePensionIncludedS56_1aI
  | isEligibleAmountUnderS60_01Or104_27Or147_10_2d
  | designatedInReturnForYear
  | paidToRppRrspOrRrif
  | withinLongerMinisterAcceptedPeriod
  | paidQualifyingRrspOrListedS60lAmount
  | paidListedBenefitRepaymentS60nInYear
  | includedInIncomeAndNotDeductedInTaxableIncome
  | repaymentUnderEiPartVIIOrCrbaS8
  | eiPartVIIRepaymentPayableByApril30FollowingYear
  | deductibleForPrecedingTaxationYear
  | paidMovingExpensesForEligibleRelocation
  | paidOnTaxpayersBehalfForEmployment
  | reimbursementsAndAllowancesIncludedInIncome
  | prescribedFormFiledWithReturn
  | isExcludedSeparateReturnS70_2Or104_23Or128_2eOr150_4
  | isChildCareExpenseForEligibleChildInYear
  | includedInOtherIndividualS63_1Deduction
  | entitledToNonTaxableReimbursementOrAssistance
  | provenByPayeeReceiptsWithIndividualSin
  | taxpayerIncomeGtSupportingPersonIncome
  | hasSupportingPersonForYear
  | residesInCanadaNearUsBoundary
  | servicesCloserByAccessibleRouteThanInCanada
  | isBoardingSchoolOrCampOutsideCanada
  deriving DecidableEq, Repr

/-- Typed case facts for `ita-income-basics` predicates. -/
structure ItaIbCase where
  facts : List ItaIbFact := []
  distanceReductionKm : Nat := 0
  days : Nat := 0
  ageYears : Nat := 0
  programWeeks : Nat := 0
  programHoursPerWeek : Nat := 0
  programHoursPerMonth : Nat := 0
  yyyymm : Nat := 0
  year : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition predicates for `ita-income-basics`. -/
inductive ItaIbCond where
  | fact : ItaIbFact → ItaIbCond
  | distanceReductionKmGe : Nat → ItaIbCond
  | daysLe : Nat → ItaIbCond
  | ageLt : Nat → ItaIbCond
  | programWeeksGe : Nat → ItaIbCond
  | programHoursPerWeekGe : Nat → ItaIbCond
  | programHoursPerMonthGe : Nat → ItaIbCond
  | yyyymmGe : Nat → ItaIbCond
  | yearGt : Nat → ItaIbCond
  | and : ItaIbCond → ItaIbCond → ItaIbCond
  | or : ItaIbCond → ItaIbCond → ItaIbCond
  | not : ItaIbCond → ItaIbCond
  deriving DecidableEq, Repr

/-- Evaluate an `ItaIbCond` predicate against an `ItaIbCase`. -/
def evalItaIbCond (c : ItaIbCase) : ItaIbCond → Bool
  | .fact f => c.facts.contains f
  | .distanceReductionKmGe n => n ≤ c.distanceReductionKm
  | .daysLe n => c.days ≤ n
  | .ageLt n => c.ageYears < n
  | .programWeeksGe n => n ≤ c.programWeeks
  | .programHoursPerWeekGe n => n ≤ c.programHoursPerWeek
  | .programHoursPerMonthGe n => n ≤ c.programHoursPerMonth
  | .yyyymmGe n => n ≤ c.yyyymm
  | .yearGt n => n < c.year
  | .and a b => evalItaIbCond c a && evalItaIbCond c b
  | .or a b => evalItaIbCond c a || evalItaIbCond c b
  | .not a => !evalItaIbCond c a
/-- Atomic statutory facts for `ita-dividends-integration` (Income Tax Act,
    `I-3.3`, ss. 82, 83, 89, 112, 121, 129, 184, 185.1, 186-187, 248). -/
inductive ItaDivFact where
  | computingAdjustedTaxableIncome
  | corporationIsPrivateCorpPost1971Period
  | paraCAntiAvoidanceApplies
  | isCcpcOrDepositInsuranceCorp
  | isTaxableCanadianCorp
  | isResidentInCanada
  | wasNonCcpcNonDicResidentInPrecedingYear
  | formedByS87_1Amalgamation
  | predecessorWasCcpcOrDicInLastYear
  | s88_1WindingUpIntoCcpcOrDicParent
  | subsidiaryWasCcpcOrDicInLastYear
  | wasCcpcOrDicInPrecedingYear
  | formedByAmalgamationWithTaxableCanadianCorp
  | predecessorWasCcpcOrDicThroughoutLastYear
  | substantiallyAllSubsidiaryAssetsDistributedOnWindingUp
  | receivedNonEligibleTaxableDividendFromCanadianCorp
  | excludedUnderS82_1cDOrE
  | receivedEligibleDividendFromCanadianCorp
  | taxpayerIsIndividual
  | isRegisteredCharityTrust
  | spousalCreditReducedBySpouseDividends
  | taxpayerElectsS82_3InReturn
  | hasS82_1bINonEligibleGrossUp
  | hasS82_1bIiEligibleGrossUp
  | s83_2DividendPaidToIndividual
  | allOrSubstAllCdaFreeOfS83_2_2TaintedAmounts
  | s83_2DividendPaidToRelatedCorpNotViaS251_5b
  | allOrSubstAllCdaFreeOfS83_2_4TaintedAmounts
  | lateS83_3aCapitalDividendElection
  | penaltyAssessedUnderS83_5
  | electedOnFullDividendUnderS83_2Or130_1_4Or131_1
  | originalDividendExceedsDeemedCapitalDividend
  | s184_3ElectionWithAllShareholderConcurrence
  | madeExcessiveEligibleDividendDesignation
  | s185_1_2ElectionWithAllShareholderConcurrence
  | corpReceivesDividendFromNonResidentNonFaS2_3
  | payerCarriedOnCanadianPeBusinessSince19710618
  | shareIssuedAfter8pmEdt19870618
  | guarantorSfiObligatedUnderGuaranteeAgreement
  | guaranteeGivenInShareIssuanceSeries
  | dividendReceivedOnShareOfCorpCapitalStock
  | dividendRentalArrangementOfParticularCorpInRespectOfShare
  | dividendRentalArrangementOfPartnershipOfWhichParticularCorpIsDirectOrIndirectMemberInRespectOfShare
  | dividendRentalArrangementOfTrustUnderWhichParticularCorpIsBeneficiaryInRespectOfShare
  | isNonExemptSubjectShare
  | securedLossReductionUndertakingApplies
  | issuerAcquiredInvestorObligationOrRevertibleRightInSeries
  | taxpayerIsNonTrustIndividual
  | shareIsCapitalPropertyNotPartnershipProperty
  | taxpayerIsCorporation
  | taxpayerIsTrust
  | taxpayerIsMutualFundTrust
  | shareIsCapitalPropertyOfTrust
  | trustAcquiredShareUnderS104_4
  | shareIsNonCapitalProperty
  | s112_5Or5_1Applies
  | paidTaxableDividendsWhilePrivateOrS186_5
  | interestPaidOrAppliedUnderS129_2_1
  | dividendRefundSubsequentlyDeterminedLower
  | lastBecamePrivateOnOrBefore19811112
  | privateNonCcpcThroughoutYear
  | includesQualifyingPre19811113PropertyIncome
  | computingErdtohAtYearEnd
  | computingForeignInvestmentIncome
  | computingNerdtohAtYearEnd
  | allThreeS129_4_1ConditionsMet
  | isPrivateOrSubjectCorpInYear
  | partIV1TaxPayableOnAssessableDividend
  | previouslyNonResidentControlledPrivateCorpInAnyManner
  | becomesCcpcAtParticularTime
  | becameCcpcByShareholderResidenceChange
  | ceasesToBePartITaxExempt
  | predecessorWasNonCcpcNonDicInPreAmalgamationYear
  | filedS89_11ElectionInPrescribedForm
  | filedOnOrBeforeFilingDueDateForYear
  | hasS89_11Election
  | filedS89_12RevocationNoticeInPrescribedFormOnOrBeforeFilingDueDate
  | previouslyRevokedS89_11ElectionUnderS89_12
  | ministerConsentedInWritingToSubsequentS89_11Or12
  | corporationCompliedWithMinisterialConditions
  | corporationPaysDividendAtParticularTime
  | notifiedEachRecipientInWritingAtPaymentTime
  | ministerConsidersJustAndEquitable
  | s89_14DesignationMadeBefore3YearsAfterRequiredDay
  | consequenceOfS129_4ErdtohSubparaAiii
  | s89_14DesignationMadeBefore6YearsAfterRequiredDay
  | receivedTaxableDividendFromResidentCorp
  | receivedUnderTaxpayerDividendRentalArrangement
  | receivedTaxableDividendFromNonTccResidentCorp
  | excludedUnderS82_1cOrD
  | receivedTaxableDividendOnTccShare
  | reasonablyIncludedInIncomeOfYearEndNonResidentBeneficiary
  | shareAcquiredBeforeDividendTimeAndAfterApril1989
  | qualifyingDividendPaidByPublicCorpOnTaxDeferredPrefShares
  | taxDeferredPrefShareSeriesOutstandingOn19770331
  | dividendPayableByPrivateCorpToShareClass
  | electedFullDividendInPrescribedMannerFormTimely
  | electedUnderS83_2OnDividendPaidOnCorpShare
  | purposeWasToDistributeS89_1CdaParaDLifeInsuranceAmount
  | s83_1Or2WouldApplyButForLateElection
  | lateS83_3ElectionMadeInPrescribedMannerForm
  | estimatedPenaltyPaidWhenLateElectionMade
  | directorsOrAdministratorsAuthorizedBeforeElection
  | relatesToS83_3LateElection
  | writtenRequestServedPersonallyOrByRegisteredMail
  | taxpayerDidNotComplyWithin90DaysOfService
  | wouldOwePartIIITaxOnS184_2Excess
  | electedPrescribedMannerWithin90DaysOfAssessmentNotice
  | concurrenceOfCorpAndAllKnownAddressEntitledShareholders
  | electedOnOrBefore30MonthsAfterOriginalDividendPayable
  | allS184_3DeemedRecipientsPartITaxExemptAtTime
  | eeddDescribedInS185_1_1b
  | electedPrescribedMannerWithin90DaysOfPartIII1Notice
  | electedOnOrBefore30MonthsAfterOriginalDividendPaid
  | allS185_1_2DeemedRecipientsPartITaxExemptAtTime
  | corpReceivesTaxableDividendInYear
  | payerIsTaxableCanadianCorp
  | payerIsResidentCorpControlledByRecipient
  | payerIsNroOrPartITaxExemptCorp
  | isFinancialInstitutionAtAnyTimeInYear
  | shareIsOrWouldBeMarkToMarketPropertyForYear
  | recipientIsInsuranceCorpInYear
  | shareHeldForOrdinaryCourseInsuranceContract
  | shareIsS112_2_02TrackingShare
  | deemedReceivedViaMftS104_19OnOrdinaryCourseInsuranceUnit
  | dividendIdentifiedInPartIReturnForYear
  | recipientIsSpecifiedFinancialInstitution
  | shareIsTermPreferredShareAtReceipt
  | shareNotAcquiredInOrdinaryCourseOfBusiness
  | rfiDividendFromMfcOrIcAfterS131_10Election
  | shareIsS248_1TermPreferredParaE
  | shareIsGrandfatheredPre19871216OrPrescribed
  | listedPost19871215ShareGuaranteedByIssuerOrRelated
  | moreThan10PctGuaranteedDividendsPaidToCorpOrSpecified
  | guaranteeNotGivenInOrdinaryCourseOfGuarantorBusiness
  | issuerRelatedAtPaymentToBothCorpAndGuarantor
  | dividendReceivedOnShare
  | shareIssuedOrAcquiredInSeriesEnablingCorpInvestmentIncome
  | singleYearTaxLowerThanIfInvestmentIncomeSoleIncomeNoS127_5Or127_2
  | dividendIsQualifiedDividend
  | taxpayerAndNonArmsLengthOwnedLe5PctOfAnyClassAtReceipt
  | taxpayerOwnedShare365DaysBeforeDisposition
  | partnershipTaxpayerAndNonArmsLengthHeldLe5PctAtReceipt
  | partnershipHeldShare365DaysBeforeDisposition
  | taxableDividendDesignatedUnderS104_19ToPartnershipOrTrust
  | trustEstablishesDividendReceivedByNonTrustIndividual
  | trustOwnedShare365DaysBeforeDisposition
  | designatedUnderS104_19Or20ToBeneficiary
  | trustBeneficiaryAndBeneficiaryNalOwnedLe5PctAtReceipt
  | trustAndTrustNalOwnedLe5PctAtReceipt
  | qualifiedTaxableDividendDesignatedUnderS104_19ToCorpPartnershipOrTrust
  | shareholderAndNonArmsLengthHeldLe5PctAtReceipt
  | shareholderHeldShare365DaysEndingAtS112_4_1Time
  | isFinancialInstitutionInYear
  | shareIsMarkToMarketPropertyForYear
  | receivedDividendWhenHoldingGt5PctWithNal
  | receivedDividendUnderS84_3
  | actualShareDisposition
  | taxpayerHeldShare365DaysBeforeDisposition
  | taxYearBeginsAfterOctober1994
  | determiningCostOnDeemedReacquisitionAfterDeemedDisposition
  | s112_5_2AppliesToDisposition
  | dispositionUnderS142_5_2InYearIncluding19941031
  | dispositionUnderS142_6_1bAfter19941030
  | propertyOwnedInRespectOfSyntheticDispositionArrangement
  | ownedProperty365DaysBeforeSyntheticDispositionPeriod
  | forPurposeOfS112_5_21b
  | dividendOnS112_5_2ParaB_aShare
  | receivedDuringSyntheticDispositionPeriod
  | partnershipInterestIsNonCapitalProperty
  | partnershipRealizedCorporateShareLossInCurrentOrPriorPeriod
  | lossNotPreviouslyReducedPartnershipInterestCost
  | transfereeAcquiresPartnershipInterestFromTransferor
  | transferorHadS112_11CostDeductionNotSubjectToS112_3_1
  | writtenApplicationMadeWithinS152_4Or4_31Period
  | shareholderControlledCorpUnderS186_2AtDividendTime
  | controllingShareholderWasBankruptInCorpTaxYear
  | entitledToS129_1DividendRefund
  | liableOrAboutToBecomeLiableUnderAct
  | dividendRefundPaidOrAppliedToLiability
  | hasPartIVTaxPayableForYear
  | claimedLossesUnderS186_1cOrD
  | wouldHaveBothErdtohParaAAndNerdtohParaBAbsentS186_1cOrD
  | corporationInFirstTaxYearToWhichS129_4ErdtohApplies
  | ccpcThroughoutS129_5FirstAndPrecedingTaxYears
  | s89_11ElectionAppliesInS129_5TaxYearOrPrecedingYear
  | isPredecessorCorpInS87_1Amalgamation
  | hasRdtohAtEndOfS87_2aYear
  | newCorpFirstYearSubjectToS129_4Erdtoh
  | associatedInTaxationYearCommencingAfter1972
  | amountWouldOtherwiseBeCanadianPropertyIncome
  | corpWasBankruptAtAnyTimeInYear
  | corpWasEnumeratedFinancialOrPrescribedInstitutionThroughoutYear
  | liableForPartIVTaxOnDividendReceivedInYear
  | liableForPartIVTax
  | failedToPayPartIVTaxByRequiredDay
  deriving DecidableEq, Repr

/-- Typed case facts for `ita-dividends-integration` predicates. -/
structure ItaDivCase where
  facts : List ItaDivFact := []
  year : Nat := 0
  dateYmd : Nat := 0
  yearsAfterYearEnd : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition predicates for `ita-dividends-integration`. -/
inductive ItaDivCond where
  | fact : ItaDivFact → ItaDivCond
  | yearGe : Nat → ItaDivCond
  | yearGt : Nat → ItaDivCond
  | dateGt : Nat → ItaDivCond
  | yearsAfterYearEndLe : Nat → ItaDivCond
  | and : ItaDivCond → ItaDivCond → ItaDivCond
  | or : ItaDivCond → ItaDivCond → ItaDivCond
  | not : ItaDivCond → ItaDivCond
  deriving DecidableEq, Repr

/-- Evaluate an `ItaDivCond` predicate against an `ItaDivCase`. -/
def evalItaDivCond (c : ItaDivCase) : ItaDivCond → Bool
  | .fact f => c.facts.contains f
  | .yearGe n => n ≤ c.year
  | .yearGt n => n < c.year
  | .dateGt n => n < c.dateYmd
  | .yearsAfterYearEndLe n => c.yearsAfterYearEnd ≤ n
  | .and a b => evalItaDivCond c a && evalItaDivCond c b
  | .or a b => evalItaDivCond c a || evalItaDivCond c b
  | .not a => !evalItaDivCond c a
/-- Atomic factual predicates for Excise Tax Act (E-15) block `eta-registration-filing`. -/
inductive EtaRfFact where
  | acquiredForUseOrSupplyPrimarilyInCommercialActivities
  | agreedToSupplyCanadianPerformedServices
  | agreedToSupplyIppForCanadianUseOrCanadianPropertyOrService
  | allKnownRequiredReturnsUnderSevenListedActsFiled
  | allPreAppointmentReturnsFiledAndAmountsRemittedOnOrBeforeFiling
  | amountPreviouslyClaimedOrIncludedInPrecedingPeriod
  | amountPreviouslyIncludedInPrecedingFiscalYear
  | applicationMadeUnderS240_1_4bToAddSlfiToGroup
  | appliedForRegistrationUnderSubdivD
  | appliesForPartIXRegistration
  | appliesToMinisterForRegistration
  | appliesToRegisterPrescribedS240_1_3SlfiGroup
  | baseYearDaysPositive
  | becomesMemberOfExistingGroupRegisteredUnderSubdivD
  | becomesMemberOfExistingGroupRequiredToBeRegistered
  | becomesRegistrantOnParticularDay
  | becomesSlfiDuringPeriodEndingInFiscalYear
  | biaTrusteeAppointedForBankruptRegistrant
  | carriedOnBusinessInYearForItaPurposes
  | carriesOnBusinessInCanada
  | carriesOnBusinessOutsideCanadaOrdinaryCourse
  | carriesOnTaxiBusiness
  | ceasesAnnualReportingAtStartOfFiscalMonth
  | ceasesToBeRegistrantOnParticularDay
  | claimedOnOrBefore2YrAfterFyReturnDueDate
  | claimedOnOrBefore4YrReturnDueDate
  | claimedOnOrBeforeDueDateOfPaymentPeriodReturn
  | claimedOnOrBeforeEarlierOf2YrAfterChargeFyAnd4YrAfterPeriod
  | claimedS228_2_4InterimNetTaxRefund
  | claimingInReturnWithoutMinisterialDisallowance
  | claimsPartIXNonDivIIIRefundOrRebatePayableAtThatTime
  | computingAnnualThresholdForS245S247S248OrS225_4_1
  | computingNetTaxForReportingPeriod
  | computingQuarterlyThresholdForS245S247OrS248
  | considerationOrValueIncludedInItaCostOrAcb
  | considerationPayableOtherwise
  | considerationPayableUnderAgreement
  | divIITaxPayableOnRealPropertyOrEmissionAllowance
  | endsDayBeforeSameCalendarDayNextMonth
  | endsLastDayOfNextCalendarMonth
  | engagedInCommercialActivityInCanada
  | entersCanadaToMakeTaxableSuppliesOfAdmissions
  | failsToGiveOrMaintainSatisfactorySecurity
  | filesPrescribedCancellationRequest
  | filesPrescribedRequestToExtendRegistrationToAllCanadianActivities
  | filesPrescribedVariationRequestToTaxiOnly
  | filesReturnReportingRequiredRemittanceOrPayment
  | filesS167_11_2ElectionBeforeS167_11_7aDay
  | fiscalMonthIsFirstInFiscalYear
  | groupRegisteredUnderSubdivD
  | hasPermanentEstablishmentInCanada
  | hasSalesTaxHarmonizationAgreement
  | hypotheticalS248ElectionAtYearStartWouldBeEffective
  | interimNetTaxIsNegative
  | interimNetTaxIsPositive
  | interimRefundExceedsCounterfactualS228_3Refund
  | interimReturnFiledBeforeFinalReturnDueDate
  | involvesMakingExemptSupplies
  | isAdventureOrConcernInNatureOfTrade
  | isAllowanceCreditOrSimilarInstrument
  | isBuildingPartWithResidentialUnits
  | isBusinessCarriedOnByPerson
  | isCharityInFiscalYear
  | isCharityInPeriod
  | isCharityOnFirstDayOfFiscalYear
  | isCorpAcquiringSubstantiallyAllVotingSharesOfCommercialPropCorp
  | isCorpPartnershipOrTrustHoldingS186OperatingCorpUnitsOrDebt
  | isCorpThatWouldBeS156_1TempMemberAbsentParaA
  | isCurrencyFmvExceedsFaceValueOrNumismatic
  | isCurrencyOrNegotiablePaymentInstrument
  | isEmployeeSupplyToEmployerInOfficeOrEmployment
  | isExcludedFinancialActivityParasNToT
  | isExcludedTaxDutyOrFeeRefundRebateOrCredit
  | isExemptSupply
  | isFirstFiscalYear
  | isFixedPlaceOfBusinessOfAnotherPerson
  | isFixedPlaceOfBusinessOfPerson
  | isFloatingHome
  | isHotelMotelInnBoardingOrLodgingPremises
  | isIndividualOwnedPrimaryResidenceBuilding
  | isIndividualWithCalendarFiscalYear
  | isItaRegSchIIClass12_14_14_1Or44
  | isItaRegisteredCaaa
  | isItaRegisteredCharity
  | isItaS249_1_1biiPartnership
  | isItaTaxpayer
  | isItaTaxpayerOrS249PartnershipBranch
  | isLfiS149_1aItoX
  | isListedFinancialActivityParasAToM
  | isListedFinancialInstitution
  | isMobileHome
  | isMoney
  | isNoReopByIndividualPersonalTrustOrAllIndivPartnership
  | isNonResident
  | isNonTaxableSupplyPartOfPlatformBusiness
  | isNsOrNlOffshoreArea
  | isOfficeOrEmployment
  | isOrWouldBeItaCapitalProperty
  | isPersonPrescribedForPrescribedSlfiGroup
  | isPlatformArrangedAutomobilePassengerTransportInCanada
  | isPrescribedAllowanceCreditOrInstrument
  | isPrescribedEmissionAllowanceProperty
  | isPrescribedExcludedTaxiBusinessOrActivity
  | isPrescribedHarmonizedProvince
  | isPrescribedSlfiForS240_1_2
  | isPrescribedSlfiGroup
  | isProfessionCallingTradeManufactureOrUndertaking
  | isProperty
  | isPropertyOrServiceSuppliedOrGoodsImportedToImproveProperty
  | isProvinceOrAreaInScheduleVIII
  | isPublicInstitution
  | isPublicInstitutionInFiscalYear
  | isPublicServiceBody
  | isRealPersonalTangibleIntangibleRightShareOrChoseInAction
  | isRecipientOfS167_11QualifyingOrHypotheticalSupply
  | isRegisteredUnderSubdivD
  | isRegisteredUnderSubdivEDivII
  | isRegistrant
  | isRegularOrContinuousLeaseLicenceActivity
  | isRegulatedTaxiPassengerTransportBusinessInCanada
  | isResidentInCanada
  | isS178_1IndependentSalesContractor
  | isS178_1SalesRepresentative
  | isS238_1aiiJune15Individual
  | isS240_6SecurityRequiredPerson
  | isSecondFiscalYear
  | isSeparateParcelResidentialUnit
  | isSightseeingOrSchoolTransportOperation
  | isSlfi
  | isSlfiRequiredToFileS238_2_1FinalReturn
  | isSlfiRequiredToFileS238_2_1InterimReturn
  | isSmallSupplier
  | isSpecifiedPersonInPeriod
  | isSupplyOfPersonsRealProperty
  | isUnincPersonExemptUnderItaS149_1
  | issuedOrCreatedByRegulatorOrBodyOrAgency
  | itaFilingDueDateIsJune15FollowingYear
  | itcPreviouslyClaimedWithin2YrByUnentitledOtherPerson
  | lastReportingPeriodWasFiscalMonth
  | lastReportingPeriodWasFiscalYear
  | madeS248Election
  | makesSupplyInCanadaOfAdmissions
  | makesTaxableSupplyInCanadaInCanadianCommercialActivity
  | makesTaxableSupplyInCanadaOfAdmissionInPeriod
  | memberRegisteredUnderSubdivDOnDayBeforeEffectiveDate
  | ministerAddsSlfiToGroupUnderS241_1_2
  | ministerGaveReasonableWrittenNotice
  | ministerGaveReasonableWrittenNoticeToGroupAndPrescribedPerson
  | ministerGaveReasonableWrittenNoticeToMemberAndPrescribedPerson
  | ministerHasReasonToBelieveRegistrationRequiredAndApplicationMissed
  | ministerRegistersPerson
  | ministerRegistersSlfiGroupUnderS241_1_1
  | ministerSatisfiedGroupRegistrationNotRequired
  | ministerSatisfiedMemberInclusionNotRequired
  | ministerSatisfiedRegistrationNotRequired
  | ministerSatisfiedS240RegistrationInfoProvidedAndAccurate
  | neitherAnnualNorMonthlyPeriodApplies
  | netTaxIsNegative
  | netTaxIsPositive
  | netTaxIsRemittableForPeriod
  | netTaxRefundPaidUnderS229_1
  | netTaxRefundPayableClaimedInDivVReturn
  | nextCalendarMonthHasSameCalendarDay
  | offshoreActivitiesCarriedOnInArea
  | onEffectiveDateOfS241_1RegOrS242_2_1Variation
  | onlyBusinessInCanadaIsAdmissionsSupplies
  | onlyCommercialActivityIsNonBusinessRealPropertySale
  | otherPersonActsInCanadaOnBehalfOfPerson
  | otherPersonEntitledToPartIXRefundOrRebateAtThatTime
  | otherPersonIsIndependentBrokerOrAgentInOrdinaryCourse
  | overriddenBySpecializedSubdivBNetTaxRegime
  | paidAmountAndInterestAtOrBeforeFiling
  | peInCanadaOnlyBecauseOfParaB
  | periodBeginsOnDayInCalendarMonth
  | periodDeemedSeparateUnderS251_1OrS265To267
  | periodDeterminedUnderS244_1
  | periodIsFiscalMonth
  | periodIsFiscalQuarter
  | periodIsFiscalYear
  | periodIsHypotheticalNonProfCorpTaxYear
  | periodIsItaTaxationYear
  | periodIsPartnershipFiscalPeriod
  | periodIsS244ElectedPeriod
  | periodIsTaxationYear
  | personLiableOtherwiseToPay
  | personLiableUnderAgreementToPay
  | personMakesSuppliesThroughOtherInOrdinaryCourse
  | personMakesSuppliesThroughPlace
  | personPaidTaxAfter4YrWindowAndBeforeClaim
  | personPaidTaxAfterPeriodEndAndBeforeClaim
  | personPaidTaxPayableOnAcquisitionOrImportation
  | personReceivingDeliveryPossessionOrService
  | preAppointmentItcOrDeductionClaimedInPostAppointmentPeriodReturn
  | prescribedCircumstancesAndConditionsForThirdPartyOffsetMet
  | prescribedMandatoryGroupCancellationCircumstancesApply
  | prescribedMandatoryGroupRemovalCircumstancesApply
  | priorDisentitlementSolelyForS169_4BeforeFiling
  | receivedS241_1_3NoticeOfIntent
  | regularlySolicitsOrdersForTppExportOrDeliveryToCanada
  | remitDeadlineIsApril30FollowingYear
  | remitDeadlineIsReturnDueDate
  | reportedAtLeast3MonthsBeforeS298_1Expiry
  | reportedPriorErrorInWritingAtOrBeforeFiling
  | reportingPeriodIsFiscalMonth
  | reportingPeriodIsFiscalQuarter
  | reportingPeriodIsOrWouldBeFiscalYearAbsentS251_1
  | representsSpecificCo2eQuantity
  | requiredToBeRegisteredForPartIX
  | requiredToBeRegisteredOrIncludedInGroupUnderS240
  | requiredToBeRegisteredUnderS240_1To1_2Or1_5
  | requiredUnderS211_22ToBeRegisteredUnderSubdivD
  | residentOnlyBecauseOfS132_2
  | returnFiledAfterAppointmentForPreAppointmentPeriod
  | revenueRecognizedUnderAccountingMethodOrItaForYear
  | s178_2_3DirectSellerApprovalInEffect
  | s178_5NetworkSellerApprovalInEffect
  | s225_4aiOr4aiiApplies
  | s225_4cApplies
  | s228_2_1Applies
  | s228_2_2FirstFyModificationApplies
  | s228_2_3Applies
  | s240_3_1ApprovalEffectiveOnThatDay
  | s244ElectionInEffect
  | s244_1Applies
  | s246ElectionEffective
  | s247ElectionEffective
  | s248ElectionCeasesAtStartOfQuarterUnderS248_2b
  | s248ElectionEffective
  | s248_3OrS251OrS265To267OrS322_1Applies
  | solicitsOrOffersInCanadaS143_1PrescribedMailOrCourierProperty
  | substantiallyAllLeasesProvideShortTermPossession
  | substantiallyAllNonFinServSuppliesTaxableInEitherPrev2Fy
  | supplierDidNotChargeTaxBeforeEndOf4YrWindow
  | supplierDidNotChargeTaxBeforeEndOfPeriod
  | supplierDisclosedInWritingMinisterAssessedSupplier
  | supplierRequiredOrDeemedToCollectTax
  | testingFourPrecedingCalendarQuarters
  | testingSingleCalendarQuarter
  | thresholdConsiderationExcludesGoodwillFinServCapRealPropSchVIPartV
  | usableUnderPrescribedGhgScheme
  | usableUnderRegulatorGhgScheme
  | wouldBeSmallSupplierIfApprovalAlwaysInEffect
  deriving Repr, DecidableEq, BEq

/-- Decidable condition DSL for Excise Tax Act (E-15) block `eta-registration-filing`. -/
inductive EtaRfCond where
  | fact (f : EtaRfFact)
  | not (c : EtaRfCond)
  | and (a b : EtaRfCond)
  | or (a b : EtaRfCond)
  | consLePlusPrizes (limit : Int)
  | consGtPlusPrizes (limit : Int)
  | prevYr1GrossRevLe (limit : Int)
  | prevYr2GrossRevLe (limit : Int)
  | currThresholdGt (limit : Int)
  | prevThresholdGt (limit : Int)
  | qtrThresholdGt (limit : Int)
  | currThresholdLe (limit : Int)
  | daysLt (n : Nat)
  | daysGt (n : Nat)
  | yyyymmGe (n : Nat)
  | completedYearsGe (n : Nat)
  deriving Repr, DecidableEq, BEq

/-- Evaluation environment for `EtaRfCond`.
    - `days`: lease possession/use duration in days (`RF-123-RES-COMPLEX`, `< 60`) or
      days elapsed after notice of intent (`RF-241-1.5`, `> 60`).
    - `yyyymm`: year-month `YYYYMM` of fiscal year start (`RF-228-2.2`, `>= 199704` = April 1, 1997).
    - `completedYears`: completed years registered (`RF-242-2`, `>= 1`) or since registration
      last became applicable to all Canadian commercial activities (`RF-242-2.1`, `>= 1`). -/
structure EtaRfEnv where
  facts : List EtaRfFact := []
  consideration : Int := 0
  prizes : Int := 0
  prevYr1GrossRev : Int := 0
  prevYr2GrossRev : Int := 0
  currThreshold : Int := 0
  prevThreshold : Int := 0
  qtrThreshold : Int := 0
  days : Nat := 0
  yyyymm : Nat := 0
  completedYears : Nat := 0
  deriving Repr, DecidableEq

/-- Decidable evaluator for `EtaRfCond`. -/
def evalEtaRfCond (env : EtaRfEnv) : EtaRfCond → Bool
  | .fact f => env.facts.contains f
  | .not c => !(evalEtaRfCond env c)
  | .and a b => evalEtaRfCond env a && evalEtaRfCond env b
  | .or a b => evalEtaRfCond env a || evalEtaRfCond env b
  | .consLePlusPrizes limit => decide (env.consideration ≤ limit + env.prizes)
  | .consGtPlusPrizes limit => decide (env.consideration > limit + env.prizes)
  | .prevYr1GrossRevLe limit => decide (env.prevYr1GrossRev ≤ limit)
  | .prevYr2GrossRevLe limit => decide (env.prevYr2GrossRev ≤ limit)
  | .currThresholdGt limit => decide (env.currThreshold > limit)
  | .prevThresholdGt limit => decide (env.prevThreshold > limit)
  | .qtrThresholdGt limit => decide (env.qtrThreshold > limit)
  | .currThresholdLe limit => decide (env.currThreshold ≤ limit)
  | .daysLt n => decide (env.days < n)
  | .daysGt n => decide (env.days > n)
  | .yyyymmGe n => decide (env.yyyymm ≥ n)
  | .completedYearsGe n => decide (env.completedYears ≥ n)

/-- Atomic factual predicates for Excise Tax Act (E-15) block `eta-input-tax-credits`. -/
inductive EtaItcFact where
  | acquiredExclusivelyForPersonalBenefitOfEmployeeOfficerOrRelated
  | acquiredExclusivelyForResupplyInOrdinaryCourseOfMembershipBusiness
  | acquiredImportedOrBroughtInExclusivelyForCommercialUse
  | acquiredImportedOrBroughtInForUseInEndeavour
  | acquiredImportedOrBroughtInPartlyToImproveCapitalPropertyAndPartlyOther
  | acquiredImportedOrBroughtInPrimarilyForCommercialUse
  | acquiredImportedOrBroughtInPropertyOrService
  | acquisitionOrImprovementTaxPreviouslyClaimedAsItc
  | allConsumptionUseOrSupply
  | allOrSubstantiallyAllConsumptionUseOrSupply
  | allowanceDeductibleOrWouldBeUnderIta
  | allowancePaidToEmployeePartnerOrCharityVolunteerForCanadianTaxableOrMotor
  | amountAlreadyClaimedInS225_1_2BForPrecedingPeriod
  | amountAlreadyIncludedInS225_1_2AForPrecedingPeriod
  | appropriatesNonCapitalCommercialPropOrServiceForInsiderNonFmv
  | appropriatesNonCapitalCommercialPropOrServiceForPersonalUse
  | assistanceFundsActivityMakingTaxableSuppliesForNoConsideration
  | auctionSupplyOfPrescribedPropertyForRegistrantOtherwiseTaxable
  | automobileReimbursementReducesS6OrS15Benefit
  | becomesRegistrant
  | becomesRegistrantAtParticularTime
  | beginsToUsePrimarilyInCommercialActivities
  | beneficiaryIsRegistrantEntitledToItcOrDivVIRebate
  | beneficiaryOfNonInsuranceTangibleWarrantyIncurredTax
  | benefitIsOrWouldBeItaS6_1kOrL
  | buysUsedTppUsualContainerNonReturnableInCanadaTaxFreeForCommercial
  | capitalPersonalPropLastAcqNotPrimarilyForCommercialUse
  | capitalPersonalPropertyAcqImpOrBroughtIn
  | capitalPropertyUsedImmediatelyBeforeInCommercialActivities
  | capitalPropertyUsedPrimarilyInCommercialWhenTaxPayable
  | ceasesToBeRegistrant
  | charityAppliedUnderS178_7_2
  | charityDesignatedUnderS178_7
  | charityRequestsRevocationInWriting
  | charityS225_1_6OptOutElectionBecomesEffective
  | charityS225_1_6OptOutElectionInEffect
  | claimingWithoutMinisterialDisallowance
  | collectingBodyOrCollectiveSocietyMakesTaxableSupplyToEligibleRecipient
  | computingBasicTaxContentOfProperty
  | considerationAtLeastRegistrantsChargePlusTax
  | considerationExceedsFmvAtOwnershipTransfer
  | constructiveImporterReceivesTaxAdjustmentNote
  | consumedOrUsedInCourseOfEndeavour
  | deemedCircumstanceAndAllOtherRequiredConditionsExist
  | deemedCollectedOnLastDayOfFollowingFebruary
  | deemedCollectedOnLastDayOfRegistrantsTaxYear
  | deemedImporterUnderS178_8_2
  | deemedUnderS203ToHaveMadeTaxableSupplyOfVehicleOrAircraft
  | determiningExtentOfCommercialOrOtherUseInFiscalYear
  | determiningS225_2_2SamAdjustmentOfSlfi
  | directSellerProvisionAppliedEarlierToProperty
  | divIIITaxPaidOrPayableByRegistrantAbsentS178_8_2
  | engagedInCommercialActivities
  | engagedInTaxiAndOtherCanadianCommercialActivitiesNonRealPropSale
  | entitledToIncludeInS225_1_2BForPreElectionPeriod
  | entitledToItaIncludedIncomeOrBusinessIncome
  | filesPrescribedRevocationNoticeByLastPeriodReturnDueDate
  | forPostRegistrationCommercialRentOrRoyaltyPeriod
  | forPostRegistrationCommercialServices
  | forPreCessationCommercialRentOrRoyaltyPeriod
  | forPreCessationCommercialServices
  | forPreRegistrationRentOrRoyaltyPeriod
  | forPreRegistrationServices
  | forWorkSpaceInSelfContainedDomesticEstablishmentWhereResiding
  | givesRiseToItaS6_1aeklOrS15_1Benefit
  | goodsImportedForRecipientConsumptionUseOrSupply
  | gstOnlyTaxAppliesUnderS202_4Ai
  | hadPriorVoluntaryRevocationUnderS178_7_4
  | importationTaxPayableOrPaidInPeriod
  | importedToMakeTaxableCommercialServiceSupplyToNonResident
  | importsGoodsOfUnregisteredNonResident
  | improvementToCapitalPassengerVehicleOrAircraft
  | improvementToCapitalPersonalProperty
  | includedInS225_2_2AForSlfiPeriod
  | includedInS232_3CreditOrDebitNoteBeforePeriodEnd
  | incomePayableOrAvailableForPersonalBenefitOfMember
  | inputAcquiredForMakingFreeSupply
  | inputConsumedOrUsedForMakingFreeSupply
  | involvesMakingExemptSupplies
  | isAccidentAndSicknessInsuranceContract
  | isAdventureOrConcernInNatureOfTrade
  | isAgentDeemedSupplyUnderS177_1Or1_2
  | isBuildingPartWithResidentialUnits
  | isBusinessCarriedOnByPerson
  | isCapitalPassengerVehicleOrAircraft
  | isCharity
  | isConstructionBidPerformanceMaintenanceOrPaymentBond
  | isDeemedSupplyUnderS175_1Or181_1Or183_5To6
  | isDisabilityCareEmploymentTrainingPlacementOrInstructionService
  | isEmployee
  | isEmployeeSupplyToEmployerInOfficeOrEmployment
  | isEntityRegistrantCorpPartnerTrustCharityPubInstOrNpo
  | isExcludedFinancialActivityParasNToT
  | isExemptSupply
  | isFinancialInstitution
  | isFinancialService
  | isFloatingHome
  | isHotelMotelInnBoardingOrLodgingPremises
  | isInRelationToOfficer
  | isIndividualEstateTrustCharityPublicInstMunicipalityOrGov
  | isIndividualOrPartnershipRegistrant
  | isIndividualOwnedPrimaryResidenceBuilding
  | isIndividualRegistrant
  | isInsuranceContractIssuedByInsurer
  | isItaRegSchIIClass12_14_14_1Or44
  | isItaRegisteredCaaa
  | isItaRegisteredCharity
  | isItaS248_1Office
  | isItaS6_1bvToVii1AllowanceType
  | isLfiS149_1aItoXDuringTaxationYear
  | isListedFinancialActivityParasAToM
  | isMobileHome
  | isMobileOrFloatingHomeOrInterestTherein
  | isMoney
  | isNoReopByIndividualPersonalTrustOrAllIndivPartnership
  | isNonQuebecCanadianLandEstateOrInterestInRealProperty
  | isNonTaxableSupplyPartOfPlatformBusiness
  | isOfficeOrEmployment
  | isOfficer
  | isOrWouldBeItaCapitalProperty
  | isOrWouldBeItaS15_1ShareholderBenefit
  | isParticipatingProvinceBenefitUnderS173_1dviBI
  | isPassengerVehicleOrAircraft
  | isPlatformArrangedAutomobilePassengerTransportInCanada
  | isPrescribedAmountForS169_3c
  | isPrescribedExcludedTaxiBusinessOrActivity
  | isPrescribedFiThroughoutReportingPeriod
  | isPrescribedPersonForS259_12DuringPeriod
  | isPrescribedRegistrantForS199
  | isPrescribedTaxForS225_2_2Fa
  | isProfessionCallingTradeManufactureOrUndertaking
  | isProperty
  | isPublicInstitution
  | isQuebecImmovablePropertyOrLease
  | isRealPersonalTangibleIntangibleRightShareOrChoseInAction
  | isReceiverIncludingS266_1
  | isRegistrant
  | isRegistrantDuringReportingPeriod
  | isRegularOrContinuousLeaseLicenceActivity
  | isRegulatedTaxiPassengerTransportBusinessInCanada
  | isSaleOfRealOrCapitalProperty
  | isSeparateParcelResidentialUnit
  | isService
  | isServiceForMiningActivityS188_2InCanada
  | isServiceInRespectOfTpp
  | isShippingServiceSuppliedByCarrier
  | isSightseeingOrSchoolTransportOperation
  | isSlfi
  | isSlfiOfPrescribedClass
  | isSlfiWhenTaxBecameOrWouldBecomePayable
  | isSmallSupplier
  | isSupplyOfPersonsRealProperty
  | isSupplyUnderS172_2OrS173_1
  | isTangiblePropertyWarrantyToNonReseller
  | isTaxDeemedPaidUnderS171_1Or171_1_2Or206Or208
  | isTaxDeemedPayableUnderS202_4
  | isTaxableSupply
  | isTrustTrusteeOrDeceasedPersonalRep
  | isTrusteeInBankruptcy
  | itaS6_1eOrS15_1BenefitIncludedInIndivIncome
  | itcPermittedUnderS193_1Or2
  | jointS150ElectionInEffectWithOtherPerson
  | jointS177_1_12RevocationInPrescribedFormWithEffectiveDate
  | jointS177_1_1ElectionInPrescribedForm
  | jointS177_1_3AuctionElectionInPrescribedForm
  | leaseLicenceSupplyPrimarilyForPersonalBenefitOfInsiderOrRelated
  | leasedVehicleOrAircraftUsedOtherwiseThanPrimarilyCommercial
  | mainPurposeIsDisabilityEmploymentTrainingPlacementOrInstruction
  | makesS225_1_6OptOutElection
  | makesSuppliesOutsideCanadaOrZeroRatedInOrdinaryBusiness
  | makesTaxableSpecifiedSupplyOutsideCanadaToConstructiveImporter
  | makesTaxableSupplyForNoOrNominalConsiderationInEndeavour
  | memberIsCanadianAmateurAthleticsPromotionClub
  | ministerSatisfiedS178_7_2ConditionsMet
  | ministerSatisfiedS178_7_2ConditionsNoLongerMet
  | ministerSatisfiedSufficientRecordsAvailableToEstablishParticularsAndTax
  | noItaS6IncomeInclusionEvenIfNothingPayable
  | nonCapitalPropertyHeldImmediatelyBeforeForCommercialActivities
  | nonCapitalPropertyHeldImmediatelyBeforeForOtherActivities
  | nonExemptNonZeroRatedNonAuctionTppSupplyPrincipalNotCollecting
  | nonExemptNonZeroRatedNonSaleSupplyToIndivOrRelated
  | nonExemptNonZeroRatedSupplyOfPropertyOrServiceToIndivOrRelated
  | nonResidentDeliversOrMakesTppAvailableInCanadaBeforeUse
  | nonResidentNotRegisteredUnderSubdivD
  | nonResidentPaidDivIIIOrS179_1Tax
  | nonResidentProvidesSatisfactoryTaxPaymentEvidence
  | nonResidentTransfersPossessionToRegistrantForCommercialService
  | obtainedSufficientDocumentaryEvidenceBeforeFiling
  | onLastDayOfTaxationYearEndingAfterAcquisition
  | organizedAndOperatedSolelyForNonProfitPurpose
  | otherPartIXProvisionDeemsFactsBasedOnCommercialExtent
  | otherPersonIsPrescribedPersonOrClassForS225_2_4
  | otherwiseRebatedRefundedRemittedOrRecoveredBeforePeriodEnd
  | paidAmountAndInterestAtOrBeforeFiling
  | particularPersonDeemedUnderS180dToHavePaidNonResidentTax
  | partiesAgreeInPrescribedFormForS178_8_4
  | passengerVehicleAcqImpOrBroughtInAsCapitalPropInCommercial
  | passengerVehicleImprovementPushesCostAboveItaS13_7Ceiling
  | payerConsideredAllowanceReasonableAtPayment
  | paysRemunerationToOfficer
  | paysWarrantyReimbursementWithWrittenTaxIndication
  | postCessationTaxForPreCessationServicesOrRentInOtherActivities
  | postEffectiveLeaseTaxPreviouslyClaimedAsItc
  | postEffectiveOperatingTaxPreviouslyClaimedAsItc
  | preExpansionTaxForPostExpansionServicesOrRentInOtherActivities
  | prescribedParticipatingProvinceAllowanceCircumstances
  | prescribedRegistrantInCommercialActivitySuppliesArtistIppOnBehalfOfOther
  | principalAndAgentJointlyElectInWriting
  | principalIsRegistrant
  | priorDisentitlementSolelyForS169_4BeforeFiling
  | priorItcClaimedForPostCessationServicesOrLeaseInOtherActivities
  | priorItcClaimedForPostCessationServicesOrRentRoyaltyPeriod
  | propertyBroughtIntoParticipatingProvinceUnderS220_05
  | propertyHeldImmediatelyBeforeCessation
  | propertyHeldImmediatelyBeforeForCommercialActivities
  | propertyLastSuppliedByLease
  | propertyLastSuppliedBySale
  | propertyLastUsedOrAcquiredInS141_01Endeavour
  | provincialHstOrPrescribedTaxAppliesUnderS202_4AiiToIv
  | provincialTaxUnderS165_2OrS212_1Payable
  | purchasedOrLeasedPassengerVehicleOrAircraft
  | purposeFacilitatesAnyPersonsEndeavour
  | purposeFacilitatesOtherPersonsPropertyOrService
  | qualityNatureOrCostReasonableForCommercialActivities
  | realPropertyIncludesResidentialComplexAndNonResidentialPart
  | reasonableForPayerToHaveSoConsidered
  | receivesNonConsiderationAssistanceFromQualifyingPublicBody
  | recipientIsPublicSectorBodyOrGovBoard
  | recipientOfSpecifiedSupplyMadeOutsideCanada
  | recipientSuppliedGoodsOutsideCanadaBeforeRelease
  | registrantActsAsAuctioneerAndAgentInCommercialActivityForTppAuction
  | registrantActsAsBillingAgentChargingAndCollectingWithoutSupplyAgency
  | registrantActsAsNonAuctionAgentForTaxCollectingSupplierNon177_1d
  | registrantAgentActsInCommercialActivity
  | registrantMakesFmvTaxableSupplyToIndividualDueInPeriod
  | registrationAppliesToOtherCommercialActivities
  | registrationBeginsToApplyToOtherCommercialActivities
  | registrationCeasesToApplyToOtherCommercialActivities
  | regularlySuppliesSpecifiedServicesPerformedByIndividualsWithDisabilities
  | reimbursementForPartnershipMemberInput
  | reimbursementPaidAfterMemberFiledS238ReturnClaimingItc
  | reportedAtLeast3MonthsBeforeS298_1Expiry
  | reportedPriorErrorInWritingAtOrBeforeFiling
  | reportedSelfAssessedSupplyTaxInReturn
  | requiredToSelfAssessOrReportSupplyTaxInReturn
  | s141_02FinancialInstitutionAllocationApplies
  | s155_1NonArmsLengthFmvRuleApplies
  | s15_1WithYearEndResidenceInParticipatingProvince
  | s167BusinessAssetElectionApplies
  | s169_2AppliesToImportedGoods
  | s170BarredItcOnLastAcqOrImp
  | s171_1Applies
  | s173AppliesToAppropriatedPropertyOrService
  | s173_1dExclusionIToIVApplies
  | s173_2ElectionBecomesEffectiveInPeriod
  | s173_2ElectionInEffect
  | s175_2PartnershipReturnFilingExclusionApplies
  | s177_1_3PrescribedAuctionElectionApplies
  | s178_8_3AgreementEnteredForPreviousImportation
  | s178_8_3AgreementInEffect
  | s178_8_4Or7Or8Or9DisappliesS178_8_2
  | s178_8_5AgreementInEffect
  | s180OrS211_23_1ciDeemsTaxPaidEqualToDivIIITax
  | s199_1ExcludesProperty
  | s225_2_4ElectionInPrescribedForm
  | s225_2_4ElectionMadeBySlfi
  | s225_2_6_1RevocationInPrescribedForm
  | s263_01WouldBarRebateToConstructiveImporter
  | s272_1_2bAppliesToInput
  | s6_1aOrEWithLastEstablishmentInParticipatingProvince
  | specifiedImporterIdentifiedUnderCustomsActS32AndPaidDivIIITax
  | specifiedImporterIssuesTaxAdjustmentNoteWithinReasonableTime
  | substantiallyAllConsumptionOrUseInCommercialActivities
  | substantiallyAllConsumptionOrUseInNonCommercialActivities
  | substantiallyAllDayAuctionConsiderationFromElectedPrescribedProp
  | substantiallyAllIntendedUseOnAcqImpBringInCommercial
  | substantiallyAllIntendedUseOnAcqImpBringInNonCommercial
  | substantiallyAllLeasesProvideShortTermPossession
  | substantiallyAllSuppliesAreTaxableSupplies
  | supplierAndRegistrantNotAtArmsLength
  | suppliesMadeByAnotherSlfi
  | supplyIncludesCopyrightActS82LevyCollectionOrDistribution
  | supplyMadeInParticipatingProvince
  | supplyOfDiningRecreationalOrSportingClubMembership
  | taxBecamePayableBeforeBecomingRegistrant
  | taxBecomesPayableAfterBecomingRegistrant
  | taxBecomesPayableAfterCessation
  | taxBecomesPayableOrPaidWithoutBecomingPayableInPeriod
  | taxCalculatedOnReasonableConsiderationOrValue
  | taxExemptUnderOtherActOrLaw
  | taxRelatesToPostEffectiveOperatingPropertyOrServices
  | unclaimedPreElectionItcOrSpecifiedSupplyDeduction
  | usedExclusivelyInCommercialThroughoutPeriodUntilImprovementTax
  | usesCapitalMusicalInstrumentInEmploymentOrPartnershipBusiness
  | wasSmallSupplierImmediatelyBefore
  | workSpaceIsPrincipalPlaceOfBusiness
  | workSpaceUsedExclusivelyToEarnBusinessIncome
  | workSpaceUsedRegularlyAndContinuouslyToMeetClients
  | workerPaidTaxOnInputForPersonsActivitiesAndReimbursed
  deriving Repr, DecidableEq, BEq

/-- Decidable condition DSL for Excise Tax Act (E-15) block `eta-input-tax-credits`.
    Calendar-day counts (`daysLt`, `daysLe`, `daysGt`, `daysGe`) measure elapsed days
    (e.g., s. 178.7(3)-(4) 365-day lookback ending immediately before the effective day
    excludes `days <= 365`, whereas s. 225.2(6.1) requires `days >= 365`).
    Year-month boundaries (`yyyymmLt`, `yyyymmGe`) are exact for month-start cutoffs
    (July 1, 2006 = `200607`; January 1, 2008 = `200801`). -/
inductive EtaItcCond where
  | fact (f : EtaItcFact)
  | not (c : EtaItcCond)
  | and (a b : EtaItcCond)
  | or (a b : EtaItcCond)
  | yyyymmLt (n : Nat)
  | yyyymmGe (n : Nat)
  | daysLt (n : Nat)
  | daysLe (n : Nat)
  | daysGt (n : Nat)
  | daysGe (n : Nat)
  | costLe (limit : Int)
  | completedYearsGe (n : Nat)
  deriving Repr, DecidableEq, BEq

/-- Evaluation environment for `EtaItcCond`. -/
structure EtaItcEnv where
  facts : List EtaItcFact := []
  yyyymm : Nat := 0
  days : Nat := 0
  cost : Int := 0
  completedYears : Nat := 0
  deriving Repr, DecidableEq

/-- Decidable evaluator for `EtaItcCond`. -/
def evalEtaItcCond (env : EtaItcEnv) : EtaItcCond → Bool
  | .fact f => env.facts.contains f
  | .not c => !(evalEtaItcCond env c)
  | .and a b => evalEtaItcCond env a && evalEtaItcCond env b
  | .or a b => evalEtaItcCond env a || evalEtaItcCond env b
  | .yyyymmLt n => decide (env.yyyymm < n)
  | .yyyymmGe n => decide (env.yyyymm ≥ n)
  | .daysLt n => decide (env.days < n)
  | .daysLe n => decide (env.days ≤ n)
  | .daysGt n => decide (env.days > n)
  | .daysGe n => decide (env.days ≥ n)
  | .costLe limit => decide (env.cost ≤ limit)
  | .completedYearsGe n => decide (env.completedYears ≥ n)

/-- Atomic statutory facts for `cc-homicide-causation` (Criminal Code,
    `C-46`, Part VIII ss. 222–228). Zero string atoms: every constructor
    models a statutory element in ss. 222–228. -/
inductive HomicideFact where
  | causesDeathOfHumanBeing
  | homicideIsCulpable
  | byUnlawfulAct
  | byCriminalNegligence
  | byThreatsFearOrDeceptionCausingSelfAct
  | byWilfullyFrightening
  | victimIsChildOrSickPerson
  | solelyByProcuringExecutionViaFalseEvidence
  | childCompletelyProceededLivingFromMother
  | causesPreOrDuringBirthInjuryToChild
  | childDiesAfterBecomingHumanBeingFromInjury
  | actOrOmissionResultsInDeathOfHumanBeing
  | causesDangerousBodilyInjury
  | causesBodilyInjury
  | deathResultsFromBodilyInjury
  | isMedicalPractitioner
  | isNursePractitioner
  | providesMaidInAccordanceWithS241_2
  | aidsPractitionerProvidingMaidUnderS241_2
  | invokesS227_1Or2Exemption
  | allExemptionFactsTrue
  | hasReasonableMistakenBeliefOfExemptionFact
  | consentsToMaidProvidedUnderS241_2
  | byInfluenceOnMindAlone
  | byDisorderOrDiseaseFromMindAlone
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Criminal Code (`C-46`) Part VIII
    homicide and causation conditions (`cc-homicide-causation`, ss. 222–228). -/
structure HomicideCase where
  facts : List HomicideFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic homicide/causation fact holds for a case. -/
def homicideFactHolds (c : HomicideCase) (f : HomicideFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Criminal Code (`C-46`) Part VIII homicide
    and causation (`cc-homicide-causation`, ss. 222–228). Zero string atoms. -/
inductive HomicideCond where
  | hasFact : HomicideFact → HomicideCond
  | and : HomicideCond → HomicideCond → HomicideCond
  | or : HomicideCond → HomicideCond → HomicideCond
  | not : HomicideCond → HomicideCond
  deriving DecidableEq, Repr

/-- Evaluate a typed homicide/causation condition against a `HomicideCase`. -/
def evalHomicideCond (c : HomicideCase) : HomicideCond → Bool
  | .hasFact f => homicideFactHolds c f
  | .and a b => evalHomicideCond c a && evalHomicideCond c b
  | .or a b => evalHomicideCond c a || evalHomicideCond c b
  | .not a => !evalHomicideCond c a
/-- Atomic statutory facts for `ita-capital-gains-acb` (Income Tax Act,
    `I-3.3`, Division B, Subdivision c — s. 45, s. 46(2)–(4), ss. 47–53).
    Zero string atoms: numeric and date thresholds live on `AcbCase`. -/
inductive AcbFact where
  -- s. 45 change in use
  | acquiredOtherCommencedIncome
  | acquiredIncomeCommencedOther
  | regularlyUsedPartIncomePartOther
  | propertyDisposedOf
  | relationIncomeOtherUseChanged
  | nonResidentTaxpayer
  | electsInPartIReturn
  | s45_1a_iOr13_7bApplies
  | s45_1c_iiOr13_7d_iApplies
  | rescindsElectionInSubsequentReturn
  | acquiredInWholeOrPartForIncome
  | ceasesIncomeBecomesPrincipalResidence
  | ministerialDemandSent
  | notifiedOnOrBeforeFilingDueDate
  | ccaAllowedToTaxpayerSpouseOrTrust
  -- s. 46(2)-(4) personal-use property
  | disposedPartOfPupRetainedPart
  | excludedGiftPupUnder46_5
  | pupOrdinarilyDisposedAsSet
  | multiDispToOnePersonOrNonArmLengthGroup
  | pupFmvDecreaseInCorpPartnershipOrTrust
  | reasonablyRegardedAffectsShareOrInterestGainLoss
  -- s. 47 / 47.1 identical properties & ISIP
  | ownsIdenticalAndAcquiresNewIdentical
  | identicalDebtObligationsOfDebtor
  | s7_7Security
  | s7_1_1Or1_5Or8Or147_10_1Applies
  | s7_1_31Applies
  | applying47_1_27Or28Consistent
  | former47_1_10fAppliedPre1986IsipTerm
  | isipParticipantOnJan1_1986
  -- s. 48.1 SBC going public
  | individualOwnsCapitalShare
  | sbcCeasesBecauseListedOnDesignatedExchange
  | electsInPrescribedForm48_1
  | elected48_1ForYear
  | notElectedByFilingDueDate
  | paidEstimatedPenaltyWithLateElection
  | lateFiled48_1_3aElection
  | noticeOfAssessmentForUnpaidExcess
  -- s. 49 options
  | grantsOption
  | optionForPrincipalResidence
  | corpOptionToIssueOwnSharesOrDebt
  | trustOptionToIssueOwnUnits
  | s49_1bOptionExpires
  | armLengthAtGrantAndExpiry
  | resourceExpenseConsiderationAgreement
  | s49_1cOptionExpires
  | nonArmLengthWithTrustAtExpiryOrGrant
  | optionToAcquireExercised
  | exercisesOptionToAcquireSpecifiedProperty
  | optionToDisposeExercised
  | individualOtherThanTrust
  | disposesPropertyOnOptionExercise
  | electsInDispositionYearReturn
  | optionGrantedInitialExercisedSubsequentYear
  | filedInitialYearReturnUnder150
  | filedAmendedInitialReturnBySubsequentDeadline
  | grantedOriginalOptionUnder49_1Or2Or2_1
  | grantsExtensionOrRenewalOfOriginalOption
  -- s. 50 bad debts, insolvent shares, RHOSP
  | nonPupBadDebtAtYearEnd
  | nonPupShareCorpBankrupt
  | nonPupShareWuraS6InsolventWindingUp
  | nonPupShareInsolventNoBizNilFmvExpectedDissolution
  | elects50_1InReturn
  | deemedDisposedUnder50_1b_iii
  | ownsShareWhenCorpOrControlledResumesBusiness
  | pupDebtArmLengthDebtorAtYearEnd
  | establishedBadDebtInYear
  | trustGovernedByRhospEndOf1985
  -- s. 51 / 51.1 convertible property & debt
  | acquiresShareInExchangeForCorpShare
  | acquiresShareInExchangeForConvertibleCorpDebt
  | receivedNonShareConsideration
  | s51_2Applies
  | s51_4Applies
  | s51_1WouldOtherwiseApply
  | excessRegardedAsBenefitToRelatedPerson
  | s51_2ConditionsACApply
  | s51_1AppliesToOldShareExchange
  | atOrAfterExchangeTime
  | s85_1Or85_2Or86Applies
  | exchangesDebtorDebtForSameDebtorDebtWithRight
  -- s. 52 cost of certain property
  | amountNotPreviouslyAddedToCostOrAcb
  | excludedPropertyUnder52_1
  | amountIncludedInIncomeOrPartXIII
  | shareholderReceivedDividendInKind
  | isStockDividend
  | shareholderReceivedStockDividend
  | shareholderIsIndividual
  | stockDividendIsDividend
  | acquiredAsLotteryPrize
  | corpDisposesUnder219_1lReceivesShare
  | corpBecomesResidentInCanada
  | shareholderNonResidentAtTime
  | shareWasTcpImmediatelyBefore
  -- s. 53 ACB adjustments
  | s53_1aBranchApplies
  | s53_1bBranchApplies
  | s85ElectionMadeForProperty
  | considerationIncludedCorpShares
  | appliedForS53_1rPre2005FlowThrough
  | totalFmvOfFlowThroughInterestsIsNil
  | s53_2aBranchApplies
  | s53_2bBranchApplies
  | receivesS12_1xAmountForNonDepreciableProperty
  | elects53_2_1ByReturnDueDate
  | disposedPropertyBeforeYear
  | vendorDisposesSpecifiedProperty
  | proceedsUnderListed53_4Rollover
  | transfereeAcquiresOrReacquiresProperty
  | vendorTransfereeNonArmLengthBeforeDisp
  | amalgamatedCorpAcquiresSpecifiedProperty
  | predecessor53_2g1NotOtherwiseDeducted
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Income Tax Act (`I-3.3`) `ita-capital-gains-acb`
    conditions (s. 45, s. 46(2)–(4), ss. 47–53). Numeric and date fields carry
    exact `Nat` thresholds (zero-guarded on `<` comparisons). -/
structure AcbCase where
  daysAfterDemand : Nat := 0
  ccaYearEnd : Nat := 0
  pupSetFmvDollars : Nat := 0
  eventYear : Nat := 0
  eventYyyymmdd : Nat := 0
  yearsAfterFilingDueDate : Nat := 0
  monthsLate : Nat := 0
  monthsSinceDeemedDisp : Nat := 0
  fmvBeforeCents : Nat := 0
  fmvAfterCents : Nat := 0
  oldPrincipalCents : Nat := 0
  newPrincipalCents : Nat := 0
  receiptYear : Nat := 0
  acqYear : Nat := 0
  facts : List AcbFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `ita-capital-gains-acb` fact holds for a case. -/
def acbFactHolds (c : AcbCase) (f : AcbFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Income Tax Act (`I-3.3`) `ita-capital-gains-acb`
    (s. 45, s. 46(2)–(4), ss. 47–53). Zero string atoms. -/
inductive AcbCond where
  | hasFact : AcbFact → AcbCond
  | daysAfterDemandAtMost : Nat → AcbCond
  | ccaYearEndAfter : Nat → AcbCond
  | pupSetFmvAbove : Nat → AcbCond
  | eventYearAfter : Nat → AcbCond
  | eventDateAfter : Nat → AcbCond
  | eventDateBefore : Nat → AcbCond
  | yearsAfterFilingDueDateAtMost : Nat → AcbCond
  | monthsLatePositive : AcbCond
  | monthsSinceDeemedDispAtMost : Nat → AcbCond
  | fmvBeforeExceedsAfter : AcbCond
  | principalAmountsEqual : AcbCond
  | acqWithin3PriorOrFollowingYear : AcbCond
  | and : AcbCond → AcbCond → AcbCond
  | or : AcbCond → AcbCond → AcbCond
  | not : AcbCond → AcbCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `ita-capital-gains-acb` condition against an `AcbCase`. -/
def evalAcbCond (c : AcbCase) : AcbCond → Bool
  | .hasFact f => acbFactHolds c f
  | .daysAfterDemandAtMost n => c.daysAfterDemand ≤ n
  | .ccaYearEndAfter y => y < c.ccaYearEnd
  | .pupSetFmvAbove n => n < c.pupSetFmvDollars
  | .eventYearAfter y => y < c.eventYear
  | .eventDateAfter ymd => ymd < c.eventYyyymmdd
  | .eventDateBefore ymd => 19000101 ≤ c.eventYyyymmdd && c.eventYyyymmdd < ymd
  | .yearsAfterFilingDueDateAtMost n => c.yearsAfterFilingDueDate ≤ n
  | .monthsLatePositive => 0 < c.monthsLate
  | .monthsSinceDeemedDispAtMost n => c.monthsSinceDeemedDisp ≤ n
  | .fmvBeforeExceedsAfter => c.fmvAfterCents < c.fmvBeforeCents
  | .principalAmountsEqual => c.newPrincipalCents == c.oldPrincipalCents
  | .acqWithin3PriorOrFollowingYear =>
      1900 ≤ c.acqYear && 1900 ≤ c.receiptYear &&
      c.receiptYear ≤ c.acqYear + 3 && c.acqYear ≤ c.receiptYear + 1
  | .and a b => evalAcbCond c a && evalAcbCond c b
  | .or a b => evalAcbCond c a || evalAcbCond c b
  | .not a => !evalAcbCond c a
/-- Atomic statutory facts for `ita-capital-gains-dispositions` (Income Tax Act,
    `I-3.3`, Division B, Subdivision c — ss. 38.1, 38.2, 39(2)–(13), 39.1,
    40, 42, 43, 44, 44.1). Zero string atoms: numeric and date thresholds
    live on `CgDispCase`. -/
inductive CgDispFact where
  -- ss. 38.1, 38.2
  | propInFlowThroughShareClass
  | listedRolloverApplies
  | giftingArrOrS98_3OrNonArmLength
  | transferorReceivesTaxpayerShares
  | sharesListedOrMutualFundCorp
  | entitledToAdvantageOnGift
  | giftOfS38_a1OrA2Property
  -- s. 39(2)-(13)
  | fxFluctuationGainOrLoss
  | s39_1Or1_1WouldApply
  | ownCapitalStockTransaction
  | foreignCurrencyDebtObligation
  | becameParkedObligation
  | holderNonArmLengthOrSigInterestNow
  | priorHolderArmLengthNoSigInterest
  | mainPurposeAvoidS39_2
  | borrowingFromCreditorAffiliateOrPartnership
  | loanRepaidInWholeOrPart
  | electionFiledJointlyByListedPersons
  | taxpayerIssuedDebtObligation
  | repurchasedInOpenMarketNormalManner
  | disposedCanadianSecurityInYear
  | electsPrescribedFormInReturn39_4
  | isMutualFundCorpOrTrust
  | withinS39_5ParasABFG
  | creditNotDeductedPrecedingYear
  | taxpayerIsIndividual
  | taxpayerIsTrust
  | badDebtDeductionS20_4_2PriorYear
  | amountReceivedOnAccountOfDebt
  | paidUnderCorpDebtGuarantee
  | paidToArmLengthPerson
  | corpWasSbcAtBothParaCTimes
  | repaymentOfDescribedAssistanceAfterDisp
  -- s. 39.1
  | s104_21DesignationByFlowThroughEntity
  | acquiredByPartnershipAfterFeb22_1994Under97_2
  | partnershipFiscalPeriodEndsInYear
  | gainsFromPostFeb22_1994FteElectionOrAlloc
  | ceasesToBeMemberShareholderOrBeneficiary
  -- s. 40(1.01)-(2)
  | giftOfNonQualifyingSecurityToQualifiedDonee
  | exceptedGift
  | claimInPrescribedFormWithReturn
  | deemedGiftUnderS118_1_13BeforeYearEnd
  | dispOfCdnResidentCorpSharesToCorp
  | s84_1_2_31Or2_32ConditionsMet
  | dispUnderQualifyingBusinessTransfer
  | dispUnderQualifyingCoopConversion
  | taxpayerIsCorporation
  | propIsBondOrDebenture
  | obligationIsExcludedPropForFaSurplus
  | threePartiesRelatedUnder80_2j
  | settlementIncludesOtherCommercialObligations
  | computingFaExemptOrTaxableSurplus
  | foreignAffiliateOfOtherTaxpayer
  | chanceOrRightInLotteryOrPoolBettingS205
  | controlledCorpControlledInYear
  | prescribedCorpOrPlanShareOrSubstituted
  -- s. 40(3)-(16)
  | limitedPartnerOrAlwaysSpecifiedMember
  | feb22_1994ExcludedInterestApplies
  | memberOfProfessionalPartnershipAtPeriodEnd
  | taxpayerIsGraduatedRateEstate
  | electedInFiscalPeriodEndReturn
  | s40_3_13LoanPaymentOrIndebtednessOccurs
  | partOfDescribedSeries40_3_13
  | mainReasonAvoidS40_3_1
  | s40_3_14ParasAToDMet
  | businessOrPropHeldFromFeb22_1994
  | substantialCapitalContribOrDebtIncrease
  | s40_3_16ParasAToDMet
  | s40_3_18SuccessionOrDocCaseMet
  | electedUnderS180_01_1
  | dispInSuperficialLossParasCToG
  | substitutedPropOwnedAtWindowEnd
  | s40_3_3Applies
  | corpAffiliatedAfterDisp
  | distressPreferredOrExcludedProp
  | s164_6ElectionCoversEstateLoss
  | dispAfterCeasingCanadianResidency
  | dividendsReceivedWhileNonResidentAfterAcq
  | dispToIndividualUnderS70_6Or73_1
  | ownedEnd1981AndContinuouslyFrom1982
  | trustOwnedEnd2016AndContinuouslyFrom2017
  | trustInPrincipalResSubparaC1_iii1
  | firstDispByTrustAfter2016
  | acquiredInSatisfactionOfTrustCapitalInterest
  | s107_2Applies
  | s107_4Applies
  | nonResidentPerson
  | s115ReadingTestsBCMet
  | fxDebtFluctuationAfterPriorS111_12Realization
  | s40_10Applies
  | subpara38_a1_iOr_iiiApplies
  | propInClass14_1ForBusiness
  | s40_13ParasAToDMet
  | s40_13Applies
  | s40_15ParasAAndBMet
  | s40_15Applies
  -- ss. 42, 43
  | receivedOrReceivableBySpecifiedDate
  | receivedOrReceivableAfterSpecifiedDate
  | outlayPaidOrPayableBySpecifiedDate
  | outlayPaidOrPayableAfterSpecifiedDate
  | dispOfCovenantEasementUnder110_1_5Or118_1_12
  | partDispSolelyFromTrustPaymentRight
  | preventedOnlyByDispDefParasHI
  -- s. 44
  | formerPropInS44_1ParaA
  | formerPropInS44_1ParaB
  | formerPropIsCorpShare
  | replacementDisposedBeforeFormerDisp
  | electsS44_1InAcqYearReturn
  | s44_1ElectionInEffect
  | afterDispOfFormerProp
  | formerPropIsRealOrImmovable
  | s73_3And73_3_1AppliedWithChild
  | compensationDistributedToBeneficiaries
  | electsS44_6InAcqYearReturn
  | s44_7CaseAToCMet
  -- s. 44.1
  | s44_1_10ExcludesCorp
  | agreementInWriting
  | commonShareIssuedToIndividual
  | eachShareMeetsS44_1QdParasAToC
  | s44_1_9Applies
  | designatedInYearReturn44_1
  | individualMadeQualifyingDispInYear
  | acquiredOnDeathOfSpouseOrParent
  | s44_1_4ParaAOrBMet
  | acquiredOnMarriageOrClpSettlement
  | eligibleSmallBusShareAndS73_1Applied
  | newSharesSoleConsideration
  | listed44_1RolloverApplied
  | exchangedShareDispWasQualifyingDisp
  | acquiredForS44_1_8ReasonAToC
  | canadaActivityTest44_1_9Met
  | corpWithinS44_1_10ParasAToD
  | s44_1_12ParasABCMet
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Income Tax Act (`I-3.3`)
    `ita-capital-gains-dispositions` conditions (ss. 38.1, 38.2, 39(2)–(13),
    39.1, 40, 42, 43, 44, 44.1). Numeric and date fields carry exact `Nat`
    thresholds (zero-guarded on `<` comparisons). -/
structure CgDispCase where
  eventYear : Nat := 0
  eventYyyymmdd : Nat := 0
  yearsAfterTime : Nat := 0
  daysFromDisposition : Nat := 0
  monthsAfterInitialYearEnd : Nat := 0
  taxYearsAfterInitialYear : Nat := 0
  daysAfterReceipt : Nat := 0
  carryingValueBeforeDollars : Nat := 0
  carryingValueAfterDollars : Nat := 0
  dispYear : Nat := 0
  acqYear : Nat := 0
  monthsBeforeParticularTime : Nat := 0
  costPlus53_1Cents : Nat := 0
  s53_2DeductionsCents : Nat := 0
  proceedsCents : Nat := 0
  totalAcbCents : Nat := 0
  facts : List CgDispFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `ita-capital-gains-dispositions` fact holds for a case. -/
def cgDispFactHolds (c : CgDispCase) (f : CgDispFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Income Tax Act (`I-3.3`)
    `ita-capital-gains-dispositions`. Zero string atoms. -/
inductive CgDispCond where
  | hasFact : CgDispFact → CgDispCond
  | eventYearAfter : Nat → CgDispCond
  | eventYearBefore : Nat → CgDispCond
  | eventDateAfter : Nat → CgDispCond
  | eventDateBefore : Nat → CgDispCond
  | yearsAfterTimeAtMost : Nat → CgDispCond
  | daysFromDispAtMost : Nat → CgDispCond
  | s44ParaAWindowMet : CgDispCond
  | s44OtherWindowMet : CgDispCond
  | daysAfterReceiptAtMost : Nat → CgDispCond
  | carryingValueAtMost : Nat → CgDispCond
  | acqInDispOrFollowingYear : CgDispCond
  | monthsBeforeTimeAtMost : Nat → CgDispCond
  | s53_2ExceedsCostPlus53_1 : CgDispCond
  | proceedsEqualTotalAcb : CgDispCond
  | and : CgDispCond → CgDispCond → CgDispCond
  | or : CgDispCond → CgDispCond → CgDispCond
  | not : CgDispCond → CgDispCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `ita-capital-gains-dispositions` condition against a `CgDispCase`. -/
def evalCgDispCond (c : CgDispCase) : CgDispCond → Bool
  | .hasFact f => cgDispFactHolds c f
  | .eventYearAfter y => y < c.eventYear
  | .eventYearBefore y => 1900 ≤ c.eventYear && c.eventYear < y
  | .eventDateAfter ymd => ymd < c.eventYyyymmdd
  | .eventDateBefore ymd => 19000101 ≤ c.eventYyyymmdd && c.eventYyyymmdd < ymd
  | .yearsAfterTimeAtMost n => c.yearsAfterTime ≤ n
  | .daysFromDispAtMost n => c.daysFromDisposition ≤ n
  | .s44ParaAWindowMet => c.monthsAfterInitialYearEnd ≤ 24 || c.taxYearsAfterInitialYear ≤ 2
  | .s44OtherWindowMet => c.monthsAfterInitialYearEnd ≤ 12 || c.taxYearsAfterInitialYear ≤ 1
  | .daysAfterReceiptAtMost n => c.daysAfterReceipt ≤ n
  | .carryingValueAtMost lim =>
      c.carryingValueBeforeDollars ≤ lim && c.carryingValueAfterDollars ≤ lim
  | .acqInDispOrFollowingYear =>
      1900 ≤ c.dispYear && (c.acqYear == c.dispYear || c.acqYear == c.dispYear + 1)
  | .monthsBeforeTimeAtMost n => c.monthsBeforeParticularTime ≤ n
  | .s53_2ExceedsCostPlus53_1 => c.costPlus53_1Cents < c.s53_2DeductionsCents
  | .proceedsEqualTotalAcb => c.proceedsCents == c.totalAcbCents
  | .and a b => evalCgDispCond c a && evalCgDispCond c b
  | .or a b => evalCgDispCond c a || evalCgDispCond c b
  | .not a => !evalCgDispCond c a

/-- Atomic statutory facts for `ita-capital-gains-definitions` (Income Tax Act,
    `I-3.3`, Division B, Subdivision c in part — the s. 54 definitions not in
    `ita-capital-gains-core`, s. 54.2, s. 55, and the re-encoded closure
    definitions from ss. 66(15), 89(1), 110.6(1), 248(1), 249(1) and 251).
    Zero string atoms: numeric and date thresholds live on `CgDefCase`. -/
inductive CgDefFact where
  | acquisitionOnDistributionExchangeOrRedemption
  | allShareCapitalBelongsToParent
  | allSharesHeldByPublicCorpOrItsSwoc
  | applying55_2StockDividendAmount
  | applying55_2_1b_ii_A
  | applying55_3_1b
  | applying55_3_1cOrD
  | applying55_3a
  | computingCapitalDividendAccount
  | computingPaidUpCapital
  | computingThresholdAtParticularTime
  | considerationIncludedCorpShares
  | controlAcquiredSolelyByIncorporationOrDirectorQualifyingShares
  | corpFormedByAmalgamation
  | corpHas131_8MutualFundMeaning
  | corpMeetsPublicCorporationTest
  | corpReceivedDividendWithTaxablePart
  | corpShareholderAndSpecifiedShareholderDuringSeries
  | dealsAtArmsLengthThroughoutSeries
  | determiningAmountUnderAct
  | determiningArmsLength
  | determiningRelatedPersons
  | determiningSafeIncomeTimeForSeries
  | determiningTaxationYear
  | disposedAllOrSubstantiallyAllBusinessAssets
  | dividendExceedsSafeIncomeAmount
  | dividendFromUnrelatedDistributingCorp
  | dividendInButterflyReorganization
  | dividendNotWithinTaxableDividendExclusions
  | dividendOn84_2Or3Redemption
  | dividendOnPermittedRedemptionOrWindingUp
  | dividendPaidByShareIssuance
  | dividendRecipientCorpResidentInCanada
  | dividendToUnrelatedDistributingCorp
  | eachTransfereeReceivesProportionalTypeProperty
  | entitledToDeduction112Or138
  | entityMeetsRegisteredCharityTest
  | exchangeUnder51_1Or86_1NoControlAcquired
  | fffcShareConditionsMet
  | graduatedRateEstateConditionsMet
  | identifyingDividendUnderAct
  | identifyingShareholderUnderAct
  | incomePeriodForeignAffiliate
  | incomePeriodPrivateCorp
  | incomePeriodResidentNonPrivateCorp
  | increaseFromMoneyShareIssueRedeemedBeforeDividend
  | mainPurposeToCreateRelationOrControlToAvoid55_2
  | ministerOfFinanceDesignationInEffect
  | moreThan50PercentShareCapitalBelongsToParent
  | noUnrelatedPersonEvents55_3a
  | nonResidentGainNotInCanadianTaxableIncome
  | ownsAtLeast10PercentOfClass
  | participantExchangeInContemplationOfDistribution
  | partnershipAssetTestMet
  | personNotResidentInCanada
  | propertyBecameDistributingCorpPropertyOutsideListedRoutes
  | propertyIsCapitalProperty
  | propertyIsShareTrustPartnershipOrOption
  | propertyWithinTcpParagraphs
  | purposeOrResultTest55_2_1bMet
  | qsbcShareConditionsMet
  | qualifiedPersonParasAToFMet
  | recipientHoldsShareReceivingStockDividend
  | redemptionDescribedInPermittedRedemptionParas
  | relatednessDeterminationFor55
  | s55_2AppliesUnder2_1
  | s55_2DividendReceivedInSeries
  | s55_2WouldApplyWithout2_1c
  | s55_2_3Applies
  | s55_2_4AppliesToStockDividend
  | s55_3_01gConditionsMet
  | s55_3_1bEventOccurs
  | s55_6ParasAToDMet
  | s88_1WindingUpOccurred
  | s88_1WindingUpOr87_11AmalgamationOfSwoc
  | shareAcquiredFromPersonalTrustForCapitalInterest
  | shareAcquiredInContemplationOfDistributionNotExcepted
  | shareIssuedUnderFlowThroughAgreement
  | shareOrRightIsFlowThroughShare
  | shareParticipatesBeyondPaidUpPlusPremium
  | shareRedeemedOnStatutoryDissentRight
  | shareRedeemedOrCancelledOutsideDescribedAmalgamation
  | shareWithinGrandfatheredParagraphs
  | specifiedClassParasAToDMet
  | specifiedCorpParasAToDMet
  | specifiedShareholderTestFor3_1bOr3_2h
  | specifiedShareholderTestForQualifiedPersonOr3_1b
  | stockDivFmvExceedsPucIncrease
  | transferBySpecifiedCorpToAcquiror
  | transferOfCorpPropertyToTransferees
  | trustHas132_6MutualFundMeaning
  | trustMeetsPersonalTrustTest
  | twoCorpsRelatedToSameCorp
  | unrelatedAcquisitionsExceed10PercentOfDistribution
  | unrelatedAcquisitionsExceed10PercentOfRetainedProperty
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Income Tax Act (`I-3.3`)
    `ita-capital-gains-definitions` conditions. Numeric and date fields
    carry exact `Nat` thresholds (zero-guarded on `<` comparisons). -/
structure CgDefCase where
  eventYear : Nat := 0
  eventYyyymmdd : Nat := 0
  facts : List CgDefFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `ita-capital-gains-definitions` fact holds for a case. -/
def cgDefFactHolds (c : CgDefCase) (f : CgDefFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Income Tax Act (`I-3.3`)
    `ita-capital-gains-definitions`. Zero string atoms. -/
inductive CgDefCond where
  | hasFact : CgDefFact → CgDefCond
  | eventYearAfter : Nat → CgDefCond
  | eventYearBefore : Nat → CgDefCond
  | eventDateAfter : Nat → CgDefCond
  | eventDateBefore : Nat → CgDefCond
  | and : CgDefCond → CgDefCond → CgDefCond
  | or : CgDefCond → CgDefCond → CgDefCond
  | not : CgDefCond → CgDefCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `ita-capital-gains-definitions` condition against a `CgDefCase`. -/
def evalCgDefCond (c : CgDefCase) : CgDefCond → Bool
  | .hasFact f => cgDefFactHolds c f
  | .eventYearAfter y => y < c.eventYear
  | .eventYearBefore y => 1900 ≤ c.eventYear && c.eventYear < y
  | .eventDateAfter ymd => ymd < c.eventYyyymmdd
  | .eventDateBefore ymd => 19000101 ≤ c.eventYyyymmdd && c.eventYyyymmdd < ymd
  | .and a b => evalCgDefCond c a && evalCgDefCond c b
  | .or a b => evalCgDefCond c a || evalCgDefCond c b
  | .not a => !evalCgDefCond c a

/-- Payment quarter selector for `oas-pension-eligibility-amount`
    (Old Age Security Act, `O-9`, s. 2): the quarter a payment
    quarter commences in, or `unspecified`. -/
inductive OasPensionQuarter where
  | unspecified
  | april
  | july
  | october
  | january
  deriving DecidableEq, Repr

/-- Atomic statutory facts for `oas-pension-eligibility-amount`
    (Old Age Security Act, `O-9`, Part I in part: ss. 2, 2.1, 3, 4,
    4.1, 5, 5.1, 6, 7, 7.1) and `oas-pension-payment` (ss. 8 to 9.3).
    Zero string atoms: numeric and date thresholds live on
    `OasPensionCase`. -/
inductive OasPensionFact where
  -- s. 3(1) status on July 1, 1977 and the s. 4(1) gate
  | wasPensionerOn19770701
  | residedInCanadaOn19770701
  | residedInCanadaAfter18Before19770701
  | heldValidImmigrationVisaOn19770701
  | eligibleForFullPensionUnderS3_1
  | citizenOnDayPrecedingApproval
  | legallyResidentInCanadaOnDayPrecedingApproval
  | citizenOnDayPrecedingCeasingResidence
  | legallyResidentInCanadaOnDayPrecedingCeasingResidence
  -- residence limbs of s. 3(1)(b)(iii) and s. 3(2)(b)
  | residedInCanada10YearsPrecedingApproval
  | residedInCanada1YearPrecedingApproval
  | residentInCanadaOnDayPrecedingApproval
  -- ss. 2.1(1), 3(3), 3(4) amount definitions
  | fullPensionCalculatedUnderSection7
  | fullAmountExcludesS7_1DeferralIncrease
  | yearsResidedRoundedPerS3_4
  | fullMonthlyPensionUnderS7Per2_1_1
  | calculatingPartialPensionUnderS3_3
  -- s. 3(5)
  | partialPensionApplicationApproved
  | increaseBasedOnPostApprovalResidence
  -- s. 4(2)
  | regulationsMadeForS4_1Purposes
  -- ss. 4.1, 5(4) to 5(8) waiver machinery
  | ministerIntendsToWaiveApplicationUnderS5_4
  | availableInfoIncludesPrescribedInfo
  | noEvidenceToTheContrary
  | waiverExercisedOnDayAttains65
  | ministerSatisfiedOnDayAttains65OfQualification
  | beforeDayAttains65
  | inaccuraciesInMinisterInfoUnderS5_5
  | personDeclinesWaiverInWriting
  -- s. 5(1) payment prerequisites
  | qualifiedUnderS3_1OrS3_2
  | applicationMadeOrDeemedOrWaived
  | applicationApproved
  | statutoryExceptionAuthorizesPriorPayment
  -- s. 5(2)
  | allowanceCeasedPayableUnderPartIII
  | cessationByReasonOfAttaining65
  -- s. 5(3) incarceration
  | federalPenitentiarySentence
  | provincialAgreementUnderDesdaS41
  -- s. 5.1 withdrawal
  | writtenWithdrawalNoticeGivenToMinister
  | beforePensionPaymentCommences
  | applicationWithdrawnUnderS5_1_1
  | proposedUseAfterWithdrawal
  | useIsEligibilityDetermination
  -- s. 6 census information
  | requestToAscertainAgeOfPensionerOrApplicant
  | oasRegulationConditionsSatisfied
  -- s. 7(2) indexation inputs
  | adjustmentInPrescribedManner
  | cpiRatioIsFirstToSecondAdjustmentQuarter
  -- ss. 7(5), 7.1 deferral and age-75 inputs
  | fullPensionBaseCalculatedUnderS7_1To4
  | appliesAfterQualifiedForFullPension
  | fullPensionBaseUnderS7_1To4ExcludingS7_5
  | deferralMonthsCountedPerS7_1_4
  | appliesAfterQualifiedForPartialPension
  | partialPensionAtQualUnderS3_3ExcludingS7_5
  | qualifiedToReceiveMonthlyPension
  | personDecidesOtherwise
  | monthWouldBeUnpaidOrSuspendedIfPensioner
  | deferredFullUnderS7_1_1
  | deferredPartialUnderS7_1_2
  -- ss. 8 to 9.3 pension payment (oas-pension-payment)
  | applicationApprovedAfterLastDayOfReceiptMonth
  | earlierEffectiveDatePrescribedByRegulation
  | hasAppliedToReceivePension
  | attained65BeforeApplicationReceived
  | describedInS5_3
  | applicationApprovedWhileIncarcerated
  | releasedFromIncarceration
  | notifiesMinisterInWritingBeforeOrAfterRelease
  | pensionerLeftCanada
  | pensionerContinuesAbsentFromCanada
  | pensionSuspendedUnderS9_1
  | pensionerReturnsToCanada
  | establishesResided20YearsAfter18WhenLeftCanada
  | pensionerCeasesToResideInCanada
  | pensionSuspendedUnderS9_3
  | pensionerResumesResidenceInCanada
  | establishesResided20YearsAfter18WhenCeasedResidence
  | pensionerFailsToComplyWithActOrRegulations
  | pensionSuspendedUnderS9_5
  | pensionerHasCompliedWithProvisions
  | requestMadeToMinisterInWriting
  | ministerApprovesRequestUnderS9_1_1
  | pensionCeasedPayableUnderS9_1_2
  | ministerReceivedRequestUnderS9_1_3
  | pensionSuspendedByVirtueOfS5_3
  | pensionPaymentCommenced
  | cancellationRequestInPrescribedMannerAndTime
  | cancellationRequestGranted
  | amountsRepaidWithinPrescribedTime
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Old Age Security Act (`O-9`)
    Part I pension conditions (`oas-pension-eligibility-amount`,
    ss. 2, 2.1, 3, 4, 4.1, 5, 5.1, 6, 7, 7.1).
    - `paymentQuarter`: the quarter a payment quarter commences in (s. 2).
    - `paymentQuarterStartYyyymmdd`: payment quarter commencement date as
      `YYYYMMDD` (s. 7(1): `19850101`; s. 7(2): after `19850331`;
      ss. 7(5), 7.1(5), 7.1(6): on or after `20220701`).
    - `yyyymm`: benefit month as `YYYYMM` (zero-guarded `≥ 190001` on `<`
      checks; s. 2 payment period seams at `199804` and `199907`;
      s. 7.1(4)(a): before `201307`).
    - `ageYears`: person's age in whole years (ss. 3(1), 3(2): `≥ 65`).
    - `ageYearsOn19770701`: person's age in whole years on July 1, 1977
      (s. 3(1)(b)(i): `≥ 25`).
    - `canadaResYearsAfter18`: aggregate years of residence in Canada after
      age 18 (s. 3(1)(c): `≥ 40`; s. 3(2): `10 ≤ years < 40`, with the
      day-before-approval gate below `20`).
    - `canadaResAggregateMonths`: the same aggregate in months
      (s. 3(4): not an exact multiple of 12 when rounding down bites).
    - `presenceYearsBeforeFinal10` / `absenceYearsDuringFinal10`: aggregate
      presence in Canada before the final 10 years, and aggregate absences
      during those 10 years (s. 3(1)(b)(iii)(B): presence `≥ 3 ×` absence).
    - `attained70Yyyymm` / `attained75Yyyymm`: month the person attains age
      70 or 75 as `YYYYMM` (ss. 7.1(4)(b), 7(5), 7.1(5), 7.1(6): the benefit
      month is after that month).
    - `periodYyyymmdd` / `approvalYyyymmdd`: a claimed payment period day and
      the application approval day as `YYYYMMDD` (s. 5(1): period before
      approval day).
    - `incarcerationPeriodMonth`: which month of an incarceration period a
      payment is in respect of (s. 5(3): beyond the first month).
    - `prisonSentenceDays`: provincial prison sentence length in days
      (s. 5(3)(b): `> 90`).
    - `yearsSinceCensus`: years between a census and the Minister's request
      (s. 6: `> 30`).
    - `cpiFirstAdjQuarterMilli` / `cpiSecondAdjQuarterMilli`: Consumer Price
      Index for the first and second adjustment quarters, scaled by 1000
      (s. 7(4): first strictly lower than second).
    - `cpiDropQuarterSecondAdjQuarterMilli`: Consumer Price Index for the
      second adjustment quarter of the most recent quarter whose first
      adjustment quarter CPI dropped below its second (the s. 7(4) drop
      quarter), scaled by 1000; 0 when there is no earlier drop quarter.
      A later quarter is the recovery quarter when its first adjustment
      quarter CPI is strictly higher than this baseline.
    - `effectiveDateYyyymmdd` / `applicationReceivedYyyymmdd`: the
      approval's earlier effective date and the application receipt day
      as `YYYYMMDD` (s. 8(1): the effective date is not before the
      receipt day).
    - `oneYearBeforeReceiptYyyymmdd` / `attained65Yyyymmdd`: the day
      one year before the receipt day and the day the applicant
      attained 65 as `YYYYMMDD` (s. 8(2): the effective day is not
      before the later of the two).
    - `monthsOutsideCanadaAfterPensioner`: consecutive months the
      pensioner has remained outside Canada after becoming a pensioner,
      exclusive of the month of leaving (s. 9(1): suspension at `≥ 6`).
    - `monthsSinceCeasedResidence`: months passed after the end of the
      month in which the pensioner ceased to reside in Canada
      (s. 9(3): suspension at `≥ 6`).
    - `monthAfterReceiptYyyymm` / `monthChosenByPensionerYyyymm` /
      `paymentCommencementYyyymm`: the month after the Minister
      receives a reinstatement request, the month the pensioner chose
      in it, and the month payment actually commences, as `YYYYMM`
      (s. 9.1(4): commencement is the later of the first two). -/
structure OasPensionCase where
  paymentQuarter : OasPensionQuarter := .unspecified
  paymentQuarterStartYyyymmdd : Nat := 0
  yyyymm : Nat := 0
  ageYears : Nat := 0
  ageYearsOn19770701 : Nat := 0
  canadaResYearsAfter18 : Nat := 0
  canadaResAggregateMonths : Nat := 0
  presenceYearsBeforeFinal10 : Nat := 0
  absenceYearsDuringFinal10 : Nat := 0
  attained70Yyyymm : Nat := 0
  attained75Yyyymm : Nat := 0
  periodYyyymmdd : Nat := 0
  approvalYyyymmdd : Nat := 0
  incarcerationPeriodMonth : Nat := 0
  prisonSentenceDays : Nat := 0
  yearsSinceCensus : Nat := 0
  cpiFirstAdjQuarterMilli : Nat := 0
  cpiSecondAdjQuarterMilli : Nat := 0
  cpiDropQuarterSecondAdjQuarterMilli : Nat := 0
  effectiveDateYyyymmdd : Nat := 0
  applicationReceivedYyyymmdd : Nat := 0
  oneYearBeforeReceiptYyyymmdd : Nat := 0
  attained65Yyyymmdd : Nat := 0
  monthsOutsideCanadaAfterPensioner : Nat := 0
  monthsSinceCeasedResidence : Nat := 0
  monthAfterReceiptYyyymm : Nat := 0
  monthChosenByPensionerYyyymm : Nat := 0
  paymentCommencementYyyymm : Nat := 0
  facts : List OasPensionFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `oas-pension-eligibility-amount` fact holds
    for a case. -/
def oasPensionFactHolds (c : OasPensionCase) (f : OasPensionFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for Old Age Security Act (`O-9`) Part I
    (`oas-pension-eligibility-amount`, ss. 2, 2.1, 3, 4, 4.1, 5, 5.1, 6,
    7, 7.1, and `oas-pension-payment`, ss. 8 to 9.3). Each rule's
    `oasPensionCond` evaluates to `true` when that rule's operative
    legal effect is triggered. Zero string atoms. -/
inductive OasPensionCond where
  | hasFact : OasPensionFact → OasPensionCond
  | paymentQuarterIsSpecified : OasPensionCond
  | paymentQuarterStartEq : Nat → OasPensionCond
  | paymentQuarterStartAfter : Nat → OasPensionCond
  | paymentQuarterStartAtLeast : Nat → OasPensionCond
  | yyyymmBefore : Nat → OasPensionCond
  | yyyymmInRange : Nat → Nat → OasPensionCond
  | yyyymmAfter : Nat → OasPensionCond
  | ageAtLeast : Nat → OasPensionCond
  | ageOn19770701AtLeast : Nat → OasPensionCond
  | canadaResYearsAtLeast : Nat → OasPensionCond
  | canadaResYearsBelow : Nat → OasPensionCond
  | presenceAtLeast3xAbsence : OasPensionCond
  | residenceAggregateNotWholeYears : OasPensionCond
  | residenceDayBeforeApprovalGate : OasPensionCond
  | monthAfterAttained70Month : OasPensionCond
  | monthAfterAttained75Month : OasPensionCond
  | periodBeforeApprovalDay : OasPensionCond
  | incarcerationMonthBeyondFirst : OasPensionCond
  | prisonSentenceDaysAbove : Nat → OasPensionCond
  | yearsSinceCensusAbove : Nat → OasPensionCond
  | cpiFirstBelowSecond : OasPensionCond
  | cpiDropBaselineSet : OasPensionCond
  | cpiRecoveryAboveDropBaseline : OasPensionCond
  | effectiveDateNotBeforeReceiptDay : OasPensionCond
  | effectiveDateNotBeforeLaterFloor : OasPensionCond
  | monthsOutsideCanadaAtLeast : Nat → OasPensionCond
  | monthsSinceCeasedResidenceAtLeast : Nat → OasPensionCond
  | paymentCommencesInLaterOfMonths : OasPensionCond
  | and : OasPensionCond → OasPensionCond → OasPensionCond
  | or : OasPensionCond → OasPensionCond → OasPensionCond
  | not : OasPensionCond → OasPensionCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `oas-pension-eligibility-amount` condition
    against an `OasPensionCase`. -/
def evalOasPensionCond (c : OasPensionCase) : OasPensionCond → Bool
  | .hasFact f => oasPensionFactHolds c f
  | .paymentQuarterIsSpecified => c.paymentQuarter != .unspecified
  | .paymentQuarterStartEq ymd => c.paymentQuarterStartYyyymmdd == ymd
  | .paymentQuarterStartAfter ymd => ymd < c.paymentQuarterStartYyyymmdd
  | .paymentQuarterStartAtLeast ymd => ymd ≤ c.paymentQuarterStartYyyymmdd
  | .yyyymmBefore ym => 190001 ≤ c.yyyymm && c.yyyymm < ym
  | .yyyymmInRange lo hi => lo ≤ c.yyyymm && c.yyyymm < hi
  | .yyyymmAfter ym => ym < c.yyyymm
  | .ageAtLeast n => n ≤ c.ageYears
  | .ageOn19770701AtLeast n => n ≤ c.ageYearsOn19770701
  | .canadaResYearsAtLeast n => n ≤ c.canadaResYearsAfter18
  | .canadaResYearsBelow n => c.canadaResYearsAfter18 < n
  | .presenceAtLeast3xAbsence =>
      3 * c.absenceYearsDuringFinal10 ≤ c.presenceYearsBeforeFinal10
  | .residenceAggregateNotWholeYears => c.canadaResAggregateMonths % 12 != 0
  | .residenceDayBeforeApprovalGate =>
      20 ≤ c.canadaResYearsAfter18 ||
        oasPensionFactHolds c .residentInCanadaOnDayPrecedingApproval
  | .monthAfterAttained70Month =>
      190001 ≤ c.attained70Yyyymm && c.attained70Yyyymm < c.yyyymm
  | .monthAfterAttained75Month =>
      190001 ≤ c.attained75Yyyymm && c.attained75Yyyymm < c.yyyymm
  | .periodBeforeApprovalDay =>
      19000101 ≤ c.periodYyyymmdd && c.periodYyyymmdd < c.approvalYyyymmdd
  | .incarcerationMonthBeyondFirst => 2 ≤ c.incarcerationPeriodMonth
  | .prisonSentenceDaysAbove n => n < c.prisonSentenceDays
  | .yearsSinceCensusAbove n => n < c.yearsSinceCensus
  | .cpiFirstBelowSecond =>
      0 < c.cpiFirstAdjQuarterMilli &&
        c.cpiFirstAdjQuarterMilli < c.cpiSecondAdjQuarterMilli
  | .cpiDropBaselineSet => 0 < c.cpiDropQuarterSecondAdjQuarterMilli
  | .cpiRecoveryAboveDropBaseline =>
      0 < c.cpiDropQuarterSecondAdjQuarterMilli &&
        c.cpiDropQuarterSecondAdjQuarterMilli < c.cpiFirstAdjQuarterMilli
  | .effectiveDateNotBeforeReceiptDay =>
      19000101 ≤ c.applicationReceivedYyyymmdd &&
        c.applicationReceivedYyyymmdd ≤ c.effectiveDateYyyymmdd
  | .effectiveDateNotBeforeLaterFloor =>
      19000101 ≤ c.oneYearBeforeReceiptYyyymmdd &&
        19000101 ≤ c.attained65Yyyymmdd &&
        max c.oneYearBeforeReceiptYyyymmdd c.attained65Yyyymmdd ≤
          c.effectiveDateYyyymmdd
  | .monthsOutsideCanadaAtLeast n => n ≤ c.monthsOutsideCanadaAfterPensioner
  | .monthsSinceCeasedResidenceAtLeast n =>
      n ≤ c.monthsSinceCeasedResidence
  | .paymentCommencesInLaterOfMonths =>
      190001 ≤ c.monthAfterReceiptYyyymm &&
        190001 ≤ c.monthChosenByPensionerYyyymm &&
        c.paymentCommencementYyyymm ==
          max c.monthAfterReceiptYyyymm c.monthChosenByPensionerYyyymm
  | .and a b => evalOasPensionCond c a && evalOasPensionCond c b
  | .or a b => evalOasPensionCond c a || evalOasPensionCond c b
  | .not a => !evalOasPensionCond c a

/-- Atomic statutory facts for Criminal Code (C-46) ss. 240.1 to 243
    (`cc-maid-suicide-organs`: trafficking in human organs, counselling
    or aiding suicide, medical assistance in dying eligibility,
    safeguards, advance consent, witnesses, independence, reporting,
    forgery/destruction of documents, neglect in childbirth, and
    concealing body of child). -/
inductive CcMaidFact where
  | abetsPersonInDyingBySuicide
  | actsAtOtherPersonsExplicitRequest
  | actsOnBehalfAtDirectionOrInAssociationWithRemover
  | aidsPersonToDieBySuicide
  | assessmentsCompleted
  | beforeAnyPharmacistDispensesSubstance
  | beforeProvidingMaid
  | bothPractitionersOpineCapacityLossImminent
  | capableOfHealthDecisions
  | carriesOutParticipatesOrFacilitatesOrganRemoval
  | causesEnduringIntolerableUnrelievableSuffering
  | childDiesNearBirthAsResultOfFailure
  | childPermanentlyInjuredAsResultOfFailure
  | commitsForgeryInRelationToMaidRequest
  | committedOffence240_1_1
  | committedOffence240_1_2
  | committedOffence241_4_1
  | committedOffence241_4_2
  | conditionIsMentalIllnessOnly
  | consentedInWrittenArrangementToAdminIfCapacityLost
  | consultationWithDisabilitiesMinisterAppropriate
  | counselsPersonToDieBySuicide
  | demonstratesRefusalOrResistanceByWordsSoundsOrGestures
  | destroysDocumentRelatingToMaidRequest
  | directlyInvolvedInProvidingHealthCareToRequester
  | directlyProvidesPersonalCareToRequester
  | dispensedFurtherToPractitionerMaidPrescription
  | disposesOfDeadBodyOfChild
  | doesAnythingInConnectionWithOrganRemoval
  | doesAnythingToAidPractitionerProvideMaid
  | eligibleForCanadianGovFundedHealthServicesOrWaitingPeriod
  | enteredWrittenArrangementForAdminOnSpecifiedDay
  | enteredWrittenArrangementForPresenceAndSecondSubstance
  | entitledToAutonomouslyDiagnoseTestPrescribeAndTreat
  | entitledUnderProvincialLawAsNpOrEquivalent
  | exemptedUnderS241_31_3Regulations
  | failsToProvideReasonableDeliveryAssistance
  | finalConsentWaiverS241_2_3_2Applies
  | firstPractitionerConsidersShorterPeriodAppropriate
  | givesInformedConsentAfterSufferingReliefAndPalliativeInfo
  | guidelinesConcernDeathCertificatesWhereMaidProvided
  | hasGrievousAndIrremediableMedicalCondition
  | hasLostCapacityToConsentToMaid
  | hasReasonableButMistakenBeliefAboutExemptionFact
  | hasSeriousAndIncurableIllnessDiseaseOrDisability
  | healthCareProfessionalProvidesLawfulMaidInfo
  | inAdvancedStateOfIrreversibleDeclineInCapability
  | informedOfRiskOfLosingCapacityBeforeSpecifiedDay
  | intendsChildShallNotLive
  | intendsInterfereWithAccessToMaid
  | intendsInterfereWithInvokingMaidExemption
  | intendsInterfereWithLawfulAssessment
  | intendsInterfereWithS241_31InfoProvision
  | intendsToConcealBirthOfChild
  | intendsToConcealMotherDeliveredOfChild
  | invokesExemptionInS241_2_To_5
  | isFemalePregnantAndAboutToBeDelivered
  | isProvidingMaidPractitioner
  | isRegisteredNurse
  | isSecondOpinionPractitioner
  | knowinglyContravenesS241_31_3Regulations
  | knowinglyFailsNonWaivableSafeguardOrS241_2_8
  | knowinglyFailsS241_2_3_h
  | knowsNeitherDonorNorAuthorizedGaveInformedConsent
  | knowsOrBelievesBeneficiaryOrMaterialBenefitFromDeath
  | knowsOrganObtainedForConsideration
  | lostCapacityAfterSelfAdministeringS241_2Substance
  | madeVoluntaryRequestFreeOfExternalPressure
  | maidProvidedInAccordanceWithS241_2
  | maidProvidedOnBasisOfAdvanceConsentS241_2_3_2_a_iv
  | metS241_2_1AndOtherS241_2_3SafeguardsBeforeCapacityLoss
  | ministerConsidersRegulationsNecessary
  | ministerConsultedProvincialHealthRepresentatives
  | ministerPerformingS241_31_3FunctionsOrDuties
  | naturalDeathReasonablyForeseeable
  | obtainsOrganForTransplantIntoSelfOrOther
  | obtainsParticipatesOrFacilitatesObtainingOrganFromOther
  | ownsOrOperatesRequesterCareOrResidenceFacility
  | paidToProvideCareToRequester
  | personHasDifficultyCommunicating
  | pharmacistDispensesSubstanceInConnectionWithMaid
  | pharmacistDispensesSubstanceToNonPractitioner
  | pharmacistOrTechKnowinglyFailsS241_31_2
  | pharmacyTechnicianDispensesSubstanceToAidPractitionerMaid
  | practitionerAdministersLethalSubstanceAtRequest
  | practitionerCarriesOutS241_2_1Assessment
  | practitionerConnectedAffectingObjectivity
  | practitionerIsMentorOrSupervisorOfOther
  | practitionerKnowinglyFailsS241_31_1
  | practitionerKnowsOrBelievesNonStandardBenefitFromDeath
  | practitionerPrescribesOrObtainsSubstanceForMaid
  | practitionerPrescribesOrProvidesSubstanceForSelfAdminAtRequest
  | practitionerProvidesMaidToPerson
  | practitionerReceivesWrittenMaidRequest
  | preliminaryAssessorKnowinglyFailsS241_31_1_1
  | providesHealthOrPersonalCareAsPrimaryOccupation
  | providingPractitionerHasConditionExpertise
  | purposeIsAidSelfAdministerPrescribedMaidSubstance
  | purposeIsTransplantIntoSelfOrOther
  | recklessAsToConsideration
  | recklessAsToInformedConsent
  | regsCoverClassExemptionsFromS241_31_1_To_2
  | regsCoverDisposal
  | regsCoverMonitoringProvisionAndCollection
  | regsCoverProtectionPublicationAndDisclosure
  | regsCoverUseAnalysisAndInterpretation
  | requestInWritingSignedDatedByProxyUnderS241_2_4
  | requestInWritingSignedDatedByRequester
  | requestSignedDatedAfterInformedOfGimcByPractitioner
  | requesterUnableToSignAndDateRequest
  | responsibleForPreliminaryS241_2_1Assessments
  | secondPractitionerHasConditionExpertise
  | secondSubstanceAdministeredPerArrangementTerms
  | selfAdministeredFirstSubstanceAndDidNotDieWithinPeriod
  | signsAndDatesInPresenceOnBehalfAndExpressDirection
  | substanceAdministeredPerArrangementTerms
  | understandsNatureOfMaidRequest
  | wordsSoundsGesturesInvoluntaryResponseToContact
  deriving DecidableEq, Repr

/-- Typed evaluation scenario for Criminal Code ss. 240.1 to 243
    (`cc-maid-suicide-organs`). Carries boolean statutory facts plus the
    statutory age threshold (`ageYears`, >= 18 in ss. 241.2(1)(b),
    241.2(4), 241.2(5), and 241.2(5.1)) and clear-day waiting-period count
    (`clearDaysSinceFirstAssessment`, >= 90 in s. 241.2(3.1)(i)). -/
structure CcMaidCase where
  facts : List CcMaidFact := []
  ageYears : Nat := 0
  clearDaysSinceFirstAssessment : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition AST for Criminal Code ss. 240.1 to 243
    (`cc-maid-suicide-organs`). -/
inductive CcMaidCond where
  | fact : CcMaidFact → CcMaidCond
  | ageYearsAtLeast : Nat → CcMaidCond
  | clearDaysAtLeast : Nat → CcMaidCond
  | not : CcMaidCond → CcMaidCond
  | and : CcMaidCond → CcMaidCond → CcMaidCond
  | or : CcMaidCond → CcMaidCond → CcMaidCond
  deriving DecidableEq, Repr

/-- Evaluate a `CcMaidCond` against a `CcMaidCase`. -/
def evalCcMaidCond (c : CcMaidCase) : CcMaidCond → Bool
  | .fact f => c.facts.contains f
  | .ageYearsAtLeast n => decide (c.ageYears ≥ n)
  | .clearDaysAtLeast n => decide (c.clearDaysSinceFirstAssessment ≥ n)
  | .not a => !(evalCcMaidCond c a)
  | .and a b => evalCcMaidCond c a && evalCcMaidCond c b
  | .or a b => evalCcMaidCond c a || evalCcMaidCond c b
/-- Atomic statutory facts for Canada Student Financial Assistance Act
    (S-22.7) ss. 2 to 6.5 (`csfa-loans-agreements`: definitions,
    authorities, lender agreements, qualifying-student agreements,
    service-provider agreements, electronic public-money deposits,
    mandatory denial for foreign private for-profit institutions, and
    Minister's suspension/denial and provincial-alignment powers). -/
inductive CsfaLaFact where
  | agreementRespectsAdministrationOfMinisterLoansOrAssistance
  | applicationMadeByQualifyingStudent
  | authorityDesignatedForProvinceUnderS3_1
  | biaAssignmentFiledNotCancelledOrDeemedOrBankruptcyOrder
  | biaDiv1Or2ProposalApprovedOrDeemedApproved
  | biaPartXConsolidationOrderGranted
  | carriesOnBusinessInCanada
  | collectedOrReceivedElectronicallyUnderS6_2_1Agreement
  | compliesWithRegulations
  | counterpartyIsServiceProvider
  | designatedByGovernorInCouncilAsMinister
  | designatedInstitutionOutsideCanada
  | directiveGivenUnderS4_2
  | enrolledAtDesignatedInstitution
  | incorporatedUnderFederalLaw
  | incorporatedUnderProvincialLaw
  | insolvencyEventBeforeMonthFollowingFtCessation
  | institutionDesignatedUnderS3_1
  | institutionIsForProfit
  | institutionIsPrivate
  | institutionOffersPostSecondaryCourses
  | intendsToAttendDesignatedInstitutionIfFinanciallyPossible
  | isAdjustedAmountForLenderInadvertentError
  | isAmountPaidUnderReg15_1_l
  | isBankActFinancialInstitution
  | isCanadianCitizen
  | isFormOrInfoGivenOnForm
  | isFullTimeStudent
  | isInterestReceivedByServiceProviderOnSuchMoney
  | isLossOnFullTimeStudentLoan
  | isMemberOfPrivyCouncilForCanada
  | isOtherAmountMinisterConsidersAppropriate
  | isOtherCorporation
  | isPartTimeStudent
  | isPartyToS5AgreementWithMinister
  | isPayableStudentLoanForPurchase
  | isPermanentResidentUnderIRPA
  | isPreApr2023Reg15_1_nInterestEquivalent
  | isPreApr2023S7_1InterestEquivalent
  | isPrincipalAndInterestTerminatedUnderS10OrS11
  | isProtectedPersonUnderIRPA
  | isPublicMoney
  | isRegisteredIndianUnderIndianAct
  | isRepaidAssistanceOrCslaGuaranteedLoanOrInterest
  | isRiskPremiumForLendingRisks
  | meaningAssignedByRegulations
  | ministerConsidersAgreementAppropriate
  | ministerOfFinanceConcurs
  | ministerSatisfiedCompellingReasonsExist
  | periodOfStudiesAtPostSecondaryLevel
  | prescribedByMinister
  | prescribedByRegulations
  | provinceSuspendedOrDeniedForClass
  | provincialOrderlyPaymentOfDebtsReliefGranted
  | qualifiedForEnrolmentAtDesignatedInstitution
  | specifiedEducationalInstitutionUnderCSLA
  | termsCouldHaveFinancialImpactOnCrown
  | usedInRespectOfLoanYearBeforeS2InForce
  | wouldConstituteRiskToIntegrityOfAssistance
  | wouldExposeStudentsOrCrownToFinancialRisk
  | wouldExposeStudentsOrCrownToSignificantFinancialRisk
  | wouldFacilitateInstitutionOffenceUnderActOfParliament
  | wouldFacilitateStudentOrInstitutionOffenceUnderActOfParliament
  deriving DecidableEq, Repr

/-- Typed evaluation scenario for CSFA ss. 2 to 6.5
    (`csfa-loans-agreements`). Carries boolean statutory facts plus
    `yearsWithoutBorrowerPayment` (>= 1 in s. 5(a)(vi)),
    `businessDaysSinceCollection` (<= 2 in s. 6.2(2)), and
    `requestedAssistanceCents` / `s12MaximumCents` (s. 5(c)). -/
structure CsfaLaCase where
  facts : List CsfaLaFact := []
  yearsWithoutBorrowerPayment : Nat := 0
  businessDaysSinceCollection : Nat := 0
  requestedAssistanceCents : Nat := 0
  s12MaximumCents : Nat := 1000
  deriving DecidableEq, Repr

/-- Typed condition AST for CSFA ss. 2 to 6.5 (`csfa-loans-agreements`). -/
inductive CsfaLaCond where
  | fact : CsfaLaFact → CsfaLaCond
  | yearsWithoutPaymentAtLeast : Nat → CsfaLaCond
  | businessDaysSinceCollectionAtMost : Nat → CsfaLaCond
  | amountNotExceedingS12Max : CsfaLaCond
  | not : CsfaLaCond → CsfaLaCond
  | and : CsfaLaCond → CsfaLaCond → CsfaLaCond
  | or : CsfaLaCond → CsfaLaCond → CsfaLaCond
  deriving DecidableEq, Repr

/-- Evaluate a `CsfaLaCond` against a `CsfaLaCase`. -/
def evalCsfaLaCond (c : CsfaLaCase) : CsfaLaCond → Bool
  | .fact f => c.facts.contains f
  | .yearsWithoutPaymentAtLeast n => decide (c.yearsWithoutBorrowerPayment ≥ n)
  | .businessDaysSinceCollectionAtMost n => decide (c.businessDaysSinceCollection ≤ n)
  | .amountNotExceedingS12Max => decide (c.requestedAssistanceCents ≤ c.s12MaximumCents)
  | .not a => !(evalCsfaLaCond c a)
  | .and a b => evalCsfaLaCond c a && evalCsfaLaCond c b
  | .or a b => evalCsfaLaCond c a || evalCsfaLaCond c b

/-- Atomic statutory facts for `cpp-survivor-death-payment` (Canada Pension Plan,
    `C-8`, Part II — s. 60(3)–(5), ss. 71–73, s. 74(2)(b)/(3)/(3.1), s. 75(2),
    s. 76(2)–(3)). Zero string atoms: numeric and date thresholds live on
    `CppSdpCase`. -/
inductive CppSdpFact where
  | benefitWouldHaveBeenPayableBeforeDeath
  | applicationMadeBeforeDeath
  | applicantHasDecisionMakingOrMinisterDirected
  | appliedUnderS60_2Or3
  | benefitWouldHaveBeenPayableToDeceased
  | deceasedEntitledBeforeDeath
  | deceasedIsS60_3ChildOrOrphan
  | decisionMakerAppliedBeforeDeath
  | deathBenefitApproved
  | ministerSatisfiedNoEstate
  | estateDidNotApplyInPrescribedTime
  | deathBenefitBelowPrescribedAmount
  | payeePrescribedByReg
  | paymentMadeUnderS71_2
  | claimByApplicantAfterPayment
  | survivorPensionApproved
  | subpara44_1d_iApplies
  | subpara44_1d_iiApplies
  | survivorWithDependentChildren
  | survivorIsDisabled
  | survivorPensionPayableToBeneficiary
  | deathBeforeS73_2InForce
  | marriedSurvivorPensionPayableBeforeInForce
  | clpSurvivorApprovedNotOldSpouseDef
  | divisionApprovedUnderS55_1_1b
  | orphanBenefitApproved
  | childOrOrphanBenefitAlreadyPayable
  | otherContributorIsAnotherParent
  | evidenceToTheContrary
  | childIsDisabledContributorsChild
  | contributorHasSurvivorAndOrphan
  | orphanBenefitPayable
  | childCeasesToBeDependentChild
  | childDiesInMonth
  | disabledChildBenefitCeasesOnContributorDeath
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Canada Pension Plan (`C-8`) Part II
    `cpp-survivor-death-payment` conditions. Numeric and date fields carry
    exact `Nat` thresholds (zero-guarded on `<` date comparisons). -/
structure CppSdpCase where
  deathYyyymmdd : Nat := 0
  childAgeAtDeath : Nat := 0
  monthsAfterDeathApplied : Nat := 0
  survivorAgeAtDeath : Nat := 0
  survivorAge : Nat := 0
  monthsRetroactive : Nat := 0
  newCohabitationMonths : Nat := 0
  totalBenefitContributors : Nat := 0
  parentingTimePercent : Nat := 0
  personAgeAtContributorDeath : Nat := 0
  facts : List CppSdpFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `cpp-survivor-death-payment` fact holds for a case. -/
def cppSdpFactHolds (c : CppSdpCase) (f : CppSdpFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for `cpp-survivor-death-payment` (CPP `C-8`).
    Zero string atoms. -/
inductive CppSdpCond where
  | hasFact : CppSdpFact → CppSdpCond
  | deathDateAfter : Nat → CppSdpCond
  | deathDateBefore : Nat → CppSdpCond
  | deathDateAtLeast : Nat → CppSdpCond
  | childAgeAtDeathBelow : Nat → CppSdpCond
  | monthsAfterDeathAppliedAtMost : Nat → CppSdpCond
  | survivorAgeAtDeathAtLeast : Nat → CppSdpCond
  | survivorAgeBelow : Nat → CppSdpCond
  | survivorAgeAtLeast : Nat → CppSdpCond
  | monthsRetroactiveAtMost : Nat → CppSdpCond
  | newCohabitationMonthsAtLeast : Nat → CppSdpCond
  | totalBenefitContributorsAbove : Nat → CppSdpCond
  | parentingTimePercentAtLeast : Nat → CppSdpCond
  | personAgeAtContributorDeathAtLeast : Nat → CppSdpCond
  | and : CppSdpCond → CppSdpCond → CppSdpCond
  | or : CppSdpCond → CppSdpCond → CppSdpCond
  | not : CppSdpCond → CppSdpCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `cpp-survivor-death-payment` condition against a `CppSdpCase`. -/
def evalCppSdpCond (c : CppSdpCase) : CppSdpCond → Bool
  | .hasFact f => cppSdpFactHolds c f
  | .deathDateAfter ymd => ymd < c.deathYyyymmdd
  | .deathDateBefore ymd => 19000101 ≤ c.deathYyyymmdd && c.deathYyyymmdd < ymd
  | .deathDateAtLeast ymd => ymd ≤ c.deathYyyymmdd
  | .childAgeAtDeathBelow n => c.childAgeAtDeath < n
  | .monthsAfterDeathAppliedAtMost n => c.monthsAfterDeathApplied ≤ n
  | .survivorAgeAtDeathAtLeast n => n ≤ c.survivorAgeAtDeath
  | .survivorAgeBelow n => c.survivorAge < n
  | .survivorAgeAtLeast n => n ≤ c.survivorAge
  | .monthsRetroactiveAtMost n => c.monthsRetroactive ≤ n
  | .newCohabitationMonthsAtLeast n => n ≤ c.newCohabitationMonths
  | .totalBenefitContributorsAbove n => n < c.totalBenefitContributors
  | .parentingTimePercentAtLeast n => n ≤ c.parentingTimePercent
  | .personAgeAtContributorDeathAtLeast n => n ≤ c.personAgeAtContributorDeath
  | .and a b => evalCppSdpCond c a && evalCppSdpCond c b
  | .or a b => evalCppSdpCond c a || evalCppSdpCond c b
  | .not a => !evalCppSdpCond c a
/-- Atomic statutory facts for `cc-duties-negligence` (Criminal Code,
    `C-46`, Part VIII ss. 214–221). Zero string atoms: age and maintenance-
    failure duration thresholds live on `CcDnCase`. -/
inductive CcDnFact where
  | personUnderCharge
  | unableToWithdrawFromCharge
  | unableToProvideSelfNecessaries
  | dutyUnder215_1aOr1b
  | dutyUnder215_1c
  | failsToPerformDuty
  | hasLawfulExcuse
  | inDestituteOrNecessitousCircumstances
  | endangersLife
  | causesOrLikelyPermanentHealthEndangerment
  | causesOrLikelyPermanentHealthInjury
  | proceedingsUnderS215
  | evidenceRecognizedChild
  | evidenceToTheContrary
  | receivedNecessariesFromPersonWithoutLegalDuty
  | undertakesMedicalOrLifeEndangeringAct
  | isCaseOfNecessity
  | undertakesToDoAct
  | omissionMayBeDangerousToLife
  | undertakesOrHasAuthorityToDirectWork
  | unlawfullyAbandonsOrExposesChild
  | actsOrOmitsLegalDuty
  | showsWantonOrRecklessDisregardForLifeOrSafety
  | causesDeathByCriminalNegligence
  | firearmUsedInOffence
  | causesBodilyHarmByCriminalNegligence
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Criminal Code (`C-46`) Part VIII
    `cc-duties-negligence` conditions (ss. 214–221). -/
structure CcDnCase where
  childAge : Nat := 0
  maintenanceFailureMonths : Nat := 0
  facts : List CcDnFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `cc-duties-negligence` fact holds for a case. -/
def ccDnFactHolds (c : CcDnCase) (f : CcDnFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for `cc-duties-negligence` (C-46, ss. 214–221).
    Zero string atoms. -/
inductive CcDnCond where
  | hasFact : CcDnFact → CcDnCond
  | childAgeBelow : Nat → CcDnCond
  | maintenanceFailureMonthsAtLeast : Nat → CcDnCond
  | and : CcDnCond → CcDnCond → CcDnCond
  | or : CcDnCond → CcDnCond → CcDnCond
  | not : CcDnCond → CcDnCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `cc-duties-negligence` condition against a `CcDnCase`. -/
def evalCcDnCond (c : CcDnCase) : CcDnCond → Bool
  | .hasFact f => ccDnFactHolds c f
  | .childAgeBelow n => c.childAge < n
  | .maintenanceFailureMonthsAtLeast n => n ≤ c.maintenanceFailureMonths
  | .and a b => evalCcDnCond c a && evalCcDnCond c b
  | .or a b => evalCcDnCond c a || evalCcDnCond c b
  | .not a => !evalCcDnCond c a

/-- Atomic statutory facts for `cc-sexual-commodification` (Criminal Code,
    `C-46`, Part VIII ss. 286.1–286.5). Zero string atoms: the under-18
    threshold lives on `CcScCase` as a typed `Nat`. -/
inductive CcScFact where
  | obtainsSexualServicesForConsideration
  | communicatesToObtainSexualServicesForConsideration
  | prosecutedByIndictment
  | prosecutedBySummaryConviction
  | inPublicPlaceOrOpenToPublicView
  | placeIsOrNextToProtectedPlace
  | caseUnder286_1_1_a_i
  | earlierConviction286_1_2
  | earlierConvictionFormer212_4
  | receivesMaterialBenefit
  | knowsBenefitDerivedFrom286_1_1
  | knowsBenefitDerivedFrom286_1_2
  | evidenceLivesWithOrHabituallyInCompanyOfProvider
  | evidenceToTheContrary
  | benefitInLegitimateLivingArrangement
  | benefitFromLegalOrMoralObligation
  | benefitForServiceOrGoodOfferedToGeneralPublicOnSameTerms
  | benefitForServiceOrGoodNotOfferedToGeneralPublic
  | counselledOrEncouragedProvider
  | benefitProportionateToValue
  | commitsOffence286_2_1Or2
  | usedOrThreatenedViolenceIntimidationCoercion
  | abusedPositionOfTrustPowerAuthority
  | providedIntoxicatingSubstanceToAidProvider
  | engagedInConduct286_3Offence
  | benefitInCommercialEnterprise
  | convictedOf286_2Offence
  | procuresPersonToOfferSexualServices
  | facilitates286_1_1ByRecruitingHoldingOrControl
  | facilitates286_1_2ByRecruitingHoldingOrControl
  | knowinglyAdvertisesSexualServicesOffer
  | benefitDerivedFromOwnSexualServices
  | advertisementRelatesToOwnSexualServices
  | prosecutedAsPartyNotPrincipal
  | offenceRelatesToOwnSexualServices
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Criminal Code (`C-46`) Part VIII
    `cc-sexual-commodification` conditions (ss. 286.1–286.5). -/
structure CcScCase where
  providerAge : Nat := 0
  facts : List CcScFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `cc-sexual-commodification` fact holds for a case. -/
def ccScFactHolds (c : CcScCase) (f : CcScFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for `cc-sexual-commodification` (C-46,
    ss. 286.1–286.5). Zero string atoms. -/
inductive CcScCond where
  | hasFact : CcScFact → CcScCond
  | providerAgeBelow : Nat → CcScCond
  | and : CcScCond → CcScCond → CcScCond
  | or : CcScCond → CcScCond → CcScCond
  | not : CcScCond → CcScCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `cc-sexual-commodification` condition against a
    `CcScCase`. -/
def evalCcScCond (c : CcScCase) : CcScCond → Bool
  | .hasFact f => ccScFactHolds c f
  | .providerAgeBelow n => c.providerAge < n
  | .and a b => evalCcScCond c a && evalCcScCond c b
  | .or a b => evalCcScCond c a || evalCcScCond c b
  | .not a => !evalCcScCond c a
/-- Atomic statutory facts for `cc-parties-defences` (Criminal Code,
    `C-46`, ss. 21–24, 33.1–35, 43, 45 and 46(4)). Zero string atoms:
    this block carries no numeric thresholds, so every lifted fact
    lives on `CcPdCase` as a `CcPdFact`. Evaluative standards the
    text states in words (marked departure, reasonableness) are
    carried as fact atoms; their case-law content stays in the
    rules' statements, as before. -/
inductive CcPdFact where
  | counselsAnotherToBeParty
  | otherCommitsOffenceInConsequenceOfCounselling
  | knewOrOughtToHaveKnownOffenceLikely
  | offenceRequiresProofOfNegligence
  | representativePartyWithinAuthority
  | seniorOfficerMarkedlyDepartsStandardOfCare
  | offenceRequiresProofOfFaultOtherThanNegligence
  | intentAtLeastInPartToBenefitOrganization
  | seniorOfficerPartyWithinAuthority
  | seniorOfficerDirectsWorkOfRepresentatives
  | seniorOfficerFailsToStopRepresentative
  | knowsOtherHasBeenPartyToOffence
  | receivesComfortsOrAssistsToEnableEscape
  | intentToCommitOffence
  | actOrOmissionToCarryOutIntention
  | offenceWithin33_1_3
  | lacksGeneralIntentOrVoluntarinessByExtremeIntoxication
  | allOtherElementsOfOffencePresent
  | markedDepartureBeforeExtremeIntoxication
  | beliefOnReasonableGroundsPeaceablePossession
  | beliefOnReasonableGroundsOtherEnteringTakingOrDamaging
  | actForPurposeOfPreventingOrRetaking
  | actReasonableInCircumstances
  | possessorHasNoClaimOfRight
  | otherEntitledToPossessionByLaw
  | otherActingUnderLawInAdministrationOrEnforcement
  | beliefOnReasonableGroundsOtherActingUnlawfully
  | forceUsedByWayOfCorrection
  | forceTowardPupilOrChildUnderCare
  | forceDoesNotExceedReasonable
  | operationForBenefitOfPerson
  | operationWithReasonableCareAndSkill
  | reasonableToPerformOperation
  | treasonToConspire
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Criminal Code (`C-46`)
    `cc-parties-defences` conditions (ss. 21–24, 33.1–35, 43, 45
    and 46(4)). -/
structure CcPdCase where
  facts : List CcPdFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `cc-parties-defences` fact holds for a case. -/
def ccPdFactHolds (c : CcPdCase) (f : CcPdFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for `cc-parties-defences` (C-46,
    ss. 21–24, 33.1–35, 43, 45 and 46(4)). Zero string atoms. -/
inductive CcPdCond where
  | hasFact : CcPdFact → CcPdCond
  | and : CcPdCond → CcPdCond → CcPdCond
  | or : CcPdCond → CcPdCond → CcPdCond
  | not : CcPdCond → CcPdCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `cc-parties-defences` condition against a `CcPdCase`. -/
def evalCcPdCond (c : CcPdCase) : CcPdCond → Bool
  | .hasFact f => ccPdFactHolds c f
  | .and a b => evalCcPdCond c a && evalCcPdCond c b
  | .or a b => evalCcPdCond c a || evalCcPdCond c b
  | .not a => !evalCcPdCond c a
/-- Atomic statutory facts for `cc-foundations-general` (Criminal Code,
    `C-46`, Part I ss. 2.1–6 and 8–20). Zero string atoms: the under-12
    threshold of s. 13 lives on `CcFgCase` as a typed `Nat`. -/
inductive CcFgFact where
  | provisionInListedVictimSections
  | victimDeadOrIncapable
  | isAccusedInRelationToOffence
  | foundGuiltyOfOffence
  | foundNotCriminallyResponsibleMentalDisorder
  | foundUnfitToStandTrial
  | proceedingArisesFromRelatedConduct
  | proceedingArisesFromActThatWouldBeOffenceInCanada
  | subjectToDppAct
  | otherwiseProvidedOrOrdered
  | doneFromBenchAndReducedToWriting
  | valueOfValuableSecurityIsMaterial
  | offenceRelatesToSubjectDealtWithInAnotherAct
  | enactmentCreatesOffenceAndAuthorizesPunishment
  | summaryContemptInFaceOfCourt
  | summaryContemptNotInFaceOfCourt
  | punishmentImposed
  | offenceUnderMoreThanOneAct
  | contraryIntentionAppears
  | actInObedienceToDeFactoSovereignLaws
  | sufferingFromMentalDisorder
  | incapableOfAppreciatingNatureAndQuality
  | incapableOfKnowingActWasWrong
  | compulsionByThreatsFromPresentPerson
  | believesThreatsWillBeCarriedOut
  | partyToConspiracyOrAssociationSubjectToCompulsion
  | offenceIsExcludedFromS17
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Criminal Code (`C-46`) Part I
    `cc-foundations-general` conditions (ss. 2.1–6 and 8–20). -/
structure CcFgCase where
  ageYears : Nat := 0
  facts : List CcFgFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `cc-foundations-general` fact holds for a case. -/
def ccFgFactHolds (c : CcFgCase) (f : CcFgFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for `cc-foundations-general` (C-46,
    ss. 2.1–6 and 8–20). Zero string atoms. -/
inductive CcFgCond where
  | hasFact : CcFgFact → CcFgCond
  | ageBelow : Nat → CcFgCond
  | and : CcFgCond → CcFgCond → CcFgCond
  | or : CcFgCond → CcFgCond → CcFgCond
  | not : CcFgCond → CcFgCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `cc-foundations-general` condition against a `CcFgCase`. -/
def evalCcFgCond (c : CcFgCase) : CcFgCond → Bool
  | .hasFact f => ccFgFactHolds c f
  | .ageBelow n => c.ageYears < n
  | .and a b => evalCcFgCond c a && evalCcFgCond c b
  | .or a b => evalCcFgCond c a || evalCcFgCond c b
  | .not a => !evalCcFgCond c a
/-- Atomic statutory facts for Criminal Code (C-46) ss. 229 to 240
    (`cc-murder-manslaughter`: murder, first-degree and second-degree murder
    classifications, provocation, infanticide, manslaughter, killing unborn
    child in act of birth, and attempted murder firearm/recidivism tiers). -/
inductive CcMurderFact where
  | accusedActedOnSuddenBeforePassionCooled
  | accusedIncitedVictimToProvideExcuseForDeathOrBodilyHarm
  | actsForUnlawfulObject
  | anyFirearmUsed
  | causesDeathByMeansInGoodFaithConsideredNecessaryToPreserveMotherLife
  | causesDeathInActOfBirthOfChildNotYetHumanBeing
  | causesDeathOfAnotherHumanBeingByAccidentOrMistake
  | coerciveOrControllingConductPatternWithSafetyThreatIntent
  | committedByPersonBeingArrestedIllegally
  | committedForBenefitDirectionOrAssociationWithCriminalOrg
  | committedInHeatOfPassionCausedBySuddenProvocation
  | committedManslaughter
  | committedUnderArrangementForMoneyOrValueToPassOrPromised
  | considerationForCausingOrAssistingDeath
  | considerationForCounsellingActCausingOrAssistingDeath
  | controlsDirectsOrInfluencesMovementsWithIntentToExploitS279_04
  | culpableHomicideWouldOtherwiseBeMurder
  | deathCausedForBenefitDirectionOrAssociationWithCriminalOrg
  | doesAnythingKnownLikelyToCauseDeath
  | earlierConvictionUnderS220_236_272_273_279_1_Or_279pt1_344_Or_346
  | earlierConvictionUnderS239
  | earlierConvictionUnderS85_1_2_Or_S244_Or_S244_2
  | femaleCausesDeathOfNewlyBornChildByWilfulActOrOmission
  | firearmUsedInEarlierPredicateOffence
  | intentToCauseFearForVictimOrKnownPersonsSafety
  | isCulpableHomicide
  | isFirstDegreeMurder
  | isInfanticide
  | isMurder
  | isPlannedAndDeliberate
  | isSecondOrSubsequentOffenceUnderS239_2
  | knowsBodilyHarmLikelyToCauseDeath
  | mannerWouldBeMurderIfChildWereHumanBeing
  | meansToCauseBodilyHarm
  | meansToCauseDeath
  | mindDisturbedByReasonOfBirthEffects
  | mindDisturbedByReasonOfLactationConsequentOnBirth
  | motivatedByHateOnListedGround
  | notFullyRecoveredFromEffectsOfGivingBirth
  | offenceActOrOmissionConstitutesTerroristActivity
  | recklessWhetherDeathEnsues
  | restrictedOrProhibitedFirearmUsed
  | sufficientToDepriveOrdinaryPersonOfSelfControl
  | therebyCausesDeathOfHumanBeing
  | victimActingInCourseOfDuties
  | victimActingInCourseOfPrisonWork
  | victimConductConstitutesCriminalCodeIndictableOffence
  | victimHadLegalRightToDoAct
  | victimIsIntimatePartner
  | victimIsPeaceOrPublicPeaceOfficer
  | victimIsPrisonOfficerOrPermanentEmployee
  | victimWorkingInPrisonWithAuthorityPermission
  | whileCommittingOrAttemptingFederalIndictableOffence
  | whileCommittingOrAttemptingS264CriminalHarassment
  | whileCommittingOrAttemptingS271SexualAssault
  | whileCommittingOrAttemptingS272WeaponOrHarmSexualAssault
  | whileCommittingOrAttemptingS273AggravatedSexualAssault
  | whileCommittingOrAttemptingS279KidnappingConfinement
  | whileCommittingOrAttemptingS279_1HostageTaking
  | whileCommittingOrAttemptingS423_1Intimidation
  | whileCommittingOrAttemptingS76Hijacking
  | whileCommittingOrAttemptingSexualOffenceOrForSexualPurpose
  deriving DecidableEq, Repr

/-- Typed evaluation scenario for Criminal Code ss. 229 to 240
    (`cc-murder-manslaughter`). Carries boolean statutory facts plus
    `victimOffenceMaxYears` (>= 5 in s. 232(2) provocation; represent life
    imprisonment by any Nat >= 5, e.g. 25) and `yearsElapsedNonCustody`
    (>= 10 in s. 239(2) lapse). -/
structure CcMurderCase where
  facts : List CcMurderFact := []
  victimOffenceMaxYears : Nat := 0
  yearsElapsedNonCustody : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition AST for Criminal Code ss. 229 to 240
    (`cc-murder-manslaughter`). -/
inductive CcMurderCond where
  | fact : CcMurderFact → CcMurderCond
  | victimOffenceMaxYearsAtLeast : Nat → CcMurderCond
  | yearsElapsedNonCustodyAtLeast : Nat → CcMurderCond
  | not : CcMurderCond → CcMurderCond
  | and : CcMurderCond → CcMurderCond → CcMurderCond
  | or : CcMurderCond → CcMurderCond → CcMurderCond
  deriving DecidableEq, Repr

/-- Evaluate a `CcMurderCond` against a `CcMurderCase`. -/
def evalCcMurderCond (c : CcMurderCase) : CcMurderCond → Bool
  | .fact f => c.facts.contains f
  | .victimOffenceMaxYearsAtLeast n => decide (c.victimOffenceMaxYears ≥ n)
  | .yearsElapsedNonCustodyAtLeast n => decide (c.yearsElapsedNonCustody ≥ n)
  | .not a => !(evalCcMurderCond c a)
  | .and a b => evalCcMurderCond c a && evalCcMurderCond c b
  | .or a b => evalCcMurderCond c a || evalCcMurderCond c b

/-- Atomic statutory facts for Canada Student Financial Assistance Act
    (S-22.7) ss. 12 to 14 (`csfa-loans-certificates-limits`: definitions,
    certificates of eligibility, student need determination, full-time and
    part-time loan limits, alternative payments to non-participating
    provinces, opting in, net-costs inclusion gate, and negative-amount
    zero deeming). -/
inductive CsfaClFact where
  | applicationMadeByQualifyingStudent
  | authorityConsidersInNeedOfFinancialAssistance
  | authorityConsidersSatisfactoryScholasticStandard
  | authorityDesignatedForProvinceUnderS3_1
  | carriesOnBusinessInCanada
  | certificateOfEligibilityIssuedForLoan
  | compliesWithRegulations
  | consideredBooksAndCourseSuppliesCost
  | consideredEnrolmentOutsideProvinceOfResidence
  | consideredRegisteredProgramOfStudies
  | designatedByGovernorInCouncilAsMinister
  | enrolledAtDesignatedInstitution
  | incorporatedUnderFederalLaw
  | incorporatedUnderProvincialLaw
  | institutionDesignatedUnderS3_1
  | intendsToAttendDesignatedInstitutionIfFinanciallyPossible
  | isBankActFinancialInstitution
  | isCanadianCitizen
  | isFormOrInfoGivenOnForm
  | isFullTimeStudent
  | isIncomeContingentRepaymentReg15_1_o
  | isMemberOfPrivyCouncilForCanada
  | isOtherCorporation
  | isPartTimeStudent
  | isPartyToS5AgreementWithMinister
  | isPermanentResidentUnderIRPA
  | isProtectedPersonUnderIRPA
  | isRegisteredIndianUnderIndianAct
  | isS14_7_a_Subpara5aViiiOrPre2023S7OrS10OrS11Amount
  | isS14_7_b_Reg15_1_l_m_p_ProgramAmount
  | isS14_7_c_Reg15_1_oReductionAmount
  | isS14_7_c_S10_1OrS11_1TerminationAmount
  | loanPrescribedByReg15_1_j
  | meaningAssignedByRegulations
  | ministerConsultedChiefStatisticianOfCanada
  | optInNoticeGivenWithinMinisterFixedShorterPeriod
  | periodOfStudiesAtDesignatedInstitution
  | periodOfStudiesAtPostSecondaryLevel
  | prescribedByMinister
  | prescribedByRegulations
  | provinceCurrentlyNotParticipatingInFederalPlan
  | provinceDoesNotWishToParticipateInFederalPlan
  | provinceNotParticipatingInCslaPlanAtS14Commencement
  | provinceNotifiedMinisterInWriting
  | provinceNotifiedMinisterInWritingToParticipate
  | provinceSatisfiesMinisterPlanHasSubstantiallySameEffect
  | provincialPlanWillBeInOperationInLoanYear
  | qualifiedForEnrolmentAtDesignatedInstitution
  | specifiedEducationalInstitutionUnderCSLA
  | writtenNoticeReceivedByMinisterBeforeLoanYear
  deriving DecidableEq, Repr

/-- Typed evaluation scenario for CSFA ss. 12 to 14
    (`csfa-loans-certificates-limits`). Carries boolean statutory facts plus
    `optOutNoticeMonths` (completed whole months before the loan year, floor;
    >= 12 in s. 14(1)), `paymentMonthsAfterLoanYear` (elapsed months after
    the loan year, ceiling so 6 months + 1 day fails <= 6 in s. 14(1)),
    `optInNoticeMonths` (completed whole months before the loan year, floor;
    >= 6 in s. 14(3)), and `netFormulaAmountCents` (< 0 in s. 14(8)). -/
structure CsfaClCase where
  facts : List CsfaClFact := []
  optOutNoticeMonths : Nat := 0
  paymentMonthsAfterLoanYear : Nat := 0
  optInNoticeMonths : Nat := 0
  netFormulaAmountCents : Int := 0
  deriving DecidableEq, Repr

/-- Typed condition AST for CSFA ss. 12 to 14 (`csfa-loans-certificates-limits`). -/
inductive CsfaClCond where
  | fact : CsfaClFact → CsfaClCond
  | optOutNoticeMonthsAtLeast : Nat → CsfaClCond
  | paymentMonthsAfterLoanYearAtMost : Nat → CsfaClCond
  | optInNoticeMonthsAtLeast : Nat → CsfaClCond
  | netFormulaAmountNegative : CsfaClCond
  | not : CsfaClCond → CsfaClCond
  | and : CsfaClCond → CsfaClCond → CsfaClCond
  | or : CsfaClCond → CsfaClCond → CsfaClCond
  deriving DecidableEq, Repr

/-- Evaluate a `CsfaClCond` against a `CsfaClCase`. -/
def evalCsfaClCond (c : CsfaClCase) : CsfaClCond → Bool
  | .fact f => c.facts.contains f
  | .optOutNoticeMonthsAtLeast n => decide (c.optOutNoticeMonths ≥ n)
  | .paymentMonthsAfterLoanYearAtMost n => decide (c.paymentMonthsAfterLoanYear ≤ n)
  | .optInNoticeMonthsAtLeast n => decide (c.optInNoticeMonths ≥ n)
  | .netFormulaAmountNegative => decide (c.netFormulaAmountCents < 0)
  | .not a => !(evalCsfaClCond c a)
  | .and a b => evalCsfaClCond c a && evalCsfaClCond c b
  | .or a b => evalCsfaClCond c a || evalCsfaClCond c b

/-- Atomic statutory facts for Criminal Code (C-46) Part VIII ss. 279 to 286
    (`cc-kidnapping-trafficking-abduction`: kidnapping and firearm/youth
    punishment tiers, forcible confinement, trafficking in persons and of
    persons under 18, material benefit, withholding/destroying travel or
    identity documents, meaning of exploitation, hostage taking and firearm
    tiers, 10-year recidivism lapse, child abduction under 16 and under 14,
    and consent and imminent-harm defences). Naming note: `S279_1` refers to
    s. 279(1) (kidnapping) whereas `S279pt1` refers to s. 279.1 (hostage
    taking); `offenderIsParentGuardianOrLawfulCaregiverForS279` is kept
    separate from `offenderIsParentGuardianOrLawfulCaregiverS281To283` because
    the s. 280(2) extended definition of guardian reaches only ss. 280 to 283. -/
inductive CcKtaFact where
  | accusedEscapingFromDangerOfImminentHarm
  | accusedEstablishesConsentOfParentGuardianOrLawfulCaregiver
  | actsForPurposeOfCommittingOrFacilitatingS279_011_1Offence
  | actsForPurposeOfCommittingOrFacilitatingS279_01_1Offence
  | actsForPurposeOfExploitingOrFacilitatingExploitation
  | actsWithLawfulAuthority
  | anyFirearmUsed
  | attorneyGeneralOrInstructedCounselConsented
  | byDeception
  | byUseOrThreatOfForceOrOtherCoercion
  | causesDeathToVictimDuringOffence
  | causesOtherPersonToHaveOrganOrTissueRemoved
  | causesOtherPersonToProvideOrOfferLabourOrService
  | chargedUnderS280
  | chargedUnderS281
  | chargedUnderS282
  | chargedUnderS283
  | commitsAggravatedAssaultAgainstVictimDuringOffence
  | commitsAggravatedSexualAssaultAgainstVictimDuringOffence
  | committedForBenefitDirectionOrAssociationWithCriminalOrg
  | committedS279_1Kidnapping
  | concealsRemovesWithholdsOrDestroysAnotherPersonsTravelOrIdentityDocument
  | conductCouldReasonablyCauseBeliefSafetyOfPersonOrKnownPersonThreatened
  | confinesImprisonsForciblySeizesOrDetainsAnotherPerson
  | confinesImprisonsOrForciblySeizesAnotherPerson
  | contravenesCanadianCustodyOrParentingOrder
  | countChargesS282_1Offence
  | courtDeterminingWhetherAccusedExploitsComplainantUnderS279_04_1
  | courtImposingSentenceUnderS279_1_1_a_2
  | courtSatisfiedNecessaryToProtectYoungPersonFromImminentHarm
  | earlierConvictionUnderS220_236_239_272_273_279_1_344_Or_346
  | earlierConvictionUnderS220_236_239_272_273_279pt1_344_Or_346
  | earlierConvictionUnderS279_1
  | earlierConvictionUnderS279pt1
  | earlierConvictionUnderS85_1_2_Or_S244_Or_S244_2
  | evidenceNonExploitedPersonLivesWithOrHabituallyInCompanyOfExploitedPerson
  | evidenceProvesS283Offence
  | evidenceToTheContraryPresent
  | firearmUsedInEarlierPredicateOffence
  | intentToConfineOrImprisonAgainstWill
  | intentToDepriveParentGuardianOrCaregiverOfPossession
  | intentToHoldForRansomOrServiceAgainstWill
  | intentToInduceThirdPartyGroupStateOrIntlOrgActOrOmissionAsReleaseCondition
  | intentToUnlawfullySendOrTransportOutOfCanadaAgainstWill
  | kidnapsPerson
  | kidnapsVictimDuringOffence
  | knowsBenefitDerivedFromS279_011_1Offence
  | knowsBenefitDerivedFromS279_01_1Offence
  | offenderIsParentGuardianOrLawfulCaregiverForS279
  | offenderIsParentGuardianOrLawfulCaregiverS281To283
  | proceedingsToBeCommencedUnderS283_1
  | receivesFinancialOrOtherMaterialBenefit
  | recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements
  | restrictedOrProhibitedFirearmUsed
  | s282_1NotProvenOnlyBecauseAccusedDidNotBelieveValidOrder
  | takesEnticesConcealsDetainsReceivesOrHarboursChild
  | takesOrCausesTakenOutOfPossessionOfParentGuardianOrCaregiver
  | takesPersonHostage
  | takingIsAgainstWillOfParentGuardianOrCaregiver
  | threatensContinuedConfinementImprisonmentOrDetentionOfHostage
  | threatensDeathOrBodilyHarmToHostage
  | unlawfullyTakesEnticesConcealsDetainsReceivesOrHarboursChild
  deriving DecidableEq, Repr

/-- Typed evaluation scenario for Criminal Code ss. 279 to 286
    (`cc-kidnapping-trafficking-abduction`). Carries boolean statutory facts
    plus `victimAgeYears` (completed whole years of age, floor; `< 14` in
    ss. 281–283, `< 16` in ss. 279(1.1)(a.2) and 280(1), `< 18` in s. 279.011)
    and `yearsElapsedNonCustody` (completed whole years elapsed between the
    earlier conviction and current conviction excluding time in custody; `< 10`
    under English ss. 279(1.2) and 279.1(2.1)). Note: both `Nat` fields default
    to `0`, which satisfies `< n` for positive `n`, so callers evaluating age
    or lapse predicates should always populate these fields explicitly. -/
structure CcKtaCase where
  facts : List CcKtaFact := []
  victimAgeYears : Nat := 0
  yearsElapsedNonCustody : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition AST for Criminal Code ss. 279 to 286
    (`cc-kidnapping-trafficking-abduction`). -/
inductive CcKtaCond where
  | fact : CcKtaFact → CcKtaCond
  | victimAgeUnder : Nat → CcKtaCond
  | yearsElapsedNonCustodyUnder : Nat → CcKtaCond
  | not : CcKtaCond → CcKtaCond
  | and : CcKtaCond → CcKtaCond → CcKtaCond
  | or : CcKtaCond → CcKtaCond → CcKtaCond
  deriving DecidableEq, Repr

/-- Evaluate a `CcKtaCond` against a `CcKtaCase`. -/
def evalCcKtaCond (c : CcKtaCase) : CcKtaCond → Bool
  | .fact f => c.facts.contains f
  | .victimAgeUnder n => decide (c.victimAgeYears < n)
  | .yearsElapsedNonCustodyUnder n => decide (c.yearsElapsedNonCustody < n)
  | .not a => !(evalCcKtaCond c a)
  | .and a b => evalCcKtaCond c a && evalCcKtaCond c b
  | .or a b => evalCcKtaCond c a || evalCcKtaCond c b
/-- Atomic statutory facts for `eta-import-goods` (Excise Tax Act,
    `E-15`, Part IX Division III, ss. 212–216). Zero string atoms:
    the s. 215.1 sixty-day export window and two-year application
    windows live on `EtaImpCase` as typed `Nat` fields. -/
inductive EtaImpFact where
  | goodsAreImportedGoods
  | valueOfGoodsIsSection215Value
  | prescribedGoodsImportedAtPlaceInParticipatingProvince
  | goodsNotPrescribedForPara212_1_2_a
  | personResidentInParticipatingProvince
  | wouldOtherwiseBeTaxedUnderPara212_1_2_b
  | personResidentInNsOrNlOffshoreArea
  | goodsImportedForOffshoreActivity
  | personAlsoResidentInParticipatingProvinceNotOffshoreArea
  | goodsIncludedInScheduleVII
  | personMentionedIn212Or212_1WhoImportsGoods
  | customsSecurityProvisionsDoNotApply
  | registrantImportsGoods
  | registrantRequestsImportCertificate
  | certificateForApplyingScheduleVIISection8_1
  | certificateHolderFailsToComplyWithConditionOrDivision
  | certificateNoLongerRequired
  | certificateHolderExpectedToStopImportingClassGoods
  | reasonableWrittenNoticeGiven
  | cancellationInCircumstancesOfPara213_2_3_a
  | taxUnder212_1PayableByPerson
  | portionOfTaxPrescribedForSubsection234_3
  | goodsImportedInPrescribedCircumstances
  | valueWouldBeDeterminedUnderRegulationsSection13
  | sameOrIncorporatingGoodsLastImportedTaxFreeScheduleVII
  | paidTaxOnConsignmentApprovalOrSaleOrReturnGoods
  | goodsExportedBackToSupplierBeforeUseAndUndamaged
  | rebateApplicationFiledInPrescribedForm
  | paidAmountAsTaxOnImportedGoods
  | goodsImportedForNonCommercialUse
  | goodsImportedForCommercialUse
  | smallSupplierNotRegisteredAtRelease
  | abatementOrRefundOfDutiesGranted
  | abatementOrRefundCouldHaveBeenGranted
  | entitledToWarrantyCompensation
  | excessArisesFromAppraisalOrTaxStatusDetermination
  | refundOfExcessWouldBeGivenUnderCustomsAct
  deriving DecidableEq, Repr

/-- Typed case record for evaluating Excise Tax Act (`E-15`) Part IX
    Division III `eta-import-goods` conditions (ss. 212–216).
    `daysSinceRelease` measures the s. 215.1(1)(b) export window from
    the release of the goods; `yearsSinceTaxPaid` measures the
    two-year rebate application windows of s. 215.1. -/
structure EtaImpCase where
  daysSinceRelease : Nat := 0
  yearsSinceTaxPaid : Nat := 0
  facts : List EtaImpFact := []
  deriving DecidableEq, Repr

/-- Whether an atomic `eta-import-goods` fact holds for a case. -/
def etaImpFactHolds (c : EtaImpCase) (f : EtaImpFact) : Bool :=
  c.facts.contains f

/-- Typed condition language for `eta-import-goods` (E-15,
    ss. 212–216). Zero string atoms. -/
inductive EtaImpCond where
  | hasFact : EtaImpFact → EtaImpCond
  | daysSinceReleaseLe : Nat → EtaImpCond
  | yearsSinceTaxPaidLe : Nat → EtaImpCond
  | and : EtaImpCond → EtaImpCond → EtaImpCond
  | or : EtaImpCond → EtaImpCond → EtaImpCond
  | not : EtaImpCond → EtaImpCond
  deriving DecidableEq, Repr

/-- Evaluate a typed `eta-import-goods` condition against an `EtaImpCase`. -/
def evalEtaImpCond (c : EtaImpCase) : EtaImpCond → Bool
  | .hasFact f => etaImpFactHolds c f
  | .daysSinceReleaseLe n => c.daysSinceRelease ≤ n
  | .yearsSinceTaxPaidLe n => c.yearsSinceTaxPaid ≤ n
  | .and a b => evalEtaImpCond c a && evalEtaImpCond c b
  | .or a b => evalEtaImpCond c a || evalEtaImpCond c b
  | .not a => !evalEtaImpCond c a
/-- Atomic statutory facts for Criminal Code (C-46) Part VIII ss. 297 to 317
    (`cc-defamatory-libel`: definitions of newspaper, defamatory libel and
    publishing; offences of publishing a libel known to be false, publishing
    a defamatory libel and extortion by libel; newspaper proprietor and seller
    rules; defences negating publication across judicial, parliamentary,
    public-meeting, public-benefit, fair-comment, truth, invitation/refutation,
    inquiry, interested-person and redress contexts; legislature-paper
    directed verdict and jury verdict rules). -/
inductive CcDlFact where
  | accusedAllegedToHavePublishedDefamatoryLibel
  | actsAsResultOfRefusal
  | authorizedManagerInsertsDefamatoryMatter
  | beliefOfTruthOnReasonableGrounds
  | believesMatterIsTrue
  | causesLibelToBeReadOrSeen
  | commentsConfinedToCriticismOfIt
  | containsAdvertisementsExclusivelyOrPrincipally
  | containsPublicNewsIntelligenceEventsOrRemarks
  | contraryToRuleOrderOrPracticeOfHouse
  | courtSatisfiedMatterInLegislaturePaper
  | defamatoryMatterInsertedAndPublishedInNewspaper
  | designedToInsultSubject
  | exceedsWhatIsReasonablySufficientInCircumstances
  | exhibitsLibelInPublic
  | fairAndAccurateReportOfPublicMeeting
  | fairCommentOnParliamentaryOrPublicCourtProceedings
  | fairReportOfParliamentaryOrPublicCourtProceedings
  | forInformationOfPublic
  | forPurposeOfGivingInfoInAnswerToInquiries
  | forPurposeOfSeekingRedressForWrongOrGrievance
  | giversConductReasonableInCircumstances
  | hasAuthorityOrLeaveOfHouse
  | hasIllWillToPersonDefamed
  | hasLawfulJustificationOrExcuse
  | inquirerHasInterestInKnowingTruth
  | inquiryByOrderOfHerMajesty
  | inquiryUnderAuthorityOfAct
  | inquiryUnderPublicOrProvincialDepartment
  | intendsReadOrSeenByOtherThanDefamed
  | intendsToExtortMoney
  | intendsToInduceAppointmentOrOfficeOfProfitOrTrust
  | isNewspaperProprietor
  | isPaperMagazineOrPeriodical
  | itemIsPeriodical
  | knowsAtTimeOfSaleItemContainsDefamatoryMatter
  | knowsDefamatoryMatterHabituallyContainedInNewspaper
  | knowsLibelIsFalse
  | knowsNumberOrPartContainsDefamatoryMatter
  | likelyToInjureReputationByHatredContemptOrRidicule
  | matterIsTrue
  | matterPublished
  | meetingLawfullyConvenedForLawfulPurpose
  | meetingOpenToPublic
  | noOtherGroundForLibel
  | offersToAbstainFromPublishingDefamatoryLibel
  | offersToPreventPublicationOfDefamatoryLibel
  | personRefusedAppointmentOrOffice
  | personRefusedMoneyExtortion
  | pleaOfNotGuiltyPleaded
  | printedForSale
  | printedToBeDispersedAndMadePublic
  | proprietorGivesGeneralAuthorityToManageNewspaper
  | proprietorProvesInsertedWithoutKnowledge
  | proprietorProvesInsertedWithoutNegligence
  | provedEmployerAuthorizedSaleKnowingDefamatoryMatterContained
  | provedEmployerAuthorizedSaleKnowingHabituallyContained
  | provedProprietorContinuedAuthorityAfterKnowingInsertion
  | provedProprietorIntendedAuthorityToIncludeDefamatoryMatter
  | provesMatterItselfWasTrue
  | provesPublicationMannerForPublicBenefitAtTime
  | publicationForPublicBenefit
  | publishedInNewspaper
  | publishedPeriodicallyOrInParts
  | publisherBelievesOnReasonableGroundsInquirerHasInterest
  | publisherBelievesOnReasonableGroundsRecipientHasInterest
  | publisherBelievesOnReasonableGroundsRecipientHasRightOrObligation
  | publishesAsNecessaryToRefuteSubjectsDefamation
  | publishesDefamatoryLibel
  | publishesDefamatoryMatter
  | publishesExtractOrAbstractOfS306Paper
  | publishesFairCommentsOnPublicConductOfPublicAffairsPerson
  | publishesFairCommentsOnPublishedWorkExhibitionOrPublicCommunication
  | publishesInAnswerToInquiries
  | publishesInGoodFaith
  | publishesInInquiry
  | publishesInJudicialCourtProceeding
  | publishesOnInvitationOrChallengeOfSubject
  | publishesPaperByOrderOrAuthorityOfLegislature
  | publishesPetitionMatterToLegislature
  | publishesReportOfParliamentaryMarriageOrDivorceEvidence
  | publishesToAnotherForPurposeOfGivingInfo
  | recipientHasInterestInKnowingTruth
  | recipientHasRightOrObligationToRedress
  | refusedConspicuousReasonableExplanationOrContradiction
  | relevantToInquiries
  | relevantToInvitationChallengeOrRefutation
  | relevantToPublicInterestDiscussionForPublicBenefit
  | relevantToRedressSought
  | relevantToSubjectMatter
  | sellsNonNewspaperItemContainingDefamatoryMatter
  | sellsNumberOrPartOfNewspaperContainingLibel
  | servantInCourseOfEmploymentSellsNonNewspaperItem
  | showsOrDeliversOrCausesShownOrDelivered
  | threatensToPublishDefamatoryLibel
  | trialOfIndictmentForPublishingDefamatoryLibel
  deriving DecidableEq, Repr

/-- Typed case facts for evaluating `CcDlCond` across Criminal Code
    Part VIII ss. 297 to 317 (`cc-defamatory-libel`). `publicationIntervalDays`
    carries the interval in days between issues for the s. 297 newspaper
    definition (≤ 31 days; weekly-or-more-often under the second branch is a
    subset of ≤ 31 days). Each `CcDlCase` models a single alleged publication,
    so `noOtherGroundForLibel` captures the 'by reason only' sole-ground gate
    for whichever defence rule is evaluated. -/
structure CcDlCase where
  facts : CcDlFact → Bool := fun _ => false
  publicationIntervalDays : Nat := 0

/-- Typed condition AST for Criminal Code Part VIII ss. 297 to 317
    (`cc-defamatory-libel`). Zero string atoms; the s. 297 thirty-one-day
    publication interval is checked via `publicationIntervalDaysAtMost`. -/
inductive CcDlCond where
  | atom (f : CcDlFact)
  | publicationIntervalDaysAtMost (n : Nat)
  | not (a : CcDlCond)
  | and (a b : CcDlCond)
  | or (a b : CcDlCond)
  deriving DecidableEq, Repr

/-- Evaluate a `CcDlCond` against a `CcDlCase`. -/
def evalCcDlCond (c : CcDlCase) : CcDlCond → Bool
  | .atom f => c.facts f
  | .publicationIntervalDaysAtMost n => decide (c.publicationIntervalDays ≤ n)
  | .not a => !(evalCcDlCond c a)
  | .and a b => evalCcDlCond c a && evalCcDlCond c b
  | .or a b => evalCcDlCond c a || evalCcDlCond c b

/-- Atomic statutory facts for Criminal Code (C-46) Part VIII ss. 290 to 295
    (including ss. 293.1 and 293.2, `cc-conjugal-marriage`: bigamy in Canada
    and outside Canada, matters of defence including 7-year continuous absence,
    presumption of validity, certificate of marriage, procuring feigned marriage
    and single-witness corroboration bar, polygamy, forced marriage, marriage
    under age 16, pretending to solemnize marriage, and marriage contrary to
    law). -/
inductive CcCmFact where
  | accusedEstablishesMarriageOrFormInvalid
  | actTakesPlaceInCanada
  | actsPursuantToThatIntent
  | agreesOrConsentsToPolygamyOrMultiConjugalUnion
  | beliefInGoodFaith
  | beliefOnReasonableGrounds
  | believesSpouseIsDead
  | celebratesAidsOrParticipatesInMarriageRiteOrCeremony
  | celebratesAssistsOrPartyToRiteCeremonyContractOrConsent
  | certificateOfMarriageIssuedUnderAuthorityOfLaw
  | divorcedFromBondOfFirstMarriage
  | formerMarriageDeclaredVoidByCompetentCourt
  | goesThroughFormOfMarriageWithAnotherPerson
  | goesThroughFormOfMarriageWithMoreThanOnePerson
  | goesThroughFormOfMarriageWithThatPerson
  | hasLawfulAuthorityToSolemnizeMarriage
  | isCanadianCitizen
  | isResidentInCanada
  | knewSpouseAliveDuringSevenYears
  | knowinglyAidsInProcuringFeignedMarriageWithAnother
  | knowinglyContravenesFederalOrProvincialMarriageLaw
  | knowsOtherPersonIsMarried
  | knowsOtherPersonLacksLawfulAuthorityToSolemnize
  | knowsPersonBeingMarriedIsUnder16
  | knowsPersonMarryingAgainstTheirWill
  | leavesCanadaWithIntentToDoS290_1_a
  | offenceUnderS292
  | onSameDayOrSimultaneously
  | oneWitnessCorroboratedInMaterialParticularImplicatingAccused
  | personIsMarried
  | practisesOrEntersIntoPolygamyOrMultiConjugalUnion
  | pretendsToSolemnizeMarriage
  | procuresAnotherToSolemnizeMarriage
  | procuresFeignedMarriageWithAnother
  | ritePurportsToSanctionS293_1_aRelationship
  | solemnizesMarriage
  | spouseContinuouslyAbsentImmediatelyPreceding
  deriving DecidableEq, Repr

/-- Typed case facts for evaluating `CcCmCond` across Criminal Code
    Part VIII ss. 290 to 295 (`cc-conjugal-marriage`). `spouseContinuousAbsenceYears`
    carries the years of continuous absence for s. 290(2)(b) (≥ 7 years);
    `witnessCount` carries the count of prosecution witnesses for s. 292(2)
    (`= 1` triggers the corroboration bar); `spouseAgeYears` carries the age in
    years of a person being married for s. 293.2 (`< 16` years). -/
structure CcCmCase where
  facts : CcCmFact → Bool := fun _ => false
  spouseContinuousAbsenceYears : Nat := 0
  witnessCount : Nat := 0
  spouseAgeYears : Nat := 18

/-- Typed condition AST for Criminal Code Part VIII ss. 290 to 295
    (`cc-conjugal-marriage`). Zero string atoms; statutory numeric thresholds
    are checked via `spouseAbsentYearsAtLeast`, `witnessCountEquals`, and
    `spouseAgeUnder`. -/
inductive CcCmCond where
  | atom (f : CcCmFact)
  | spouseAbsentYearsAtLeast (n : Nat)
  | witnessCountEquals (n : Nat)
  | spouseAgeUnder (n : Nat)
  | not (a : CcCmCond)
  | and (a b : CcCmCond)
  | or (a b : CcCmCond)
  deriving DecidableEq, Repr

/-- Evaluate a `CcCmCond` against a `CcCmCase`. -/
def evalCcCmCond (c : CcCmCase) : CcCmCond → Bool
  | .atom f => c.facts f
  | .spouseAbsentYearsAtLeast n => decide (c.spouseContinuousAbsenceYears ≥ n)
  | .witnessCountEquals n => decide (c.witnessCount = n)
  | .spouseAgeUnder n => decide (c.spouseAgeYears < n)
  | .not a => !(evalCcCmCond c a)
  | .and a b => evalCcCmCond c a && evalCcCmCond c b
  | .or a b => evalCcCmCond c a || evalCcCmCond c b


/-- Atomic statutory facts for Employment Insurance Act (E-5.6) Part VII
    ss. 144 to 152 (`ei-benefit-repayment`). -/
inductive EiBrFact where
  | claimantOrRepFiledReturn
  | claimantUnableToFile
  | diedAfterOctBeforeMayNextYear
  | filerIsAlternativeLegalRep
  | governorInCouncilApprovesRegulations
  | ministerRequiredByWrittenNotice
  | necessaryForPartVIIAndS43
  | obtainedUnderITA
  | obtainedUnderS151_1
  | personAuthorizedByCommission
  | recipientIsCommissionOrAuthorized
  | regularBenefitsBeforeJune30_1996
  | requiredToMakeBenefitRepayment
  deriving DecidableEq, Repr

/-- Typed case facts for evaluating `EiBrCond` across Employment Insurance Act
    Part VII ss. 144 to 152 (`ei-benefit-repayment`). `income` (Int, whole
    dollars) and `maxYearlyInsurableEarnings` (Nat, whole dollars) test s. 145(1)'s
    strict clawback inequality `4 * income > 5 * maxYearlyInsurableEarnings`
    (exact `income > 1.25 * MYIE` without floating-point rounding);
    `prior10YrRegularBenefitWeeks` tests s. 145(2)'s `< 1` week exemption. -/
structure EiBrCase where
  facts : List EiBrFact := []
  income : Int := 0
  maxYearlyInsurableEarnings : Nat := 0
  prior10YrRegularBenefitWeeks : Nat := 0
  deriving DecidableEq, Repr

/-- Typed condition AST for `ei-benefit-repayment`. -/
inductive EiBrCond where
  | atom (f : EiBrFact)
  | incomeExceeds125PctMyie
  | prior10YrRegularWeeksLt1
  | and (a b : EiBrCond)
  | or (a b : EiBrCond)
  | not (a : EiBrCond)
  deriving DecidableEq, Repr

/-- Evaluate a typed `EiBrCond` against an `EiBrCase`. -/
def evalEiBrCond (c : EiBrCase) : EiBrCond → Bool
  | .atom f => c.facts.contains f
  | .incomeExceeds125PctMyie => decide (4 * c.income > 5 * (c.maxYearlyInsurableEarnings : Int))
  | .prior10YrRegularWeeksLt1 => decide (c.prior10YrRegularBenefitWeeks < 1)
  | .and a b => evalEiBrCond c a && evalEiBrCond c b
  | .or a b => evalEiBrCond c a || evalEiBrCond c b
  | .not a => !evalEiBrCond c a
inductive CcBhtFact where
  | administersOrAttemptsStupefyingOrOverpoweringDrug
  | administersOrCausesTakenPoisonOrNoxiousThing
  | aidsPractitionerToProvideMaid
  | attemptsByChokingMeansToRenderInsensibleOrIncapable
  | attemptsToChokeSuffocateOrStrangle
  | besetsOrWatchesDwellingOrPlace
  | bodilyHarmResultsFromFailure
  | commitsIncludedOffence
  | commitsOffenceUnderS244_1
  | commitsOffenceUnderS244_2_1
  | committedForCriminalOrganization
  | contravenedS161Order
  | contravenedS810Recognizance
  | contravenedSimilarOrderRecognizanceOrUndertaking
  | convictedOfS264Offence
  | courtDecidesNotToGiveEffectForSentencing
  | courtSatisfiedOfS264_4AggravatingFactor
  | deathResultsFromFailure
  | dischargeIsIntoOrAtPlace
  | dischargesAirOrCompressedGasGunAtPerson
  | dischargesFirearmAtPerson
  | earlierConvictionListedParaC
  | earlierConvictionS244
  | earlierConvictionS244_2
  | earlierConvictionS85_1Or2
  | engagesInThreateningConductTowardPersonOrAnimal
  | failsToPerformS263Duty
  | firearmUsedInEarlierParaCOffence
  | foundGuiltyIndictableUnderS263_1_1
  | hasReasonableCause
  | iceOpenToOrFrequentedByPublic
  | includedMaxIsLife
  | includedOffenceIndictableOnly
  | includedOffenceSummaryOnly
  | intendsToAggrieveOrAnnoy
  | intendsToCauseDeathOrBodilyHarmByTrap
  | intendsToEnableOrAssistIndictableOffence
  | intendsToEndangerLife
  | intendsToEndangerLifeOrCauseBodilyHarm
  | intendsToEndangerSafetyOfAnyPerson
  | intendsToPreventArrestOrDetention
  | intendsToWoundMaimOrDisfigure
  | intentionallyDischargesFirearm
  | isMedicalOrNursePractitioner
  | knowinglyPermitsLikelyHarmfulTrapToRemain
  | knowsAnotherPersonPresentInPlace
  | leavesExcavationOnLand
  | maidProvidedInAccordanceWithS241_2
  | makesOrCausesOpeningInIce
  | monitorsLocationMovementsActionsOrSocialInteractions
  | occupiesOrPossessesPlace
  | offenceUnderS263_1_1
  | otherAttemptingToSaveAnotherPersonsLife
  | otherAttemptingToSaveOwnLife
  | ownsOrHasChargeOrSupervisionOfLand
  | placeKeptForAnotherIndictableOffence
  | placesOrDoesAnythingToTransportationProperty
  | preventsImpedesOrAttemptsToPreventImpedeOther
  | proceedingsTakenUnderS263_1_1
  | providesMaidInAccordanceWithS241_2
  | provisionApplicableToIncludedOffence
  | recklessAsToLifeOrSafetyOfAnotherPerson
  | recklessWhetherAnotherPersonPresentInPlace
  | repeatedlyCommunicatesDirectlyOrIndirectly
  | repeatedlyFollowsFromPlaceToPlace
  | restrictedOrProhibitedFirearmUsed
  | setsOrPlacesLikelyHarmfulTrap
  | transportationActLikelyToCauseDeathOrBodilyHarm
  | trapCausesBodilyHarm
  | trapCausesDeath
  | violenceUsedThreatenedOrAttemptedAgainstIntimatePartner
  deriving DecidableEq, Repr

/-- Typed case facts for evaluating `CcBhtCond` across Criminal Code
    Part VIII ss. 244 to 248 and 262 to 264 (`cc-bodily-harm-threats`).
    `yearsElapsedNonCustody` carries the non-custody years elapsed since an
    earlier conviction under the English text of ss. 244(3) and 244.2(4)
    (`< 10` years). `includedMaxImprisonmentYears` carries the maximum term of
    imprisonment in years for the included offence under s. 263.1(3) (with
    `includedMaxIsLife` in `facts` marking life-imprisonment maximums). -/
structure CcBhtCase where
  facts : CcBhtFact → Bool := fun _ => false
  yearsElapsedNonCustody : Nat := 0
  includedMaxImprisonmentYears : Nat := 0

/-- Typed condition AST for Criminal Code Part VIII ss. 244 to 248 and
    262 to 264 (`cc-bodily-harm-threats`). Zero string atoms; statutory numeric
    thresholds are checked via `yearsElapsedNonCustodyUnder`,
    `includedMaxYearsAtLeast`, and `includedMaxYearsUnder`. -/
inductive CcBhtCond where
  | atom (f : CcBhtFact)
  | yearsElapsedNonCustodyUnder (n : Nat)
  | includedMaxYearsAtLeast (n : Nat)
  | includedMaxYearsUnder (n : Nat)
  | not (a : CcBhtCond)
  | and (a b : CcBhtCond)
  | or (a b : CcBhtCond)
  deriving DecidableEq, Repr

/-- Evaluate a `CcBhtCond` against a `CcBhtCase`. -/
def evalCcBhtCond (c : CcBhtCase) : CcBhtCond → Bool
  | .atom f => c.facts f
  | .yearsElapsedNonCustodyUnder n => decide (c.yearsElapsedNonCustody < n)
  | .includedMaxYearsAtLeast n => decide (c.includedMaxImprisonmentYears ≥ n)
  | .includedMaxYearsUnder n => decide (c.includedMaxImprisonmentYears < n)
  | .not a => !(evalCcBhtCond c a)
  | .and a b => evalCcBhtCond c a && evalCcBhtCond c b
  | .or a b => evalCcBhtCond c a || evalCcBhtCond c b

inductive IpiFact where
  | acquiredForUseConsumptionOrSupplyInOtherParticipatingProvince
  | deliveredOrMadeAvailableInParticipatingProvince
  | divisionTaxPayable
  | liableForCustomsDuties
  | mailedOrCourieredToParticipatingProvince
  | noNonIncidentalStorageInProvince
  | pensionSupplyFromParticipatingEmployer
  | portionOfThisDivisionTaxPrescribedUnder234_3
  | positiveAmountUnderCompleteSection172_1Branch
  | qualifyingTaxableTangibleSupply
  | residentInParticipatingProvince
  | specifiedVehicleOrAccountedCommercialGoodsBroughtIntoParticipatingProvinceFromAbroad
  | tangibleGoodsBroughtIntoParticipatingProvinceFromAnotherProvince
  | taxableIntangibleOrServiceSupply
  | tangiblePropertyBroughtInTransitBetweenOutsidePlaces
  | unregisteredNonresidentSupplier
  | wouldBeLiableIfDutiable
  deriving DecidableEq, Repr

/-- Established facts for the Excise Tax Act Part IX Division IV gates.
    Year, province, reporting period and supply facts refer to the same case. -/
inductive ImportedSupplyFact where
  | financialInstitutionInSpecifiedYear
  | residentInCanadaInSpecifiedYear
  | qualifyingEstablishmentInCanadaInSpecifiedYear
  | activityInCanadaWithMajorityResidentBeneficialOwnersInSpecifiedYear
  | prescribedPersonInSpecifiedYear
  | qualifyingTaxpayer
  | residentInCanada
  | residentInParticipatingProvince
  | positiveQualifyingExpenditureFromForeignOutlay
  | registrantInReportingPeriod
  | expenditureTaxBecamePayableInReportingPeriod
  | expenditureTaxPaidBeforePayableInReportingPeriod
  | recipientOfImportedTaxableSupply
  | electionInEffectForSpecifiedYear
  | recipientOfImportedTaxableIntangiblePropertyOrService
  | prescribedExtentOfAcquisitionForConsumptionUseOrSupplyInParticipatingProvinces
  | registrantWithParagraphBPropertyPossessionTransferredInProvince
  | paragraphB01ThroughB3PropertyDeliveredOrAvailableInProvince
  | residentInThatProvince
  | registrant
  | recipientOfParagraphC1DOrESupplyMadeInProvince
  | divisionTaxPayable
  deriving DecidableEq, Repr

inductive EiFishingFact where
  | governorInCouncilApproved
  | repealDebateEnded
  | canadaAgreedWithProvinceOnLaw
  | provincialLawReducesOrEliminatesBenefitsUnder69_2
  | regulationsMadeUnder153_2_1
  deriving DecidableEq, Repr

/-- The rule applies when every listed statutory fact holds. -/
structure EiFishingCond where
  allOf : List EiFishingFact
  deriving DecidableEq, Repr

inductive EiReviewCond where
  | amendmentGrounds
  | requestEligible
  deriving DecidableEq, Repr

/-- The claimant is subject to the decision and claimantEmployer is
    an employer of that claimant. -/
inductive EiApplicant where
  | claimant | otherSubject | claimantEmployer | unrelated
  deriving DecidableEq, Repr

/-- Ordinary Part VI only, excluding the adaptation in s. 153.1305.
    Facts concern the same benefits decision. Day numbers share an epoch.
    An extension is the final day actually allowed by the Commission. -/
structure EiReviewCase where
  newFactsPresented : Bool := false
  satisfiedMaterialFactUnknown : Bool := false
  satisfiedDecisionBasedOnMaterialMistake : Bool := false
  applicant : EiApplicant := .unrelated
  prescribedForm : Bool := false
  prescribedManner : Bool := false
  communicationDay : Nat
  requestDay : Nat
  extendedThrough : Option Nat := none

/-- Routes listed in Criminal Code s. 774. -/
inductive ExtraordinaryRemedyRoute where
  | certiorari | habeasCorpus | mandamus | procedendo | prohibition
  deriving DecidableEq, Repr

/-- Established facts for the same proceeding and, for s. 776, the
    conviction or order sought to be removed. -/
structure ExtraordinaryRemedyCase where
  route : Option ExtraordinaryRemedyRoute := none
  criminalMatter : Bool := false
  institutedBeforeCompetentCourt : Bool := false
  broughtByOrForDetainee : Bool := false
  /-- Charged with an offence. -/
  custodyBecauseCharged : Bool := false
  /-- Convicted of an offence. -/
  custodyBecauseConvicted : Bool := false
  seeksReviewOfImprisonment : Bool := false
  legalityDetermined : Bool := false
  interimDetentionOrdered : Bool := false
  /-- A judge, justice or provincial court judge, with or without the warrant. -/
  recipientIsJudgeOrJustice : Bool := false
  courtConsidersDirectionFurthersJustice : Bool := false
  appealTaken : Bool := false
  defendantAppeared : Bool := false
  defendantPleaded : Bool := false
  meritsTried : Bool := false
  appealAvailable : Bool := false
  deriving Repr

inductive ExtraordinaryRemedyCond where
  | partScope | furtherDetention | judicialDirection | priorAppeal | availableAppealNotTaken
  deriving DecidableEq, Repr

def ExtraordinaryRemedyCond.eval (c : ExtraordinaryRemedyCase)
    (condition : ExtraordinaryRemedyCond) : Bool :=
  let partScope := c.criminalMatter && c.route.isSome
  let furtherDetention := partScope &&
    c.institutedBeforeCompetentCourt && c.broughtByOrForDetainee &&
    (c.custodyBecauseCharged || c.custodyBecauseConvicted) &&
    c.seeksReviewOfImprisonment && !c.legalityDetermined
  let certiorari := c.criminalMatter && c.route == some .certiorari
  match condition with
  | .partScope => partScope
  | .furtherDetention => furtherDetention
  | .judicialDirection =>
      furtherDetention && c.interimDetentionOrdered && c.recipientIsJudgeOrJustice &&
        c.courtConsidersDirectionFurthersJustice
  | .priorAppeal => certiorari && c.appealTaken
  | .availableAppealNotTaken =>
      certiorari && c.defendantAppeared && c.defendantPleaded &&
        c.meritsTried && c.appealAvailable && !c.appealTaken
/-- The Parts expressly incorporated by Criminal Code s. 795. -/
inductive SummaryConvictionPart where
  | xvi | xviii | xviiiOne | xx | xxOne | xxiiPoint01
  deriving DecidableEq, Repr

/-- Established facts about the information or a specific incorporated provision. -/
structure SummaryConvictionInformationCase where
  underPartXXVII : Bool := false
  /-- Whether the information must set out or negate a prescribed matter within s. 794(1). -/
  concernsOmissionOfPrescribedMatter : Bool := false
  incorporatedPart : Option SummaryConvictionPart := none
  concernsCompellingAccusedAppearanceBeforeJustice : Bool := false
  notInconsistentWithPartXXVII : Bool := false
  deriving Repr

inductive SummaryConvictionInformationCond where
  | omission
  | incorporation (part : SummaryConvictionPart)
  deriving DecidableEq, Repr

def SummaryConvictionInformationCond.eval (c : SummaryConvictionInformationCase)
    (condition : SummaryConvictionInformationCond) : Bool :=
  c.underPartXXVII && match condition with
  | .omission => c.concernsOmissionOfPrescribedMatter
  | .incorporation part =>
      c.incorporatedPart == some part && match part with
      | .xvi | .xviii => c.concernsCompellingAccusedAppearanceBeforeJustice
      | .xviiiOne | .xx | .xxOne => c.notInconsistentWithPartXXVII
      | .xxiiPoint01 => true

/-- Technology and physical location for the specified witness. -/
inductive RemoteWitnessRoute where
  | domesticAudio | domesticVideo | foreignAudio | foreignVideo
  deriving DecidableEq, Repr

inductive RemoteWitnessDecision where
  | refuseDomesticOrder | refuseForeignVideo | refuseForeignAudio
  deriving DecidableEq, Repr

inductive RemoteWitnessAssurance where
  | canadianOathOrAffirmation | localOathOrAffirmation | demonstratesDutyOfTruth
  deriving DecidableEq, Repr

inductive RemoteWitnessLegalPurpose where
  | evidence | procedure | perjury | contempt
  deriving DecidableEq, Repr

inductive RemoteWitnessFactor where
  | witnessLocationAndCircumstances | inPersonCosts | natureOfEvidence
  | suitabilityOfPlace | fairAndPublicHearing | natureAndSeriousnessOfOffence
  | prejudiceFromInabilityToSee
  deriving DecidableEq, Repr

/-- Facts about the same witness and proceeding under Criminal Code
    ss. 714–714.8. Assessment inputs record conclusions reached by the court. -/
structure RemoteWitnessCase where
  partXXIICommissionerMatter : Bool := false
  /-- For the procedural item and extent at issue, the equivalent superior
      court civil practice in the province of the proceedings can be followed. -/
  civilPracticeCanBeFollowed : Bool := false
  partXXIIOrCourtRulesProvideOtherwise : Bool := false
  route : Option RemoteWitnessRoute := none
  courtFindsMethodAppropriateInAllCircumstances : Bool := false
  consideredFactors : List RemoteWitnessFactor := []
  contraryToFundamentalJusticeEstablishedByParty : Bool := false
  intendsToCallUnder714TwoOne : Bool := false
  noticeToReceivingCourt : Bool := false
  noticeToAllOtherParties : Bool := false
  /-- Signed day difference from notice to scheduled testimony. -/
  daysFromNoticeToScheduledTestimony : Int := 0
  refusal : Option RemoteWitnessDecision := none
  /-- The applicable current or proposed witness route under ss. 714.1–714.3.
      This fact does not require that the witness has started testifying. -/
  witnessRouteUnder714OneToThree : Bool := false
  technologyInUse : Bool := false
  assurance : Option RemoteWitnessAssurance := none
  oathOrAffirmationBeforeTestimony : Bool := false
  oathOrAffirmationThroughTestimonyInstrument : Bool := false
  legalPurpose : Option RemoteWitnessLegalPurpose := none
  callingPartyUsesTechnology : Bool := false
  courtOrdersDifferentCostAllocation : Bool := false
  partiesConsentToAudioOrVideoEvidence : Bool := false
  deriving Repr

inductive RemoteWitnessCond where
  | equivalentCivilProcedure | domesticOrder | receiveForeignVideo | noticeDuty
  | receiveForeignAudio | reasonsOnRecord | discontinueTechnology
  | testimonyAssuranceDuty | deemedCanadianTestimony | callingPartyCosts | consentSaving
  deriving DecidableEq, Repr

/-- Compliance with the notice duty. The intention to call triggers the
    duty even when the notice was omitted or late. -/
def RemoteWitnessCase.noticeComplies (c : RemoteWitnessCase) : Bool :=
  c.noticeToReceivingCourt && c.noticeToAllOtherParties &&
    decide (10 ≤ c.daysFromNoticeToScheduledTestimony)

/-- Shared-reading compliance with the assurance duty. The two media and
    timing qualifications attach to the oath or affirmation routes. -/
def RemoteWitnessCase.assuranceComplies (c : RemoteWitnessCase) : Bool :=
  match c.assurance with
  | some .canadianOathOrAffirmation | some .localOathOrAffirmation =>
      c.oathOrAffirmationBeforeTestimony && c.oathOrAffirmationThroughTestimonyInstrument
  | some .demonstratesDutyOfTruth => true
  | none => false

def RemoteWitnessCond.eval (c : RemoteWitnessCase) (condition : RemoteWitnessCond) : Bool :=
  let domestic := c.route == some .domesticAudio || c.route == some .domesticVideo
  let foreign := c.route == some .foreignAudio || c.route == some .foreignVideo
  let audio := c.route == some .domesticAudio || c.route == some .foreignAudio
  let listedFactors : List RemoteWitnessFactor :=
    [.witnessLocationAndCircumstances, .inPersonCosts, .natureOfEvidence,
     .suitabilityOfPlace, .fairAndPublicHearing, .natureAndSeriousnessOfOffence]
  let appropriate := c.courtFindsMethodAppropriateInAllCircumstances &&
    listedFactors.all (fun factor => c.consideredFactors.contains factor) &&
    (!audio || c.consideredFactors.contains .prejudiceFromInabilityToSee)
  match condition with
  | .equivalentCivilProcedure =>
      c.partXXIICommissionerMatter && c.civilPracticeCanBeFollowed &&
        !c.partXXIIOrCourtRulesProvideOtherwise
  | .domesticOrder => domestic && appropriate
  | .receiveForeignVideo =>
      c.route == some .foreignVideo && !c.contraryToFundamentalJusticeEstablishedByParty
  | .noticeDuty => c.intendsToCallUnder714TwoOne
  | .receiveForeignAudio => c.route == some .foreignAudio && appropriate
  | .reasonsOnRecord => c.refusal.isSome
  | .discontinueTechnology => c.witnessRouteUnder714OneToThree && c.technologyInUse
  | .testimonyAssuranceDuty => foreign && c.witnessRouteUnder714OneToThree
  | .deemedCanadianTestimony => foreign && c.witnessRouteUnder714OneToThree && c.legalPurpose.isSome
  | .callingPartyCosts =>
      c.witnessRouteUnder714OneToThree && c.callingPartyUsesTechnology &&
        !c.courtOrdersDifferentCostAllocation
  | .consentSaving => c.partiesConsentToAudioOrVideoEvidence
/-- The paragraph and, for domestic inability, subparagraph of s. 709(1)
    under which this application was made. -/
inductive CommissionApplicationGround where
  | illnessDisability | otherSufficientCause | outsideCanada
  deriving DecidableEq, Repr

inductive CommissionProceeding where
  | indictment | summaryConviction
  deriving DecidableEq, Repr

/-- Established facts about one proceeding, application, witness and taking
    of evidence under Criminal Code ss. 709–713.1. -/
structure CommissionEvidenceCase where
  proceeding : Option CommissionProceeding := none
  applicantIsParty : Bool := false
  witnessUnlikelyToAttendTrial : Bool := false
  /-- Unlikely attendance is due to physical disability arising out of illness. -/
  unlikelyAttendanceDueToIllnessDisability : Bool := false
  unlikelyAttendanceDueToOtherSufficientCause : Bool := false
  witnessOutsideCanada : Bool := false
  applicationGround : Option CommissionApplicationGround := none
  registeredMedicalPractitionerEvidence : Bool := false
  /-- The evidence was taken by a commissioner appointed under s. 710. -/
  evidenceTakenUnderSection710 : Bool := false
  /-- The evidence was taken by a commissioner appointed under s. 712. -/
  evidenceTakenUnderSection712 : Bool := false
  witnessWithin709DomesticBranch : Bool := false
  /-- Inability due to death, illness-related physical disability, or other
      good and sufficient cause has been proved by testimony or affidavit. -/
  inabilityProvedByOralEvidenceOrAffidavit : Bool := false
  /-- The transcript is signed by the commissioner by or before whom it purports
      to have been taken. -/
  signedByCommissionerNamedInTranscript : Bool := false
  /-- The court is satisfied that the other party received reasonable notice of
      the time for taking the evidence. -/
  reasonableNoticeProvedToCourt : Bool := false
  /-- The court is satisfied that the relevant accused or prosecutor, or their
      counsel, had or might have had a full opportunity to cross-examine. -/
  fullCrossExaminationOpportunityProvedToCourt : Bool := false
  judgeAppointsCommissioner : Bool := false
  failureOfPresenceOrRepresentationUnderOrder : Bool := false
  evidenceOtherwiseConformsToOrder : Bool := false
  evidenceOtherwiseConformsToPartXXII : Bool := false
  processConformsToLocalLaw : Bool := false
  /-- The taking process satisfies the fundamental-justice safeguard in s. 713.1. -/
  processNotContraryToFundamentalJustice : Bool := false
  deriving Repr

inductive CommissionEvidenceCond where
  | mayApply | domesticApplication | grantOnMedicalEvidence | domesticAdmission
  | foreignApplication | foreignAdmission | provideForPresenceOrCounsel
  | absenceSaving | foreignProcedureSaving
  deriving DecidableEq, Repr

def CommissionEvidenceCond.eval (c : CommissionEvidenceCase) :
    CommissionEvidenceCond → Bool
  | .mayApply =>
      c.proceeding.isSome && c.applicantIsParty &&
        ((c.witnessUnlikelyToAttendTrial &&
          (c.unlikelyAttendanceDueToIllnessDisability ||
            c.unlikelyAttendanceDueToOtherSufficientCause)) || c.witnessOutsideCanada)
  | .domesticApplication =>
      c.applicationGround == some .illnessDisability ||
        c.applicationGround == some .otherSufficientCause
  | .grantOnMedicalEvidence =>
      c.applicationGround == some .illnessDisability && c.registeredMedicalPractitionerEvidence
  | .domesticAdmission =>
      c.witnessWithin709DomesticBranch && c.evidenceTakenUnderSection710 &&
        c.inabilityProvedByOralEvidenceOrAffidavit &&
        c.signedByCommissionerNamedInTranscript && c.reasonableNoticeProvedToCourt &&
        c.fullCrossExaminationOpportunityProvedToCourt
  | .foreignApplication => c.applicationGround == some .outsideCanada
  | .foreignAdmission => c.evidenceTakenUnderSection712
  | .provideForPresenceOrCounsel => c.judgeAppointsCommissioner
  | .absenceSaving =>
      c.failureOfPresenceOrRepresentationUnderOrder &&
        c.evidenceOtherwiseConformsToOrder && c.evidenceOtherwiseConformsToPartXXII
  | .foreignProcedureSaving =>
      c.evidenceTakenUnderSection712 && c.processConformsToLocalLaw &&
        c.processNotContraryToFundamentalJustice

inductive RecordedEvidenceCond where
  | priorEvidence | originalChargeEvidence | permittedInquiryAbsence | abscondedPrior
  | evidenceReceivedUnder540 | officerTranscript | officerNotice | officerAttendance
  | permittedOfficerAbsence | abscondedOfficer | officerEvidenceReceivedUnder540
  | youthRecording | youthRecordingOrder | disabilityRecording | disabilityRecordingOrder
  deriving DecidableEq, Repr

/-- Established facts about one witness, record and proceeding. Each condition
    evaluates its own rule. Resolve the s. 540(7) exclusions and transcript
    notice and override rules before drawing any admission conclusion. -/
structure RecordedEvidenceCase where
  atTrialOfAccused : Bool := false
  prosecutionForAnotherOffence : Bool := false
  evidenceFromPriorTrialInvestigationOrInquiryOfSameCharge : Bool := false
  refusesOathOrTestimony : Bool := false
  swornFactsSupportStatutoryUnavailability : Bool := false
  presenceProved : Bool := false
  accusedProvedLackOfFullCrossExamination : Bool := false
  evidenceFromInquiryOrInvestigationAgainstSameAccused : Bool := false
  proofAndAdmissionMatchOriginalCharge : Bool := false
  absencePermittedUnder537 : Bool := false
  evidenceTakenAtThatInquiryDuringAbsence : Bool := false
  absentWhenEvidenceTakenBecauseAbsconded : Bool := false
  atPriorTrialInquiryOrProceedingRespectingAccused : Bool := false
  receivedUnder540Seven : Bool := false
  isSection183PoliceOfficer : Bool := false
  officerTranscriptAtIssueUnder715Point01 : Bool := false
  givenInPresenceAtVoirDireOrInquiryForTrial : Bool := false
  producingPartyGaveReasonableNoticeToOpposingParty : Bool := false
  producingPartyGaveCopyToOpposingParty : Bool := false
  inquiryHeldInRelationToTrial : Bool := false
  atVoirDireOrInquiry : Bool := false
  proceedingAgainstAccused : Bool := false
  witnessAgeAtAllegedOffence : Option Nat := none
  canCommunicateEvidence : Bool := false
  communicationDifficultBecauseOfMentalOrPhysicalDisability : Bool := false
  videoMadeWithinReasonableTimeAfterAllegedOffence : Bool := false
  videoDescribesActsComplainedOf : Bool := false
  adoptsVideoWhileTestifying : Bool := false
  presidingJudgeOrJusticeConsidersAdmissionWouldInterfere : Bool := false
  recordingReferredToIn715OneOne : Bool := false
  recordingReferredToIn715TwoOne : Bool := false
  deriving Repr

def RecordedEvidenceCond.eval (c : RecordedEvidenceCase) : RecordedEvidenceCond → Bool
  | .priorEvidence =>
      c.atTrialOfAccused && c.evidenceFromPriorTrialInvestigationOrInquiryOfSameCharge &&
        (c.refusesOathOrTestimony || c.swornFactsSupportStatutoryUnavailability) &&
        c.presenceProved && !c.accusedProvedLackOfFullCrossExamination
  | .originalChargeEvidence =>
      c.prosecutionForAnotherOffence && c.evidenceFromInquiryOrInvestigationAgainstSameAccused &&
        c.proofAndAdmissionMatchOriginalCharge
  | .permittedInquiryAbsence => c.absencePermittedUnder537 && c.evidenceTakenAtThatInquiryDuringAbsence
  | .abscondedPrior =>
      c.absentWhenEvidenceTakenBecauseAbsconded && c.atPriorTrialInquiryOrProceedingRespectingAccused
  | .evidenceReceivedUnder540 | .officerEvidenceReceivedUnder540 => c.receivedUnder540Seven
  | .officerTranscript =>
      c.atTrialOfAccused && c.isSection183PoliceOfficer && c.givenInPresenceAtVoirDireOrInquiryForTrial
  | .officerNotice =>
      c.producingPartyGaveReasonableNoticeToOpposingParty && c.producingPartyGaveCopyToOpposingParty
  | .officerAttendance => c.isSection183PoliceOfficer && c.officerTranscriptAtIssueUnder715Point01
  | .permittedOfficerAbsence =>
      c.isSection183PoliceOfficer && c.absencePermittedUnder537 &&
        c.evidenceTakenAtThatInquiryDuringAbsence && c.inquiryHeldInRelationToTrial
  | .abscondedOfficer => c.absentWhenEvidenceTakenBecauseAbsconded && c.atVoirDireOrInquiry
  | .youthRecording =>
      c.proceedingAgainstAccused && c.witnessAgeAtAllegedOffence.any (fun age => age < 18) &&
        c.videoMadeWithinReasonableTimeAfterAllegedOffence && c.videoDescribesActsComplainedOf &&
        c.adoptsVideoWhileTestifying && !c.presidingJudgeOrJusticeConsidersAdmissionWouldInterfere
  | .youthRecordingOrder => c.recordingReferredToIn715OneOne
  | .disabilityRecording =>
      c.proceedingAgainstAccused && c.canCommunicateEvidence &&
        c.communicationDifficultBecauseOfMentalOrPhysicalDisability &&
        c.videoMadeWithinReasonableTimeAfterAllegedOffence && c.videoDescribesActsComplainedOf &&
        c.adoptsVideoWhileTestifying && !c.presidingJudgeOrJusticeConsidersAdmissionWouldInterfere
  | .disabilityRecordingOrder => c.recordingReferredToIn715TwoOne
inductive RemoteAccusedTrialStage where
  | preliminaryInquiry | summaryConvictionTrial | indictableJudgeTrial
  /-- Any moment when the jury is not receiving evidence, including a pause. -/
  | indictableJuryNotReceivingEvidence
  | indictableJuryReceivingEvidence
  deriving DecidableEq, Repr

inductive RemoteAccusedFactor where
  | locationAndPersonalCircumstances | inPersonCosts | suitabilityOfLocation
  | fairAndPublicHearing | natureAndSeriousnessOfOffence
  deriving DecidableEq, Repr

inductive RemoteAttendanceDecision where
  | deniedRemoteRequest | allowedRemoteAppearanceOrParticipation
  | requiredRemoteAppearanceOrParticipation
  deriving DecidableEq, Repr

/-- Established facts for individual rules in ss. 715.21–715.233.
    Stage, custody and consent concern the same accused and proceeding.
    A local permission is subject to the separately evaluated safeguards. -/
structure RemoteAccusedCase where
  appearsParticipatesOrPresides : Bool := false
  codeProvidesDifferentArrangement : Bool := false
  partXXIIOneDecision : Option RemoteAttendanceDecision := none
  decidingAccusedOrOffenderRemoteAppearanceUnder715231To241 : Bool := false
  courtConsidersMethodAppropriateInAllCircumstances : Bool := false
  consideredFactors : List RemoteAccusedFactor := []
  stage : Option RemoteAccusedTrialStage := none
  accusedInCustody : Option Bool := none
  accusedConsentsToVideo : Bool := false
  prosecutorConsentsToVideo : Bool := false
  deriving Repr

inductive RemoteAccusedCond where
  | inPersonDefault | reasonsOnDenial | discontinueRemote
  | appropriateness | preliminaryVideo | summaryVideoOutsideCustody
  | summaryVideoInCustody | indictableVideo | juryEvidenceVideoBar
  deriving DecidableEq, Repr

def RemoteAccusedCond.eval (c : RemoteAccusedCase) : RemoteAccusedCond → Bool
  | .inPersonDefault => c.appearsParticipatesOrPresides && !c.codeProvidesDifferentArrangement
  | .reasonsOnDenial => c.partXXIIOneDecision == some .deniedRemoteRequest
  | .discontinueRemote =>
      c.partXXIIOneDecision == some .allowedRemoteAppearanceOrParticipation ||
        c.partXXIIOneDecision == some .requiredRemoteAppearanceOrParticipation
  | .appropriateness =>
      c.decidingAccusedOrOffenderRemoteAppearanceUnder715231To241 &&
        c.courtConsidersMethodAppropriateInAllCircumstances &&
        ([.locationAndPersonalCircumstances, .inPersonCosts, .suitabilityOfLocation,
          .fairAndPublicHearing, .natureAndSeriousnessOfOffence] : List RemoteAccusedFactor).all
            (fun factor => c.consideredFactors.contains factor)
  | .preliminaryVideo =>
      c.stage == some .preliminaryInquiry && c.accusedConsentsToVideo && c.prosecutorConsentsToVideo
  | .summaryVideoOutsideCustody =>
      c.stage == some .summaryConvictionTrial && c.accusedInCustody == some false &&
        c.accusedConsentsToVideo && c.prosecutorConsentsToVideo
  | .summaryVideoInCustody =>
      c.stage == some .summaryConvictionTrial && c.accusedInCustody == some true &&
        c.accusedConsentsToVideo
  | .indictableVideo =>
      (c.stage == some .indictableJudgeTrial || c.stage == some .indictableJuryNotReceivingEvidence) &&
        c.accusedConsentsToVideo && c.prosecutorConsentsToVideo
  | .juryEvidenceVideoBar => c.stage == some .indictableJuryReceivingEvidence

inductive RemoteProceedingMethod where
  | audio | video
  deriving DecidableEq, Repr

inductive RemoteAppearancePurpose where
  | accusedMakingPlea | offenderAppearingForSentencing
  deriving DecidableEq, Repr

inductive RemoteParticipantRole where
  | accused | offender | witness | juror | judge | justice
  deriving DecidableEq, Repr

inductive RemoteJuryParticipationOrder where
  | allow | require
  deriving DecidableEq, Repr

/-- Established facts for the same person and proceeding. Judicial findings
    of appropriateness and necessity include all factors the relevant section names. -/
structure RemoteProceedingCase where
  method : Option RemoteProceedingMethod := none
  purpose : Option RemoteAppearancePurpose := none
  accusedOrOffenderAssessment : RemoteAccusedCase := {}
  prosecutorConsents : Bool := false
  accusedOrOffenderConsents : Bool := false
  videoEstablishedNotReadilyAvailable : Bool := false
  courtSatisfiedVideoNotReadilyAvailableForPlea : Bool := false
  courtSatisfiedAudioPermitsGuiltyPleaInquiry : Bool := false
  codeExpresslyAuthorizesRemoteAppearance : Bool := false
  codeLimitsOrProhibitsRemoteAppearance : Bool := false
  accusedInCustody : Bool := false
  /-- Access to legal advice during the proceeding in the shared bilingual case. -/
  hasAccessToAdvice : Option Bool := none
  noWitnessEvidenceBeingTakenOrPresented : Bool := false
  courtConsideringAllowingAccusedOrOffender : Bool := false
  courtSatisfiedPersonCanUnderstandProceedings : Bool := false
  courtSatisfiedDecisionsWillBeVoluntary : Bool := false
  accusedOrOffenderAppearsRemotely : Bool := false
  representedByCounsel : Bool := false
  mayParticipate : Bool := false
  excludedParticipantRoles : List RemoteParticipantRole := []
  participantRoleChecked : Bool := false
  courtFindsParticipantMethodAppropriate : Bool := false
  partyHasParticipantParticipateRemotely : Bool := false
  contraryCostOrder : Bool := false
  contraryCodeProvision : Bool := false
  judgeOrJusticeConsideringRemotePresiding : Bool := false
  judgeOrJusticeFindsRemotePresidingNecessary : Bool := false
  judgeOrJusticeDecidedToPresideRemotely : Bool := false
  judgeOrJusticePresidingUnder715TwentySixOne : Bool := false
  /-- Jury selection involving a summoned juror not yet sworn under Part XX. -/
  prospectiveJurorSelection : Bool := false
  juryParticipationOrder : Option RemoteJuryParticipationOrder := none
  courtFindsJuryVideoAppropriate : Bool := false
  approvedJuryLocationWillBeProvided : Bool := false
  videoTechnologyAvailableAtApprovedLocation : Bool := false
  deriving Repr

inductive RemoteProceedingCond where
  | plea | pleaAudio | sentencing | sentencingAudio | residualAppearance
  | custodyVideo | adviceSafeguard | privateCounsel | participantDefinition
  | participantPermission | participantCosts | presidePermission | presideReasons
  | presideDiscontinue | juryVideo | requireJuryVideo | juryInPersonOption
  deriving DecidableEq, Repr

def RemoteProceedingCase.adviceSafeguardComplies (c : RemoteProceedingCase) : Bool :=
  c.courtSatisfiedPersonCanUnderstandProceedings && c.courtSatisfiedDecisionsWillBeVoluntary

def RemoteProceedingCond.eval (c : RemoteProceedingCase) (condition : RemoteProceedingCond) : Bool :=
  let appropriate := RemoteAccusedCond.eval c.accusedOrOffenderAssessment .appropriateness
  let consensual := c.prosecutorConsents && c.accusedOrOffenderConsents && appropriate
  let plea := consensual && c.purpose == some .accusedMakingPlea
  let sentencing := consensual && c.purpose == some .offenderAppearingForSentencing
  let audioPlea := c.courtSatisfiedVideoNotReadilyAvailableForPlea &&
    c.courtSatisfiedAudioPermitsGuiltyPleaInquiry
  let participant := c.mayParticipate && c.participantRoleChecked && c.excludedParticipantRoles.isEmpty
  let juryVideo := c.prospectiveJurorSelection && c.method == some .video &&
    c.prosecutorConsents && c.accusedOrOffenderConsents && c.courtFindsJuryVideoAppropriate
  let juryLocation := c.approvedJuryLocationWillBeProvided && c.videoTechnologyAvailableAtApprovedLocation
  match condition with
  | .plea => plea && (c.method == some .video || (c.method == some .audio && audioPlea))
  | .pleaAudio => plea && c.method == some .audio && audioPlea
  | .sentencing =>
      sentencing && (c.method == some .video ||
        (c.method == some .audio && c.videoEstablishedNotReadilyAvailable))
  | .sentencingAudio => sentencing && c.method == some .audio && c.videoEstablishedNotReadilyAvailable
  | .residualAppearance =>
      c.method.isSome && appropriate &&
        !c.codeExpresslyAuthorizesRemoteAppearance && !c.codeLimitsOrProhibitsRemoteAppearance
  | .custodyVideo =>
      c.method == some .video && appropriate && c.accusedInCustody &&
        c.hasAccessToAdvice == some true && c.accusedOrOffenderAssessment.stage.isSome &&
        c.noWitnessEvidenceBeingTakenOrPresented
  | .adviceSafeguard =>
      c.method.isSome && c.courtConsideringAllowingAccusedOrOffender && c.hasAccessToAdvice == some false
  | .privateCounsel => c.method.isSome && c.accusedOrOffenderAppearsRemotely && c.representedByCounsel
  | .participantDefinition => participant
  | .participantPermission =>
      c.method.isSome && participant && c.courtFindsParticipantMethodAppropriate && !c.contraryCodeProvision
  | .participantCosts =>
      c.method.isSome && participant && c.partyHasParticipantParticipateRemotely && !c.contraryCostOrder
  | .presidePermission =>
      c.method.isSome && c.judgeOrJusticeConsideringRemotePresiding &&
        c.judgeOrJusticeFindsRemotePresidingNecessary && !c.contraryCodeProvision
  | .presideReasons => c.method.isSome && c.judgeOrJusticeDecidedToPresideRemotely
  | .presideDiscontinue => c.method.isSome && c.judgeOrJusticePresidingUnder715TwentySixOne
  | .juryVideo =>
      juryVideo && (c.juryParticipationOrder == some .allow ||
        (c.juryParticipationOrder == some .require && juryLocation))
  | .requireJuryVideo => juryVideo && c.juryParticipationOrder == some .require && juryLocation
  | .juryInPersonOption =>
      c.method == some .video && c.prospectiveJurorSelection &&
        c.juryParticipationOrder == some .allow && !c.approvedJuryLocationWillBeProvided

inductive SummaryAdjudicationOutcome where
  | conviction | orderAgainstDefendant | orderInRelationToDefendant | dismissal
  deriving DecidableEq, Repr

inductive SummaryCostsPayer where
  | defendant | informant
  deriving DecidableEq, Repr

/-- Established facts concerning one defendant and proceeding, with any
    related dismissal, costs, committal or subsequent proceeding. -/
structure SummaryAdjudicationCase where
  heardProsecutorDefendantAndWitnesses : Bool := false
  consideredMatter : Bool := false
  outcome : Option SummaryAdjudicationOutcome := none
  /-- The defendant, prosecutor, or any other person requested the record. -/
  convictionOrOrderRequested : Bool := false
  courtClerkSignedForm21 : Bool := false
  /-- The signing clerk certified a copy of the same Form 21 warrant. -/
  sameClerkCertifiedCopy : Bool := false
  joinedInCommittingSameOffence : Bool := false
  /-- Each person was adjudged to pay the same aggrieved person. -/
  eachAdjudgedOnConvictionToPayAggrievedPerson : Bool := false
  residueRemains : Bool := false
  defendantRequestedDismissalOrder : Bool := false
  courtDrewUpDismissalOrderUnder808One : Bool := false
  dismissalOrderCopyCertifiedUnder808One : Bool := false
  laterProceedingAgainstSameDefendantForSameCause : Bool := false
  courtConsidersCostsReasonableAndConsistentWith840 : Bool := false
  courtMadeCostsOrderUnder809One : Bool := false
  fineOrSumAdjudgedPayableByDefendant : Option Bool := none
  imprisonmentTermInDefaultImposed : Bool := false
  defendantDefaultedOnAdjudgedPaymentIncludingApplicableCosts : Bool := false
  costsAwardedAgainst : Option SummaryCostsPayer := none
  /-- The defendant or informant identified in costsAwardedAgainst defaulted. -/
  costsPayerDefaulted : Bool := false
  deriving Repr

inductive SummaryAdjudicationCond where
  | adjudicate | minute | certifiedConvictionOrOrder | committalWarrant | admitCertifiedForm21
  | disbursementCap | disbursementResidue | dismissalOrder | deliverDismissalCopy | dismissalBar
  | defendantCosts | informantCosts | recordCosts | defaultTerm | costsDeeming | costsOnlyDefault
  deriving DecidableEq, Repr

def SummaryAdjudicationCond.eval (c : SummaryAdjudicationCase)
    (condition : SummaryAdjudicationCond) : Bool :=
  let convictedOrOrderAgainst := c.outcome == some .conviction || c.outcome == some .orderAgainstDefendant
  let convictedOrRelatedOrder := convictedOrOrderAgainst || c.outcome == some .orderInRelationToDefendant
  let dismissed := c.outcome == some .dismissal
  let sharedDisbursement := c.joinedInCommittingSameOffence && c.eachAdjudgedOnConvictionToPayAggrievedPerson
  let adjudgedDefaultTerm := c.fineOrSumAdjudgedPayableByDefendant == some true && c.imprisonmentTermInDefaultImposed
  match condition with
  | .adjudicate => c.heardProsecutorDefendantAndWitnesses && c.consideredMatter
  | .minute => convictedOrRelatedOrder
  | .certifiedConvictionOrOrder => convictedOrRelatedOrder && c.convictionOrOrderRequested
  | .committalWarrant => convictedOrOrderAgainst
  | .admitCertifiedForm21 => c.courtClerkSignedForm21 && c.sameClerkCertifiedCopy
  | .disbursementCap => sharedDisbursement
  | .disbursementResidue => sharedDisbursement && c.residueRemains
  | .dismissalOrder => dismissed && c.defendantRequestedDismissalOrder
  | .deliverDismissalCopy => c.courtDrewUpDismissalOrderUnder808One
  | .dismissalBar => c.dismissalOrderCopyCertifiedUnder808One &&
      c.laterProceedingAgainstSameDefendantForSameCause
  | .defendantCosts => convictedOrOrderAgainst && c.courtConsidersCostsReasonableAndConsistentWith840
  | .informantCosts => dismissed && c.courtConsidersCostsReasonableAndConsistentWith840
  | .recordCosts => c.courtMadeCostsOrderUnder809One
  | .defaultTerm => adjudgedDefaultTerm && c.defendantDefaultedOnAdjudgedPaymentIncludingApplicableCosts
  | .costsDeeming => adjudgedDefaultTerm && c.costsAwardedAgainst == some .defendant
  | .costsOnlyDefault =>
      c.fineOrSumAdjudgedPayableByDefendant == some false && c.costsAwardedAgainst.isSome && c.costsPayerDefaulted

/-- A statutory cause of submission or non-resistance under s. 265(3). -/
inductive AssaultSubmissionReason where
  | force | threatOrFearOfForce | fraud | exerciseOfAuthority
  deriving DecidableEq, Repr

/-- Established findings for one accused and complainant under s. 265.
    Consent is unknown until a legal finding is supplied, including any effect of
    subsection (3). A submission reason records a causal finding within the
    statutory scope of force or threatened force. For paragraph (1)(b), ability,
    purpose and belief all relate to the same attempted or threatened conduct.
    For paragraph (1)(c), the qualifying conduct and open wearing or carrying
    must coincide. The conduct finding is assessed under the bilingual provision.
    The last field records that the evidence would constitute a legally available
    defence if the jury believed it. -/
structure AssaultCase where
  intentionalApplicationOfForce : Bool := false
  otherPersonConsented : Option Bool := none
  attemptedOrThreatenedForceByActOrGesture : Bool := false
  presentAbility : Bool := false
  causedReasonableBeliefOfPresentAbility : Bool := false
  openlyWoreOrCarriedWeaponOrImitation : Bool := false
  accostedImpededOrBegged : Bool := false
  complainantSubmittedOrDidNotResist : Bool := false
  submissionReasons : List AssaultSubmissionReason := []
  accusedAllegesBeliefInConsentToChargedConduct : Bool := false
  judgeSatisfiedEvidenceSufficient : Bool := false
  judgeSatisfiedEvidenceWouldSupportDefenceIfBelieved : Bool := false
  deriving Repr

inductive AssaultCond where
  | assault | submissionWithoutConsent | juryInstructionForBeliefInConsent
  deriving DecidableEq, Repr

def AssaultCond.eval (c : AssaultCase) : AssaultCond → Bool
  | .assault =>
      (c.intentionalApplicationOfForce && c.otherPersonConsented == some false) ||
      (c.attemptedOrThreatenedForceByActOrGesture &&
        (c.presentAbility || c.causedReasonableBeliefOfPresentAbility)) ||
      (c.openlyWoreOrCarriedWeaponOrImitation && c.accostedImpededOrBegged)
  | .submissionWithoutConsent =>
      c.complainantSubmittedOrDidNotResist && !c.submissionReasons.isEmpty
  | .juryInstructionForBeliefInConsent =>
      c.accusedAllegesBeliefInConsentToChargedConduct && c.judgeSatisfiedEvidenceSufficient &&
        c.judgeSatisfiedEvidenceWouldSupportDefenceIfBelieved

/-- One hand-encoded rule. `provision` is the designation of
    the provision encoded (for example `"25(3)"`); `sectionLabel` is
    its section label in the structural layer (for example
    `"25"`). `statement` is the rule in our words; `quote` is
    the source's words, verbatim from the official XML text
    layer (whitespace normalised, marginal notes excluded
    where they interleave). The last three fields are the
    stage 1 extension and default to empty, so the pilot
    encodings stand unchanged: `formula` is the provision's
    computation as a typed expression, where it computes;
    `amounts` is the rule's quantity constants as exact
    values (dates and deadlines are not quantities and live
    in `conditions`); `defLinks` is the ids of the encoded
    definition rules this rule depends on. The stage 4a
    field `cond` defaults to none the same way: it is the
    provision's conditions lifted into a typed `Cond`,
    where the rule has been lifted; the prose stays in
    `conditions` either way. `benefitCond` is the same optional
    lift for a federal benefits rule, over `BenefitCond`, and
    also defaults to none. The field `insolvencyCond`
    defaults to none the same way, for a condition lifted
    over an `InsolvencyMatter` rather than a `Taxpayer`.
    It does not replace `cond`. `adminCond` is the additive
    typed condition field for ITA administration rules. `ccaCond` is the additive
    typed condition field for Capital Cost Allowance rules.
    `intlCond` carries the typed `IntlCond` for ITA
    international rules; the prose stays in `conditions`
    either way. `contributionCond` is the same kind of
    optional field for a contributions condition. It defaults
    to none, and no earlier field changes. `corpCond` is the
    same kind of optional field for a corporate condition.
    It defaults to none, and no earlier field changes.
    `capGainCond` carries the typed `CapGainCond` for ITA
    capital gains core rules; the prose stays in
    `conditions` either way. `csfaRepayCond` carries the
    typed `CsfaRepayCond` for CSFA repayment rules; the
    prose stays in `conditions` either way. `sredCond`
    carries the typed `SredCond` for ITA SR&ED rules; the
    prose stays in `conditions` either way. `homicideCond`
    carries the typed `HomicideCond` for Criminal Code
    homicide and causation rules (`cc-homicide-causation`,
    ss. 222–228); the prose stays in `conditions` either way.
    `oasPensionCond` carries the typed `OasPensionCond` for Old
    Age Security Act Part I pension rules
    (`oas-pension-eligibility-amount` and `oas-pension-payment`);
    the prose stays in `conditions` either way.
    `ccMaidCond` carries the typed `CcMaidCond` for Criminal Code
    ss. 240.1 to 243 (`cc-maid-suicide-organs`); the prose stays in
    `conditions` either way.
    `csfaLaCond` carries the typed `CsfaLaCond` for Canada Student
    Financial Assistance Act ss. 2 to 6.5 (`csfa-loans-agreements`);
    the prose stays in `conditions` either way.
    `ccFgCond` carries the typed `CcFgCond` for Criminal Code
    Part I ss. 2.1–6 and 8–20 (`cc-foundations-general`); the prose
    stays in `conditions` either way.
    `csfaClCond` carries the typed `CsfaClCond` for Canada Student
    Financial Assistance Act ss. 12 to 14 (`csfa-loans-certificates-limits`);
    the prose stays in `conditions` either way.
    `ccKtaCond` carries the typed `CcKtaCond` for Criminal Code
    ss. 279 to 286 (`cc-kidnapping-trafficking-abduction`); the prose
    stays in `conditions` either way.
    `etaImpCond` carries the typed `EtaImpCond` for Excise Tax Act
    Part IX Division III (`eta-import-goods`, ss. 212–216); the prose
    stays in `conditions` either way.
    `ccDlCond` carries the typed `CcDlCond` for Criminal Code
    Part VIII ss. 297 to 317 (`cc-defamatory-libel`); the prose
    stays in `conditions` either way.
    `ccCmCond` carries the typed `CcCmCond` for Criminal Code
    Part VIII ss. 290 to 295 (`cc-conjugal-marriage`); the prose
    stays in `conditions` either way.
    `eiBrCond` carries the typed `EiBrCond` for Employment Insurance Act
    Part VII ss. 144 to 152 (`ei-benefit-repayment`); the prose
    `ccBhtCond` carries the typed `CcBhtCond` for Criminal Code
    Part VIII ss. 244 to 248 and 262 to 264 (`cc-bodily-harm-threats`); the prose
    stays in `conditions` either way. -/

structure Rule where
  id : String
  provision : String
  sectionLabel : String
  kind : RuleKind
  actor : String
  statement : String
  conditions : List String
  overrides : List OverrideEdge
  quote : String
  formula : Option Expr := none
  amounts : List (String × Amount) := []
  defLinks : List String := []
  cond : Option Cond := none
  criminalCond : Option CriminalCond := none
  eiSpecialCond : Option EiSpecialCond := none
  benefitCond : Option BenefitCond := none
  insolvencyCond : Option InsolvencyCond := none
  lossCond : Option LossCond := none
  adminCond : Option AdminCond := none
  ccaCond : Option CcaCond := none
  intlCond : Option IntlCond := none
  contributionCond : Option ContributionCond := none
  corpCond : Option CorpCond := none
  eiCond : Option EiCond := none
  csfaCond : Option CsfaCond := none
  capGainCond : Option CapGainCond := none
  csfaRepayCond : Option CsfaRepayCond := none
  sredCond : Option SredCond := none
  ogrCond : Option OgrCond := none
  etaRfCond : Option EtaRfCond := none
  etaItcCond : Option EtaItcCond := none
  eiPremCond : Option EiPremCond := none
  oasAllowCond : Option OasAllowCond := none
  oasGisCond : Option OasGisCond := none
  etaPosCond : Option EtaPosCond := none
  itaAaCond : Option ItaAaCond := none
  itaPtCond : Option ItaPtCond := none
  itaIbCond : Option ItaIbCond := none
  itaDivCond : Option ItaDivCond := none
  homicideCond : Option HomicideCond := none
  acbCond : Option AcbCond := none
  cgDispCond : Option CgDispCond := none
  cgDefCond : Option CgDefCond := none
  oasPensionCond : Option OasPensionCond := none
  claimProofCond : Option ClaimProofCond := none
  ccMaidCond : Option CcMaidCond := none
  csfaLaCond : Option CsfaLaCond := none
  cppSdpCond : Option CppSdpCond := none
  ccDnCond : Option CcDnCond := none
  ccScCond : Option CcScCond := none
  ccPdCond : Option CcPdCond := none
  ccFgCond : Option CcFgCond := none
  ccMurderCond : Option CcMurderCond := none
  csfaClCond : Option CsfaClCond := none
  ccKtaCond : Option CcKtaCond := none
  etaImpCond : Option EtaImpCond := none
  ccDlCond : Option CcDlCond := none
  ccCmCond : Option CcCmCond := none
  eiBrCond : Option EiBrCond := none
  eiFishingCond : Option EiFishingCond := none
  /-- Alternative sets of jointly required facts for Division IV.1 applicability. -/
  ipiCond : Option (List (List IpiFact)) := none
  eiReviewCond : Option EiReviewCond := none
  extraordinaryRemedyCond : Option ExtraordinaryRemedyCond := none
  summaryConvictionInformationCond : Option SummaryConvictionInformationCond := none
  remoteWitnessCond : Option RemoteWitnessCond := none
  recordedEvidenceCond : Option RecordedEvidenceCond := none
  remoteAccusedCond : Option RemoteAccusedCond := none
  remoteProceedingCond : Option RemoteProceedingCond := none
  assaultCond : Option AssaultCond := none
  summaryAdjudicationCond : Option SummaryAdjudicationCond := none
  commissionEvidenceCond : Option CommissionEvidenceCond := none
  ccBhtCond : Option CcBhtCond := none
  /-- Alternative sets of jointly required facts for Division IV applicability. -/
  importedSupplyCond : Option (List (List ImportedSupplyFact)) := none
  deriving DecidableEq, Repr

/-- For a request to the Commission after communication to this applicant.
    An absent field provides no positive result. -/
def evalRuleEiReviewCond (r : Rule) (c : EiReviewCase) : Bool :=
  match r.eiReviewCond with
  | none => false
  | some .amendmentGrounds =>
    c.newFactsPresented || c.satisfiedMaterialFactUnknown ||
      c.satisfiedDecisionBasedOnMaterialMistake
  | some .requestEligible =>
    c.applicant != .unrelated && c.prescribedForm && c.prescribedManner &&
      decide (c.communicationDay < c.requestDay) &&
      (decide (c.requestDay ≤ c.communicationDay + 30) ||
        c.extendedThrough.any (fun last => decide (c.requestDay ≤ last)))

/-- Evaluate a rule's typed `ogrCond` against an `OgrCase`; returns `false`
    when the rule has no lifted `ogrCond`. -/
def evalRuleOgrCond (r : Rule) (c : OgrCase) : Bool :=
  match r.ogrCond with
  | some k => evalOgrCond c k
  | none => false

/-- Evaluate a rule's typed `claimProofCond` against a
    `ClaimProofCase`; returns `false` when the rule has no
    lifted `claimProofCond`. -/
def evalRuleClaimProofCond (r : Rule) (c : ClaimProofCase) : Bool :=
  match r.claimProofCond with
  | some k => evalClaimProofCond c k
  | none => false

/-- Evaluate a rule's typed `eiPremCond` against an `EiPremCase`; returns `false`
    when the rule has no lifted `eiPremCond`. -/
def evalRuleEiPremCond (r : Rule) (c : EiPremCase) : Bool :=
  match r.eiPremCond with
  | some k => evalEiPremCond c k
  | none => false

/-- Evaluate a rule's typed `oasAllowCond` against an `OasAllowCase`; returns `false`
    when the rule has no lifted `oasAllowCond`. -/
def evalRuleOasAllowCond (r : Rule) (c : OasAllowCase) : Bool :=
  match r.oasAllowCond with
  | some k => evalOasAllowCond c k
  | none => false

/-- Evaluate a rule's typed `oasGisCond` against an `OasGisCase`; returns `false`
    when the rule has no lifted `oasGisCond`. -/
def evalRuleOasGisCond (r : Rule) (c : OasGisCase) : Bool :=
  match r.oasGisCond with
  | some k => evalOasGisCond c k
  | none => false

/-- Evaluate a rule's typed `etaPosCond` against an `EtaPosCase`; returns `false`
    when the rule has no lifted `etaPosCond`. -/
def evalRuleEtaPosCond (r : Rule) (c : EtaPosCase) : Bool :=
  match r.etaPosCond with
  | some k => evalEtaPosCond c k
  | none => false

/-- Evaluate a rule's typed `itaAaCond` against an `ItaAaCase`; returns `false`
    when the rule has no lifted `itaAaCond`. -/
def evalRuleItaAaCond (r : Rule) (c : ItaAaCase) : Bool :=
  match r.itaAaCond with
  | some k => evalItaAaCond c k
  | none => false

/-- Evaluate a rule's typed `itaPtCond` against an `ItaPtCase`; returns `false`
    when the rule has no lifted `itaPtCond`. -/
def evalRuleItaPtCond (r : Rule) (c : ItaPtCase) : Bool :=
  match r.itaPtCond with
  | some k => evalItaPtCond c k
  | none => false

/-- Evaluate a rule's typed `itaIbCond` against an `ItaIbCase`; returns `false`
    when the rule has no lifted `itaIbCond`. -/
def evalRuleItaIbCond (r : Rule) (c : ItaIbCase) : Bool :=
  match r.itaIbCond with
  | some k => evalItaIbCond c k
  | none => false

/-- Evaluate a rule's typed `itaDivCond` against an `ItaDivCase`; returns `false`
    when the rule has no lifted `itaDivCond`. -/
def evalRuleItaDivCond (r : Rule) (c : ItaDivCase) : Bool :=
  match r.itaDivCond with
  | some k => evalItaDivCond c k
  | none => false

/-- Evaluate a rule's typed `homicideCond` against a `HomicideCase`; returns
    `false` when the rule has no lifted `homicideCond`. -/
def evalRuleHomicideCond (r : Rule) (c : HomicideCase) : Bool :=
  match r.homicideCond with
  | some k => evalHomicideCond c k
  | none => false

/-- Evaluate a rule's typed `acbCond` against an `AcbCase`; returns `false`
    when the rule has no lifted `acbCond`. -/
def evalRuleAcbCond (r : Rule) (c : AcbCase) : Bool :=
  match r.acbCond with
  | some k => evalAcbCond c k
  | none => false

/-- Evaluate a rule's typed `cgDispCond` against a `CgDispCase`; returns `false`
    when the rule has no lifted `cgDispCond`. -/
def evalRuleCgDispCond (r : Rule) (c : CgDispCase) : Bool :=
  match r.cgDispCond with
  | some k => evalCgDispCond c k
  | none => false

/-- Evaluate a rule's typed `cgDefCond` against a `CgDefCase`; returns `false`
    when the rule has no lifted `cgDefCond`. -/
def evalRuleCgDefCond (r : Rule) (c : CgDefCase) : Bool :=
  match r.cgDefCond with
  | some k => evalCgDefCond c k
  | none => false

/-- Evaluate a rule's typed `oasPensionCond` against an
    `OasPensionCase`; returns `false` when the rule has no lifted
    `oasPensionCond`. -/
def evalRuleOasPensionCond (r : Rule) (c : OasPensionCase) : Bool :=
  match r.oasPensionCond with
  | some k => evalOasPensionCond c k
  | none => false

/-- All rule ids in the list are distinct. -/
def idsUnique (rules : List Rule) : Bool :=
  (rules.map (·.id)).eraseDups.length == rules.length

/-- Every rule's section exists in the structural layer's
    section label list for the Act. -/
def sectionsExist (labels : List String) (rules : List Rule) : Bool :=
  rules.all (fun r => labels.contains r.sectionLabel)

/-- Prefix check on character lists. `String.startsWith` does
    not reduce in the kernel in Lean 4.23, so the provision
    check below is stated on `String.toList` instead. -/
def charsPrefixOf : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a == b && charsPrefixOf as bs

/-- Every rule's provision designation is its section label,
    or the section label followed by a parenthesised
    subdivision. -/
def provisionsMatchSections (rules : List Rule) : Bool :=
  rules.all (fun r =>
    r.provision == r.sectionLabel ||
      charsPrefixOf (r.sectionLabel ++ "(").toList r.provision.toList)

/-- Every rule carries a non-empty source quote. -/
def quotesPresent (rules : List Rule) : Bool :=
  rules.all (fun r => !r.quote.isEmpty)

/-- Every override edge marked `targetEncoded` resolves to the
    provision of some rule in the same list. -/
def overridesResolve (rules : List Rule) : Bool :=
  rules.all (fun r => r.overrides.all (fun o =>
    !o.targetEncoded || rules.any (fun r2 => r2.provision == o.target)))

/-- Every definition link of every rule names a rule in the
    definition list: the definition graph has no dangling
    edges. -/
def defLinksResolve (definitionIds : List String) (rules : List Rule) : Bool :=
  rules.all (fun r => r.defLinks.all (fun d => definitionIds.contains d))

/-- A named override edge exists: the rule `id` carries an
    override of kind `kind` aimed at `target`. Used for the
    combination checks: facts about how encoded rules interact,
    proved over the encoding, not legal conclusions. -/
def edgeExists (rules : List Rule) (id target : String)
    (kind : OverrideKind) : Bool :=
  rules.any (fun r => r.id == id && r.overrides.any
    (fun o => o.target == target && o.kind == kind))

/-- Evaluate a rule's typed `ccMaidCond` against a `CcMaidCase`; returns `false`
    when the rule has no lifted `ccMaidCond`. -/
def evalRuleCcMaidCond (r : Rule) (c : CcMaidCase) : Bool :=
  match r.ccMaidCond with
  | some k => evalCcMaidCond c k
  | none => false

/-- Evaluate a rule's typed `csfaLaCond` against a `CsfaLaCase`; returns `false`
    when the rule has no lifted `csfaLaCond`. -/
def evalRuleCsfaLaCond (r : Rule) (c : CsfaLaCase) : Bool :=
  match r.csfaLaCond with
  | some k => evalCsfaLaCond c k
  | none => false

/-- Evaluate a rule's typed `cppSdpCond` against a `CppSdpCase`; returns `false`
    when the rule has no lifted `cppSdpCond`. -/
def evalRuleCppSdpCond (r : Rule) (c : CppSdpCase) : Bool :=
  match r.cppSdpCond with
  | some k => evalCppSdpCond c k
  | none => false

/-- Evaluate a rule's typed `ccDnCond` against a `CcDnCase`; returns `false`
    when the rule has no lifted `ccDnCond`. -/
def evalRuleCcDnCond (r : Rule) (c : CcDnCase) : Bool :=
  match r.ccDnCond with
  | some k => evalCcDnCond c k
  | none => false

/-- Evaluate a rule's typed `ccScCond` against a `CcScCase`; returns `false`
    when the rule has no lifted `ccScCond`. -/
def evalRuleCcScCond (r : Rule) (c : CcScCase) : Bool :=
  match r.ccScCond with
  | some k => evalCcScCond c k
  | none => false

/-- Evaluate a rule's typed `ccPdCond` against a `CcPdCase`; returns `false`
    when the rule has no lifted `ccPdCond`. -/
def evalRuleCcPdCond (r : Rule) (c : CcPdCase) : Bool :=
  match r.ccPdCond with
  | some k => evalCcPdCond c k
  | none => false

/-- Evaluate a rule's typed `ccFgCond` against a `CcFgCase`; returns `false`
    when the rule has no lifted `ccFgCond`. -/
def evalRuleCcFgCond (r : Rule) (c : CcFgCase) : Bool :=
  match r.ccFgCond with
  | some k => evalCcFgCond c k
  | none => false
/-- Evaluate a rule's typed `ccMurderCond` against a `CcMurderCase`; returns `false`
    when the rule has no lifted `ccMurderCond`. -/
def evalRuleCcMurderCond (r : Rule) (c : CcMurderCase) : Bool :=
  match r.ccMurderCond with
  | some k => evalCcMurderCond c k
  | none => false

/-- Evaluate a rule's typed `csfaClCond` against a `CsfaClCase`; returns `false`
    when the rule has no lifted `csfaClCond`. -/
def evalRuleCsfaClCond (r : Rule) (c : CsfaClCase) : Bool :=
  match r.csfaClCond with
  | some k => evalCsfaClCond c k
  | none => false

/-- Evaluate a rule's typed `ccKtaCond` against a `CcKtaCase`; returns `false`
    when the rule has no lifted `ccKtaCond`. -/
def evalRuleCcKtaCond (r : Rule) (c : CcKtaCase) : Bool :=
  match r.ccKtaCond with
  | some k => evalCcKtaCond c k
  | none => false

/-- Evaluate a rule's typed `etaImpCond` against an `EtaImpCase`; returns `false`
    when the rule has no lifted `etaImpCond`. -/
def evalRuleEtaImpCond (r : Rule) (c : EtaImpCase) : Bool :=
  match r.etaImpCond with
  | some k => evalEtaImpCond c k
  | none => false
/-- Evaluate a rule's typed `ccDlCond` against a `CcDlCase`; returns `false`
    when the rule has no lifted `ccDlCond`. -/
def evalRuleCcDlCond (r : Rule) (c : CcDlCase) : Bool :=
  match r.ccDlCond with
  | some k => evalCcDlCond c k
  | none => false

/-- Evaluate a rule's typed `ccCmCond` against a `CcCmCase`; returns `false`
    when the rule has no lifted `ccCmCond`. -/
def evalRuleCcCmCond (r : Rule) (c : CcCmCase) : Bool :=
  match r.ccCmCond with
  | some k => evalCcCmCond c k
  | none => false

/-- Evaluate a rule's typed `eiBrCond` against an `EiBrCase`; returns `false`
    when the rule has no lifted `eiBrCond`. -/
def evalRuleEiBrCond (r : Rule) (c : EiBrCase) : Bool :=
  match r.eiBrCond with
  | some k => evalEiBrCond c k
  | none => false
/-- Evaluate a rule's typed `ccBhtCond` against a `CcBhtCase`; returns `false`
    when the rule has no lifted `ccBhtCond`. -/
def evalRuleCcBhtCond (r : Rule) (c : CcBhtCase) : Bool :=
  match r.ccBhtCond with
  | some k => evalCcBhtCond c k
  | none => false

/-- Evaluate a lifted fishing or provincial-plan condition on established facts. -/
def evalRuleEiFishingCond (r : Rule) (facts : List EiFishingFact) : Bool :=
  match r.eiFishingCond with
  | some condition => condition.allOf.all (fun fact => facts.contains fact)
  | none => false

/-- A Division IV.1 gate holds when all facts of at least one alternative hold. -/
def evalRuleIpiCond (r : Rule) (facts : List IpiFact) : Bool :=
  match r.ipiCond with
  | some alternatives => alternatives.any (fun required => required.all (fun fact => facts.contains fact))
  | none => false

/-- A Division IV gate holds when all facts of at least one alternative hold. -/
def evalRuleImportedSupplyCond (r : Rule) (facts : List ImportedSupplyFact) : Bool :=
  match r.importedSupplyCond with
  | some alternatives => alternatives.any (fun required => required.all (fun fact => facts.contains fact))
  | none => false

end CaLaw.Rules

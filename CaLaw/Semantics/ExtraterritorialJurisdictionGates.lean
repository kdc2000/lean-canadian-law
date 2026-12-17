import CaLaw.Rules.ExtraterritorialJurisdiction

/-! Scoped correspondence for cc-extraterritorial-jurisdiction. A gate is evaluated before overrides.
    Findings refer to the same transaction, incident or assessment. See the
    bilingual bundles for each reading and its limits. -/
namespace CaLaw.Semantics.ExtraterritorialJurisdictionGates
open CaLaw.Rules

namespace CC_7_1

structure Findings where
  indictable : Bool
  inFlight : Bool
  canadianAircraftNexus : Bool
  onAircraft : Bool
  endsInCanada : Bool

/-- Interpret the definition in 7(1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_1.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits an indictable act or omission in or outside Canada (a) on or in respect of a Canadian-registered or Canadian-qualified dry-leased aircraft while in flight, or (b) on any aircraft while in flight if the flight terminated in Canada, is deemed to have committed it in Canada. External gap: Aeronautics Act regulations. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_1.kind with
    | .definition => ((x.endsInCanada && x.onAircraft) || x.canadianAircraftNexus) && x.indictable && x.inFlight
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_1.Findings) : Prop :=
  (x.indictable = true) ∧ (x.inFlight = true) ∧ ((x.canadianAircraftNexus = true) ∨ ((x.onAircraft = true) ∧ (x.endsInCanada = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_1] <;> grind

end CC_7_1

namespace CC_7_2

structure Findings where
  foreignListedAviationConduct : Bool
  laterPresentInCanada : Bool

/-- Interpret the definition in 7(2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2.statement =
      "Notwithstanding the Criminal Code or any other Act, anyone who commits outside Canada an act or omission described in paras. (a)-(e) (hijacking or endangering aircraft in flight under s. 76 or 77(a); endangering an aircraft in service under s. 77(c)/(d)/(g); international air navigation facilities under s. 77(e); international civil aviation airports under s. 77(b)/(f); or conspiracy, attempt, accessory after the fact, or counselling in relation to those offences) is deemed to have committed it in Canada if present in Canada after its commission. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2.kind with
    | .definition => x.laterPresentInCanada && x.foreignListedAviationConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2.Findings) : Prop :=
  (x.foreignListedAviationConduct = true) ∧ (x.laterPresentInCanada = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2] <;> grind

end CC_7_2

namespace CC_7_2_01

structure Findings where
  foreignListedCulturalOffence : Bool
  citizen : Bool
  statelessOrdinaryResident : Bool
  permanentResident : Bool
  laterPresent : Bool

/-- Interpret the definition in 7(2.01) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_01.statement =
      "Despite anything in the Criminal Code or any other Act, a person who commits outside Canada an act or omission constituting an offence under s. 322, 341, 344, 380, 430 or 434 in relation to Article 1 cultural property (or conspiracy, attempt, accessory after the fact, or counselling) is deemed to have committed it in Canada if the person is (a) a Canadian citizen, (b) stateless and ordinarily resident in Canada, or (c) an IRPA permanent resident present in Canada after the commission. External gaps: IRPA s. 2(1), Hague Convention Art. 1. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_01.kind with
    | .definition => (x.citizen || x.statelessOrdinaryResident || (x.permanentResident && x.laterPresent)) && x.foreignListedCulturalOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_01.Findings) : Prop :=
  (x.foreignListedCulturalOffence = true) ∧ ((x.citizen = true) ∨ (x.statelessOrdinaryResident = true) ∨ ((x.permanentResident = true) ∧ (x.laterPresent = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_01.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_01.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_01] <;> grind

end CC_7_2_01

namespace CC_7_2_02_CONV

structure Findings where
  culturalPropertyInquiry : Bool
  hague1954Convention : Bool

/-- Interpret the definition in 7(2.02) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_02_CONV.statement =
      "For s. 7(2.01), Convention means the Convention for the Protection of Cultural Property in the Event of Armed Conflict (The Hague, May 14, 1954), whose Article 1 is set out in the schedule to the Cultural Property Export and Import Act." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_02_CONV.kind with
    | .definition => x.hague1954Convention && x.culturalPropertyInquiry
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_02_CONV.Findings) : Prop :=
  (x.culturalPropertyInquiry = true) ∧ (x.hague1954Convention = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_02_CONV.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_02_CONV.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_02_CONV] <;> grind

end CC_7_2_02_CONV

namespace CC_7_2_1

structure Findings where
  foreignCoveredMaritimeConduct : Bool
  shelfNexus : Bool
  canadianShip : Bool
  citizen : Bool
  statelessResident : Bool
  laterPresent : Bool
  citizenHarmedOrThreatened : Bool
  compelCanada : Bool

/-- Interpret the definition in 7(2.1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_1.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada against or on board a continental-shelf fixed platform or a ship navigating beyond the territorial sea of any state a s. 78.1 offence (or conspiracy, attempt, accessory after the fact, or counselling) is deemed to commit it in Canada if any nexus in paras. (a)-(g) is met (Canadian continental-shelf platform, Canadian ship, Canadian citizen offender, stateless resident offender, offender later present in Canada, seizing/injuring/killing or threatening a Canadian citizen, or attempting to compel the Government of Canada). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_1.kind with
    | .definition => (x.compelCanada || x.citizenHarmedOrThreatened || x.laterPresent || x.statelessResident || x.citizen || x.canadianShip || x.shelfNexus) && x.foreignCoveredMaritimeConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_1.Findings) : Prop :=
  (x.foreignCoveredMaritimeConduct = true) ∧ ((x.shelfNexus = true) ∨ (x.canadianShip = true) ∨ (x.citizen = true) ∨ (x.statelessResident = true) ∨ (x.laterPresent = true) ∨ (x.citizenHarmedOrThreatened = true) ∨ (x.compelCanada = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_1] <;> grind

end CC_7_2_1

namespace CC_7_2_2

structure Findings where
  foreignOtherMaritimeConduct : Bool
  paragraphBtoGNexus : Bool
  foundInOtherTreatyState : Bool

/-- Interpret the definition in 7(2.2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_2.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada a s. 78.1 offence (or conspiracy, attempt, accessory after the fact, or counselling) against or on board a fixed platform not attached to a continental shelf or a ship not navigating beyond the territorial sea of any state is deemed to commit it in Canada if (a) any nexus in s. 7(2.1)(b)-(g) is met AND (b) the offender is found in another state that is a party to the 1988 Rome Maritime Convention (for a ship) or 1988 Rome Fixed Platforms Protocol (for a fixed platform). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_2.kind with
    | .definition => x.foundInOtherTreatyState && x.paragraphBtoGNexus && x.foreignOtherMaritimeConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_2.Findings) : Prop :=
  (x.foreignOtherMaritimeConduct = true) ∧ (x.paragraphBtoGNexus = true) ∧ (x.foundInOtherTreatyState = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_2] <;> grind

end CC_7_2_2

namespace CC_7_2_21

structure Findings where
  foreignNuclearConduct : Bool
  canadianShip : Bool
  canadianAircraft : Bool
  citizen : Bool
  laterPresent : Bool

/-- Interpret the definition in 7(2.21) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_21.statement =
      "Despite anything in the Criminal Code or any other Act, anyone who commits outside Canada an act or omission constituting a nuclear terrorism offence under ss. 82.3-82.6 (or conspiracy, attempt, accessory after the fact, or counselling) is deemed to have committed it in Canada if committed (a) on a Canadian ship, (b) on a Canadian-registered or Canadian-qualified dry-leased aircraft, (c) by a Canadian citizen, or (d) by a person later present in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_21.kind with
    | .definition => (x.canadianShip || x.canadianAircraft || x.citizen || x.laterPresent) && x.foreignNuclearConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_21.Findings) : Prop :=
  (x.foreignNuclearConduct = true) ∧ ((x.canadianShip = true) ∨ (x.canadianAircraft = true) ∨ (x.citizen = true) ∨ (x.laterPresent = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_21.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_21.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_21] <;> grind

end CC_7_2_21

namespace CC_7_2_3

structure Findings where
  canadianCrew : Bool
  foreignIndictableDuringStationFlight : Bool
  stationElement : Bool
  transport : Bool

/-- Interpret the definition in 7(2.3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_3.statement =
      "Despite anything in the Criminal Code or any other Act, a Canadian crew member who during a space flight commits outside Canada an indictable act or omission (a) on or in relation to a flight element of the Space Station, or (b) on any means of transportation to or from the Space Station, is deemed to have committed it in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_3.kind with
    | .definition => x.foreignIndictableDuringStationFlight && x.canadianCrew && (x.transport || x.stationElement)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_3.Findings) : Prop :=
  (x.canadianCrew = true) ∧ (x.foreignIndictableDuringStationFlight = true) ∧ ((x.stationElement = true) ∨ (x.transport = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_3.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_3] <;> grind

end CC_7_2_3

namespace CC_7_2_31

structure Findings where
  partnerCrew : Bool
  foreignIndictableStationFlightNexus : Bool
  threatToCanadianCrew : Bool
  canadianElementNexus : Bool

/-- Interpret the definition in 7(2.31) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_31.statement =
      "Despite anything in the Criminal Code or any other Act, a crew member of a Partner State who during a space flight commits outside Canada on or in relation to a Space Station flight element or transportation to and from the Space Station an indictable act or omission is deemed to have committed it in Canada if it (a) threatens the life or security of a Canadian crew member, or (b) is committed on or in relation to, or damages, a flight element provided by Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_31.kind with
    | .definition => (x.canadianElementNexus || x.threatToCanadianCrew) && x.partnerCrew && x.foreignIndictableStationFlightNexus
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_31.Findings) : Prop :=
  (x.partnerCrew = true) ∧ (x.foreignIndictableStationFlightNexus = true) ∧ ((x.threatToCanadianCrew = true) ∨ (x.canadianElementNexus = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_31.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_31.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_31] <;> grind

end CC_7_2_31

namespace CC_7_2_33

structure Findings where
  canadianCrewOffence : Bool
  partnerCrewOffence : Bool
  canadianAGConsent : Bool

/-- Interpret the prohibition in 7(2.33) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_33.statement =
      "No proceedings in relation to an offence referred to in s. 7(2.3) or 7(2.31) may be instituted without the consent of the Attorney General of Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_33.kind with
    | .prohibition => !x.canadianAGConsent && (x.partnerCrewOffence || x.canadianCrewOffence)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_33.Findings) : Prop :=
  ((x.canadianCrewOffence = true) ∨ (x.partnerCrewOffence = true)) ∧ ¬ (x.canadianAGConsent = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_33.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_33.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_33] <;> grind

end CC_7_2_33

namespace CC_7_2_34_AGR

structure Findings where
  stationContext : Bool
  agreementInStationImplementationActSection2 : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_AGR.statement =
      "In ss. 7(2.3), (2.31) and (2.34), Agreement has the same meaning as in s. 2 of the Civil International Space Station Agreement Implementation Act." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_AGR.kind with
    | .definition => x.agreementInStationImplementationActSection2 && x.stationContext
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_AGR.Findings) : Prop :=
  (x.stationContext = true) ∧ (x.agreementInStationImplementationActSection2 = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_AGR.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_AGR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_AGR] <;> grind

end CC_7_2_34_AGR

namespace CC_7_2_34_CCM

structure Findings where
  stationCrew : Bool
  citizen : Bool
  nonPartnerForeignNational : Bool
  authorisedByCanada : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_CCM.statement =
      "In ss. 7(2.3), (2.31) and (2.34), Canadian crew member means a crew member of the Space Station who is (a) a Canadian citizen, or (b) a citizen of a foreign state other than a Partner State authorized by Canada to act as a crew member for a space flight on or in relation to a flight element. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_CCM.kind with
    | .definition => (x.stationCrew && x.citizen) || (x.stationCrew && x.nonPartnerForeignNational && x.authorisedByCanada)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CCM.Findings) : Prop :=
  (x.stationCrew = true) ∧ ((x.citizen = true) ∨ ((x.nonPartnerForeignNational = true) ∧ (x.authorisedByCanada = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CCM.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CCM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_CCM] <;> grind

end CC_7_2_34_CCM

namespace CC_7_2_34_CMPS

structure Findings where
  stationCrew : Bool
  partnerNational : Bool
  thirdStateNational : Bool
  authorisedByPartner : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_CMPS.statement =
      "In ss. 7(2.3), (2.31) and (2.34), crew member of a Partner State means a crew member of the Space Station who is (a) a citizen of a Partner State, or (b) a citizen of a state other than Canada or a Partner State authorized by a Partner State to act as a crew member for a space flight on or in relation to a flight element. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_CMPS.kind with
    | .definition => (x.stationCrew && x.partnerNational) || (x.stationCrew && x.thirdStateNational && x.authorisedByPartner)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CMPS.Findings) : Prop :=
  (x.stationCrew = true) ∧ ((x.partnerNational = true) ∨ ((x.thirdStateNational = true) ∧ (x.authorisedByPartner = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CMPS.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CMPS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_CMPS] <;> grind

end CC_7_2_34_CMPS

namespace CC_7_2_34_FE

structure Findings where
  stationElement : Bool
  providedByCanada : Bool
  providedByPartner : Bool
  underAgreementAndApplicableMemorandum : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_FE.statement =
      "In ss. 7(2.3), (2.31) and (2.34), flight element means a Space Station element provided by Canada or by a Partner State under the Agreement and under any MOU or other implementing arrangement." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_FE.kind with
    | .definition => x.underAgreementAndApplicableMemorandum && (x.providedByPartner || x.providedByCanada) && x.stationElement
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_FE.Findings) : Prop :=
  (x.stationElement = true) ∧ ((x.providedByCanada = true) ∨ (x.providedByPartner = true)) ∧ (x.underAgreementAndApplicableMemorandum = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_FE.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_FE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_FE] <;> grind

end CC_7_2_34_FE

namespace CC_7_2_34_PS

structure Findings where
  canada : Bool
  contracted : Bool
  inForceUnderArticle25 : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_PS.statement =
      "In ss. 7(2.3), (2.31) and (2.34), Partner State means a State other than Canada that contracted to enter into the Agreement and for which the Agreement has entered into force under article 25." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_PS.kind with
    | .definition => x.contracted && x.inForceUnderArticle25 && !x.canada
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_PS.Findings) : Prop :=
  ¬ (x.canada = true) ∧ (x.contracted = true) ∧ (x.inForceUnderArticle25 = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_PS.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_PS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_PS] <;> grind

end CC_7_2_34_PS

namespace CC_7_2_34_SF

structure Findings where
  stationCrewLaunched : Bool
  pastEarthLanding : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_SF.statement =
      "In ss. 7(2.3), (2.31) and (2.34), space flight means the period beginning with launching of a Space Station crew member, continuing during their stay in orbit, and ending with their landing on earth." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_SF.kind with
    | .definition => !x.pastEarthLanding && x.stationCrewLaunched
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SF.Findings) : Prop :=
  (x.stationCrewLaunched = true) ∧ ¬ (x.pastEarthLanding = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SF.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_SF] <;> grind

end CC_7_2_34_SF

namespace CC_7_2_34_SS

structure Findings where
  civilMultiUseStation : Bool
  lowEarthOrbit : Bool
  qualifyingFlightAndGroundElements : Bool

/-- Interpret the definition in 7(2.34) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_SS.statement =
      "In ss. 7(2.3), (2.31) and (2.34), Space Station means the civil international Space Station that is a multi-use facility in low-earth orbit, with flight elements and dedicated ground elements provided by or on behalf of Canada or the Partner States." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_SS.kind with
    | .definition => x.qualifyingFlightAndGroundElements && x.civilMultiUseStation && x.lowEarthOrbit
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SS.Findings) : Prop :=
  (x.civilMultiUseStation = true) ∧ (x.lowEarthOrbit = true) ∧ (x.qualifyingFlightAndGroundElements = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SS.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_34_SS] <;> grind

end CC_7_2_34_SS

namespace CC_7_2_35

structure Findings where
  canadianCrew : Bool
  foreignIndictableDuringGatewayFlight : Bool
  gatewayElement : Bool
  transport : Bool
  moonSurface : Bool

/-- Interpret the definition in 7(2.35) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_35.statement =
      "Despite anything in the Criminal Code or any other Act, a Canadian crew member who during a space flight commits outside Canada an indictable act or omission (a) on or in relation to a flight element of the Lunar Gateway, (b) on any means of transportation to or from the Lunar Gateway, or (c) on the surface of the Moon, is deemed to have committed it in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_35.kind with
    | .definition => (x.gatewayElement || x.transport || x.moonSurface) && x.canadianCrew && x.foreignIndictableDuringGatewayFlight
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_35.Findings) : Prop :=
  (x.canadianCrew = true) ∧ (x.foreignIndictableDuringGatewayFlight = true) ∧ ((x.gatewayElement = true) ∨ (x.transport = true) ∨ (x.moonSurface = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_35.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_35.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_35] <;> grind

end CC_7_2_35

namespace CC_7_2_36

structure Findings where
  partnerCrew : Bool
  foreignIndictableGatewayFlightNexus : Bool
  threatToCanadianCrew : Bool
  canadianElementNexus : Bool

/-- Interpret the definition in 7(2.36) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_36.statement =
      "Despite anything in the Criminal Code or any other Act, a crew member of a Partner State who during a space flight commits outside Canada on or in relation to a Lunar Gateway flight element, transportation to and from the Lunar Gateway, or on the surface of the Moon an indictable act or omission is deemed to have committed it in Canada if it (a) threatens the life or security of a Canadian crew member, or (b) is committed on or in relation to, or damages, a flight element provided by Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_36.kind with
    | .definition => (x.threatToCanadianCrew || x.canadianElementNexus) && x.foreignIndictableGatewayFlightNexus && x.partnerCrew
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_36.Findings) : Prop :=
  (x.partnerCrew = true) ∧ (x.foreignIndictableGatewayFlightNexus = true) ∧ ((x.threatToCanadianCrew = true) ∨ (x.canadianElementNexus = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_36.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_36.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_36] <;> grind

end CC_7_2_36

namespace CC_7_2_37

structure Findings where
  canadianGatewayOffence : Bool
  partnerGatewayOffence : Bool
  canadianAGConsent : Bool

/-- Interpret the prohibition in 7(2.37) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_37.statement =
      "No proceedings in relation to an offence referred to in s. 7(2.35) or 7(2.36) may be instituted without the consent of the Attorney General of Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_37.kind with
    | .prohibition => !x.canadianAGConsent && (x.partnerGatewayOffence || x.canadianGatewayOffence)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_37.Findings) : Prop :=
  ((x.canadianGatewayOffence = true) ∨ (x.partnerGatewayOffence = true)) ∧ ¬ (x.canadianAGConsent = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_37.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_37.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_37] <;> grind

end CC_7_2_37

namespace CC_7_2_38_AGR

structure Findings where
  gatewayContext : Bool
  agreementInGatewayImplementationActSection2 : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_AGR.statement =
      "In ss. 7(2.35), (2.36) and (2.38), Agreement has the same meaning as in s. 2 of the Civil Lunar Gateway Agreement Implementation Act." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_AGR.kind with
    | .definition => x.agreementInGatewayImplementationActSection2 && x.gatewayContext
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_AGR.Findings) : Prop :=
  (x.gatewayContext = true) ∧ (x.agreementInGatewayImplementationActSection2 = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_AGR.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_AGR.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_AGR] <;> grind

end CC_7_2_38_AGR

namespace CC_7_2_38_CCM

structure Findings where
  gatewayCrew : Bool
  citizen : Bool
  nonPartnerForeignNational : Bool
  authorisedByCanada : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_CCM.statement =
      "In ss. 7(2.35), (2.36) and (2.38), Canadian crew member means a crew member of the Lunar Gateway who is (a) a Canadian citizen, or (b) a citizen of a foreign state other than a Partner State authorized by Canada to act as a crew member for a space flight on or in relation to a flight element. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_CCM.kind with
    | .definition => (x.gatewayCrew && x.citizen) || (x.gatewayCrew && x.nonPartnerForeignNational && x.authorisedByCanada)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CCM.Findings) : Prop :=
  (x.gatewayCrew = true) ∧ ((x.citizen = true) ∨ ((x.nonPartnerForeignNational = true) ∧ (x.authorisedByCanada = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CCM.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CCM.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_CCM] <;> grind

end CC_7_2_38_CCM

namespace CC_7_2_38_CMPS

structure Findings where
  gatewayCrew : Bool
  partnerNational : Bool
  thirdStateNational : Bool
  authorisedByPartner : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_CMPS.statement =
      "In ss. 7(2.35), (2.36) and (2.38), crew member of a Partner State means a crew member of the Lunar Gateway who is (a) a citizen of a Partner State, or (b) a citizen of a state other than Canada or a Partner State authorized by a Partner State to act as a crew member for a space flight on or in relation to a flight element. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_CMPS.kind with
    | .definition => (x.gatewayCrew && x.partnerNational) || (x.gatewayCrew && x.thirdStateNational && x.authorisedByPartner)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CMPS.Findings) : Prop :=
  (x.gatewayCrew = true) ∧ ((x.partnerNational = true) ∨ ((x.thirdStateNational = true) ∧ (x.authorisedByPartner = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CMPS.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CMPS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_CMPS] <;> grind

end CC_7_2_38_CMPS

namespace CC_7_2_38_FE

structure Findings where
  gatewayElement : Bool
  providedByCanada : Bool
  providedByPartner : Bool
  underAgreementAndApplicableMemorandum : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_FE.statement =
      "In ss. 7(2.35), (2.36) and (2.38), flight element means a Lunar Gateway element provided by Canada or by a Partner State under the Agreement and under any MOU or implementing arrangement." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_FE.kind with
    | .definition => x.underAgreementAndApplicableMemorandum && x.gatewayElement && (x.providedByCanada || x.providedByPartner)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_FE.Findings) : Prop :=
  (x.gatewayElement = true) ∧ ((x.providedByCanada = true) ∨ (x.providedByPartner = true)) ∧ (x.underAgreementAndApplicableMemorandum = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_FE.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_FE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_FE] <;> grind

end CC_7_2_38_FE

namespace CC_7_2_38_LG

structure Findings where
  civilMultiUseGateway : Bool
  lunarOrbit : Bool
  qualifyingFlightAndGroundElements : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_LG.statement =
      "In ss. 7(2.35), (2.36) and (2.38), Lunar Gateway means the civil Lunar Gateway that is a multi-use facility in orbit around the Moon, with flight elements and dedicated ground elements provided by or on behalf of Canada or the Partner States." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_LG.kind with
    | .definition => x.qualifyingFlightAndGroundElements && x.civilMultiUseGateway && x.lunarOrbit
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_LG.Findings) : Prop :=
  (x.civilMultiUseGateway = true) ∧ (x.lunarOrbit = true) ∧ (x.qualifyingFlightAndGroundElements = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_LG.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_LG.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_LG] <;> grind

end CC_7_2_38_LG

namespace CC_7_2_38_PS

structure Findings where
  canada : Bool
  gatewayPartnerArticle3_1 : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_PS.statement =
      "In ss. 7(2.35), (2.36) and (2.38), Partner State means a State other than Canada that is a Gateway Partner as defined in Article 3.1 of the Agreement." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_PS.kind with
    | .definition => x.gatewayPartnerArticle3_1 && !x.canada
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_PS.Findings) : Prop :=
  ¬ (x.canada = true) ∧ (x.gatewayPartnerArticle3_1 = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_PS.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_PS.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_PS] <;> grind

end CC_7_2_38_PS

namespace CC_7_2_38_SF

structure Findings where
  gatewayCrewLaunched : Bool
  pastEarthLanding : Bool

/-- Interpret the definition in 7(2.38) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_SF.statement =
      "In ss. 7(2.35), (2.36) and (2.38), space flight means a flight spanning the period beginning with launching of a Lunar Gateway crew member, continuing during their stay in orbit around or on the surface of the Moon, and ending with their landing on earth." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_SF.kind with
    | .definition => !x.pastEarthLanding && x.gatewayCrewLaunched
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_SF.Findings) : Prop :=
  (x.gatewayCrewLaunched = true) ∧ ¬ (x.pastEarthLanding = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_SF.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_SF.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_2_38_SF] <;> grind

end CC_7_2_38_SF

namespace CC_7_3

structure Findings where
  foreignProtectedPersonOrPropertyOffence : Bool
  canadianShip : Bool
  canadianAircraft : Bool
  citizen : Bool
  laterPresent : Bool
  canadianFunctionOrFamily : Bool

/-- Interpret the definition in 7(3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada against an internationally protected person or s. 431 property an offence against ss. 235, 236, 266-269.1, 271-273, 279, 279.1, 280-283, 424 or 431 is deemed to commit it in Canada if (a) on a Canadian ship, (b) on a Canadian-registered or Canadian-qualified dry-leased aircraft, (c) committed by a Canadian citizen or person later present in Canada, or (d) against a person enjoying internationally protected status on behalf of Canada or a qualifying family member. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3.kind with
    | .definition => (x.canadianFunctionOrFamily || x.laterPresent || x.citizen || x.canadianAircraft || x.canadianShip) && x.foreignProtectedPersonOrPropertyOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3.Findings) : Prop :=
  (x.foreignProtectedPersonOrPropertyOffence = true) ∧ ((x.canadianShip = true) ∨ (x.canadianAircraft = true) ∨ (x.citizen = true) ∨ (x.laterPresent = true) ∨ (x.canadianFunctionOrFamily = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3] <;> grind

end CC_7_3

namespace CC_7_3_1

structure Findings where
  foreignHostageTaking : Bool
  canadianShip : Bool
  canadianAircraft : Bool
  citizen : Bool
  statelessResident : Bool
  induceGovernment : Bool
  canadianHostage : Bool
  laterPresent : Bool

/-- Interpret the definition in 7(3.1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_1.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada a hostage-taking offence against s. 279.1 is deemed to commit it in Canada if any nexus in paras. (a)-(f) is met (Canadian ship, Canadian aircraft, Canadian citizen or stateless ordinary resident in Canada, intent to induce Canada or a province, Canadian citizen hostage, or offender later present in Canada). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_1.kind with
    | .definition => (x.laterPresent || x.canadianHostage || x.induceGovernment || x.statelessResident || x.citizen || x.canadianAircraft || x.canadianShip) && x.foreignHostageTaking
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_1.Findings) : Prop :=
  (x.foreignHostageTaking = true) ∧ ((x.canadianShip = true) ∨ (x.canadianAircraft = true) ∨ (x.citizen = true) ∨ (x.statelessResident = true) ∨ (x.induceGovernment = true) ∨ (x.canadianHostage = true) ∨ (x.laterPresent = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_1] <;> grind

end CC_7_3_1

namespace CC_7_3_7

structure Findings where
  foreignTortureConduct : Bool
  canadianShip : Bool
  canadianAircraft : Bool
  citizen : Bool
  canadianComplainant : Bool
  laterPresent : Bool

/-- Interpret the definition in 7(3.7) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_7.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada a torture offence against s. 269.1 (or conspiracy, attempt, accessory after the fact, or counselling) is deemed to commit it in Canada if (a) on a Canadian ship, (b) on a Canadian aircraft, (c) offender is a Canadian citizen, (d) complainant is a Canadian citizen, or (e) offender is later present in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_7.kind with
    | .definition => (x.laterPresent || x.canadianComplainant || x.citizen || x.canadianAircraft || x.canadianShip) && x.foreignTortureConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_7.Findings) : Prop :=
  (x.foreignTortureConduct = true) ∧ ((x.canadianShip = true) ∨ (x.canadianAircraft = true) ∨ (x.citizen = true) ∨ (x.canadianComplainant = true) ∨ (x.laterPresent = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_7.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_7.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_7] <;> grind

end CC_7_3_7

namespace CC_7_3_71

structure Findings where
  foreignUNConduct : Bool
  canadianShip : Bool
  canadianAircraft : Bool
  citizen : Bool
  statelessResident : Bool
  laterPresent : Bool
  canadianVictim : Bool
  compelGovernment : Bool

/-- Interpret the definition in 7(3.71) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_71.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada against UN or associated personnel or s. 431.1 property a listed violent/attack offence (ss. 235, 236, 266-269.1, 271-273, 279, 279.1, 424.1 or 431.1, or inchoate/party form) is deemed to commit it in Canada if any nexus in paras. (a)-(f) is met (Canadian ship, Canadian aircraft, Canadian citizen or stateless resident, later present in Canada, against a Canadian citizen, or intent to compel Canada or a province). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_71.kind with
    | .definition => (x.compelGovernment || x.canadianVictim || x.laterPresent || x.statelessResident || x.citizen || x.canadianAircraft || x.canadianShip) && x.foreignUNConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_71.Findings) : Prop :=
  (x.foreignUNConduct = true) ∧ ((x.canadianShip = true) ∨ (x.canadianAircraft = true) ∨ (x.citizen = true) ∨ (x.statelessResident = true) ∨ (x.laterPresent = true) ∨ (x.canadianVictim = true) ∨ (x.compelGovernment = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_71.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_71.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_71] <;> grind

end CC_7_3_71

namespace CC_7_3_72

structure Findings where
  foreignExplosiveDeviceConduct : Bool
  canadianShip : Bool
  canadianOrGovernmentAircraft : Bool
  citizen : Bool
  statelessResident : Bool
  laterPresent : Bool
  canadianVictim : Bool
  compelGovernment : Bool
  canadianFacilityAbroad : Bool

/-- Interpret the definition in 7(3.72) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_72.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada a s. 431.2 explosive or lethal device offence (or conspiracy, attempt, accessory after the fact, or counselling) is deemed to commit it in Canada if any nexus in paras. (a)-(g) is met (Canadian ship, Canadian aircraft or aircraft operated for/on behalf of Government of Canada, Canadian citizen or stateless resident, later present in Canada, against a Canadian citizen, intent to compel Canada or a province, or against a Canadian government or public facility located outside Canada). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_72.kind with
    | .definition => (x.canadianFacilityAbroad || x.compelGovernment || x.canadianVictim || x.laterPresent || x.statelessResident || x.citizen || x.canadianOrGovernmentAircraft || x.canadianShip) && x.foreignExplosiveDeviceConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_72.Findings) : Prop :=
  (x.foreignExplosiveDeviceConduct = true) ∧ ((x.canadianShip = true) ∨ (x.canadianOrGovernmentAircraft = true) ∨ (x.citizen = true) ∨ (x.statelessResident = true) ∨ (x.laterPresent = true) ∨ (x.canadianVictim = true) ∨ (x.compelGovernment = true) ∨ (x.canadianFacilityAbroad = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_72.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_72.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_72] <;> grind

end CC_7_3_72

namespace CC_7_3_73

structure Findings where
  foreignFinancingConduct : Bool
  canadianShip : Bool
  canadianAircraft : Bool
  citizen : Bool
  statelessResident : Bool
  laterPresent : Bool
  coveredCompulsionPurpose : Bool
  coveredFacilityPurpose : Bool
  coveredCanadaOrCitizenPurpose : Bool

/-- Interpret the definition in 7(3.73) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_73.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada a s. 83.02 financing-of-terrorism offence (or conspiracy, attempt, accessory after the fact, or counselling) is deemed to commit it in Canada if any nexus in paras. (a)-(g) is met (Canadian ship, Canadian aircraft, Canadian citizen or stateless resident, later present in Canada, or purpose of committing a s. 83.02(a)/(b) act to compel Canada/a province, against a Canadian government/public facility abroad, or in Canada / against a Canadian citizen). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_73.kind with
    | .definition => (x.coveredCanadaOrCitizenPurpose || x.coveredFacilityPurpose || x.coveredCompulsionPurpose || x.laterPresent || x.statelessResident || x.citizen || x.canadianAircraft || x.canadianShip) && x.foreignFinancingConduct
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_73.Findings) : Prop :=
  (x.foreignFinancingConduct = true) ∧ ((x.canadianShip = true) ∨ (x.canadianAircraft = true) ∨ (x.citizen = true) ∨ (x.statelessResident = true) ∨ (x.laterPresent = true) ∨ (x.coveredCompulsionPurpose = true) ∨ (x.coveredFacilityPurpose = true) ∨ (x.coveredCanadaOrCitizenPurpose = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_73.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_73.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_73] <;> grind

end CC_7_3_73

namespace CC_7_3_74

structure Findings where
  foreignSpecifiedTerrorismOffence : Bool
  citizen : Bool
  statelessResident : Bool
  permanentResident : Bool
  laterPresent : Bool

/-- Interpret the definition in 7(3.74) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_74.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada a terrorism offence (other than s. 83.02 or a s. 83.01(1)(a) terrorist activity offence) is deemed to have committed it in Canada if (a) a Canadian citizen, (b) stateless and ordinarily resident in Canada, or (c) an IRPA permanent resident present in Canada after the commission. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_74.kind with
    | .definition => (x.citizen || x.statelessResident || (x.laterPresent && x.permanentResident)) && x.foreignSpecifiedTerrorismOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_74.Findings) : Prop :=
  (x.foreignSpecifiedTerrorismOffence = true) ∧ ((x.citizen = true) ∨ (x.statelessResident = true) ∨ ((x.permanentResident = true) ∧ (x.laterPresent = true)))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_74.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_74.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_74] <;> grind

end CC_7_3_74

namespace CC_7_3_75

structure Findings where
  foreignIndictable : Bool
  terroristActivityParagraphB : Bool
  canadianVictim : Bool
  canadianFacilityAbroad : Bool
  compelGovernment : Bool

/-- Interpret the definition in 7(3.75) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_75.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, anyone who commits outside Canada an indictable offence that also constitutes a s. 83.01(1)(b) terrorist activity is deemed to commit it in Canada if committed (a) against a Canadian citizen, (b) against a Canadian government or public facility located outside Canada, or (c) with intent to compel the Government of Canada or of a province. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_75.kind with
    | .definition => (x.canadianVictim || x.canadianFacilityAbroad || x.compelGovernment) && x.foreignIndictable && x.terroristActivityParagraphB
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_75.Findings) : Prop :=
  (x.foreignIndictable = true) ∧ (x.terroristActivityParagraphB = true) ∧ ((x.canadianVictim = true) ∨ (x.canadianFacilityAbroad = true) ∨ (x.compelGovernment = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_75.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_75.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_3_75] <;> grind

end CC_7_3_75

namespace CC_7_4

structure Findings where
  publicServiceEmployeeAbroad : Bool
  localOffenceAtEmploymentLocation : Bool
  indictableInCanada : Bool

/-- Interpret the definition in 7(4) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4.statement =
      "Anyone who, while employed as an employee within the meaning of the Public Service Employment Act outside Canada, commits an act or omission in that place that is an offence under local law and would be an indictable offence in Canada is deemed to have committed it in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4.kind with
    | .definition => x.indictableInCanada && x.localOffenceAtEmploymentLocation && x.publicServiceEmployeeAbroad
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4.Findings) : Prop :=
  (x.publicServiceEmployeeAbroad = true) ∧ (x.localOffenceAtEmploymentLocation = true) ∧ (x.indictableInCanada = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4] <;> grind

end CC_7_4

namespace CC_7_4_1

structure Findings where
  foreignListedSexualOffence : Bool
  victimUnder18 : Bool
  citizen : Bool
  permanentResident : Bool

/-- Interpret the definition in 7(4.1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_1.statement =
      "Despite anything in the Criminal Code or any other Act, a Canadian citizen or IRPA permanent resident who commits outside Canada against a person under 18 a listed sexual offence (ss. 151, 152, 153, 155, 160(2), 160(3), 163.1, 170, 171, 171.1, 172.1, 172.2, 173, 271, 272, 273 or 286.1(2)) is deemed to commit it in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_1.kind with
    | .definition => (x.permanentResident || x.citizen) && x.victimUnder18 && x.foreignListedSexualOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_1.Findings) : Prop :=
  (x.foreignListedSexualOffence = true) ∧ (x.victimUnder18 = true) ∧ ((x.citizen = true) ∨ (x.permanentResident = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_1] <;> grind

end CC_7_4_1

namespace CC_7_4_11

structure Findings where
  foreignTraffickingOffence : Bool
  citizen : Bool
  permanentResident : Bool

/-- Interpret the definition in 7(4.11) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_11.statement =
      "Notwithstanding anything in the Criminal Code or any other Act, a Canadian citizen or IRPA permanent resident who commits outside Canada a human-trafficking offence against s. 279.01, 279.011, 279.02 or 279.03 is deemed to commit it in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_11.kind with
    | .definition => (x.citizen || x.permanentResident) && x.foreignTraffickingOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_11.Findings) : Prop :=
  (x.foreignTraffickingOffence = true) ∧ ((x.citizen = true) ∨ (x.permanentResident = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_11.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_11] <;> grind

end CC_7_4_11

namespace CC_7_4_2

structure Findings where
  foreignOrganOffence : Bool
  citizen : Bool
  permanentResident : Bool

/-- Interpret the definition in 7(4.2) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_2.statement =
      "Despite anything in the Criminal Code or any other Act, a Canadian citizen or IRPA permanent resident who commits outside Canada an organ-trafficking offence under s. 240.1 is deemed to commit it in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_2.kind with
    | .definition => (x.citizen || x.permanentResident) && x.foreignOrganOffence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_2.Findings) : Prop :=
  (x.foreignOrganOffence = true) ∧ ((x.citizen = true) ∨ (x.permanentResident = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_2.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_2.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_2] <;> grind

end CC_7_4_2

namespace CC_7_4_3

structure Findings where
  deemedUnder4_1 : Bool
  deemedUnder4_2 : Bool
  agConsent : Bool

/-- Interpret the prohibition in 7(4.3) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_3.statement =
      "Proceedings with respect to an act or omission deemed committed in Canada under s. 7(4.1) or 7(4.2) may only be instituted with the consent of the Attorney General (prohibiting institution without AG consent). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_3.kind with
    | .prohibition => !x.agConsent && (x.deemedUnder4_1 || x.deemedUnder4_2)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_3.Findings) : Prop :=
  ((x.deemedUnder4_1 = true) ∨ (x.deemedUnder4_2 = true)) ∧ ¬ (x.agConsent = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_3.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_3.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_4_3] <;> grind

end CC_7_4_3

namespace CC_7_5

structure Findings where
  allegedSection7Offence : Bool
  presentInCanada : Bool

/-- Interpret the permission in 7(5) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_5.statement =
      "Where a person is alleged to have committed an offence by virtue of s. 7, proceedings may be commenced in any territorial division in Canada whether or not the person is in Canada, and the accused may be tried and punished as if the offence had been committed in that territorial division. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_5.kind with
    | .permission => x.allegedSection7Offence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5.Findings) : Prop :=
  (x.allegedSection7Offence = true) ∧ ((x.presentInCanada = true) ∨ ¬ (x.presentInCanada = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_5] <;> grind

end CC_7_5

namespace CC_7_5_1

structure Findings where
  proceedingsUnderSubsection5 : Bool
  appearanceRequirement : Bool
  presenceRequirement : Bool
  applicableException : Bool

/-- Interpret the definition in 7(5.1) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_5_1.statement =
      "For greater certainty, Criminal Code provisions relating to (a) requirements that an accused appear at and be present during proceedings and (b) exceptions to those requirements apply to proceedings commenced in any territorial division pursuant to s. 7(5). Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_5_1.kind with
    | .definition => (x.appearanceRequirement || x.presenceRequirement || x.applicableException) && x.proceedingsUnderSubsection5
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5_1.Findings) : Prop :=
  (x.proceedingsUnderSubsection5 = true) ∧ ((x.appearanceRequirement = true) ∨ (x.presenceRequirement = true) ∨ (x.applicableException = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5_1.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5_1.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_5_1] <;> grind

end CC_7_5_1

namespace CC_7_6

structure Findings where
  allegedSection7Offence : Bool
  foreignTrial : Bool
  equivalentAcquittal : Bool
  equivalentConviction : Bool
  equivalentPardon : Bool
  equivalentExpungement : Bool

/-- Interpret the definition in 7(6) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_6.statement =
      "If a person alleged to have committed an offence by virtue of s. 7 has been tried and dealt with outside Canada in a manner that, if in Canada, would allow pleading autrefois acquit, autrefois convict, pardon, or an expungement order under the Expungement of Historically Unjust Convictions Act, the person is deemed to have been so tried and dealt with in Canada. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_6.kind with
    | .definition => (x.equivalentAcquittal || x.equivalentConviction || x.equivalentPardon || x.equivalentExpungement) && x.foreignTrial && x.allegedSection7Offence
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_6.Findings) : Prop :=
  (x.allegedSection7Offence = true) ∧ (x.foreignTrial = true) ∧ ((x.equivalentAcquittal = true) ∨ (x.equivalentConviction = true) ∨ (x.equivalentPardon = true) ∨ (x.equivalentExpungement = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_6.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_6.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_6] <;> grind

end CC_7_6

namespace CC_7_8_FLIGHT

structure Findings where
  listedContext : Bool
  flying : Bool
  movingThroughAir : Bool

/-- Interpret the definition in 7(8) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_8_FLIGHT.statement =
      "For s. 7, the s. 2 definition of peace officer, and ss. 27.1, 76 and 77, flight means the act of flying or moving through the air." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_8_FLIGHT.kind with
    | .definition => (x.listedContext && x.flying) || (x.listedContext && x.movingThroughAir)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_FLIGHT.Findings) : Prop :=
  (x.listedContext = true) ∧ ((x.flying = true) ∨ (x.movingThroughAir = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_FLIGHT.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_FLIGHT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_8_FLIGHT] <;> grind

end CC_7_8_FLIGHT

namespace CC_7_8_INFLIGHT

structure Findings where
  doorsClosedAfterEmbarkation : Bool
  pastDoorOpening : Bool
  pendingForcedLandingHandover : Bool

/-- Interpret the definition in 7(8) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_8_INFLIGHT.statement =
      "For s. 7, the s. 2 definition of peace officer, and ss. 27.1, 76 and 77, an aircraft is deemed to be in flight from when all external doors are closed following embarkation until the later of (a) when any such door is opened for disembarkation, and (b) after a forced landing where the owner/operator is not in control, when control is restored. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_8_INFLIGHT.kind with
    | .definition => (x.doorsClosedAfterEmbarkation && !x.pastDoorOpening) || (x.doorsClosedAfterEmbarkation && x.pendingForcedLandingHandover)
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_INFLIGHT.Findings) : Prop :=
  (x.doorsClosedAfterEmbarkation = true) ∧ (¬ (x.pastDoorOpening = true) ∨ (x.pendingForcedLandingHandover = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_INFLIGHT.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_INFLIGHT.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_8_INFLIGHT] <;> grind

end CC_7_8_INFLIGHT

namespace CC_7_9_INSERVICE

structure Findings where
  preparationBegun : Bool
  beforeApplicableCancellation : Bool
  withinLandingWindow : Bool
  stillInFlight : Bool

/-- Interpret the definition in 7(9) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_9_INSERVICE.statement =
      "For s. 7 and s. 77, an aircraft is deemed to be in service from when pre-flight preparation by ground personnel or crew begins for a specific flight until the latest of (a) cancellation before the aircraft is in flight, (b) 24 hours after landing, or (c) when the aircraft ceases to be in flight. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_9_INSERVICE.kind with
    | .definition => (x.beforeApplicableCancellation || x.withinLandingWindow || x.stillInFlight) && x.preparationBegun
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_9_INSERVICE.Findings) : Prop :=
  (x.preparationBegun = true) ∧ ((x.beforeApplicableCancellation = true) ∨ (x.withinLandingWindow = true) ∨ (x.stillInFlight = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_9_INSERVICE.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_9_INSERVICE.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_9_INSERVICE] <;> grind

end CC_7_9_INSERVICE

namespace CC_7_10

structure Findings where
  codeProceeding : Bool
  foreignAffairsCertificate : Bool
  protectedStatusFact : Bool
  contraryEvidence : Bool

/-- Interpret the definition in 7(10) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_10.statement =
      "In any proceedings under the Criminal Code, a certificate purporting to be issued by or under the authority of the Minister of Foreign Affairs is admissible without proof of signature or authority and, in the absence of evidence to the contrary, is proof of facts relevant to whether a person is UN personnel, associated personnel, or entitled under international law to protection. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_10.kind with
    | .definition => !x.contraryEvidence && x.foreignAffairsCertificate && x.protectedStatusFact && x.codeProceeding
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_10.Findings) : Prop :=
  (x.codeProceeding = true) ∧ (x.foreignAffairsCertificate = true) ∧ (x.protectedStatusFact = true) ∧ ¬ (x.contraryEvidence = true)

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_10.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_10.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_10] <;> grind

end CC_7_10

namespace CC_7_11

structure Findings where
  foreignAffairsCertificate : Bool
  conflictFact : Bool
  treatyFact : Bool
  acceptanceFact : Bool

/-- Interpret the definition in 7(11) on declared findings. -/
def evaluate (x : Findings) : Bool :=
  if CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_11.statement =
      "A certificate purporting to be issued by or under the authority of the Minister of Foreign Affairs stating (a) armed conflict against or alliance with Canada, (b) whether a convention, treaty or international agreement was in force and whether Canada was a party, or (c) whether Canada agreed to accept and apply a convention/treaty in an armed conflict, is admissible in any proceedings without proof of signature or authority and is proof of the facts stated. Prose conditions marked debt (Design Plan v2)." then
    match CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_11.kind with
    | .definition => (x.conflictFact || x.treatyFact || x.acceptanceFact) && x.foreignAffairsCertificate
    | _ => false
  else false

def reference (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_11.Findings) : Prop :=
  (x.foreignAffairsCertificate = true) ∧ ((x.conflictFact = true) ∨ (x.treatyFact = true) ∨ (x.acceptanceFact = true))

theorem correct (x : CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_11.Findings) :
    reference x ↔ CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_11.evaluate x = true := by
  simp [reference, evaluate, CaLaw.Rules.ExtraterritorialJurisdiction.rule_CC_7_11] <;> grind

end CC_7_11

end CaLaw.Semantics.ExtraterritorialJurisdictionGates

import CaLaw.Semantics.HomicideCausationGates
import CaLaw.Semantics.PartiesDefencesGates
import CaLaw.Semantics.FoundationsGeneralGates
import CaLaw.Semantics.ExtraterritorialJurisdictionGates
import CaLaw.Semantics.OasPensionEligibilityAmountGates
import CaLaw.Semantics.CanadaWorkersBenefitGates
import CaLaw.Semantics.Amounts
import CaLaw.Semantics.Conditions
import CaLaw.Semantics.Tax
import CaLaw.Semantics.CwbAdvances
import CaLaw.Semantics.CwbCoordination
import CaLaw.Semantics.CwbFilingAndDeath
import CaLaw.Semantics.Benefits
import CaLaw.Semantics.OasAmounts
import CaLaw.Semantics.OasPaymentConditions
import CaLaw.Semantics.OasPaymentFindings
import CaLaw.Semantics.OasGisConditions
import CaLaw.Semantics.OasGisFindings
import CaLaw.Semantics.Criminal
import CaLaw.Semantics.PartiesDefences
import CaLaw.Semantics.FoundationsGeneral
import CaLaw.Semantics.ExtraterritorialJurisdiction

/-!
# CaLaw.Semantics.Adapters

The consumer-owned semantic adapter library for Semantica
Part II. Everything Canadian-specific lives here, in this
repository. Semantica is a pinned, unmodified dependency
(semantica.toml); these modules use only its public protocols.

- Amounts.lean: the Amount adapter, the denominator invariant.
- Conditions.lean: environment completeness, the defaults audit.
- Tax.lean: Pilot A, Canada Workers Benefit (ita-cwb).
- Benefits.lean: Pilot B, Old Age Security s. 7 (s. 7(3) floor bound, route B).
- Criminal.lean: Pilot C, s. 222 homicide and causation (route C).

This library is an optional Lake target (`CaLawSemantics`).
`lake build CaLaw` does not depend on it.
-/

import CaLaw.Semantics.CriminalCodeGates
import Rules.CriminalCode

namespace CaLaw.Semantics.CriminalPilot

inductive ExcuseGround where
  | ignoranceOfLaw
  | other
  deriving DecidableEq

structure Findings where
  offenceCommitted : Bool
  ground : ExcuseGround

/-- Evaluate the section 19 prohibition for a single proposed ground.
    The offence finding is supplied separately. -/
def blocksExcuse (findings : Findings) : Bool :=
  match rule_CC_19.kind with
  | .prohibition =>
    findings.offenceCommitted && decide (findings.ground = .ignoranceOfLaw)
  | _ => false

def reference (findings : Findings) : Prop :=
  findings.offenceCommitted = true ∧ findings.ground = .ignoranceOfLaw

theorem correct (findings : Findings) :
    reference findings ↔ blocksExcuse findings = true := by
  simp [blocksExcuse, rule_CC_19, reference, Bool.and_eq_true]

example : blocksExcuse ⟨true, .ignoranceOfLaw⟩ = true := by decide
example : blocksExcuse ⟨false, .ignoranceOfLaw⟩ = false := by decide
example : blocksExcuse ⟨true, .other⟩ = false := by decide

end CaLaw.Semantics.CriminalPilot

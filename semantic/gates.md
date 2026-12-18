# Meaning proofs for seven federal blocks

Each new theorem asks whether a particular condition holds for **all**
inputs of its declared type. A positive verdict establishes that scoped
correspondence. It leaves the choice of interpretation open to review.

| Block | Previous rules with proofs | New typed gates | New prose adapters | Total rules |
|---|---:|---:|---:|---:|
| Criminal Code pilot | 1 | 18 | 13 | 32 |
| Parties and defences | 1 | 11 | 10 | 22 |
| General provisions | 1 | 16 | 26 | 43 |
| Extraterritorial jurisdiction | 1 | 0 | 48 | 49 |
| Homicide and causation | 3 | 11 | 5 | 19 |
| Canada Workers Benefit | 27 | 0 | 15 | 42 |
| Old Age Security | 10 | 27 | 11 | 48 |

## How to read the proofs

For existing typed conditions, the theorem compares a proposition over
case fields with the actual Lean condition evaluator on the generated
rule. For example, [the partial pension gate](interpretations/oasp-3-2-gate.json)
checks the age, residence and full pension exclusions. It does not compute
the pension amount. The pilot has a separate import target to isolate its
global declarations.

For prose rules, a new adapter matches the generated statement and kind,
then evaluates a Boolean expression on named findings. A separate proposition
specifies the reading. A change to the statement or kind requires rechecking
the mapping. These are human-reviewable formalizations of a reading. Lean
cannot decide whether that reading captures every qualification in either
language. For example, [the dependant test](interpretations/cwb-d-edep-gate.json)
takes the child's age category and residence as inputs. It does not establish
them from evidence. A gate on a definition may cover just one branch.

Each [binding](bindings.json) names a theorem, its evaluator, the input
mapping and the source pins. Each [target](targets.json) identifies a
block and rule. The [report](coverage.json) lists the limits of each proof.
A full block count does not resolve factual disputes, constitutional questions,
conflicting interpretations, downstream overrides or the merits of a case.

## Review priorities

- [Section 6(3)](interpretations/cc-6-3-gate.json) uses the encoded English
  reading. The separate Lean witness `federalRegulationGap` shows where
  the French federal regulation branch changes the result.
- Review the recorded differences in sections 22.1, 22.2, 23(1) and
  35(2), especially reasonable measures and having versus invoking a right.
- Check the income tax student duration assumption and the pension
  application, waiver and timing assumptions against both language pins.
- [Section 222(4)](interpretations/cc-222-4-gate.json) checks the residual
  category on the assumption that the three classes are exclusive and
  exhaustive. The caller supplies culpability, murder and infanticide findings.

## Reproduce

Run the [source, proof and certificate checks](README.md). These additional
tests exercise one positive and one negative input for each new evaluator.
The inventory test also checks the target IDs against the generated modules.

```sh
lake build CaLaw.Semantics.Adapters CaLaw.Semantics.CriminalPilot
lake env lean tests/FederalGateCases.lean
lake env lean tests/PilotGateCases.lean
python3 -m unittest discover -s tests -p 'test_semantic_*.py'
```

## Remaining Criminal Code blocks

The 82 modules ending in `Meaning` contain 2,512 correspondence theorems.
Each [binding](bindings.json) names its evaluator and reference. Look up
the binding ID in [targets](targets.json) for its block and rule, since
the same rule ID can occur in more than one block.

* 256 compare the generated typed condition on a case with a proposition
  over the underlying facts and numeric fields. These use the generated
  rule directly, including its thresholds, negations and alternatives.
* 490 evaluate named findings on a particular reading of the rule's
  statement. The evaluator checks the generated statement and rule kind
  before following a decision tree. The proposition expresses the same
  reading. Some cover only an included example or a particular branch.
* 1,766 check the listed prose premises against findings keyed by the
  exact condition text. Read each premise as a whole. A finding about
  considering a factor means the factor was considered when applicable.
  It does not require the factor to favour the decision. The usual test
  requires all listed premises. The section 268(3) test asks whether
  either exception applies. For the party definition in section 672.1
  the proceeding must qualify and at least one listed role must hold.

These are scoped tests. For example, satisfying the listed premises for
a power does not mean the power must be exercised. The tests do not
establish the supplied facts, compute a penalty, settle conflicts
between the two languages or adjudicate the result after overrides.
The individual interpretation bundles record the readings and limits.
Reviewers should check the choice of premises, their grouping and the
scope against both pinned texts. Paired examples demonstrate that the
test can both pass and fail. They cannot establish translation accuracy.

The six Part XXVI entry proofs in [ExtraordinaryRemedies](../CaLaw/Semantics/ExtraordinaryRemedies.lean)
come from [kdc2000's contribution](https://github.com/richardsondx/lean-canadian-law/pull/1500).
They retain the competing readings for sections 774 and 774.1.

Run the examples and inventory checks from the repository root.

```sh
lake build CaLawSemantics CaLaw.Semantics.CriminalPilot
lake env lean tests/CriminalMeaningCases.lean
python3 -m unittest discover -s tests -p 'test_semantic_*.py'
```

To replay several certificates concurrently, pass `--jobs 2` to the
[replay command](README.md). Every certificate still gets its own
SDK replay and comparison before regeneration publishes the set.

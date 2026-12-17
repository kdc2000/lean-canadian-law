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

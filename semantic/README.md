# Add a semantic verification

A verdict covers one stated relationship between a Lean evaluator and a
reading of pinned text. Review of the reading remains a separate task.
See the [snapshot](coverage.md) and [per-binding limits](coverage.json).
Each successful semantic CI run publishes current tables in its summary
and JSON in the semantic-checks-output artifact.

See the [Canada Labour Code pilot](labour.md) for a worked example using
deontic, defeasible and temporal reasoning.

1. Pick a block in [the registry](../docs/rules-blocks.json) and an exact
   rule ID from its generated module. In [targets.json](targets.json)
   record these under a stable semantic ID. Use a null rule for auxiliary
   findings. List any competing interpretations even when both are proved.
2. Pin both languages in [interpretations](interpretations) at
   [the source commit](../docs/source-commit.txt). Use the source provider's
   section or subsection text and span functions. Record the reading, inputs,
   assumptions and unresolved dependencies. For a shared provision, reuse
   the same bilingual spans. The source check replays the text and SHA-256
   against Justice Canada. Extend the provider for new source formats.
3. Write a reference from the text and prove correspondence with the actual
   evaluator in [CaLaw/Semantics](../CaLaw/Semantics). Import new modules
   through Adapters. For a composed calculation expose intermediate values
   if a later stage can hide errors. See pensionStages in Benefits.lean.
4. Add a [binding](bindings.json) using the exact pins, interpretation ID,
   declaration, scope and theorem. Use the family benefit as a Route B
   example and changedFindings as a Route C example. Add the semantic ID to
   REQUIRED in [the verdict policy](../tools/semantic_ci_verdict.py).
5. Pin the interpretation file digest in [the context ledger](bundles/contexts.json).
   Preserve the input assumptions, limitations and original correspondence theorem.
   Add new rule modules to the proof workspace in [v2.py](../tools/semantics/v2.py).
   The workspace contains only consumer sources and the optional Lake target.
   Regenerate all certificates after changing any checked input.

## Verify in a clean checkout

Use Python 3.11 or newer and the repository's Lean toolchain.

```sh
python3 -m pip install lxml 'semantica @ git+https://github.com/richardsondx/semantica@88cd5754ad40a5fe5449420aaf77685029b64f15'
python3 tools/semantics/check_sources.py .lake/semantic-xml --fetch
python3 tools/semantics/v2.py prepare
semantica check --changed --project .lake/semantic-v2 --json > semantica-check.json
python3 tools/semantic_ci_verdict.py
python3 tools/semantics/v2.py replay
python3 -m unittest discover -s tests -p 'test_semantic_*.py'
```

For an intentional change, run `python3 tools/semantics/v2.py regenerate`
in place of replay. It publishes the new [certificates](certificates) only
after all fresh proofs replay successfully. Run
`python3 tools/semantic_coverage.py semantica-check.json` and commit the
two coverage files alongside the certificates. Use a clean workspace for
each preparation. For a second run use a new path with `--project` on
prepare, check and replay. See [the integration notes](../docs/semantic-integration.md)
for the trust boundaries.

## Counting rules

Each generated rule record is identified by block and ID. The report matches
the ID sets in results against both Rules and CaLaw/Rules, including the two
F6 pilot files. A second theorem on the same record adds no coverage.
The two section 222(6) checks count once, and the ordinary causation findings
model contributes no separate encoded rule. The classification list alone gives no credit for section 222(4).
Its [gate](interpretations/cc-222-4-gate.json) checks the residual manslaughter
case on supplied findings. See [gate scope and boundary cases](gates.md).

The instrument denominator uses one language in results/counts.json to
avoid counting translations twice. Act groupings come from the registry.
The PCMLTFR blocks cover the parent Act's definitions and SOR/2002-184.
Extend the regulation mapping in the generator when adding another regulation.
No inventory of all possible legal rules is assumed.

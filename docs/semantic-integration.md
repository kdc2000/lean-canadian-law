# Semantica v2 integration

Lean Canadian Law owns the source interpretation, model and proof. Semantica
checks a specific theorem against a named application of a Lean declaration.
The [dependency pin](../semantica.toml) and the [CI workflow](../.github/workflows/semantic-checks.yml)
both use [Semantica 88cd575](https://github.com/richardsondx/semantica/commit/88cd5754ad40a5fe5449420aaf77685029b64f15).
The proof and certificate protocols are v2. The binding, SDK, extension and
workspace protocols remain v1. The consumer stays on Lean 4.23.0.

## Current coverage

The [coverage report](../semantic/coverage.md) counts distinct rule IDs with
a proved correspondence at a stated scope. See [the gate inventory](../semantic/gates.md)
for the difference between a typed condition and an interpretation of a prose rule.
The [Labour Code pilot](../semantic/labour.md) uses the pinned LawLib
sources listed in the [module manifest](../vendor/lawlib.json).

## Migration record

The v1 manifest listed each local interpretation twice, once as the named
bundle and again as an external dependency. On the pinned checker all 34
bindings initially returned INSUFFICIENT even with the bilingual text present.
The new [preparation step](../tools/semantics/v2.py) resolves the local inputs
before any proof runs.

1. Match every required ID to its [context](../semantic/bundles/contexts.json)
   and exactly one [interpretation](../semantic/interpretations). Check the
   complete interpretation file digest, source revision, both languages and
   each span's SHA-256. The workflow independently reconstructs the spans
   from the pinned Justice Canada XML. Missing inputs, duplicate IDs,
   conflicting text or remaining external dependencies stop the check.
2. Materialize each original text under its source ID, revision and language.
   The original 34 bindings used 30 bundles and 34 distinct text snapshots. The
   context ledger preserves the previous domain descriptions, supplied
   findings, exclusions and original correspondence theorems. Semantica
   fingerprints both the ledger and the interpretation files.
3. Check [typed entry points](../CaLaw/Semantics/Bindings.lean) against
   the existing proofs. All 29 route B and five route C IDs are retained.
   Positive denominators, ledger validity, distinct supplied pairs and birth
   chronology are represented in the relevant input types. Monetary inputs
   are exact pairs. Nonnegative test grids are examples, not bounds on the
   general arithmetic proof. Eligibility, branch selection, chronology of
   supplied payments and real-world factual findings remain input context
   wherever the evaluator takes them as given.
4. For a heterogeneous argument list, pass a single record. The two sides
   call the rule evaluator and the reference independently. Supplement
   proofs compare the pair of amount and applicability flag. The two raw
   section 222 predicates name the evaluator with its fixed rule argument.
   The remaining native proofs compare the composed findings or a proposed
   result against the existing native reference. No raw evidence is inferred.
5. Require a fresh positive verdict for each binding, replay the full Lean
   proof and compare every regenerated envelope with the committed record.
   The old single v1 envelope is retired. The [coverage report](../semantic/coverage.json)
   still lists unresolved interpretive questions. The original 34 checks covered 32
   distinct encoded rule records. They do not establish a complete statutory
   interpretation or a decision about a real person.

## Reproducible workspace

Follow the [replay and regeneration instructions](../semantic/README.md).
The normal repository target stays CaLaw. CI builds both CaLaw and
CaLawSemantics, then prepares a separate, fresh project under
`.lake/semantic-v2` with CaLawSemantics as the default. The optional
project copies the original Lean sources and lockfile, including seven
rule modules and the four LawLib sources. It contains no stored certificates at
preparation. This keeps unrelated rule additions and local tooling out of
the fingerprint while retaining the actual checked import closure.

Install Semantica from the complete pinned revision. The package contains
a linked binding schema whose target lives in the repository's schemas
directory. Copying the Python directory alone omits that input and changes
the checker fingerprint. The replay step rejects incomplete packages.

Run verification against **that project**. A different project, even one
with the same theorem name, does not have the same proof fingerprint.
The replay command checks that the prepared inputs still match the checkout.
A single envelope can also be checked after preparation with

```sh
semantica verify semantic/certificates/calaw-cc-222-outcome.json --project .lake/semantic-v2
```

The optional `tools/semantics/run_pilots.py` diagnostic compares the original
three examples after generation. It cannot replace the mandatory inventory
check. Reports from the v1 pilot remain historical evidence.

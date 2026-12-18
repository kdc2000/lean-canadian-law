# The error-pattern library

The distilled record of every way this project's encodings have
actually been wrong, kept as a checklist. The falsifier agent
(Layer 5) is briefed with this file; the accounting tool
(tools/accounting.py) mechanizes the patterns that have a
mechanical form; the second reading works through the rest.

**Standing rule: every new verified finding, from any source
(audit, second reading, cross-family judge, outside reader),
becomes a new entry in this file before its unit closes.** Each
human or audit discovery is purchased once and then runs free.

Each entry: what the pattern is, one real instance with its
citation, and the mechanical check that catches it where one
exists.

## Structural layer patterns (from CORRECTIONS.md and the model audit)

### 1. Reprint blocks charged to the host Act

Blocks that reprint another Act's provisions (Related Provisions,
Amendments Not in Force) were read as the host Act's own text, so
their references were charged to the host. Instance: Employment
Insurance Act, schedule 8, section 226 pointing at section 224 is
S.C. 2009, c. 2, s. 226(2) pointing at its own s. 224; it was
published as a dangling reference of the Employment Insurance Act.
Check: block-aware attribution in the generator, with golden
corpus cases per block type (CHARTER.md verification standard).

### 2. Combined and ranged labels compared as strings

A label naming two or more sections was compared whole between
the languages. Instance: "154 and 155" (English) against "154 et
155" (French) produced two false "section only in one language"
rows; 819 of the 948 English-only rows in the first publication
were this one pattern. Check: labels are split into the
designations they name before any cross-language comparison;
a golden case carries a combined label with an expected
divergence count of zero.

### 3. Adapted "as read" texts counted as host sections

Sections presented inside ReadAsText and AmendedText elements
(an adapted or amended form of a section) were counted as the
host Act's own sections and collided with the real ones.
Instance: Employment Insurance Act ss. 153.1301 to 153.1309
present ss. 44, 50, 112 and others "as read" for the emergency
benefit; the fix removed 98 false duplicate designations.
Check: ReadAsText and AmendedText content is classed as block
sections, never as host sections.

### 4. Definitions in a section's own text missed

A term counted as defined only inside a Definition element.
Instance: Employment Insurance Act s. 58 defines "insured
participant" in its own words, its term element sitting directly
in the section text; the first model published the term as
undefined in its own Act, one of 2,077 false definition faults
from this pattern. Check: term harvesting reads DefinedTermEn
elements wherever they sit, including directly in section text.

### 5. French definition terms read from the English element

The French files' definition lists were read from the English
term element, so a French file's own French definitions were
invisible to the check. Check: each language's terms are read
from that language's term element.

### 6. Annexed texts charged to the host instrument

Treaties annexed to the orders that bring them into force were
charged to the host order (1,942 references). Check: quoted and
annexed text is classed separately (results/quoted-refs.csv).

### 7. Combined reference targets compared whole

A reference target naming two designations was checked as one
string. Instance: "317(1) and (2)" was checked as a single
target. Check: targets are split into the designations they
name, including "or" forms, before resolution.

### 8. Numbering restarts at Parts inside a schedule

Section identity was (schedule, label) with no Part component,
so Parts inside one schedule that restart numbering collided.
Instance: the Radiation Emitting Devices Regulations bind a
dozen product regulations into one schedule, each Part starting
at section 1. Check: section identity carries its Part.

### 9. References re-attributed on a naming in the wrong provision

An internal-tagged reference sometimes belongs to another Act
that the citing provision itself names; an early fix attributed
on a naming anywhere in the enclosing section. Instance: two
French references in the Marine Personnel Regulations, s. 332,
were sent to the Canada Labour Code by a section-level naming,
when their own provision's "la Loi" is a defined term for the
Canada Shipping Act, 2001. Check: attribution only on a naming
in the reference's own provision, or in a provision the citing
provision points back to; the split is published as a heuristic
with its margin (host count an upper bound, cross count a floor).

### 10. References in marginal notes counted as enacted text

References sitting in marginal notes, headings, and forms were
counted as ordinary references of the enacted text. Instance:
231 of the 5,631 definition faults sit in marginal notes, which
are not part of the enacted text (Interpretation Act, s. 14).
Check: every reference records the element it sits in, and the
fault files carry the context as a column.

### 11. Repealed placeholders resolved as live targets

References resolving only to a repealed placeholder (a section
whose whole text is a repeal note) were counted as resolving.
Instance: 149 references resolve only to placeholders, of the
38,739 placeholders in the corpus. Check: tombstones are their
own class in the headline counts and in fault reporting.

### 12. Tagging differences counted as language divergences

One version tags a reference and the other prints it untagged;
the row was published as an English/French divergence.
Instance: 1,232 of the first publication's divergence rows were
this pattern. Check: tagging gaps are filed separately
(results/tagging-gaps.csv) and never counted as divergences.

### 41. Second-direction exception override edges omitted in a paired carryforward/carryback rule

A single prohibition rule encoding paired directional paragraphs —
carryforward restrictions in the first paragraph and carryback
restrictions in the second — populates `overrides` with `exception`
edges quoting only the first paragraph's prohibition words while
omitting the second paragraph's separate carryback override edges and
distinct target set. Because the first paragraph's edges already point
to shared encoded deduction targets, `edgeExists` combo checks and
section-level trigger scans pass even though the second paragraph's
override words and asymmetric scope are absent from `overrides`.
Instance: Income Tax Act s. 111(5) (`ITA-111-5` in `ita-losses`,
Finding #731, Fix `fix-ita-111-5-carryback-edges`), whose `overrides`
initially carried three `exception` edges targeting `111(1)(a)`,
`111(1)(a.1)`, and `111(1)(d)` from paragraph `111(5)(a)`'s
carryforward bar while omitting both `111(5)(b)` carryback
`exception` edges targeting `111(1)(a)` and `111(1)(d)` (and excluding
`111(1)(a.1)`, since restricted interest and financing expenses are
carried forward only). Check: no complete mechanical form; Layer 1
trigger accounting (`tools/accounting.py`) does not flag
`"no amount ... is deductible"` prohibitions or distinguish which
paragraph's words populate existing `exception` edges, and
`edgeExists` proves only `(rule, target, kind)` existence. Second-reading
checks inspect every paragraph of a multi-paragraph override rule
individually against both official English and French texts to verify
that each directional bar has its own verbatim `overrides` edges and
exact target list.

## Rules layer patterns (from the F6 pilot)

### 13. A gate encoded as an exemption

A provision that fixes when another rule applies at all was
encoded as an exemption, inventing an exempt class that does not
exist. Instance: the GAAR application gate, Income Tax Act
s. 245(4), in the pilot's first pass; caught on second reading.
Check: no complete mechanical form. A provision whose text fixes
the application of another provision must be kind
applicationGate; the second reading checks kind against text
first, before any other field.

### 14. A saving encoded as a condition

A provision that preserves a right or power from another rule's
effect was encoded as a condition of the rule it saves from.
Instance: the pilot's first pass; caught on second reading.
Check: no complete mechanical form. Trigger accounting (Layer 1)
confirms the saving's edge exists; the kind call is the second
reading's.

### 15. A second deeming in one provision missed

A provision with two deeming sentences carried one deeming edge.
Instance: Income Tax Act s. 104(2) in the pilot; the second
deeming was found on second reading. Check: trigger accounting
counts deeming occurrences in the provision text against
deeming edges (Layer 1, T1 family).

## Accounting source selection

### A nested label shadows the requested direct provision

A document-order lookup selects a nested clause with the same
label before the requested direct paragraph. In Income Tax Act
section 39, the nested clause (B) under paragraph 39(1)(a) can
shadow paragraph 39(1)(b). Instance: [finding #132](https://github.com/richardsondx/lean-canadian-law/issues/132)
and its [independent determination](https://github.com/richardsondx/lean-canadian-law/issues/132#issuecomment-7607343380).
Check: compare the selected element's full path with the rule's
locator. Include an earlier nested match and a real unlabelled
wrapper, such as the XML wrapper for the paragraphs of Employment Insurance Act
section 77.1.

## Rules layer patterns (from stage 1, Canada Workers Benefit)

### 16. The dropped formula floor

A benefit formula whose statute deems paid "the amount, if any"
was drafted as a bare subtraction, which can go negative.
Instance: all five benefit formulas of Income Tax Act
ss. 122.7(2) and (3) in the stage 1 draft; every number, rate,
and threshold was right, and the missing words were the law.
Check: Layer 1 floor accounting (T4 in tools/accounting.py):
where the floor words appear, a formula whose top operation is
a bare subtraction is flagged. The lawyer agent's step 4
(operative-phrase accounting) is the reading-level form.

### 17. Dropped definition links

A rule used a defined term, or a quantity another provision
deems, without linking the definition. Instance: 10 of stage 1's
17 defects; six were the one link to the s. 122.72(4)
specified-months definition, repeated across s. 122.72, and
three rules missed both s. 122.7(1.3) deeming rules for the
spouse-adjusted net income their formulas consume. Check:
Layer 1 definition-closure accounting (D1 and D3 in
tools/accounting.py).

### 18. Missing override edges

A provision that replaces or displaces another provision's
amounts carried no edge. Instance: s. 122.71 (replaces the
s. 122.7(2) and (3) amounts where a provincial agreement is in
force) and s. 122.72(5) (displaces eligibility under
s. 122.72(1)), both with empty override lists in the draft.
Check: Layer 1 replacement and displacement accounting (T2 and
T3 in tools/accounting.py).

### 19. A surplus definition link

The mirror of pattern 17: a link to a definition the rule does
not use. Instance: the stage 1 re-read found the s. 122.7(3)(c)
rule's link to the eligible-dependant definition unused (that
branch turns on the spouse's disability deduction, not on a
dependant) and removed it. Check: no mechanical form. The
accounting tool flags missing links, not surplus ones; on the
fixed rules it flags the (3)(c) rule's missing eligible-dependant
link as a false positive, which is this limit seen from the
other side: inside one shared provision text, a machine cannot
attribute a mention to the branch that uses it. The re-reading
is the check.

### 20. A flipped comparator in a typed formula

A cap encoded with the wrong direction: the formula takes the
greater of the cap and the computed amount where the text
takes the lesser, so the benefit grows past its ceiling
instead of stopping at it. Instance: seeded, not live. In the
2026-12-09 seeded-defect run (tests/seeded/), the s. 122.7(2)
single rule's 1,395 cap was encoded with `greater` in place of
`lesser`, in both the rule data and the Lean slice copy.
Check: comparator accounting (tools/comparators.py), which
reads the comparator phrase attached to each amount in the
official text, English and French, and compares it with the
formula; and the generated boundary suite (13 of its theorems
fail on the seeded copy). Number accounting does not catch
this class: every number is present and correct, only the
direction is wrong.

### 21. A threshold corrupted inside the formula only

The formula's literal threshold diverges from the text while
the rule's amounts list still carries the correct number, so
text-to-encoding number checks pass over a wrong computation.
Two seeded instances, 2026-12-09, both on the s. 122.7(2)
single rule: an off-by-one shift (the phase-out threshold
22,944 encoded as 22,945 in the formula), and a units slip
(the phase-in threshold 3,000 encoded as 300,000, a factor of
100). Check: comparator accounting, which reads the formula's
own literals against the text's amounts, catches both; the
generated boundary suite catches both (1 and 4 failing
theorems). Number accounting misses both, for two distinct
reasons worth remembering: it checks the text against the
amounts list, not against the formula's literals, and its
reverse check groups rules by shared provision text, so a
sibling rule carrying the correct number masks the corrupted
one. A number check that never reads the formula is not a
check of the computation.

### A named rational amount read as separate integers

The number checker treats the numerator and denominator of a
named amount as independent values. For example, `['half', 1, 2]`
should account for the statutory fraction `1/2`; it should leave a
separately unencoded `$2` flagged. Instance: [finding #127](https://github.com/richardsondx/lean-canadian-law/issues/127)
and its [independent determination](https://github.com/richardsondx/lean-canadian-law/issues/127#issuecomment-7607478460).
Check: exercise a correct fraction beside an unrelated integer, a
wrong fraction, and the legacy scalar and list forms.

### 22. Algebraic formulas missing the general statutory nil floor (ITA s. 257 / ETA s. 125)

An algebraic formula lacking an express `"positive or negative"`
(`"positif ou négatif"`) carve-out was encoded with unfloored
`Expr.sub` instead of `Expr.excess`, omitting the general nil
floor imposed by Income Tax Act s. 257 (and comparable general
statutory floor provisions such as Excise Tax Act s. 125).
Unlike Pattern 16, these provisions write `"the amount determined
by the formula ..."` without `"the amount, if any"` in the local
subsection, so Layer 1 floor accounting (`T4` in
`tools/accounting.py`) and checks that look only for local
floor phrases miss them. Instances: (1) eight formula rules in
`ita-registered-plans` (`ITA-146-8.92`, `ITA-146.3-6.3`,
`ITA-146.2-9-C`, `ITA-146.6-5`, `ITA-146.6-12`, `ITA-204.2-1.2`,
`ITA-207.01-1-EFA-A` outer and inner `D(ii)`, and
`ITA-207.01-1-TPIB`; finding #223), where `ITA-207.01-1-EFA-A`
evaluated to `-8,000` at all-zero inputs in
`tests/boundary/BoundaryRegisteredPlans.lean`; (2) four formula
rules in `eta-input-tax-credits` under Excise Tax Act s. 125
(`ITC-123-BTC-A`, `ITC-123-BTC-B`, `ITC-177.1-LEVY`, and
`ITC-201`; finding #238, fixed in PR #243), where
`ITC-123-BTC-A` and `ITC-123-BTC-B` evaluated to `-100,010` in
`tests/boundary/BoundaryEtaInputTaxCredits.lean`. Check: audit all
`Expr.sub` nodes in typed formulas against the Act's general nil
floor section and verify at zero/small inputs in the boundary
suite (`tools/boundary.py`).

### 23. A statement narrows a statutory condition beyond the enacted text

A rule's `statement` paraphrases a statutory condition by
substituting a narrower qualifying phrase than both the rule's
own `conditions` list and the official English and French texts,
silently excluding real cases that satisfy the provision.
Instance: Income Tax Act s. 146(8.1)(a)(ii) (`ITA-146-8.1` in
`ita-registered-plans`, Finding #274, fixed in PR #287), where
`statement` restricted estate property-rights orders or
agreements to `"on marriage or common-law partnership breakdown"`
while `conditions[1]` and the statute cover rights `"in respect
of property as a result of marriage or common-law partnership"` /
`"relatif aux droits d’un époux ou conjoint de fait relativement
aux biens découlant du mariage ou de l’union de fait"` (for
example, surviving-spouse property elections on death without
breakdown). Check: no complete mechanical form. Trigger and
comparator accounting pass because the rule's edges, links, and
`conditions` already match the statute; only a second reading
comparing `statement` against both `conditions` and the bilingual
enacted text catches the paraphrase narrowing.
## Rules layer patterns (from bilingual judging and the finding protocol)

### 24. Silent single-language encoding of a disjoint bilingual divergence

A rule follows only one official language version where the English and
French statutory texts designate irreconcilable, disjoint categories
with no shared meaning under *R. v. Daoust*, without recording the
conflict or the contextual basis for provisionally encoding one text.
Instance: `ITA-207.01-8` (`s. 207.01(8)(c)`) and `ITA-207.01-12`
(`s. 207.01(12)(d)`) in `ita-registered-plans` (Finding #275,
`fix-ita-207-01-bilingual`), where the English Income Tax Act
(`I-3.3.xml`, `lims:pit-date 2026-06-18`) names `"a RRIF or RRSP"` and
the official French text names `"un REEE ou un REEI"` (RESP or RDSP —
disjoint registered plan types), while both rules initially carried
only `"RRIF or RRSP"` with zero mention of the French text. Check:
Step 7 of `docs/lawyer-agent.md` (*R. v. Daoust* bilingual pass)
comparing English and French plan types, actors, cross-references,
dates, and comparators/directions, paired with targeted XML
cross-checks; any irreconcilable divergence must be flagged for
adjudication and explicitly recorded in `statement` and the affected
`conditions` with the Step 2 statutory context (here, `s. 207.05(4)`
agrees across both EN `"RRIF or RRSP"` and FR `"FERR ou un REER"`).

### 25. An adjacent subsection mis-cited in a prose cross-reference

A rule's `statement` (or named-gap parenthetical) cites an
adjacent subsection rather than the subsection that actually
enacts the referenced rule, typically when consecutive
subsections govern the same mechanism and the cited neighbour is
left unencoded. Instance: Employment Insurance Act `s. 23.1(8)`
(`EIA-23.1-8` in `ei-special-benefits`, Finding #271, PR #283):
the statement parenthetically cited `s. 23.1(8.1)` for dividing
weeks per prescribed rules when claimants cannot agree, when
`s. 23.1(8.1)` ("Maximum number of weeks that can be divided" /
"Nombre maximal de semaines pouvant être partagées") only states
the 26-week combined ceiling across `s. 23.1` and `s. 152.06`,
and `s. 23.1(9)` ("Failure to agree" / "Absence d’entente") is
the actual failure-to-agree division rule. Check: no mechanical
form. Layer 0–2 checks verify verbatim `quote` and
`overrides.words` substrings and encoded `overrides.target`
resolution, not parenthetical subsection citations inside prose
`statement` or `conditions` strings; the second reading must
verify every cited unencoded subsection number against both
official English and French statutory texts.

### 26. Statutory deductibility recast as actual claiming

A statement or typed formula variable replaces the statute's
legal eligibility test ("deductible" / "not deductible") with an
actual-claim test ("unclaimed" / "prior deductions"). Under tax
provisions that reduce future relief by amounts that were
*deductible* in earlier years—whether or not the taxpayer actually
claimed them—substituting "unclaimed" or "prior deducted" overstates
what remains available when an earlier deduction went unclaimed, and
a parenthetical gloss in the statement cannot cure misleading input
names in the formula AST. Instance: Income Tax Act s. 91(4)
(`ITA-91-4`, Finding #272), whose statement originally recast
`"not deductible under this subsection in any previous year"`
(`"qui n’était pas déductible ... au cours d’une année antérieure"`)
and `"deductible under this subsection in any of the 5 immediately
preceding taxation years"` (`"montants ... qui sont déductibles"`)
as `"unclaimed foreign accrual tax"` and `"prior s. 91(4)
deductions"`, and whose typed formula retained `unclaimedFat` and
`priorDeducted` until renamed on Gate 4 follow-up. Check: no
mechanical form. Formula checks read operators and literals rather
than variable names, and a prose gloss can mask the mismatch; the
second reading checks formula variable names, conditions, and
statements directly against both English and French texts.

### 27. A statutory exclusion dropped from a parallel branch

A parenthetical exclusion repeated across parallel branches of a
definition or multi-limb rule is preserved in the first branch and
dropped from a later parallel branch, silently widening the second
branch beyond both official texts. Instance: Income Tax Act
s. 146(1) `"earned income"` (`ITA-146-1-EI`, Finding #273, fixed in
PR #286). Inclusion `(a)` (resident employment/business/property
income) retained `"(other than an amount described in paragraph
12(1)(z))"` (`"sauf un montant visé à l’alinéa 12(1)z)"`), while
Inclusion `(c)` (non-resident Canadian employment/business income)
dropped the same `paragraph 12(1)(z)` carve-out, exposing amateur
athlete trust payments already included under Inclusion `(b.2)` to
double counting. Check: no complete mechanical form; section-level
accounting passes because the excluded citation already appears in
the earlier branch. Second-reading checks compare every parallel
branch (resident vs. non-resident, spouse vs. dependant, earlier vs.
later paragraph) individually against both official texts for
repeated parenthetical carve-outs (`"other than..."` / `"sauf..."`).

### 43. Enumerated-paragraph conditional deeming rules leaving `conditions` empty after a chapeau `quote`

A rule classified as `kind = definition` carrying a statutory deeming
(`overrides` containing a `deeming` edge) quotes only the opening
chapeau ending at `"if"` (`"dans les cas suivants :"`) and summarizes the
enumerated paragraphs in `statement`, while leaving `conditions` empty
(`[]`) and omitting the provision's scope restriction and cumulative
anti-avoidance prerequisites. Because `statement` narrates the
paragraphs in prose and `quote` and `overrides.words` match the chapeau
verbatim, Layer 0 quote/override checks and Layer 1 trigger, definition,
and number accounting pass with zero flags (and typed-formula
comparator accounting does not run on formula-less deeming rules) even
though `conditions` omits every statutory trigger. Instance: Income Tax
Act `s. 125(5.2)` (`ITA-125-5.2` in `ita-corp-basics`, Finding #727, Fix
`fix-ita-125-5-2-conditions`), where `ITA-125-5.2` carried
`conditions = []` and quoted only `"A particular corporation and
another corporation are deemed to be associated with each other at a
particular time for the purposes of paragraph (5.1)(b) if"`, omitting
the `"for the purposes of paragraph (5.1)(b)"` scope limit and
cumulative paragraphs `(a)` (direct or indirect loan or transfer of
property), `(b)` (other corporation related at the particular time but
not associated), and `(c)` (`"one of the reasons"` — `"l’une des
raisons"` — being to reduce element `E` in `125(5.1)(b)`) in EN
`I-3.3.xml` (`fid="300061"`) and FR `I-3.3.xml` (`fid="292542"`,
`lims:pit-date="2026-06-18"`). Check: no complete mechanical form;
Layer 0 checks and Layer 1 accounting (`tools/accounting.py`) do not
inspect whether a conditional `definition`/deeming rule whose chapeau
ends in `"if"` or `"dans les cas suivants :"` populates `conditions`.
Second-reading checks inspect every conditional `definition` and
deeming rule against both official English and French XML to verify
that all scope limits, cumulative or disjunctive paragraph triggers,
and purpose thresholds (preserving statutory distinctions such as `"one
of the reasons"` vs. `"one of the main reasons"`) appear explicitly in
`conditions`.

### 28. A shared subsection chapeau omitted from a nested power

A rule encoding a power in a paragraph inherits the parent subsection's
trigger and duration, but the power record omits one or both limits,
even though sibling paragraph rules carry them. Instance: Bankruptcy
and Insolvency Act s. 176(1), `BIA-176-1-b-X` (Finding #515, draft
fix PR #523): the examination power followed an order granted on terms
or conditions or on the bankrupt consenting to judgment, and operated
until those terms, conditions, or judgment were satisfied. The power's
record had only "The bankrupt is subject to a conditional order of
discharge"; sibling rules `BIA-176-1-a` and `BIA-176-1-b` carried both
the trigger and satisfaction limit. Check: no complete mechanical
form. For every rule nested in a subsection with a shared chapeau,
compare its conditions to the chapeau in English and French, and to
sibling records, including powers encoded from the same subsection.

### 29. Floor-check phrase mismatch silently passes unfloored subtractions in comparator accounting

A mechanical floor check (`C3` in `tools/comparators.py`) tested
unfloored `sub` formulas only against two narrow exact strings
(`"amount, if any, determined by the formula"` and `"somme positive
obtenue par la formule"`), omitted common statutory nil-floor phrasings
— including `"amount, if any, by which"` and `"excédent"` (which the
pre-fix `excess` branch already checked via a separate one-off regex) as
well as `"amount by which ... exceeds"`, `"exceeds ... the/that excess"`,
`"amount, if any, remaining when"`, `"somme positive"`, and `"somme qui
reste/resterait"` — and ignored general statutory nil-floor rules for
algebraic formulas lacking an express `"positive or negative"`
(`"positif ou négatif"`) opt-out (Income Tax Act s. 257 and Excise Tax
Act Part IX s. 125). In French definitions subsections, `packet_element_fr`
also fell back to the whole `<Subsection>`, allowing a sibling
definition's `"positif ou négatif"` to mask an unfloored `sub` rule.
Consequently, unfloored `sub` encodings silently passed `C3` while valid
`excess` rules using omitted statutory phrasings drew false-positive `C3`
flags. Instance: nine sampled Income Tax Act s. 122.5 GST/HST credit
rules (of 12 across ss. `122.5(3.001)`–`(3.004)`) when unfloored under
s. 257 (Finding #224 Gate 3 confirmation, `fix-gh-224-c3-formula-floors`),
`ITA-123.4-1A` and `ITA-123.4-1B` (`"the amount by which ... exceeds"` /
`"l’excédent de ... sur"`), `ITA-146-1-RDL` (FR `146(1)` sibling
definition bleed), and `ITA-146-7` / `ITA-146-8.92` / `RF-228-2.3D-i` /
`ITC-202-1` (`excess` false positives). Check: `tools/comparators.py`
check `C3` uses symmetric bilingual floor patterns (`EN_FLOOR`,
`FR_FLOOR`), `<Definition>` isolation in `packet_element_fr` via
`<DefinedTermEn>`, XML-backed general nil-floor section detection
(`general_floor_sections`) gated against express signed-amount opt-outs
(`EN_SIGNED`, `FR_SIGNED`) evaluated on provision text outside
`<FormulaGroup>` subtrees (`outer_formula_text`, so inner-component
floor or signed phrases cannot mask the outer formula, flagging both
unfloored `sub` on floored provisions and floored `excess` on expressly
signed provisions such as `DIV-89-1-GRIP` while preserving controls such
as `DIV-89-8`), and structural subtrahend-cap preservation
(`is_bounded_sub`, preserving controls such as `ITA-41-2`), verified by
`tests/test_comparators_c3.py`.

### 30. Conditional non-definition rules leaving `conditions` empty

A conditional non-definition rule (`applicationGate`, `duty`,
`exemption`, `permission`, `power`, or `prohibition`) carries
`conditions = []` despite explicit statutory triggers (`"if"`,
`"where"`, `"unless"`, `"lorsque"`, `"si"`), deadlines, internal
carve-outs (`"other than..."` / `"sauf..."`), or extent limits (`"to the
extent that..."` / `"dans la mesure où..."`) in the enacted text,
leaving `conditions` silent while summarizing or compressing those
prerequisites only inside `statement`. Because `quote` and
`overrides.words` match verbatim substrings of the statutory text and
prose rules carry no typed formulas, Layer 0 quote/override checks,
Layer 1 accounting (`tools/accounting.py`, `tools/comparators.py`), and
`edgeExists` combination theorems pass with zero flags. Instance:
Income Tax Act `ss. 82`–`187` in `ita-dividends-integration` (Finding
`#479`, Fix `fix-ita-dividends-integration-empty-conditions`), where
`63` of `64` non-definition rules with `conditions = []` (excluding
unconditional `DIV-187-3`, `s. 187(3)`) carried statutory conditions in
EN `I-3.3.xml` and FR `I-3.3.xml` (`lims:pit-date="2026-06-18"`), such as
`DIV-184-5` (`s. 184(5)`, `"If each person..."` and 30-month validity
limit), `DIV-129-2` (`s. 129(2)`, `"where the corporation is liable or
about to become liable..."`), and `DIV-112-5.5` (`s. 112(5.5)`,
post-October 1994 taxation year and MTM/s. 112(5.2) branches). Check: no
complete mechanical form without bilingual inspection (an unconditional
rule like `s. 187(3)` legitimately has `conditions = []`);
second-reading and lifted-coverage checks (`all_conditional_rules_lifted`)
must verify every non-definition rule with `conditions = []` against
both English and French XML so every trigger, temporal bound,
carve-out, and extent limit appears in `conditions` (and typed
`Cond` predicates where lifted).

### 31. Statutory prerequisites omitted from structured application-gate conditions

An `applicationGate` rule's `conditions` list is empty or incomplete even
though the enacted provision makes the rule's operation depend on a trigger
and/or mandatory prerequisites. Accurate prose in `statement`, `quote`, or an
override note does not supply those structured conditions. Instance: Income
Tax Act s. 89(13) (`DIV-89-13`, Finding #722), where `conditions` was `[]`
despite the prior s. 89(12) revocation trigger, Ministerial written consent,
and compliance with Ministerial conditions in paragraphs (a) and (b). Check:
no complete mechanical form. For every `applicationGate`, the second reading
compares `conditions` individually against the operative trigger and each
conjunctive or disjunctive prerequisite in both official English and French
texts; do not infer structured conditions from prose fields.

### 32. Attached statutory conditions omitted from the structured conditions field

A rule's prose statement may describe a provision's trigger or limits
while its structured `conditions` field remains empty, losing the
conditions from the field whose contract is to record conditions the
provision attaches. Instance: Income Tax Act s. 82(1.1)
(`DIV-82-1.1`, Finding #717), where the statement described a taxable
dividend received as part of a dividend rental arrangement and a share
acquired before receipt and after April 1989, but `conditions` was
`[]`. The statutory trigger and acquisition bounds were therefore not
present in the structured field. Check: no complete mechanical form;
the second reading compares each rule's attached statutory triggers,
time limits, and carve-outs against its structured `conditions` field
in the official English and French texts, even when the statement or
an override also describes some of them.

### 42. Conditional definition or deeming rules leaving `conditions` empty

A rule classified as `kind = definition` (including statutory deeming
or fictional-computation rules) leaves `conditions` empty (`[]`) even
though the provision attaches explicit statutory triggers, conjunctive
prerequisites, purpose tests, or scope limits (`"Where ..."`, `"if ..."`,
`"for the purposes of ..."` / `"dans le cas où ..."`, `"si ..."`,
`"s’il ..."`, `"Pour l’application du présent article"`). Because
`statement` narrates those prerequisites in prose and `overrides` holds
the deeming edge, Layer 0 quote/override checks and Layer 1 trigger and
number accounting pass while structured `conditions` remains empty.
Instance: Income Tax Act `s. 125(6)` (`ITA-125-6` in `ita-corp-basics`,
Finding #728, Fix `fix-ita-125-6-conditions`), where `ITA-125-6`
initially carried `conditions = []` while `s. 125(6)` (EN `I-3.3.xml`
`fid="300066"`, FR `fid="292547"`, `lims:pit-date="2026-06-18"`)
attaches `"for the purposes of this section"` / `"in respect of those
partnerships"` scope limits, membership of the corporation in a
particular partnership in a taxation year, membership of it or an
associated corporation in one or more other partnerships in the year,
and the `"one of the main reasons for the separate existence of the
partnerships is to increase the amount of a deduction of any
corporation under subsection 125(1)"` purpose prerequisite. Check: no
complete mechanical form; Layer 0–1 checks (`tools/accounting.py`,
`tools/comparators.py`) do not flag `kind = definition` rules with
`conditions = []` when conditional or scope phrases appear in the
provision text. Second-reading checks inspect every conditional
`definition` and deeming rule against both official English and French
XML — never treating `definition` as unconditional by default — and
verify that every statutory prerequisite, temporal bound, actor
disjunction, purpose test, and scope limit is explicitly recorded in
`conditions`.

### 33. A time-indexed proportional deeming flattened into an aggregate statement

A rule paraphrases a statutory look-through or attribution deeming as a
general proportional relationship, dropping the time at which the deemed
ownership is measured, the statutory quantity being apportioned, or the
period that supplies the proportion's numerator and denominator. Instance:
Income Tax Act s. 186(6) (`DIV-186-6`, Finding #691, draft fix PR #695):
paragraph (b) deems each partnership member to own at any time a proportion
of the number of shares held by the partnership at that time, calculated
using the member's share of dividends received in the partnership's fiscal
period that includes that time over the total of those dividends. The
pre-fix statement reduced this to owning shares held by the partnership in
proportion to dividend share “in that fiscal period,” losing the time anchor,
share-count object, and the independently anchored measurement period; its
empty `conditions` field also carried none of these limits. Pattern 32 covers
missing structured conditions when the prose may describe the statutory
limits; it does not cover a statement that itself flattens a time-indexed
ratio. Check: no complete mechanical form. For each multi-clause deeming or
look-through provision, compare every actor, point-in-time property test,
quantity being apportioned, and numerator/denominator period in the rule's
statement and conditions against both official language texts. In particular,
verify that phrases such as “at any time,” “at that time,” and “the period
that includes that time” retain the same temporal anchor throughout the
calculation.

### 34. A numeric eligibility threshold omitted from a typed rule's amounts

A typed rule preserves the calculation operator but omits a numeric
threshold that limits when the calculation applies, so the recorded rule
can be applied without the statutory eligibility floor. Instance: Income
Tax Act s. 125(5)(a) (`ITA-125-5A`, Finding #493): the formula correctly
uses `lesser(blFirst, blPart)`, but `amounts` was empty despite the
statutory requirement that association occur in “2 or more” taxation
years. Pattern 32 covers missing structured applicability conditions;
this pattern tracks the distinct numeric threshold missing from
`amounts` while the typed arithmetic itself is intact. Check: no complete
mechanical form. In a typed rule, the second reading checks numeric
eligibility thresholds in the official text against `amounts` even when
the same number is absent from the formula operands and the comparator
matches.
### 35. A closing carve-out omitted inside a "read-as" replacement provision

A provision that directs another provision to be "read as" or replaced
for a special case (`"shall be read as"` / `"est remplacé par ce qui
suit"`) has its chapeau and replacement lead-in captured by `quote` and
`overrides`, while a closing exception (`"except to the extent that..."`
/ `"sauf dans la mesure où..."`) inside the substituted text is omitted
from both `statement` and `conditions`, turning a conditional offset into
an unconditional reduction. Instance: Income Tax Act `s. 111(2)(b)`
(`ITA-111-2` in `ita-losses`, Finding #564, fixed in PR #571), where
read-as subparagraph `111(1.1)(b)(iii)` offsets prior `ss. 110.6`,
`110.61`, or `110.62` deductions `"except to the extent that, where the
particular year is the year in which the taxpayer died,"` the
immediately preceding year's subparagraph `(i)` amount exceeded its
subparagraph `(ii)` amount (`"sauf dans la mesure où, l’année donnée
étant l’année du décès du contribuable..."`), preventing the same
exemption from reducing deductions in both years; `ITA-111-2` omitted
the carve-out completely. Check: `tools/accounting.py` records zero
findings when the rule already carries `exception` override edges for
the read-as lead-in (`"shall be read as follows:"`), and `quote` checks
only the anchored chapeau; second-reading checks must read every nested
subparagraph inside `"read-as"` / `"remplacé par"` blocks end-to-end
against both English and French XML for closing `"except to the extent"`
(`"sauf dans la mesure où"`) carve-outs.

### 36. An application gate omits its edge to the gated rule

An `applicationGate` states that another encoded provision applies under
specified circumstances but carries no override edge to that provision,
leaving the rule graph disconnected from the gate it describes. Instance:
Income Tax Act s. 112(5) (`DIV-112-5`, Finding #474), which says
“Subsection 112(5.2) applies to the disposition of a share by a taxpayer in a
taxation year where” but had `overrides: []` despite encoded s. 112(5.2).
Pattern 18 concerns missing edges for provisions that replace or displace
another provision's amounts; this pattern covers the application relation
declared by a gate. Check: no complete mechanical form. For each
`applicationGate`, the second reading identifies provisions named as
applying in the operative English and French text and verifies that each
encoded target has the corresponding override edge on the gate, quoting the
operative words.
### 37. An enacted disjunction between nested alternatives encoded as a sum

When a statutory amount is stated as “equal to (iii) ... or (iv) ...” (or
the French equivalent “égal : (iii) soit ... (iv) soit ...”), an encoding
can replace the alternatives with “the total of (iii) ... and (iv) ...”,
making both amounts additive. Instance: Income Tax Act s. 8(1)(c),
`ITA-8-1C` in `ita-income-basics` (Finding #453, fix PR #460): the rule
said “equal to the total of (iii) ... and (iv) ...”, while Justice Canada
I-3.3 (consolidation 2026-10-30, `lims:pit-date="2026-06-18"`,
`laws-lois-xml` snapshot `855cdfc65207a6906c414e09a77d7f93267c5356`) EN ends
subparagraph (iii) with “or” before (iv), and FR marks (iii) and (iv) with
“soit” respectively. A taxpayer with $10,000 under (iii)
and a capped $6,000 under (iv) would be described as deducting $16,000 by
the erroneous sum wording, though the enacted text states alternatives.
Check: no complete mechanical form. For every encoded amount composed of
lettered or numbered statutory branches, compare the branch connector in
the rule against both official language texts; preserve disjunction,
conjunction, and additive operators explicitly rather than inferring an
operator from labels or prose such as “total of”.

## Rules layer patterns (from confirmed findings)

### 38. A defined expenditure class used without its statutory qualifier

A defined category in a reduction was summarized without the narrower
qualifier attached to that category in the operative provision, making
the reduction appear to reach expenditures outside its statutory scope.
Instance: Income Tax Act s. 37(1)(e)(ii) limits the prior subsection
127(5) deductions in issue to a qualified expenditure of a current
nature incurred in a preceding taxation year in respect of SR&ED for
the purposes of s. 127; the original `ITA-37-1` summary dropped that
qualifier and could include capital-nature qualified expenditures.
Check: compare each summarized category in a reduction with its full
operative statutory description, including modifiers and temporal and
purpose limits, against the official Justice Laws XML; for s. 37(1)(e)
verify the current-nature, preceding-year, and s. 127 SR&ED limits.

### 39. Multiple statutory norms and actors collapsed into one rule

A provision's separate operative clauses are encoded as one rule
with a combined actor or statement, merging distinct legal effects
and the parties that bear them. Instances: Income Tax Act
s. 218.3(2) (`ITA-218.3-2`, Finding #569, fixed in PR #577), where
paragraph (a) deems a disposition by operation of law, paragraph
(b) makes the non-resident investor liable for tax on the gain, and
paragraph (c) imposes withholding, remittance, and reporting duties
on the payer; the original single `duty` rule named both investor
and payer; and Bankruptcy and Insolvency Act s. 105(1)
(`BIA-105-1`, Finding #540), where the official receiver's mandatory
duty to chair the first meeting and decide disputes was merged with
any creditor's permission to appeal, under one `power` rule attributed
to the official receiver and quoting only the duty clause. Check: no
complete mechanical form. Second reading compares each operative
clause, actor, and modality in both official languages, then verifies
that each distinct norm is represented by a separate rule with one
operative statement and the proper actor under `docs/rule-shape.md`.

### 40. Bilingual property referents silently conflated across parallel limbs

A rule compresses parallel English and French limbs into one paraphrase without
recording a difference in their property referents. Instance: Income Tax Act
s. 74.5(6)(b) (`ITA-74.5-6`, Finding #565): English says “property,” while
French says “ce bien”; the preceding paragraph (a) says “that property, or
property substituted therefor” / “ce bien ou un bien y substitué.” The old
shared paraphrase did not record the wording difference or its context. Check:
no complete mechanical form. For parallel bilingual limbs, compare the
referents and antecedents in both official texts, and record textual
divergences explicitly without resolving legal effect unless the context
supports that conclusion.
### 44. Application-gate rules leaving `conditions` empty and encoding their gate edge as `exception`

An `applicationGate` rule — whose entire normative function is
restricting when another rule applies to the satisfaction of statutory
prerequisites — leaves `conditions` empty (`[]`), compresses those
prerequisites in prose inside `statement` (dropping a
`"having regard to all the circumstances, it may reasonably be
considered"` standard or distorting a single-year counterfactual tax
comparison into a multi-year aggregate), and tags its override edge to
the gated provision as `exception` instead of `subjectTo`
(`docs/rule-shape.md`). Instance: Income Tax Act `s. 112(2.5)`
(`DIV-112-2.5` in `ita-dividends-integration`, Finding `#726`, Fix
`fix-div-112-2-5-conditions`; part of `21` of `24` `applicationGate`
rules in that block initially carrying `conditions = []`), where
`DIV-112-2.5` left `conditions = []`, omitted `"having regard to all
the circumstances, it may reasonably be considered"` (`"il est
raisonnable de considérer en contexte"`) and `"event"` (`"événement"`),
compressed the single-year counterfactual comparing taxes payable
`"for a taxation year"` against what they would be `"for the year"` if
the investment income were the corporation's only income `"for the year
and all other taxation years"` with no `ss. 127(5)` or `127.2(1)`
deductions into `"lower total tax ... across all years"`, omitted the
French `"dividende reçu sur une action"` (`"received"`), and tagged its
`112(2.4)` gate edge as `exception` rather than `subjectTo`. Check: no
complete mechanical form; Layer 0 quote/override checks, Layer 1
accounting (`tools/accounting.py`, `tools/comparators.py`), and
`edgeExists` combo checks pass when `quote` and `overrides.words` match
the XML and `conditions` is empty. Second-reading checks must verify
that every `applicationGate` rule populates `conditions` with every
statutory prerequisite, standard of review, and counterfactual test
from both English and French XML and carries `subjectTo` on its gate
edge.

### 45. Conditional rules leaving `conditions` empty while compressing prerequisites in `statement`

A conditional rule (`prohibition`, `applicationGate`, or conditional
`definition`/deeming) carries `conditions = []` and narrates or
paraphrases its statutory prerequisites only inside `statement`, often
dropping limiting qualifiers such as a share-specific nexus (`"in
respect of the share"` / `"relativement à l’action"`), corporate
capital-stock qualifiers (`"of the capital stock of a corporation"` /
`"du capital-actions d’une société"`), or cumulative paragraph triggers
after a chapeau ending in `"where"` or `"if"`. Because `quote` and
`overrides.words` match the statutory opening text or chapeau verbatim
and prose-only rules have no typed formulas, Layer 0 quote/override checks, Layer 1
accounting (`tools/accounting.py`, `tools/comparators.py`), and
`edgeExists` combo checks pass with zero flags even though
`conditions` omits every prerequisite that triggers the norm. Instance:
Income Tax Act `s. 112(2.3)` (`DIV-112-2.3` in
`ita-dividends-integration`, Finding `#724`, Fix
`fix-div-112-2-3-conditions`; sibling conditional empty-`conditions`
findings `#726`, `#727`, and `#728` exemplify the same class across
`applicationGate` and `definition` rules), where `DIV-112-2.3` left
`conditions = []` and compressed `statement` to omit `"of the capital
stock of a corporation"` (`"du capital-actions d’une société"`) and
`"in respect of the share"` (`"relativement à l’action"`) from EN
`I-3.3.xml` (`fid="297135"`) and FR `I-3.3.xml` (`fid="289699"`,
`lims:pit-date="2026-06-18"`). Check: no complete mechanical form;
Layer 0 and Layer 1 checks do not inspect whether a conditional
non-definition rule or conditional `"where"`/`"if"` rule populates
`conditions`. Second-reading checks compare every conditional rule
whose enacted text introduces prerequisites with `"where"`, `"if"`,
`"unless"`, `"s’il"`, or `"lorsque"` against both English and French
XML to verify that every trigger, nexus qualifier, and scope limit
appears explicitly in `conditions` as well as `statement`.

### 46. Penalty rules naming the sentencing court as actor instead of the person liable

A penalty rule records the court that imposes the sentence as its `actor`,
although the statute places the liability on the offender. Instance:
Criminal Code s. 279(1.1)(a), where the encoded actor is “a court
sentencing a person who commits an offence under s. 279(1)” but the statutory
chapeau says “Every person who commits an offence under subsection (1) is
guilty ... and liable to imprisonment”; the same actor error appears in
paragraphs (a.1), (a.2), and (b) (OpenAI Codex second-reading,
`cc-kidnapping-trafficking-abduction`, 2026-12-13). Check: no complete
mechanical form. Compare the `actor` field to the provision's grammatical
and legal subject of liability, distinguishing that person from the court
authorized to impose the punishment.

### 47. A required agreement term recast as an actual performance condition

A rule governing permission to enter an agreement recasts a required
term of the agreement at the time of entry into a condition requiring
actual future performance. Instance: Bankruptcy and Insolvency Act
s. 156.1 (`BIA-156.1` in `bia-claims-priorities`, Finding #258, PR #266),
where the statute permits an eligible first-time bankrupt to enter a
trustee fee agreement if the total required under the agreement is not
more than the prescribed amount and `"that total amount is to be paid
before the expiry of the 12-month period after the bankrupt’s discharge"`
(FR: `"un accord prévoyant le paiement par elle, avant l’expiration de la
période de douze mois suivant sa libération"`), followed by `"The
agreement may be enforced after the bankrupt’s discharge"` (FR: `"Cet
accord peut être exécuté après la libération du failli"`). The draft
encoded `"and is paid within 12 months after discharge"` in `statement`
and `"Paid before the end of the 12 months after discharge"` in
`conditions[3]`, which would defeat post-discharge enforcement of an
unpaid agreement. Check: no mechanical form. Verbatim `quote` checks
and `amounts` checks pass when the constant (`12`) is present; the
second reading must verify whether statutory conditions describe
required terms of an instrument/agreement (`"is to be paid"` /
`"prévoyant le paiement"`) versus actual performance, and check
internal coherence with subsequent sentences (such as enforcement upon
non-payment).

### 48. Shared chapeau override edges omitted from a sibling branch rule

When a multi-paragraph subsection opens with a shared chapeau
stating an override (`"Notwithstanding ..."` / `"Malgré ..."`) and
is split into separate rules per paragraph, the chapeau's override
edges are attached only to the first branch rule and omitted from
sibling branch rules whose `quote` begins inside their own
paragraph. Instance: Income Tax Act `s. 125(5)` (`ITA-125-5A` and
`ITA-125-5B` in `ita-corp-basics`, Finding #478, PR #491):
`s. 125(5)` opens `"Notwithstanding subsections (2), (3) and (4),"`
(`"Malgré les paragraphes (2), (3) et (4) :"`), governing both
paragraph `(a)` (`ITA-125-5A`) and paragraph `(b)` (`ITA-125-5B`,
short-taxation-year proration). `ITA-125-5A` carried all three
`notwithstanding` edges targeting `125(2)`, `125(3)`, and `125(4)`,
while `ITA-125-5B` had `overrides: []` even though a standalone
CCPC with a short taxation year triggers `125(5)(b)` independently
of `125(5)(a)`. Check: Layer 0 block checks validate only `overrides.words`
substrings and `targetEncoded`, and Layer 1 trigger accounting (`T1` in
`tools/accounting.py`) is not run automatically by block renderers and
does not check that every listed target in a compound chapeau phrase
has its own edge; cross-branch override audits and second readings
must verify shared chapeau overrides on every split branch rule.

### 49. Umbrella paraphrase mislabeling a mixed multi-limb branch and omitting a cross-referenced subclause

A rule's `statement` summarizes an enumerated multi-subclause branch
under a narrower umbrella phrase generalized from adjacent limbs,
while dropping subclauses whose character differs—especially when a
subclause pulls in its substance by cross-referencing an earlier
clause rather than repeating the words inline. Instance: Income Tax
Act s. 37(8)(a)(ii)(B) (`ITA-37-8` in `ita-sred`, Finding #374,
PR #384), where `statement` described the proxy-method branch as
`"the listed current expenditures, including"` salary or wages,
materials, and 1/2 of certain lease expenditures—labeling the whole
branch as `"current"` and omitting both subclause `37(8)(a)(ii)(B)(III)`
(`"an expenditure described in subclause (A)(III)"` / `"une dépense
visée à la subdivision (A)(III)"`, which incorporates capital
expenditures for premises, facilities or equipment other than general
purpose office equipment or furniture) and subclause
`37(8)(a)(ii)(B)(II)` (directly undertaken Canadian SR&ED contract
expenditures, also not limited to current nature). Check: no
complete mechanical form. Trigger and number accounting check only
whether the `1/2` fraction and deeming words appear, not whether an
umbrella label in `statement` mischaracterizes mixed current and
capital subclauses; second reading must dereference every
cross-referenced subclause (`"described in subclause ..."` /
`"visée à la subdivision ..."`) and verify every limb `(I)`–`(N)`
individually against both official texts.

### 50. Branch-specific qualifying provisos omitted when compressing subparagraphs

When a multi-branch subsection or paragraph is summarized into one
rule's `statement` and non-empty `conditions` list, a qualifying
proviso attached only to specific subparagraphs (`"but only where..."` /
`"mais seulement dans le cas où..."`) is dropped while the shared
chapeau conditions are preserved, treating unconditioned branches as
equivalent to conditioned ones. Because `conditions` is non-empty and
`quote`, `overrides`, and typed formulas match the chapeau, mechanical
checks pass. Instance: Income Tax Act s. 37(1)(a) (`ITA-37-1` in
`ita-sred`, Finding #538, PR #543), where `statement` and `conditions`
summarized paragraph `(a)`'s current-expenditure rules while omitting
the third-party payment requirement under subparagraphs `37(1)(a)(i.1)`
and `37(1)(a)(ii)` (`"but only where the taxpayer is entitled to exploit
the results of that scientific research and experimental development"` /
`"mais seulement dans le cas où le contribuable est en droit d’exploiter
les résultats de ces activités"`), which does not apply to `(i)`,
`(i.01)`, or `(iii)`. The shared related-to-business test is not
applicable to all three branches: `(iii)(A)` modifies the other SR&ED
activities with which the results are to be used, and `(iii)(B)` separately
tests potential application to unrelated businesses. Check: no complete
mechanical form; second-reading checks compare every enumerated
subparagraph or clause of a summarized provision against both English and
French XML for branch-specific "but only where" / "mais seulement dans le
cas où" provisos and preserve their exact subparagraph scope.

### 51. Anaphoric shorthand flips a statutory connective across parallel limbs

A rule's `statement` replaces a later paragraph's spelled-out limbs
with an anaphoric shorthand (`"believe so"`, `"otherwise"`, `"the
contrary"`) whose antecedent in an earlier paragraph uses a
different boolean connective (`and` vs. `or`), silently inverting the
second limb's logic and narrowing a statutory condition or defence
beyond the enacted text (a connective-inversion counterpart to
Pattern 23). Instance: Bankruptcy and Insolvency Act `s. 101(5)`
(`BIA-101-5` in `bia-property-exemptions`, Finding #511, fixed in
PR #519). Paragraph `(a)` requires directors to prove the corporation
`"was not insolvent ... and ... did not render the corporation
insolvable"` (`"n’était pas insolvable ... et ... ne la rendait pas
insolvable"`), whereas paragraph `(b)` requires reasonable grounds to
believe it `"was not insolvent or ... would not render the
corporation insolvent"` (`"n’était pas insolvable ou ne la rendait
pas insolvable"`). Summarizing `(b)` as `"or (b) they had reasonable
grounds to believe so"` made `"believe so"` inherit `(a)`'s
conjunction instead of `(b)`'s disjunction. Check: no mechanical
form; quote and trigger accounting pass on prose rules. The second
reading must resolve every anaphoric shorthand (`"so"`,
`"otherwise"`, `"the contrary"`) against each limb's `and`/`or`
(`et`/`ou`) connective in both English and French statutory texts.

### 52. Encoded subsections omitted from a ranged override

An override naming a statutory range was linked only to headline
provisions, omitting encoded safe-harbour subsections within that range.
Instance: Income Tax Act s. 112(5.5) says subsections 112(3) to 112(4)
do not apply, but `DIV-112-5.5` omitted edges to encoded ss. 112(3.01),
(3.11), (3.12), (3.31), and (3.32) (Finding #525). Check: enumerate
the subsections in the stated range and compare them with encoded
provisions and override targets; each encoded provision in range needs
the corresponding edge.

### 53. Negated exceed phrases classified as excess bases

The comparator matched `exceed $A` inside negated ceiling phrases and
classified a cap as an excess-base rule. Instance: Income Tax Act
ss. 118.2(2)(b.1) and 118.2(2)(l.5) say expenses "do not exceed"
$10,000 and "does not exceed" $2,000; Employment Insurance Act
ss. 96(8.9), (8.93), and (8.96) say refunds "shall not exceed"
$1,000 (Finding #190, fixed in PR #198). Check: comparator accounting
must recognize `not (to )? exceed $A` as a cap and exclude the same
negated phrase from the `excess-base` match, while preserving positive
"exceed" matches.

### 54. Composite chapeau edge omitted for a named external target

An override phrase names several targets, but the rule records edges only
for some of them because one target is outside the encoded block. Instance:
Income Tax Act s. 112(2.4) bars deductions under ss. 112(1), 112(2), and
138(6), but `DIV-112-2.4` omitted the `.exception` edge to 138(6) (Finding
#202, fixed in PR #203). Check: enumerate every provision named by a
composite exception or override phrase and record an edge for each target;
mark targets outside the slice `targetEncoded := false`.

### 55. A deeming scope names multiple encoded provisions but records one

A deeming provision expressly applies for the purposes of more
than one provision, but its override list records an edge for
only one of them. Instance: Income Tax Act s. 112(2.22) deems a
share issued at the guarantee time for purposes of both
ss. 112(2.2) and 112(2.21); `DIV-112-2.22` initially recorded
only the edge to s. 112(2.2), omitting encoded
`DIV-112-2.21` (Finding #403). Check: compare each provision
named in the deeming provision's scope with the rule's override
targets; the second reader checks this against the statutory text.


## Statutory rate versions

### 78. A formula retains a threshold from the previous statutory version

A statutory amendment can change a branch selector and the constants in
the resulting formulas while leaving the provision numbers intact.
Finding #1194 affected the first three insufficient-rate cases in Canada
Pension Plan s. 113.1(11.07)–(11.09). Check quotes, conditions, amounts,
formula literals and property statements against the same pinned
consolidation. Include an input whose selected branch changes between
the old and new thresholds. Check separately dated schedules in their own
effective-date scope.

## Statutory quote scope

### 63. A neighboring subsection masks a mismatched override quote

A section-wide search can validate a phrase that belongs to a neighboring
subsection. Criminal Code s. 7(3.73) uses “the act or omission,” while
s. 7(3.72) uses “that act or omission.” Finding #1148 was visible only
when the deeming edge was checked against its own subsection. In the
second reading, compare override words against the narrowest cited
provision before treating a section-level substring hit as confirmation.

## Published board counts

### 56. Unclaimed sizing estimates counted as written rules

An unclaimed block without an exported rules file may still mention an estimated rule count in its registry notes. Counting that number as written rules falsely labels the block as ready for checks. Prefer the actual exported list. With no export on an unclaimed row, count zero. Keep the legacy fallback for completed records. Regression cases exercise both an estimate-only row and an unclaimed row with a real export. Source: confirmed finding #1142.

## Bilingual definition qualifiers

### 57. The same qualification attaches to different actors in a definition

Excise Tax Act s. 123(1), paragraph (b) of the definition of
“telecommunication service”, qualifies the person whose facilities are made
available in English and the person making them available in French (Finding
#682). A supplier can make another person's facilities available, so treating
the facility provider and the supplier as a single actor can hide the
difference. Check each language independently for the actor modified by the
qualification. Record both attachments in the rule and refer unresolved
shared meaning for adjudication.

## Excise Tax Act charging and place of supply

### 58. A collection exception imports its factual protection into the actor

Section 221(3) names a carrier making a particular taxable supply and
separately applies the declaration and knowledge tests (Finding #680).
Check the actor independently of the protected circumstances, and tie the
knowledge deadline to tax on the particular supply even if the collection
exception also covers incidental supplies. Reviewed fix: #681.

### 59. A defined class loses exclusions or switches the person performing a test

The definition of “related convention supplies” in s. 123(1) carries the
same person through acquisition, use and supply, with a separate recipient
test for promotional use (Finding #678). Trace each actor through the
clauses. Retain both citations that disapply the catering exclusion and
record the English and French attachment in paragraph (d). Reviewed fix:
#679.

### 60. A listed foreign issuer and an on-behalf-of scheme fall out of a definition

The definition of “emission allowance” lists foreign national governments
separately and permits a scheme implemented on a regulator's behalf
(Finding #676). Check the eligible issuer and the eligible scheme
independently. Preserve the prescribed-scheme and prescribed-property
alternatives. Reviewed fix: #677.

### 61. Failed location test incorrectly selects the billing fallback

Schedule IX, Part VIII, s. 1 selects a branch based on whether the charge
uses a qualifying account (Finding #674). Once that branch is selected, a
failed ordinary-location test cannot trigger the initiating-facility test.
Check an account whose facilities span two provinces. Reviewed fix: #675.

### 62. Failed journey-location test incorrectly selects negotiation location

Schedule IX, Part VI, s. 2 selects the origin branch when the first
service's ticket or voucher specifies the continuous journey's origin
(Finding #672). A specified origin with a failed origin or domestic
stopover condition cannot trigger the negotiation branch. Check a journey
with a specified origin and a different place of negotiation. Reviewed
fix: #673.

### 64. A subject-to limitation embedded in a deeming omitted as an edge

A provision recorded a deeming but omitted the separate `subjectTo` relation
that limits the deemed treatment by another encoded provision. Instance:
Income Tax Act s. 125.1(5)(b) deems electricity generation and steam
production to be manufacturing or processing subject to paragraph (l) of
the definition in subsection (3); `ITA-125.1-5` had the deeming edge but no
edge to encoded subsection `125.1(3)` (Finding #424). Check every
“subject to” or “sous réserve de” phrase in a rule's operative text for its
matching `subjectTo` edge and target, including when nested in a deeming
clause.

### 65. Subparagraph rules detached from an anaphoric scope in their chapeau

A rule split out for an enumerated subparagraph was written as a
standalone norm without carrying forward the antecedent that limits
the chapeau's exception to a specifically identified class. The
result makes the exception apply to the whole parent paragraph or
to all property meeting the subparagraph's description. Instance:
Bankruptcy and Insolvency Act s. 67(1)(c), Finding #392,
`BIA-67-1-c-i` and `BIA-67-1-c-ii`: French `la partie de ces
remboursements` ties both exclusions to the bankrupt's specified
Income Tax Act refund, while the original child rules respectively
referred to paragraph (c) property generally and to any FOAEAA-
garnishable money payable under a summons. Check: no complete
mechanical form; when rules are split by subparagraph, read each
child with its complete chapeau in both official languages and
carry any anaphoric antecedent or other scope limit into the child
rule's statement and conditions.

### 66. Conditions import a neighbouring exception and omit an in-provision extent limit

A rule's conditions included an exception found only in a neighbouring
subsection, while omitting the statute's own limits on a formula variable.
Instance: Income Tax Act s. 245(5.1), `ITA-245-5-1`: its conditions
incorrectly said the s. 245(5.2) reasonable-reliance exception did not
apply, and omitted both limits on variable C (the penalty must relate to
the transaction or a series including it, and must not already have
reduced a prior-year s. 245(5.1) penalty). The exception is already
encoded on `ITA-245-5-2`; the limits appear in s. 245(5.1) itself.
Check: compare every condition with the text of its own provision; keep
cross-subsection exceptions on the provision that states them, and
account for each statutory "to the extent that" qualification and
non-duplication limit in the conditions or an equally explicit operative
statement.

### 67. A modifier in one disjunct applied as a rule-wide condition

A condition attached to the first branch of a provision's disjunction
was recorded as applying to the entire rule, improperly narrowing a
separate branch. Instance: Bankruptcy and Insolvency Act
s. 178(1)(a), `BIA-178-1-a` (Finding #380): “imposed by a court in
respect of an offence” modifies the listed fines and orders before
“or”, not the separate recognizance or bail debt. The French text
likewise places “infligée ou rendue par un tribunal” in the first
branch and specifies “en matière pénale” for the second. Check: no
complete mechanical form; read each condition against its own
disjunct in both official languages, and ensure it does not narrow
another branch unless the text carries it across the disjunction.

### 68. A counterfactual rebate baseline and payment-application trigger omitted

A rule summarized repayment of an excess rebate without preserving
that the earlier rebate must have included the amount and been paid to,
or applied to a liability of, the person before the triggering event,
and that excess is measured against the rebate entitlement assuming
the underlying amount had not been paid. Instance: Excise Tax Act
s. 178.8(7)(c)(iii), `ITC-178.8-7C` (Finding #327): the rule said an
excess Division VI rebate previously paid/applied must be repaid, but
omitted the inclusion trigger, application-to-liability branch, and
counterfactual entitlement baseline. Check: for recapture or repayment
rules, account for every statutory trigger and compare the amount owing
with the express counterfactual baseline in the official provision;
retain whether prior amounts were paid to or applied for the person's
liability.

### 69. A referring CPP or EI collection provision loses its collection filter

A rule that stays the exercise of rights under a provision referring to
ITA 224(1.2) described the CPP or EI branch as covering any such referring
provision, without preserving that the provision must provide for collection
of the enumerated contribution or premium classes and related interest,
penalties or other amounts. Instance: Bankruptcy and Insolvency Act
s. 69.1(1)(c), `BIA-69.1-1-c` (Finding #282), which also replaced the
statutory “in respect of the insolvent person” with “against an insolvent
person”. Check every CPP/EI cross-reference in a BIA collection stay against
the full statutory predicate: the referring provision, collection function,
specified contribution or premium class, related amounts, and the “in respect
of” nexus to the insolvent person who is a tax debtor under that provision.

### 70. Enumerated deeming substitutions left without individual edges

A provision with one deeming directive in each listed paragraph
or subparagraph carried an edge for only one directive, leaving
the remaining substitutions unrepresented. Instance: Excise Tax
Act s. 167.11(4), where the draft encoded paragraph (a) but omitted
paragraph (b) and subparagraphs (c)(i)–(vi), each of which makes
a distinct substitution. Check: compare the count and targets of
every `shall be read as` / `vaut mention de` directive in the
provision against its individual deeming edges; the second reading
checks that each edge quotes the corresponding substitution.


### 71. An unguarded formula omits statutory preconditions or caps

A typed formula was encoded without the statutory conditions that
authorize its use, including a cap whose excess triggers a separate
nil result. Instance: Income Tax Act s. 125(3), `ITA-125-3`, whose
`$500,000 × pct` formula lacked the requirement that associated CCPCs
file the prescribed-form agreement and the condition that total
assigned percentages not exceed 100%; paragraph (b) makes the amount
nil in any other case. Check: the second reading compares each typed
formula with the complete provision and confirms that every statutory
precondition and cap/cliff is represented in `conditions` or named as
an unencoded limitation in the statement.


### 72. A formula rule loses gates inherited from its parent chapeau

A nested formula rule was stated for a broad class while its
`conditions` omitted both the parent subsection's temporal scope and
the paragraph's cumulative eligibility gates. Instance: Income Tax
Act s. 129(5)(a)(ii), `DIV-129-5A-II` (Finding #406): the NERDTOH
formula was stated as a transitional split “for CCPCs,” omitting the
first taxation year to which the s. 129(4) ERDTOH definition applies,
continuous CCPC status throughout that year and the preceding year,
and the exclusion for a s. 89(11) election in either year. Check: for
each nested formula rule, compare its effective scope against the
complete parent chapeau and branch in both official languages; record
inherited time limits, status tests, and election carve-outs in the
conditions. No complete mechanical form.



### 73. A paired deeming edge omits the shared operation

A single deeming clause with branch-specific target comparators was split into
separate edges, but a later edge recorded only its alternate target and lost
the operation shared by the clause. Instance: Bankruptcy and Insolvency Act
s. 86(3), `BIA-86-3` (Finding #281): the CPP 23(2) edge for subparagraph
(c)(ii) did not carry the full shared operation that the provincial provision
“is deemed to have the same effect and scope against any creditor, however
secured,” together with its (c)(ii) target and scope. This differs from a
missing second deeming occurrence, which has no edge at all. Check: for each
edge split from a paired or multi-branch deeming clause, retain the shared
operative predicate as well as that branch's target and scope; each distinct
branch edge must carry the operation it encodes.

### 74. A bilingual timing test omits a distinct reference point in one version

A rule records the timing condition from one official-language version but
does not identify that the parallel version measures the same event at a
different reference point, leaving a boundary case invisible in the bilingual
statement. Instance: Old Age Security Act s. 8(2), `OASPAY-8-2` (Finding #949,
fix claim #1179): English requires age 65 to have been attained before the day
the application was received, while French says the person has already
attained 65 at receipt (`"a déjà atteint l’âge de soixante-cinq ans au moment
de la réception de la demande"`). Receipt on the 65th birthday after the
birthday has occurred is outside the English test but may fall within the
French wording; the fix records the difference without deciding shared legal
meaning. Check: compare timing reference points in both official texts for
each bilingual condition, test the boundary event where their reference
points differ, and record the text and unresolved legal meaning in the rule's
statement and affected condition.

### 75. Override edge direction contradicts the priority clause

An override kind can point priority the wrong way even when its target,
quoted words, and explanatory note are individually plausible. Instance:
Bankruptcy and Insolvency Act s. 168.1(3) limits general discharge provisions
to those not inconsistent with s. 168.1; the first record used `subjectTo`
from s. 168.1(3) to the general provisions, although those provisions yield
where inconsistent. Check: read the statutory qualifier and note together
with the direction assigned to the edge kind. Ensure an `exception` target
names the inconsistent portion to which the exception applies.

### 76. A shared bilingual phrase is omitted while an extra-language limb is retained

A rule silently follows only the extra limb in one language and loses a phrase
that both official texts share, without recording the express-text divergence.
Instance: Excise Tax Act s. 171.1(1)(a), `ITC-171.1-1` (Finding #325): the
English text covers things done “in the course of that business or in
connection with it,” while French says “dans le cadre de cette entreprise.”
The published rule retained only “in connection with it,” omitting the shared
course-of-business phrase and leaving the extra English wording unmarked. Check:
compare each operative phrase in both official-language texts; preserve shared
meaning in the rule and explicitly record any additional or absent limb in the
statement and affected edge note. No complete mechanical form.

### 77. Temporal scope and valuation time omitted from an attribution rule

A rule attributes income or loss under a statutory ratio but omits both
the period limitation on the income or loss and the time at which the
property value is measured. Instance: Income Tax Act s. 74.1(3)
(`ITA-74.1-3`, Finding #567), where the encoded proportion omitted income
or loss "derived after that time" / « dérivé après ce moment » and described
FMV without the statutory "at that time" / « à ce moment » anchor. Applying
the ratio to income earned before the property was used can overstate
attribution, and valuing at another time can change the ratio. Check: no
complete mechanical form; the second reading compares both the income
period and valuation time in the statement and structured conditions
against the official English and French text of the provision.

### 79. Condition subject swapped while the rule quote stops short of the paragraph

A multi-paragraph rule's `statement` and `conditions` paraphrase
a later paragraph by substituting a different limb from a
cross-referenced provision as the grammatical subject of the test,
while the rule's `quote` stops at an earlier paragraph so the
verbatim substring checker never reads the swapped paragraph.
Instance: Income Tax Act s. 127.1(2.3)(b) (`ITA-127.1-2-3` in
`ita-sred`, Finding #186, fixed in PR #194): `statement` and
`conditions[1]` tested whether `"the cross-shareholding described
in subsection (2.2)"` (common shareholders, the first limb of
s. 127.1(2.2)) was for the purpose of satisfying subsection (2.2)
or 127(10.22), instead of `"the existence of one or more
shareholders of the particular corporation who is not a
shareholder of the other corporation"` or vice versa (`"le fait
qu’il existe un ou plusieurs actionnaires de la société donnée
qui ne sont pas actionnaires de l’autre société, ou inversement"`),
while `quote` ended at paragraph `(a)`. Check: extend `quote` across
every paragraph that the rule's `statement` and `conditions`
restate (where operative text is contiguous without an intervening
marginal note) so the verbatim check covers the full span, and on
second reading verify the grammatical subject of every purpose or
satisfaction test in `statement` and `conditions` against both
official texts and any gated sibling rule (`ITA-127.1-2-2`).
### 80. An exclusion's object dropped from the statement

A rule's `statement` shortens a statutory exclusion of the form
`"X, other than X by it"` to `"X, other than by it"` by dropping the
repeated noun phrase, leaving the exclusion free to attach to the
wrong antecedent (such as the activity verb rather than the excluded
goods) and reversing or distorting the statutory carve-out. Instance:
Income Tax Act `s. 125.1(3)(l)(ii)` (`ITA-125.1-3-MP` in
`ita-corp-basics`, Finding #253, `fix-ita-125-1-3-mp`, PR #261), where
`statement` dropped subparagraph labels `(i)` and `(ii)` and shortened
`"the manufacturing or processing in Canada of goods for sale or
lease, other than goods for sale or lease by it"` (`"sauf des
marchandises qu’elle devait vendre ou louer elle-même"`) to `"the
manufacturing or processing in Canada of goods for sale or lease,
other than by it"`, which could be read to exclude M&P performed by
the corporation itself rather than goods for sale or lease by it.
Check: screen exclusion phrases (`"other than"`, `"except"`,
`"unless"`) together with their following words against the English
section text and verify the object of every carve-out against both
English and French statutory texts on second reading (Layer 0 quote
checks miss defects in `statement` when `quote` stops earlier in the
definition).


### 81. A statutory recovery permission merged into the payer's payment duty

A provision that requires a payer to remit tax on another person's behalf
was encoded as one duty together with the payer's separate permission to
recover tax already paid from that person. Instance: Income Tax Act
s. 215(6) in the first `ita-international` rules draft combined the
liability for the whole amount that should have been withheld with the
entitlement to deduct, withhold, or otherwise recover amounts actually paid
as tax; the recovery limit and the full range of payment or credit routes
were not captured as a separate rule. Check: when a provision states a
liability and a distinct entitlement, encode each operative statement under
its own rule kind, quote the complete language for each, and carry any
actual-payment limit into the permission's conditions. The second reading
checks the rule kinds and scopes against the statutory verbs and limits.

### 82. A percentage threshold loses its statutory denominator and aggregation group

A prose rule compresses a percentage test to an unqualified ownership
percentage, dropping both the statutory unit to which the ceiling applies and
the persons whose ownership must be aggregated. Instance: Income Tax Act
ss. 112(3.32)(a), 112(4.01)(a), and 112(4.11)(a), `DIV-112-3.32`,
`DIV-112-4.01`, and `DIV-112-4.11` (Finding #230): each statement reduced the
test to `<=5% ownership` or `<=5% aggregate ownership`, omitting the shares
“of any class” and persons not dealing at arm's length (including the trust
and beneficiary group in s. 112(3.32)). Check: for every statutory percentage
threshold in a prose rule, compare the complete denominator and aggregation
group in both official languages with the statement and conditions; preserve
the share class, relevant persons, and timing of measurement. No complete
mechanical form.

### 83. Distinct land tests merged across limbs of a statutory definition

When a definition assigns separate tests to land, common areas, or
appurtenances in different subparagraphs, a compressed rule can merge
them and lose a proportion, attribution limit, or limb-specific
reasonable-necessity condition. Instance: Excise Tax Act s. 123(1),
“residential complex” (Finding #212; draft fix #218): paragraph (a)(i)
applies a reasonable-necessity test to common areas, appurtenances,
and contiguous land, while (a)(ii) includes a proportion of subjacent
land; paragraph (c)(i) and (ii) then prescribe different additions
and conditions for buildings and premises. Check every parallel limb
against the English and French text independently, preserving its
object, measure, and qualifier. No complete mechanical check; a
second reading compares each limb and its links to the official
bilingual XML.
### 84. A second actor's application is conflated with the first application

A provision names one party's application to authorize a proceeding and
then separately makes a later remedy available on another party's
application, subject to the decision-maker's discretion. The encoding
carries only the first application as the condition for both steps and
omits the second actor's application or the separate discretionary
standard. Instance: Bankruptcy and Insolvency Act s. 85(3),
`BIA-85-3` (Finding #210): the trustee's application for authority to
commence an action under s. 85(2) was the only recorded condition, while
the partner's `"on his application"` / `"à sa demande"` and the court's
`"if it thinks fit"` / `"s’il l’estime utile"` limits on a share of the
action's proceeds were absent. Check: where a provision refers to more
than one application, identify the applicant and remedy attached to each;
record each distinct application in the conditions for its own remedy,
and preserve discretionary language in the statement. Compare the
complete operative text in both official languages; a quote limited to an
earlier notice or authorization clause does not validate a later remedy.

### 88. Election-dependent dividend recharacterization compressed

Where a provision gives an identified amount one treatment for purposes
of a further election and a different treatment for all purposes of the
Act only on an additional election, a compressed rule can omit that
distinction and the amount that remains taxable if the additional
election is not made. Instance: Income Tax Act s. 184(3), `DIV-184-3`
(Finding #204): paragraph (b)'s election-purpose deeming and conditional
all-Act deeming were compressed to a generic separate-dividend treatment,
and paragraph (c)'s taxable excess was stated only as the “remaining
excess.” Check paragraphs (a), (b), and (c) independently against the
official bilingual text; preserve the original-dividend trigger and
election deadline, the identified-part requirement, the conditional
all-Act treatment and its effect on paragraph (c), and paragraph (d)'s
recipient class and pro-rata share measure. No complete mechanical form;
the second reading compares each operative limb against both official
language texts.

### Bilingual flags from historical repeal notices

H-5.8 retains six section-level repeal notices in English. French records
the repeal at Part III.1. Inspect direct instrument repeal elements before
relying on the root in-force attribute. Preserve the raw labels in
results/historical-differences.csv. Escalate conflicting language status.
See [the source protocol](law-sources.md).

### 85. Schedule provisions omitted from section lookup

Schedule and Part provisions encoded outside `<Section>` elements
were absent from the accounting tools' section index. Instance:
Excise Tax Act Schedule VIII and Schedule IX Parts I to IX in
`eta-charging-place-of-supply` (finding #214); 10 labels covering
44 rules failed lookup in both languages. Check: schedule headings
and their grouped provisions are indexed by the slice's canonical
`Sch.` labels, and packet selection includes their XML structure.

### 86. Clause-specific triggers and subject-matter limits flattened

A rule combines several statutory grounds but drops a trigger or scope
limiter attached to only one ground, broadening when the consequence
applies. Instance: Bankruptcy and Insolvency Act s. 176(2)
(`BIA-176-2`, Finding #470): the pre-fix conditions omitted attendance
“when required to do so” and the limit to questions about earnings,
income, after-acquired property or dealings; its statement also dropped
the subsection 176(1) link and those limits. Check: for provisions with
coordinated grounds, compare each ground clause-by-clause against both
official language texts, retaining local triggers, cross-references, and
subject-matter limits in the statement and conditions.

### 87. Non-arm's-length payer narrowed to a related person

A rule paraphrase replaced a payer class based on factual
non-arm's-length dealing with the narrower related-person
class, excluding unrelated persons who do not deal at arm's
length with the taxpayer. Instance: Income Tax Act
s. 6(1)(e)(ii), rule ITA-6-1E. Check: compare the payer class
in every operative limb and its structured conditions against
both official language texts; do not substitute a narrower
defined related-person class.

### 89. Operative limits compressed out of a statutory definition

A shorthand summary retained the broad category but dropped the conditions
that define its boundary. Instance: Income Tax Act s. 112(2.6),
`DIV-112-2.6-EXEMPT`, reduced paragraph (b)'s exception to “issuer-held or
pre-committed subscription shares,” omitting that the holding is tested
“at that time,” the holder and agreement conditions, and the alternative
“contribution of capital” route. Check: compare each conjunct, temporal
qualifier, holder class, and alternative in the source definition with the
rule statement; verify the rule against both official language texts.

### 90. A judicial liability rule omits a transaction gate cross-referenced to another subsection

A judicial liability provision paraphrases its operative test but omits a
transaction threshold incorporated by an opening cross-reference to another
subsection, leaving the liable transaction class and its timing outside both
`statement` and `conditions`. Instance: Bankruptcy and Insolvency Act
s. 101(2) and s. 101(2.01), `BIA-101-2` and `BIA-101-2.01` (Finding #209,
fixed in PR #215), whose English opening condition, “If a transaction
referred to in subsection (1) has occurred,” imports the bankrupt-corporation,
lookback-window, transaction-type, and recipient requirements in s. 101(1).
Check: trace each opening cross-reference in a judicial liability rule to its
source provision and carry all transaction-class and timing requirements
into its `statement` and `conditions`; inspect both official languages.

### 91. Extent limits and branch-specific triggers compressed in an enumerated cross-reference list

When a provision lists multiple external statutes or cross-referenced
branches, summarizing a qualified branch with a generic category label
drops `"to the extent that"` statutory bounds and branch-specific
triggers or actors, silently widening the rule's reach in both
`statement` and `conditions` and misstating when the trigger runs.
Instance: Bankruptcy and Insolvency Act s. 149(3) (`BIA-149-3` in
`bia-claims-priorities`, Finding #259, fixed in PR #267). The original
encoding compressed paragraph 149(3)(c) to `"similar provincial
legislation"` and the trigger to `"the minister's attention"`, omitting
both the `"to the extent that"` bounds restricting paragraph (c) to
collecting sums (and related interest, penalties, or other amounts)
either (i) withheld or deducted from a payment for a tax similar to
individual income tax under the Income Tax Act or (ii) of the same
nature as a CPP contribution under a provincial pension plan in a CPP
s. 3(1) comprehensive-plan province, and the branch-specific trigger
(`"the minister in that province responsible for the legislation"` /
`"le ministre provincial chargé de l’application du texte en cause"`).
Check: no complete mechanical form; Layer 0 (`quote`, `overrides.words`)
and Layer 1 (`accounting.py`) pass because the chapeau quote is
verbatim and external Acts are marked gaps. Second-reading checks inspect
every item of an enumerated statutory list individually against both
official English and French texts for `"to the extent that"` bounds,
parenthetical qualifiers, and branch-specific actors or triggers, and
ensure `(i)`/`(ii)` disjunctions keep limb-specific qualifiers (such as
withholding) attached only to their own limb.


### 92. Dollar amounts with scale words missed or matched as numeric prefixes

Comparator checks rendered a statutory amount such as `$60 million` only
as `60,000,000`, so correct formula values were reported as mismatches;
matching the bare `$1` in `$1 billion` could also accept an incorrect
formula literal of `1`. Instance: Income Tax Act ss. 125(5.1)(a),
127(10.2)(b), 127(10.6)(b), 127.1(2)(b), and 190.15(3), Finding #191
and the blind second reading of PR #199. Check: parse the scale word into
the exact amount and require the complete numeric expression, including
its multiplier and trailing boundary, when matching an amount to a
comparator phrase (`tools/comparators.py`).


### 93. Two deontic modalities (discretionary power and mandatory duty) bundled into one rule

A single rule bundles two distinct operative statements with
different deontic modalities—such as a discretionary `"may"`
(`"peut"`) authorization (`power` or `permission`) and a mandatory
`"shall"` (`"doit"`) obligation (`duty`)—under a single `kind`,
violating `docs/rule-shape.md`'s one-operative-statement-per-rule
rule. Instance: Income Tax Act s. 164(1) (`ITA-164-1` in
`ita-administration`, Finding #372, fixed in PR #382): paragraph
`164(1)(a)` confers a discretionary refund `power` (`"the Minister
(a) may, ... refund"` / `"le ministre : a) peut ... rembourser"`),
whereas paragraph `164(1)(b)` imposes a mandatory refund `duty`
(`"and (b) shall, with all due dispatch, make the refund"` /
`"b) doit effectuer le remboursement ... avec diligence"`), yet
both were collapsed into one `kind: duty` rule (`ITA-164-1`)
before being split into `ITA-164-1A` (`164(1)(a)`, `kind: power`)
and `ITA-164-1B` (`164(1)(b)`, `kind: duty`). Check: no complete
mechanical form; `tools/rules_*.py` checks `kind` validity and
verbatim quotes rather than whether a provision mixes `"may"` /
`"peut"` and `"shall"` / `"doit"` across paragraphs. Second-reading
checks inspect each paragraph's operative verb in both official
texts against `kind` and split mixed-modality subsections into
suffixed rules (`A`, `B`, ...).

### 94. Hypothetical cross-reference encoded as an override edge

A provision that borrows a time limit, threshold, or measure from
another provision through a counterfactual or hypothetical
cross-reference (`"if that subsection were read without reference
to..."` / `"si ce paragraphe s’appliquait compte non tenu de..."`)
is encoded with an `exception` override edge targeting the borrowed
provision, even though the borrowing provision only measures its own
deadline or rule and never displaces, limits, or modifies the
referenced provision. Instance: Income Tax Act `s. 164(1)(b)`
(`ITA-164-1` in `ita-administration`, Finding #373, fixed in PR
#383), which fixes the taxpayer's written refund-application
window using the period the Minister could assess `"if that
subsection were read without reference to paragraph 152(4)(a)"`
and carried an `exception` edge targeting `152(4)` when it never
alters Ministerial assessment powers under `s. 152(4)`. Check: no
complete mechanical form. Trigger accounting (`tools/accounting.py`)
does not flag counterfactual cross-references, and `overridesResolve`
passes whenever the cited target exists in the slice. Under
`docs/rule-shape.md`, cross-references where nothing is overridden
belong in `statement` (and `conditions`), never `overrides`; the
second reading must verify that every `override` edge states an
actual override, saving, clarification, or deeming rather than
borrowing another provision as a counterfactual yardstick.

### 95. Reviewer commentary embedded in the operative statement

A rule's `statement` carries internal drafting or review notes as if
they were part of the operative proposition. Instance: the Excise Tax
Act `s. 278(1)` rule (`ETA-278-1` in `eta-admin-return-interest`),
whose statement correctly summarizes the duty to file in the
`"prescribed manner"` but then appends `"For the manner of filing a
form, s. 123(1) 'prescribed' means authorized by the Minister
(RF-123-PRESCRIBED). French says the modalities the Minister
determines. The particular manner is a named gap. Prose conditions
marked debt."` The enacted subsection says only that every person
required under Part IX to file `"shall file the return with the Minister
in the prescribed manner"`; the appended note is commentary, not a
second operative rule. The same reviewer marker `"Prose conditions
marked debt"` appears in statements across this 22-rule block. Check:
no complete mechanical form. A marker scan for phrases such as
`"Prose conditions marked debt"`, `"named gap"`, or `"stays in
prose"` can flag likely contamination, but a second reading must
compare every statement against the provision and distinguish useful
interpretive explanation from non-operative editorial text.

### 96. A deduction total summarized without its statutory scope

A summary of deductions used in a tax-credit calculation can
drop the current year or an express exclusion when it compresses
the statute into a short phrase such as "prior deductions".
Instance: Income Tax Act s. 127.1(2)(e)(i), (g)(i), and
s. 127.1(2.01) B(a), D(a) each count subsection 127(5)
deductions for the year or a preceding taxation year, excluding
amounts deemed deducted under s. 127.1(3); the initial rules
summary omitted both limits. Check: compare each encoded
deduction component with its official clause, including the
period, attribution, and express exceptions. No complete
mechanical check exists.

### 97. A coverage note attributes nonexistent branches or factors to a formula variable

A rule's `statement` (or `amounts` label) attributes a branch
structure, numeric factor, or cross-reference to a formula variable
that the official English and French texts do not contain—for
example, describing one variable's coverage note with another
variable's lettered paragraphs and an invented multiplier.
Instance: Income Tax Act s. 127(9) `"super-allowance benefit amount"`
(`ITA-127-9-SAB` in `ita-sred`, Finding #188, PR #196), where
`statement` asserted `"variable B's own two-branch computation
(including the 0.1 factor in the paragraph (b) branch)"` and its
`amounts` label attributed the `$200,000` assumption to
`s. 127(11.1)`, when in both EN and FR `B` is unbranched, `C` carries
the two branches `(a)` and `(b)` (including `$200,000` in
`C(b)(ii)`), no `0.1` factor appears anywhere in the definition, and
`s. 127(11.1)` contains no `$200,000` assumption. Check: partially
mechanizable by comparing each `FormulaDefinition` variable's
`FormulaParagraph` count in the XML against branch claims in the
record and checking every stated factor/number against the provision
text; full verification relies on second-reading checks of every
variable description and `amounts` label against both official
texts.

### 98. A closing proviso truncated before its gating "if" clauses

A rule condition captures the opening prohibitory limb of a long
statutory `"except that ..."` (`"Toutefois ..."`) closing proviso
and stops before the shared trailing `"if ..."` (`"si, selon le
cas : ..."`) trigger, converting a conditional bar into an
unconditional exclusion. Instance: Income Tax Act s. 127(9)
`"investment tax credit"` (`ITA-127-9-ITC` in `ita-sred`, Finding
#256, fixed in PR #264), whose `conditions[0]` originally stopped
after `"without reference to subsections 127(26) and 78(4)"` while
omitting the governing `"if (l) any of the income is exempt income
or is exempt from tax under this Part, (m) the taxpayer does not
file with the Minister a prescribed form... on or before the day
that is one year after the taxpayer’s filing-due date"` (`"si,
selon le cas : l) le revenu... est un revenu exonéré... m) le
contribuable ne présente pas..."`) trigger that sibling
`conditions[1]` retained. Check: no complete mechanical form; prose
`conditions` strings are not parsed for trailing conditionals.
Second-reading checks verify that every limb of an `"except that"`
/ `"Toutefois"` proviso preserves its governing `"if"` / `"si"` /
`"unless"` trigger in full against both official texts.

### 99. Statutory excess wording encoded as an unfloored subtraction

A provision states that an amount is determined by the amount by which
one quantity `"exceeds"` another (French `"l’excédent ... sur ..."`),
but its formula is encoded as bare `Expr.sub`. That makes the statutory
excess negative when the second quantity is larger, even where the
provision adds the result to a credit total. Instance: Income Tax Act
s. 127(9)(a.1) (`ITA-127-9-ITC-A1`) and s. 127(10.1)(b)
(`ITA-127-10-1`), Finding #236, fixed in PR #241. Check: compare every
`"amount by which ... exceeds"` / `"excédent ... sur"` formula with
`Expr.excess` semantics and test inputs where the minuend is below the
subtrahend, including the value's effect on any containing total.

### 100. A counterfactual reading out one definition broadened to the whole subsection

A rule's `statement` paraphrases a statutory counterfactual that reads
a section without reference to a single named definition in a
multi-definition subsection (`"if section X were read without reference
to the definition '<term>' in subsection X(n)"` / `"compte non tenu de
la définition de '<terme>' au paragraphe X(n)"`) as reading out the
entire subsection (`"reading s. X without s. X(n)"`), silently
stripping all sibling definitions in that subsection from the test.
Instance: Income Tax Act `s. 69(11)(a)` (`ITA-69-11` in
`ita-anti-avoidance`, Finding `#254`, `fix-ita-69-11`, PR `#262`),
where `statement` originally wrote `"(reading s. 251.1 without
s. 251.1(3))"` when EN (`"if section 251.1 were read without reference
to the definition controlled in subsection 251.1(3)"`) and FR
(`"compte non tenu de la définition de contrôlé au paragraphe
251.1(3)"`) disregard only `controlled` while leaving the other six
definitions in `s. 251.1(3)` (`affiliated group of persons`,
`beneficiary`, `contributor`, `majority-interest beneficiary`,
`majority-interest group of beneficiaries`, `majority-interest group
of partners`) intact. Check: no mechanical form. Layer 0–2 quote and
section-existence checks pass because the `quote` sits on the deeming
clause and prose `statement` citations are not checked at
definition-level granularity; the second reading must verify every
`"without ..."` / `"compte non tenu de ..."` counterfactual in prose
`statement` and `conditions` against both official English and French
texts.

### 101. Application gate omitting its subjectTo edge to the gated rule

A rule encoded with `kind="applicationGate"` whose operative text
expressly applies another encoded provision (for example,
`"Subsection X applies to ..."` / `"Le paragraphe Y s’applique à ..."`)
carries `overrides: []`, leaving the gate disconnected from the
gated rule it triggers. Instance: Income Tax Act `s. 112(5.1)`
(`DIV-112-5.1` in `ita-dividends-integration`, Finding #475, PR #488),
whose text states `"Subsection 112(5.2) applies to the disposition of
a share by a taxpayer in a taxation year where"` (`"Le paragraphe
(5.2) s’applique à la disposition d’une action..."`) while
`DIV-112-5.2` (`"112(5.2)"`) is encoded in the same slice, yet
`DIV-112-5.1` carried `overrides: []` until fixed with a `subjectTo`
edge targeting `"112(5.2)"`. Check: no complete mechanical form. Existing
Pattern 18 targets provisions that replace or displace another provision's
amounts via T2/T3 in `tools/accounting.py`, which do not check affirmative
`"Subsection ... applies"` gate phrasing; the second reading checks
every `applicationGate` rule's `overrides` and `COMBOS` against both
official texts to ensure an express gate carries a `subjectTo` edge
to the gated provision.

### 102. "Such a person" in a condition encoded as "that person"

A rule's `conditions` replace the law's "such a ..." with "that ...",
which ties a class-wide reference to the one person or entity already
named. The condition then reads narrower than the law. Pattern 23
covers the same kind of narrowing in a `statement`; here it is in the
conditions, so comparing the two fields does not catch it. Instance:
Proceeds of Crime (Money Laundering) and Terrorist Financing
Regulations ss. 32.1(a) and 35.1(a) (`PCMLTFR-32.1-A` and
`PCMLTFR-35.1-A` in `pcmltfr-msb-vasp-reporting-a`, Finding #1269,
PR #1270). The rules said "that person or entity requests the
transport"; the law says "at the request of such a person or entity"
(« à la demande d’une telle personne ou entité »). Paragraph (c) of
each section does say "that person or entity" (« cette personne ou
entité »), so the two wordings are distinct in the same section.
Check: partly mechanical. Flag any rule whose source uses "such a" or
"such an" (« un tel », « une telle ») where the rule uses "that" for
the same noun, then read both official texts.

### 103. A negative deeming rule classified as a saving because it contains an exception

A rule that deems an amount not to have been paid is classified as
`kind="saving"` because it contains an internal exception, even though
the provision preserves no right, power, status, or liability. Instance:
Income Tax Act s. 122.72(3)(b) (`CWB-122.72-3b` in `ita-cwb`, Finding
#623, fixed in PR #624), which deems subsequent-month advance amounts
not to have been paid to the extent they are included in the amount
consolidated for the particular month. The phrase "except for the
purpose of this subsection" limits that deeming rule; it does not turn
the rule into a saving. Check: no complete mechanical form. Compare the
operative effect of each rule with its `kind` in both official texts;
for a provision containing an exception and a deeming, check separately
whether the exception preserves a right, power, status, or liability or
merely limits the scope of the deeming.

### 104. A comma-dropped statutory list collapses independent exclusions

A rule paraphrase omits punctuation and a repeated prepositional phrase
that mark separate statutory exclusion heads, making later heads read
as modifiers of the first. Instance: Income Tax Act `s. 122.7(1)`,
definition of "adjusted net income" (`CWB-D-ANI`, Finding `#619`, fix
`fix-cwb-d-ani`, PR `#620`), where the source says `"under paragraph
56(1)(q.1) or subsection 56(6), in respect of any gain ... or in respect
of a gain ..."` but the prior `statement` and `conditions` dropped the
comma and second `"in respect of"`. The related definition of "adjusted
income" in s. 122.6 confirms the three separate grounds by enumerating
amounts included (i) under the named s. 56 provisions, (ii) in respect
of s. 79 disposition gains, and (iii) in respect of s. 40(3.21) gains.
Check: no complete mechanical form. In definitions with coordinated
exclusion or inclusion heads, compare the paraphrase's punctuation and
repeated phrases against both official language texts and related
statutory formulations; verify each statutory head remains independently
scoped.

### 105. A cumulative threshold encoded from one language without recording a single-period counterpart

A rule copies a cumulative threshold from one official-language version
when the other version states only a period longer than the same threshold,
without recording that the temporal tests differ. The difference matters
when multiple shorter periods add up to the cumulative threshold but no
single period exceeds the other version's threshold. Instance: Income Tax
Act s. 122.7(1), definition `"ineligible individual"` para. (b)
(`CWB-D-IIND` in `ita-cwb`, Finding #621, fix `fix-cwb-d-iind`, PR #622).
English says `"for a total of more than 13 weeks in the taxation year"`,
while French says `"pendant une période de plus de treize semaines comprise
dans l’année"`; the original rule encoded the English cumulative test and
did not record the French single-period wording. Check: no complete
mechanical form. During the bilingual reading, compare cumulative terms
such as `"total"` / `"au total"` with single-period wording such as `"a
period"` / `"une période"` in the same provision, and record any material
difference and the provisional encoding basis in the rule's statement.

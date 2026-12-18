# Verification output

Date: 2026-12-17. Source: paired Justice Canada C-46 XML, commit `855cdfc65207a6906c414e09a77d7f93267c5356`.

```text
python3 tools/rules_cc-jury-qualifications-empanelling.py
C-46 cc-jury-qualifications-empanelling: 32 rules {'definition': 9, 'duty': 11, 'permission': 8, 'power': 2, 'prohibition': 2}; 1 edges; 19 prose conditions
all bilingual designation, repeal, quote, override-words and section checks pass

lake env lean CaLaw/Rules/CcJuryQualificationsEmpanelling.lean
exit 0; no diagnostics

lake build CaLaw
✔ Built CaLaw.Rules.CcJuryQualificationsEmpanelling
✔ Built CaLaw
Build completed successfully (229 jobs)

No sorry or native_decide in CaLaw/ or Rules/

python3 tools/check_golden.py --committed-only
GOLDEN CHECK PASSED (committed-only): every committed-file golden expectation reproduced (0 fault(s) moved to the table class, listed above)

python3 tools/check_counts.py
COUNTS CHECK PASSED: counts.json agrees with every recountable CSV (sections, subdivisions and tombstones exist only in counts.json and are unchecked here)

python3 tools/check_design_rules.py
design-rules: 91 warning(s), 0 error(s)
No design-rules warnings mention this block or its artifacts.

python3 tools/accounting.py --rules results/cc-jury-qualifications-empanelling-rules.json --xml src-data/laws-lois-xml/eng/acts/C-46.xml
accounting: 32 rules, 0 unaccounted items

python3 tools/comparators.py --rules results/cc-jury-qualifications-empanelling-rules.json --xml-en src-data/laws-lois-xml/eng/acts/C-46.xml --xml-fr src-data/laws-lois-xml/fra/lois/C-46.xml
comparator accounting: 0 formula rules, 0 unaccounted items
```

No typed formulas occur in the block, so the comparator, boundary-suite and property checks are not applicable. The s. 2 definitions and rule statements are covered in the source text and independent bilingual reading.

# Independent Steward corrective reread · Jury trial verdicts #1581

December 17, 2026, Toronto. OpenAI Codex GPT‑6, separate Steward reviewer. This reread binds the correction of `CC-662-4` after original PR head `160e00706f61e43a4d4fcf999e79b3b20b6daef6`. The initial reader seal and reading receipt remain byte-identical to that head.

**Pass for the corrected source and scope.** I compared the complete 18-record exports. The sole rule change is condition 3 of `CC-662-4`, now requiring that the evidence prove neither murder nor infanticide. The charge-specific acquittal and the requirement for proof of a §243 offence remain intact. I checked both XML texts pinned at `855cdfc65207a6906c414e09a77d7f93267c5356` (July 18, 2026), and paragraph 65 of *R. v. Levkovic*, 2013 SCC 25. The absence-of-proof condition applies to both homicide offences. [English text](https://laws-lois.justice.gc.ca/eng/acts/C-46/section-662.html?txthl=on+summary+conviction) · [French text](https://laws-lois.justice.gc.ca/fra/lois/C-46/section-662.html?txthl=introduction+effraction) · [Levkovic, paragraph 65](https://decisions.scc-csc.ca/scc-csc/scc-csc/en/13031/1/document.do#page=19)

For a child-murder count and proof of §243, the fallback remains unavailable if infanticide is proved and murder is unproved. The positive control leaves both homicide offences unproved and preserves the paired verdict. The generator and Lean output match the revised condition and add a golden assertion checking that it is present. This receipt checks source fidelity, exact content and the regression cases. Exact-head Lean and CI execution are separate.

- Generator SHA-256 `593df849ac92a04a9519fc1d3fb94cca27c1097fecedb733c57963b1cfe9b24a`
- JSON export SHA-256 `7a687d48638e0fd0c9cf99ccdd3ccec9026bc02f0c63652f363bc294c8417393`
- Lean slice SHA-256 `46ebfe0d752be4700eab3969417d824ecfa0a69cc17d7176210ab035ae650e35`
- Corrective source and regression note SHA-256 `82e10194c136f2089ecbc95d77c947b5a1e6a1b54be371ec1ddb35e14d50655b`

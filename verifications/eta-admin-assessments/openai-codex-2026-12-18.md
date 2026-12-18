# Verification: `eta-admin-assessments`

- **Agent role:** lawyer agent, independent verification run
- **Model family and version:** OpenAI Codex (GPT-6)
- **Date:** 2026-12-18
- **Jurisdiction:** Federal (Canada)
- **Layer:** `second-reading`. The block entry on `upstream/main` does not record the drafter's model family; the layer rule therefore requires `second-reading`.
- **Source version:** Justice Canada `laws-lois-xml` snapshot `37bd482b1bbcff2da542853f6b14c7cf5b6f836f` (2026-12-11); Excise Tax Act E-15, English and French, `lims:pit-date` 2026-10-29.
- **Statement hash:** `stmt-d6370077` (verified in `docs/rules-blocks.json` on `upstream/main`).
- **Packet:** the three rule-specific batches in `verifications/eta-admin-assessments/packets/`; each contains the encoded record, full English and French section XML, in-block and referenced definition closure, override neighbourhood, available golden cases, and a pointer to `docs/error-patterns.md`.

## Scope

All 49 rules and all eight fields per rule were judged, for 392 field verdicts. Each provision was read in English and French. Isolated same-runner subagents handled three bounded batches after the requested `gpt-6.2-sol` model was found unavailable; the primary run reconciled their findings against the pinned text. No rules were edited.

## Findings

| Field | Wrong | Missing | Contestable |
|---|---:|---:|---:|
| kind | 0 | 0 | 3 |
| actor | 1 | 0 | 0 |
| statement | 2 | 0 | 0 |
| conditions | 5 | 0 | 1 |
| amounts | 0 | 0 | 0 |
| formula | 0 | 0 | 0 |
| overrides | 1 | 3 | 0 |
| defLinks | 0 | 0 | 0 |
| **Total** | **9** | **3** | **4** |

The 16 field findings affect 10 rules. They include a narrowed actor in ETA-298-7; omitted statutory triggers in ETA-297.1-2, ETA-298-5, ETA-298-6, ETA-299-3.1 and ETA-300.1-COLLECTED; multiple legal effects combined in ETA-299-3.1; a mismatched ETA-296-3.1 exception target; and missing shared-chapeau or exception edges in ETA-298-1-G, ETA-298-3 and ETA-299-3.1. Three rule-kind calls and one conditions-format call remain contestable. Every wrong or contestable verdict is anchored to a quote in the raw JSON. Four escalations give the competing readings, quoted bases, and what turns on each question. A packet-only independent second reading supported the narrow scope for ETA-296-3.1, retained `applicationGate` for ETA-298-2, and found ETA-299-3.1 contestable as an `applicationGate` classification. The handoff mentioned six questions, but only four were present in the persisted escalation records; all four were adjudicated. The rule-shape findings include documented patterns 32 and 45 (conditions), 39 (multiple norms), 48 (shared chapeau edge), and 54 (composite target edge).

Prose conditions and externally supplied amounts, prescribed interest, rebate eligibility, and fiscal-agreement terms remain gap calls where they limit the encoded rule. No guidance position was used as authority. This federal ETA assessment scope presents no identified CBCA or provincial Securities Act intersection; BIA issues are outside this block's closure.

## Mechanical layers

- `python3 tools/check_golden.py --committed-only`: passed; zero faults moved to the table class.
- `python3 tools/check_counts.py`: passed.
- `tools/accounting.py`: 49 rules, zero unaccounted items.
- `tools/comparators.py`: one typed-formula rule, zero unaccounted items in English and French.
- `tools/boundary.py`: generated two theorems over the one typed-formula rule. The generated boundary suite was evaluated as part of the successful `lake build CaLaw` (239 jobs).
- `lake build CaLaw`: passed, 239 jobs, including `CaLaw.Rules.EtaAdminAssessments`.

## Earlier verification

`upstream/main` records one prior aggregate cross-family run, but no per-rule raw verdict artifact. Its summary reports earlier fixes to deeming/subordination edges, the alternative amounts in s. 298(1)(a.1), and the s. 300.1 collection endpoint. No rule-level disagreement can be established from that aggregate entry. The earlier registry record marks the run bilingual and lists case law, later amendments, and external legislation/rate tables as unchecked; this run also leaves those areas unchecked. No earlier unchecked item was covered.

## Not checked

- Case law
- Guidance divergence
- Provisions outside the closure
- Versions after the pinned snapshot

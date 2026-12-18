# Blind Bilingual Second Reading: `cc-attendance-evidence-a`

- **Block:** `cc-attendance-evidence-a` (*Criminal Code*, R.S.C., 1985, c. C-46, Part XXII, `ss. 709–713.1`, 6 live sections; `s. 712(3)` repealed)
- **Claim:** `#1319` (sub-block of `cc-attendance-remediation`, split approved on `#1221`, Ref `#975`)
- **Statement hash:** `stmt-bb984339`
- **Drafting family:** Google Gemini (`google/gemini-4-neon`)
- **Second-reading family (same family, independent blind subagent):** Google Gemini (`google/gemini-4-neon`), operated by `@djennings016`
- **Date:** 2026-12-16
- **Source version:** Justice Canada consolidated *Criminal Code* XML (`C-46.xml`, EN & FR, `lims:pit-date="2026-10-29"`)
- **Packet authority:** Strict packet-only blindness — read ONLY `results/cc-attendance-evidence-a-rules.json` and the extracted EN & FR `C-46.xml` text for `ss. 709–713.1`.

---

## 1. Summary & Tallies

| Metric | Result |
|---|---|
| Completeness (`ss. 709–713.1`) | **PASS** (10/10 live operative provisions encoded; repealed `s. 712(3)` properly omitted) |
| Rules audited | **10** (`AEA-709-1` through `AEA-713.1`) |
| Fields audited (`10 × 8`) | **80** |
| Material / substantive defects | **0** |
| Minor observations | **2** (`AEA-710-1` temporal qualifier restored; `AEA-711` / `AEA-712-2` `permission` vs. `power` stylistic note) |
| Verbatim `quote` matches | **10 / 10** exact |
| Bilingual (*R. v. Daoust*) verdict | **PASS** (0 material divergences; 2 minor textual asymmetries in `ss. 710(1)(a)` and `713.1` resolve cleanly under shared meaning) |

---

## 2. Findings & Resolution

1. **`AEA-710-1` (`710(1)(c)(i)`) — `statement` (Minor, Resolved):** Restored `"at the time the application is made"` in `statement` so it matches the verbatim statutory text in `quote`.
2. **`AEA-711` & `AEA-712-2` — `kind` (Stylistic note, Retained):** Retained `kind: "permission"` for `"may be admitted in evidence"` (internally consistent across both admissibility rules).

---

## 3. Bilingual *R. v. Daoust* Notes

- **`s. 710(1)(a)`:** EN specifies *"of the province in which the proceedings are taken"*; FR omits *"où les procédures sont engagées"* in para. `(a)` (present in para. `(b)`). Shared meaning follows the explicit EN territorial qualifier (`AEA-710-1` accurate).
- **`s. 713.1`:** EN *"by reason only ... not contrary to the principles of fundamental justice"* vs. FR *"pour le motif ... conforme ... aux principes de justice fondamentale"*. Shared meaning aligns cleanly (`AEA-713.1` accurate).

---

## 4. Not Checked

- Case law interpreting commission evidence admissibility and principles of fundamental justice.
- Provincial criminal rules of practice governing commission evidence.
- Provisions outside `ss. 709–713.1`.

#!/usr/bin/env python3
# Drafter: Google Gemini (google/gemini-4-neon)
# Reader: Google Gemini (google/gemini-4-neon, blind bilingual second-reading subagent)
"""Rules layer: Criminal Code (C-46), block cc-attendance-evidence-a:
Part XXII, ss. 709 to 713.1 — commission evidence: order appointing a
commissioner (s. 709), application where witness is ill or otherwise unable
to attend (s. 710), admitting commission evidence of an ill/absent witness
(s. 711), application and admissibility where witness is out of Canada
(s. 712; s. 712(3) repealed), provision for presence of accused or counsel
and return of evidence (s. 713), and non-exclusion of foreign-process
commission evidence (s. 713.1).

Block id: cc-attendance-evidence-a. Claim issue #1319 (Ref #1221, Ref #975).
Statement hash: stmt-bb984339.
Reread source: C-46.xml (EN and FR), XML repository commit
855cdfc65207a6906c414e09a77d7f93267c5356, PIT 2026-07-18.

Inventory: 6 live sections in ss. 709-713.1 (11 subsections/sections total,
1 repealed: s. 712(3)), yielding 11 live operative rules. No local definition
sections and no closed-form arithmetic formulas appear in ss. 709-713.1.

Run: python3 tools/rules_cc-attendance-evidence-a.py
Then: lake build CaLaw.Rules.CcAttendanceEvidenceA
"""

import html
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_PATH = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts", "C-46.xml")
CHAPTER = "C-46"
BLOCK = "cc-attendance-evidence-a"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcAttendanceEvidenceA.lean")
NAMESPACE = "CaLaw.Rules.CcAttendanceEvidenceA"
PROVINCIAL_COURT_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def norm_text(s: str) -> str:
    s = html.unescape(s)
    s = re.sub(r"\s+", " ", s).strip()
    s = re.sub(r"\s+([.,;:])", r"\1", s)
    return s


def load_section_texts():
    tree = ET.parse(XML_PATH)
    root = tree.getroot()
    body = root.find("Body")
    texts = {}
    for sec in body.findall(".//Section"):
        lbl_el = sec.find("Label")
        if lbl_el is None or not lbl_el.text:
            continue
        lbl = lbl_el.text.strip()
        if lbl not in texts:
            texts[lbl] = norm_text(" ".join(sec.itertext()))
    return texts


def load_structural_labels():
    with open(CACHE, encoding="utf-8") as f:
        cache = json.load(f)
    for act in cache["en-acts"]:
        if act["chapter"] == CHAPTER:
            return {s["label"] for s in act["sections"]}
    raise RuntimeError(f"Chapter {CHAPTER} not found in cache.json")


def rule(
    rid, section, provision, kind, actor, statement,
    conditions=(), amounts=(), overrides=(),
    quote="", def_links=(),
):
    return {
        "id": rid,
        "section": section,
        "provision": provision,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "formula": None,
        "amounts": [list(a) for a in amounts],
        "overrides": [
            {"kind": k, "target": t, "words": w, "targetEncoded": False, "note": n}
            for (k, t, w, n) in overrides
        ],
        "quote": quote,
        "defLinks": list(def_links),
    }


DATA = [
    rule(
        "AEA-709-1", "709", "709(1)", "permission",
        "party to proceedings by way of indictment or summary conviction",
        "May apply for an order appointing a commissioner to take the evidence of a witness who (a) is not likely to be able to attend at the time the trial is held by reason of (i) physical disability arising out of illness or (ii) any other good and sufficient cause, or (b) is out of Canada.",
        conditions=[
            "Proceedings are by way of indictment or summary conviction",
            "Witness either (a) is not likely to be able to attend trial due to physical disability arising out of illness or other good and sufficient cause, OR (b) is out of Canada",
        ],
        quote="A party to proceedings by way of indictment or summary conviction may apply for an order appointing a commissioner to take the evidence of a witness who (a) is, by reason of (i) physical disability arising out of illness, or (ii) any other good and sufficient cause, not likely to be able to attend at the time the trial is held; or (b) is out of Canada.",
    ),
    rule(
        "AEA-709-2", "709", "709(2)", "applicationGate",
        "decision made under subsection 709(1)",
        "A decision under s. 709(1) is deemed to have been made at the trial held in relation to the proceedings mentioned in s. 709(1).",
        overrides=[
            ("deeming", "decision under subsection 709(1) as made at the trial", "is deemed to have been made at the trial held in relation to the proceedings mentioned in that subsection", "Treats the decision as made at the trial of the proceedings."),
        ],
        quote="A decision under subsection (1) is deemed to have been made at the trial held in relation to the proceedings mentioned in that subsection.",
    ),
    rule(
        "AEA-710-1", "710", "710(1)", "duty",
        "party applying under paragraph 709(1)(a)",
        "An application under para. 709(1)(a) shall be made (a) to a judge of a superior court of the province in which the proceedings are taken; (b) to a judge of a county or district court in the territorial division in which the proceedings are taken; or (c) to a provincial court judge where (i) at the time the application is made, the accused is before a provincial court judge presiding over a Part XVIII preliminary inquiry, or (ii) the accused or defendant is to be tried by a provincial court judge acting under Part XIX or XXVII.",
        conditions=[
            "Application is made under paragraph 709(1)(a)",
        ],
        quote="An application under paragraph 709(1)(a) shall be made (a) to a judge of a superior court of the province in which the proceedings are taken; (b) to a judge of a county or district court in the territorial division in which the proceedings are taken; or (c) to a provincial court judge, where (i) at the time the application is made, the accused is before a provincial court judge presiding over a preliminary inquiry under Part XVIII, or (ii) the accused or defendant is to be tried by a provincial court judge acting under Part XIX or XXVII.",
        def_links=[PROVINCIAL_COURT_JUDGE],
    ),
    rule(
        "AEA-710-2", "710", "710(2)", "power",
        "judge or provincial court judge hearing an application under subparagraph 709(1)(a)(i)",
        "May grant an application under subpara. 709(1)(a)(i) (physical disability arising out of illness) on the evidence of a registered medical practitioner.",
        conditions=[
            "Application is made under subparagraph 709(1)(a)(i)",
            "Supported by the evidence of a registered medical practitioner",
        ],
        quote="An application under subparagraph 709(1)(a)(i) may be granted on the evidence of a registered medical practitioner.",
        def_links=[PROVINCIAL_COURT_JUDGE],
    ),
    rule(
        "AEA-711", "711", "711", "permission",
        "court in the proceedings",
        "Evidence of a witness mentioned in para. 709(1)(a) taken by a commissioner appointed under s. 710 may be admitted in evidence in the proceedings if: (a) proved by oral evidence or affidavit that the witness is unable to attend due to death, physical disability arising out of illness, or other good and sufficient cause; (b) the transcript is signed by the commissioner by or before whom it purports to have been taken; and (c) proved to the satisfaction of the court that reasonable notice of the time for taking the evidence was given to the other party and the accused/counsel or prosecutor/counsel had or might have had full opportunity to cross-examine the witness.",
        conditions=[
            "Evidence of a paragraph 709(1)(a) witness was taken by a commissioner appointed under section 710",
            "(a) Proved by oral evidence or affidavit that witness is unable to attend due to death, physical disability arising out of illness, or other good and sufficient cause",
            "(b) Transcript is signed by the commissioner by or before whom the evidence purports to have been taken",
            "(c) Proved to court's satisfaction that reasonable notice of the time for taking evidence was given to the other party and the accused/counsel or prosecutor/counsel had or might have had full opportunity to cross-examine",
        ],
        quote="Where the evidence of a witness mentioned in paragraph 709(1)(a) is taken by a commissioner appointed under section 710, it may be admitted in evidence in the proceedings if (a) it is proved by oral evidence or by affidavit that the witness is unable to attend by reason of death or physical disability arising out of illness or some other good and sufficient cause; (b) the transcript of the evidence is signed by the commissioner by or before whom it purports to have been taken; and (c) it is proved to the satisfaction of the court that reasonable notice of the time for taking the evidence was given to the other party, and that the accused or his counsel, or the prosecutor or his counsel, as the case may be, had or might have had full opportunity to cross-examine the witness.",
    ),
    rule(
        "AEA-712-1", "712", "712(1)", "duty",
        "party applying under paragraph 709(1)(b)",
        "An application under para. 709(1)(b) (witness out of Canada) shall be made (a) to a judge of a superior court of criminal jurisdiction or of a court of criminal jurisdiction before which the accused is to be tried; or (b) to a provincial court judge where the accused or defendant is to be tried by a provincial court judge acting under Part XIX or XXVII.",
        conditions=[
            "Application is made under paragraph 709(1)(b)",
        ],
        quote="An application that is made under paragraph 709(1)(b) shall be made (a) to a judge of a superior court of criminal jurisdiction or of a court of criminal jurisdiction before which the accused is to be tried; or (b) to a provincial court judge, where the accused or defendant is to be tried by a provincial court judge acting under Part XIX or XXVII.",
        def_links=[PROVINCIAL_COURT_JUDGE],
    ),
    rule(
        "AEA-712-2", "712", "712(2)", "permission",
        "court in the proceedings",
        "Where the evidence of a witness is taken by a commissioner appointed under s. 712, it may be admitted in evidence in the proceedings.",
        conditions=[
            "Evidence of a witness is taken by a commissioner appointed under section 712",
        ],
        quote="Where the evidence of a witness is taken by a commissioner appointed under this section, it may be admitted in evidence in the proceedings.",
    ),
    rule(
        "AEA-713-1", "713", "713(1)", "power",
        "judge or provincial court judge who appoints a commissioner",
        "May make provision in the order to enable an accused to be present or represented by counsel when the evidence is taken.",
        conditions=["Judge or provincial court judge appoints a commissioner"],
        quote="may make provision in the order to enable an accused to be present or represented by counsel when the evidence is taken",
        def_links=[PROVINCIAL_COURT_JUDGE],
    ),
    rule(
        "AEA-713-1-SAVING", "713", "713(1)", "saving",
        "court in the proceedings",
        "Failure of the accused to be present or represented by counsel in accordance with the order does not prevent admission of the evidence in the proceedings if the evidence was otherwise taken in accordance with the order and Part XXII.",
        conditions=[
            "The accused failed to be present or to be represented by counsel in accordance with the order",
            "Evidence was otherwise taken in accordance with the order and Part XXII",
        ],
        overrides=[
            ("exception", "exclusion for absence of the accused or counsel under the order", "does not prevent the admission of the evidence in the proceedings", "Preserves eligibility for admission despite the specified absence where both compliance predicates hold."),
        ],
        quote="failure of the accused to be present or to be represented by counsel in accordance with the order does not prevent the admission of the evidence in the proceedings if the evidence has otherwise been taken in accordance with the order and with this Part.",
    ),
    rule(
        "AEA-713-2", "713", "713(2)", "duty",
        "order for the taking of evidence by commission",
        "Shall indicate the officer of the court to whom the evidence taken under the order shall be returned.",
        quote="An order for the taking of evidence by commission shall indicate the officer of the court to whom the evidence that is taken under the order shall be returned.",
    ),
    rule(
        "AEA-713.1", "713.1", "713.1", "saving",
        "court in the proceedings",
        "Evidence taken by a commissioner appointed under s. 712 shall not be excluded by reason only that it would have been taken differently in Canada, provided that the process used to take the evidence is consistent with the law of the country where it was taken and not contrary to the principles of fundamental justice.",
        conditions=[
            "Evidence was taken by a commissioner appointed under section 712",
            "Process used to take the evidence is consistent with the law of the country where it was taken",
            "Process used to take the evidence was not contrary to the principles of fundamental justice",
        ],
        overrides=[
            ("exception", "exclusion solely for a difference from Canadian evidence-taking procedure", "shall not be excluded by reason only", "Preserves eligibility for admission against the sole procedural-difference ground, subject to both named safeguards."),
        ],
        quote="Evidence taken by a commissioner appointed under section 712 shall not be excluded by reason only that it would have been taken differently in Canada, provided that the process used to take the evidence is consistent with the law of the country where it was taken and that the process used to take the evidence was not contrary to the principles of fundamental justice.",
    ),
]


COMBOS = [
    ("AEA-709-2", "decision under subsection 709(1) as made at the trial", "deeming"),
    ("AEA-713-1-SAVING", "exclusion for absence of the accused or counsel under the order", "exception"),
    ("AEA-713.1", "exclusion solely for a difference from Canadian evidence-taking procedure", "exception"),
]


def lean_str(s: str) -> str:
    esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    return f'"{esc}"'


def lean_name(rid: str) -> str:
    return "rule_" + re.sub(r"[^A-Za-z0-9]", "_", rid.replace(".", "p")).lower()


TYPED_CONDITIONS = {
    "AEA-709-1": "mayApply",
    "AEA-710-1": "domesticApplication",
    "AEA-710-2": "grantOnMedicalEvidence",
    "AEA-711": "domesticAdmission",
    "AEA-712-1": "foreignApplication",
    "AEA-712-2": "foreignAdmission",
    "AEA-713-1": "provideForPresenceOrCounsel",
    "AEA-713-1-SAVING": "absenceSaving",
    "AEA-713.1": "foreignProcedureSaving",
}


LIFT_CASES = """
private def applies (r : Rule) (c : CommissionEvidenceCase) : Bool :=
  (r.commissionEvidenceCond.map (CommissionEvidenceCond.eval c)).getD false

private def domestic : CommissionEvidenceCase :=
  { proceeding := some .indictment, applicantIsParty := true
    witnessUnlikelyToAttendTrial := true, unlikelyAttendanceDueToIllnessDisability := true }

example : applies rule_aea_709_1 domestic = true := by decide
example : applies rule_aea_709_1 { domestic with applicantIsParty := false } = false := by decide
example : applies rule_aea_709_1 { domestic with witnessUnlikelyToAttendTrial := false } = false := by decide
example : applies rule_aea_709_1
    { domestic with
      unlikelyAttendanceDueToIllnessDisability := false
      unlikelyAttendanceDueToOtherSufficientCause := true } = true := by decide
example : applies rule_aea_709_1
    { proceeding := some .summaryConviction, applicantIsParty := true, witnessOutsideCanada := true } = true := by decide
example : applies rule_aea_709_1
    { applicantIsParty := true, witnessOutsideCanada := true } = false := by decide

example : applies rule_aea_710_1 { applicationGround := some .otherSufficientCause } = true := by decide
example : applies rule_aea_710_1 { applicationGround := some .outsideCanada } = false := by decide
example : applies rule_aea_710_2
    { applicationGround := some .illnessDisability, registeredMedicalPractitionerEvidence := true } = true := by decide
example : applies rule_aea_710_2 { applicationGround := some .illnessDisability } = false := by decide
example : applies rule_aea_710_2
    { applicationGround := some .otherSufficientCause, registeredMedicalPractitionerEvidence := true } = false := by decide

private def transcript : CommissionEvidenceCase :=
  { witnessWithin709DomesticBranch := true, evidenceTakenUnderSection710 := true
    inabilityProvedByOralEvidenceOrAffidavit := true, signedByCommissionerNamedInTranscript := true
    reasonableNoticeProvedToCourt := true, fullCrossExaminationOpportunityProvedToCourt := true }

example : applies rule_aea_711 transcript = true := by decide
example : applies rule_aea_711 { transcript with evidenceTakenUnderSection710 := false } = false := by decide
example : applies rule_aea_711 { transcript with witnessWithin709DomesticBranch := false } = false := by decide
example : applies rule_aea_711 { transcript with inabilityProvedByOralEvidenceOrAffidavit := false } = false := by decide
example : applies rule_aea_711 { transcript with signedByCommissionerNamedInTranscript := false } = false := by decide
example : applies rule_aea_711 { transcript with reasonableNoticeProvedToCourt := false } = false := by decide
example : applies rule_aea_711 { transcript with fullCrossExaminationOpportunityProvedToCourt := false } = false := by decide

example : applies rule_aea_712_1 { applicationGround := some .outsideCanada } = true := by decide
example : applies rule_aea_712_1 { applicationGround := some .illnessDisability } = false := by decide
example : applies rule_aea_712_2 { evidenceTakenUnderSection712 := true } = true := by decide
example : applies rule_aea_712_2 transcript = false := by decide
example : applies rule_aea_713_1 { judgeAppointsCommissioner := true } = true := by decide
example : applies rule_aea_713_1 {} = false := by decide

private def absence : CommissionEvidenceCase :=
  { failureOfPresenceOrRepresentationUnderOrder := true
    evidenceOtherwiseConformsToOrder := true, evidenceOtherwiseConformsToPartXXII := true }

example : applies rule_aea_713_1_saving absence = true := by decide
example : applies rule_aea_713_1_saving { absence with failureOfPresenceOrRepresentationUnderOrder := false } = false := by decide
example : applies rule_aea_713_1_saving { absence with evidenceOtherwiseConformsToOrder := false } = false := by decide
example : applies rule_aea_713_1_saving { absence with evidenceOtherwiseConformsToPartXXII := false } = false := by decide

private def foreignProcess : CommissionEvidenceCase :=
  { evidenceTakenUnderSection712 := true, processConformsToLocalLaw := true
    processNotContraryToFundamentalJustice := true }

example : applies rule_aea_713p1 foreignProcess = true := by decide
example : applies rule_aea_713p1 { foreignProcess with evidenceTakenUnderSection712 := false } = false := by decide
example : applies rule_aea_713p1 { foreignProcess with processConformsToLocalLaw := false } = false := by decide
example : applies rule_aea_713p1 { foreignProcess with processNotContraryToFundamentalJustice := false } = false := by decide
"""


def render(rules, labels, combos, out_path):
    sorted_labels = sorted({r["section"] for r in rules} & labels)
    lines = [
        "-- Generated by tools/rules_cc-attendance-evidence-a.py from its encoded rule data. Do not edit by hand.",
        f"-- Criminal Code ({CHAPTER}): rules block {BLOCK},",
        "-- Part XXII (ss. 709-713.1): commission evidence.",
        "import CaLaw.Rules.CcAppealsSupremeCourt",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in sorted_labels)}]",
        "",
        "def definitionIds : List String := [CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id]",
        "",
    ]

    for r in rules:
        nm = lean_name(r["id"])
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)"
            for a in r["amounts"]
        )
        ovrs = ", ".join(
            "{ kind := ." + o["kind"]
            + ", target := " + lean_str(o["target"])
            + ", targetEncoded := " + ("true" if o["targetEncoded"] else "false")
            + ", words := " + lean_str(o["words"])
            + ", note := " + lean_str(o["note"]) + " }"
            for o in r["overrides"]
        )
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        predicate = r.get("commissionEvidenceCond")
        typed = [f"    commissionEvidenceCond := some .{predicate},"] if predicate else []
        lines.extend([
            f"def {nm} : Rule :=",
            f"  {{ id := {lean_str(r['id'])},",
            f"    provision := {lean_str(r['provision'])},",
            f"    sectionLabel := {lean_str(r['section'])},",
            f"    kind := .{r['kind']},",
            f"    actor := {lean_str(r['actor'])},",
            f"    statement := {lean_str(r['statement'])},",
            f"    conditions := [{conds}],",
            *typed,
            f"    overrides := [{ovrs}],",
            f"    quote := {lean_str(r['quote'])},",
            f"    formula := none,",
            f"    amounts := [{amts}],",
            f"    defLinks := [{links}] }}",
            "",
        ])

    rule_names = ", ".join(lean_name(r["id"]) for r in rules)
    lines.extend([
        f"def rules : List Rule := [{rule_names}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])

    for i, (rid, target, kind) in enumerate(combos, 1):
        lines.append(
            f"theorem combo_edge_{i} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide"
        )

    lines.extend([
        "",
        LIFT_CASES.strip(),
        "",
        f"end {NAMESPACE}",
        "",
    ])
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))


def main():
    labels = load_structural_labels()
    texts = load_section_texts()
    rules = DATA
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(r["id"]) for r in rules]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")
    definition_ids = {PROVINCIAL_COURT_JUDGE}
    provisions = {r["provision"] for r in rules}

    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer for {CHAPTER}")
        if not (r["provision"] == r["section"] or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or r["quote"] not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            o["targetEncoded"] = (o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")

    for rid, target, kind in COMBOS:
        if not any(
            r["id"] == rid and any(o["target"] == target and o["kind"] == kind for o in r["overrides"])
            for r in rules
        ):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")

    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)

    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    os.makedirs(os.path.dirname(EXPORT), exist_ok=True)
    if set(TYPED_CONDITIONS) != {r["id"] for r in rules if r["conditions"]}:
        raise ValueError("Typed conditions must account for each conditional rule")
    for r in rules:
        if predicate := TYPED_CONDITIONS.get(r["id"]):
            r["commissionEvidenceCond"] = predicate
    render(rules, labels, COMBOS, SLICE)
    with open(EXPORT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")

    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules (0 local definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block), "
        f"{sum(len(r['defLinks']) for r in rules)} defLinks, 0 typed formulas, {sum(len(r['conditions']) for r in rules)} prose conditions, "
        f"{len(COMBOS)} combination theorems"
    )
    print("all quote, override-words, section, and defLink checks pass")


if __name__ == "__main__":
    main()

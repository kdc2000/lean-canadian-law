#!/usr/bin/env python3
"""Check and render the Steward-approved first child of claim #1342.

Drafting family: OpenAI Codex GPT-6 Luna
Reader: OpenAI Codex GPT-6 Luna (original), OpenAI Codex GPT-6 Steward (corrective)
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from accounting import find_labelled, load_sections

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-preliminary-inquiry-jurisdiction"
MODULE = "PreliminaryInquiryJurisdiction"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("535", "536", "536.1", "536.2")
OUT = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
DEFINITION_PROVIDERS = {
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON",
    "CC-2-PROSECUTOR": "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR",
    "CC-2-PROVINCIAL-COURT-JUDGE": "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE",
}
INQUIRY_REQUEST = (
    "The accused is before a justice on an indictable charge punishable by at least "
    "14 years of imprisonment applying the maximum legally applicable to the accused, "
    "and a preliminary inquiry is requested under subsection 536(4) or 536.1(3)."
)
ADDITIONAL_OFFENCE = (
    "The other offence is indictable, concerns the same transaction, and is founded "
    "on facts disclosed by evidence taken in accordance with Part XVIII."
)
ELECTION_ELIGIBILITY = (
    "The accused meets either route. The election route requires an accused referred "
    "to in subsection 536(2) who elects judge-alone or judge-and-jury trial, does not "
    "elect when put to the election, or is deemed under paragraph 565(1)(a) to elect "
    "judge and jury. The other route requires a section 469 charge punishable by "
    "14 years or more."
)
NUNAVUT_ELECTION_ELIGIBILITY = ELECTION_ELIGIBILITY.replace("536(2)", "536.1(2)")



def rule(suffix, provision, kind, actor, statement, conditions=(), overrides=(),
         deflinks=()):
    return {"id": "CC-" + suffix, "provision": provision,
            "section": provision.split("(")[0], "kind": kind, "actor": actor,
            "statement": statement, "conditions": list(conditions),
            "overrides": list(overrides), "defLinks": list(deflinks),
            "amounts": [], "formula": None}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DEBT = "Marked gap: this rule records the statutory text in prose; it does not resolve transition law or external procedural dependencies."
DATA = [
 rule("535", "535", "duty", "the justice",
      "The justice must hold the requested preliminary inquiry into the qualifying charge in accordance with Part XVIII. " + DEBT,
      (INQUIRY_REQUEST,)),
 rule("535-OTHER", "535", "duty", "the justice",
      "In the requested preliminary inquiry, the justice must also inquire into any other same-transaction indictable offence founded on facts disclosed by evidence taken in accordance with Part XVIII. " + DEBT,
      (INQUIRY_REQUEST, ADDITIONAL_OFFENCE)),
 rule("536-1", "536(1)", "duty", "the justice", "The justice must remand the accused to appear before a provincial court judge having jurisdiction in the territorial division where the offence is alleged to have been committed. " + DEBT,
      ("The accused is before a justice who is not a provincial court judge and is charged with an offence within a provincial court judge’s absolute jurisdiction under section 553.",), deflinks=("CC-2-PROVINCIAL-COURT-JUDGE",)),
 rule("536-2", "536(2)", "duty", "the justice", "The justice must put the accused to the statutory election among a provincial court judge without a jury and without a preliminary inquiry, a judge without a jury, and a judge and jury. Failure to elect is deemed an election for judge and jury. On electing a judge without a jury or a court composed of a judge and jury, or on being deemed to have elected judge and jury, the accused has a preliminary inquiry only if the accused or prosecutor requests one. " + DEBT,
      ("The accused is before a justice and charged with an indictable offence punishable by 14 years or more, other than an offence listed in section 469; the information has been read to the accused." ,),
      (edge("deeming", "election for trial by judge and jury", "you are deemed to have elected to be tried by a court composed of a judge and jury"),), deflinks=("CC-2-PROVINCIAL-COURT-JUDGE", "CC-2-PROSECUTOR",)),
 rule("536-2.1", "536(2.1)", "duty", "the justice", "The justice must put the accused to the statutory election among a provincial court judge without a jury, a judge without a jury, and a court composed of a judge and jury. Failure to elect is deemed an election for judge and jury. " + DEBT,
      ("The accused is before a justice and charged with an indictable offence other than an offence punishable by 14 years or more, a section 469 offence not punishable by 14 years or more, or a section 553 offence; the information has been read to the accused.",),
      (edge("deeming", "election for trial by judge and jury", "you are deemed to have elected to be tried by a court composed of a judge and jury"),), deflinks=("CC-2-PROVINCIAL-COURT-JUDGE",)),
 rule("536-3", "536(3)", "duty", "the justice", "After the accused elects trial by a provincial court judge, the justice must record the election on the information. A justice who is not a provincial court judge remands the accused to appear and plead before a provincial court judge having jurisdiction in the territorial division where the offence is alleged to have been committed. A provincial court judge calls for the plea and, if the accused does not plead guilty, proceeds with the trial or sets a time for it. " + DEBT,
      ("The accused elects trial by a provincial court judge.",), deflinks=("CC-2-PROVINCIAL-COURT-JUDGE",)),
 rule("536-4", "536(4)", "duty", "the justice", "On a qualifying request, the justice must hold a preliminary inquiry into the charge, subject to section 577. " + DEBT,
      (ELECTION_ELIGIBILITY, "The accused or prosecutor makes the request at that time or within the period set by court rules under section 482 or 482.1, or set by the justice if there are no such rules."),
      (edge("subjectTo", "577", "subject to section 577", "The indictment authority is encoded separately in Jury Indictment Preferral."),), deflinks=("CC-2-PROSECUTOR",)),
 rule("536-4.1", "536(4.1)", "duty", "the justice", "The justice must endorse the information and any custody remand warrant with the nature of the election, deemed election or non-election and whether either party requested an inquiry. " + DEBT,
      ("The accused falls within subsection 536(2) and elects judge-alone or judge-and-jury, does not elect, or is deemed to have elected under paragraph 565(1)(a).",), deflinks=("CC-2-PROSECUTOR",)),
 rule("536-4.11", "536(4.11)", "duty", "the justice", "The justice must endorse the information and any custody remand warrant to show whether the accused or prosecutor requested an inquiry. " + DEBT,
      ("The accused is before a justice and charged with a section 469 offence punishable by 14 years or more.",), deflinks=("CC-2-PROSECUTOR",)),
 rule("536-4.12", "536(4.12)", "duty", "the justice", "The justice must endorse the information and any custody remand warrant with the nature of the election, deemed election or non-election. " + DEBT,
      ("The accused falls within subsection 536(2.1) and elects judge-alone or judge-and-jury, does not elect, or is deemed to have elected under paragraph 565(1)(a).",)),
 rule("536-4.2", "536(4.2)", "duty", "the justice", "A preliminary inquiry must be held for all persons jointly charged in one information if one or more requests it under subsection (4). " + DEBT,
      ("Two or more persons are jointly charged in one information and at least one makes a subsection (4) request.",), deflinks=("CC-2-PERSON",)),
 rule("536-4.3", "536(4.3)", "duty", "the justice", "If no inquiry is requested under subsection (4), the justice must fix the trial date or the date for appearance in trial court to have the date fixed. " + DEBT,
      ("No request for a preliminary inquiry is made under subsection (4).",)),
 rule("536-5", "536(5)", "power", "a justice having jurisdiction in the province", "Before evidence begins at a preliminary inquiry, any justice with jurisdiction in the province in which the offence is alleged to have been committed has jurisdiction for subsection (4). " + DEBT,
      ("The justice before whom the inquiry is or will be held has not begun taking evidence.",)),
 rule("536.1-1", "536.1(1)", "duty", "the justice of the peace", "The justice of the peace must remand the accused to appear before a judge. " + DEBT,
      ("The accused is before a Nunavut justice of the peace and charged with an indictable offence mentioned in section 553.",)),
 rule("536.1-2", "536.1(2)", "duty", "the judge or justice of the peace", "The judge or justice of the peace must put the accused to the statutory election between judge-alone and judge-and-jury trial; failure to elect is deemed judge-and-jury election, and an inquiry occurs only if the accused or prosecutor requests it. " + DEBT,
      ("The accused is before a Nunavut judge or justice of the peace, charged with an indictable offence punishable by 14 years or more other than an offence mentioned in section 469; the information has been read to the accused.",),
      (edge("deeming", "election for trial by judge and jury", "you are deemed to have elected to be tried by a court composed of a judge and jury"),), deflinks=("CC-2-PROSECUTOR",)),
 rule("536.1-2.1", "536.1(2.1)", "duty", "the judge or justice of the peace", "The judge or justice of the peace must put the accused to the statutory judge-alone or judge-and-jury election; failure to elect is deemed judge-and-jury election. " + DEBT,
      ("The accused is before a Nunavut judge or justice of the peace, charged with an indictable offence other than one punishable by 14 years or more, a section 469 offence not punishable by 14 years or more, or a section 553 offence; the information has been read to the accused.",),
      (edge("deeming", "election for trial by judge and jury", "you are deemed to have elected to be tried by a court composed of a judge and jury"),)),
 rule("536.1-3", "536.1(3)", "duty", "the justice or judge", "On a qualifying request, the justice or judge must hold a preliminary inquiry into the charge, subject to section 577. " + DEBT,
      (NUNAVUT_ELECTION_ELIGIBILITY, "The accused or prosecutor makes the request at that time or within the period set by court rules under section 482 or 482.1, or set by the judge or justice if there are no such rules."),
      (edge("subjectTo", "577", "subject to section 577", "The indictment authority is encoded separately in Jury Indictment Preferral."),), deflinks=("CC-2-PROSECUTOR",)),
 rule("536.1-4", "536.1(4)", "duty", "the justice or judge", "The justice or judge must endorse the information and any custody remand warrant with the nature of the election, deemed election or non-election and whether either party requested an inquiry. " + DEBT,
      ("The accused falls within subsection 536.1(2) and elects judge-alone or judge-and-jury, does not elect, or is deemed to have elected under paragraph 565(1)(a).",), deflinks=("CC-2-PROSECUTOR",)),
 rule("536.1-4.01", "536.1(4.01)", "duty", "the justice or judge (English wording)", "The justice or judge must endorse the information and any custody remand warrant to show whether the accused or prosecutor requested an inquiry. " + DEBT,
      ("The accused is before a Nunavut judge or justice of the peace and charged with a section 469 offence punishable by 14 years or more.",), deflinks=("CC-2-PROSECUTOR",)),
 rule("536.1-4.02", "536.1(4.02)", "duty", "the justice", "The justice must endorse the information and any custody remand warrant with the nature of the election, deemed election or non-election. " + DEBT,
      ("The accused falls within subsection 536.1(2.1) and elects judge-alone or judge-and-jury, does not elect, or is deemed to have elected under paragraph 565(1)(a).",)),
 rule("536.1-4.1", "536.1(4.1)", "duty", "the justice or judge", "A preliminary inquiry must be held for all persons jointly charged in one information if one or more requests it under subsection (3). " + DEBT,
      ("Two or more persons are jointly charged in one information and at least one makes a subsection (3) request.",), deflinks=("CC-2-PERSON",)),
 rule("536.1-4.2", "536.1(4.2)", "duty", "the justice of the peace or judge", "If no inquiry is requested and the accused is before a justice of the peace, the justice of the peace must remand the accused to appear and plead before a judge. If the accused is before a judge and elects trial by a judge without a jury, the judge must call for the plea and, if the accused does not plead guilty, proceed with trial or fix a time for it. If the accused is before a judge and actually or by deeming elects trial by a court composed of a judge and jury, the judge must fix a time for trial. " + DEBT,
      ("No request for a preliminary inquiry is made under subsection (3).",)),
 rule("536.1-5", "536.1(5)", "power", "a justice of the peace having jurisdiction in Nunavut", "Before evidence begins at an inquiry, any Nunavut justice of the peace has jurisdiction for subsection (3). " + DEBT,
      ("The justice of the peace before whom the inquiry is or will be held has not begun taking evidence.",)),
 rule("536.1-6", "536.1(6)", "applicationGate", "the Act", "For criminal proceedings in Nunavut, section 536.1 applies instead of section 536. " + DEBT,
      ("The criminal proceeding is in Nunavut.",),
      (edge("exception", "536", "This section, and not section 536, applies", "Routes Nunavut proceedings away from the provincial pathway."),)),
 rule("536.2", "536.2", "permission", "the accused", "The accused may make an election or re-election about mode of trial by written document without personal appearance. " + DEBT,
      ("The written submission is an election or re-election by the accused in respect of a mode of trial.",)),
]


def lean_str(s): return json.dumps(s, ensure_ascii=False)
def lean_name(rid): return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", rid.replace(".", "_dot_"))
def norm(s): return " ".join(s.split())


def content_segments(node):
    """Return separate operative text runs, excluding interleaved notes."""
    return [norm(" ".join(el.itertext())) for el in node.iter()
            if el.tag.split("}")[-1] in {"Text", "Oath", "Form"}
            and norm(" ".join(el.itertext()))]


def main():
    sources = {lang: load_sections(SOURCE / path / "C-46.xml", set(SCOPE))
               for lang, path in (("en", "eng/acts"), ("fr", "fra/lois"))}
    rules = {r["id"]: r for r in DATA}
    if len(rules) != len(DATA): raise ValueError("Duplicate rule ID")
    provisions = {r["provision"] for r in DATA}
    for r in DATA:
        sn = r["section"]
        for sections, _ in sources.values():
            node = sections[sn]
            for component in re.findall(r"\(([^)]+)\)", r["provision"][len(sn):]):
                node = find_labelled(node, component)
                if node is None: raise ValueError(f"Missing bilingual provision {r['provision']}")
        sections, parents = sources["en"]
        packet = sections[sn]
        for component in re.findall(r"\(([^)]+)\)", r["provision"][len(sn):]):
            packet = find_labelled(packet, component)
        segments = content_segments(packet)
        if not segments: raise ValueError(f"No operative text for {r['provision']}")
        # Anchor one contiguous run. Do not join around paragraph labels.
        r["quote"] = segments[0]
        # Only attach a deeming edge where this provision itself creates
        # the deemed election. Other subsections merely refer to a status
        # created under s. 565(1)(a), which is not an override edge here.
        election_provisions = {"536(2)", "536(2.1)", "536.1(2)", "536.1(2.1)"}
        if r["provision"] in election_provisions:
            oath = next((s for s in segments if "you are deemed" in s.lower()), None)
            if oath is None: raise ValueError(f"Missing election deeming text: {r['provision']}")
            sentence = next((s for s in re.split(r"(?<=[.!?])\s+", oath)
                             if "you are deemed" in s.lower()), None)
            if sentence is None: raise ValueError(f"Missing deeming sentence: {r['provision']}")
            if r["overrides"]:
                r["overrides"][0]["words"] = sentence
            else:
                r["overrides"].append(edge("deeming", "election for trial by judge and jury",
                                           sentence, "Failure to elect is statutorily deemed a judge-and-jury election."))
        for e in r["overrides"]:
            if norm(e["words"]) not in norm(" ".join(packet.itertext())):
                raise ValueError(f"Override quote absent for {r['id']}: {e['words']}")
            e["targetEncoded"] = e["kind"] != "deeming" and e["target"] in provisions
    defs = [provider + ".id" for provider in DEFINITION_PROVIDERS.values()]
    assert all(set(r["defLinks"]) <= DEFINITION_PROVIDERS.keys() for r in DATA)
    lines = ["-- Generated by tools/rules_cc-preliminary-inquiry-jurisdiction.py. Do not edit by hand.",
             "-- Claim #1342; child approved by Steward on 2026-12-17; parent hash stmt-e2cc059e; child scope hash stmt-b7244971.",
             "import CaLaw.Rules.CcAppealsSupremeCourt", "", "set_option maxRecDepth 16384", "",
             f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
             f"def definitionIds : List String := [{', '.join(defs)}]", ""]
    for r in DATA:
        lines += [f"def {lean_name(r['id'])} : Rule :=",
                  f"  {{ id := {lean_str(r['id'])}, provision := {lean_str(r['provision'])},",
                  f"    sectionLabel := {lean_str(r['section'])}, kind := .{r['kind']},",
                  f"    actor := {lean_str(r['actor'])}, statement := {lean_str(r['statement'])},",
                  "    conditions := [" + ", ".join(map(lean_str, r["conditions"])) + "],"]
        edges = ["{ kind := .%s, target := %s, targetEncoded := %s, words := %s, note := %s }" %
                 (e["kind"], lean_str(e["target"]), str(e["targetEncoded"]).lower(), lean_str(e["words"]), lean_str(e["note"])) for e in r["overrides"]]
        lines += ["    overrides := [" + ", ".join(edges) + "],",
                  f"    quote := {lean_str(r['quote'])},",
                  "    defLinks := [" + ", ".join(map(lean_str, r["defLinks"])) + "] }", ""]
    names = ", ".join(lean_name(r["id"]) for r in DATA)
    lines += [f"def sectionLabels : List String := [{', '.join(map(lean_str, SCOPE))}]",
              f"def rules : List Rule := [{names}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
              f"theorem golden_primary_request : rule_CC_535.conditions = [{lean_str(INQUIRY_REQUEST)}] := by decide",
              f"theorem golden_additional_offence : rule_CC_535_OTHER.conditions = [{lean_str(INQUIRY_REQUEST)}, {lean_str(ADDITIONAL_OFFENCE)}] := by decide",
              f"theorem golden_provincial_request_scope : {lean_str(ELECTION_ELIGIBILITY)} ∈ rule_CC_536_4.conditions := by decide",
              f"theorem golden_nunavut_request_scope : {lean_str(NUNAVUT_ELECTION_ELIGIBILITY)} ∈ rule_CC_536_dot_1_3.conditions := by decide",
              "theorem golden_joint_accused : rule_CC_536_4_dot_2.kind = .duty := by decide",
              "theorem golden_nunavut_path : rule_CC_536_dot_1_6.kind = .applicationGate := by decide",
              "", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")
    OUT.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [e for r in DATA for e in r["overrides"]]
    print(f"{BLOCK}: {len(DATA)} rules; {len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved, {sum(not e['targetEncoded'] for e in edges)} marked unencoded); {sum(len(r['defLinks']) for r in DATA)} definition links; {sum(len(r['conditions']) for r in DATA)} prose conditions")
    print("all quote, override-words and section checks pass")

if __name__ == "__main__": main()

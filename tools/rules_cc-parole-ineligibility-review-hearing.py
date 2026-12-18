#!/usr/bin/env python3
# Drafter: original OpenAI Codex GPT-6 Luna and corrective OpenAI Codex GPT-6
# Reader: independent Steward OpenAI Codex GPT-6
"""Check and render Criminal Code ss. 745.62–745.64."""

import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path

from accounting import find_labelled, packet_element

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-parole-ineligibility-review-hearing"
MODULE = "ParoleIneligibilityReviewHearing"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("745.62", "745.63", "745.64")
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
DEFINITION_PROVIDERS = {
    "CC-2-AG": "CaLaw.Rules.FoundationsGeneral.rule_CC_2_AG",
    "CC-2-COURT-OF-APPEAL": "CaLaw.Rules.CcAppealsSupremeCourt.rule_CC_2_COURT_OF_APPEAL",
    "CC-2-VICTIM": "CaLaw.Rules.FoundationsGeneral.rule_CC_2_VICTIM",
}


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), overrides=(), def_links=()):
    flat = provision.replace(".", "-").replace("(", "-").replace(")", "")
    return {"id": "CC-" + flat + suffix,
            "provision": provision, "section": provision.split("(")[0],
            "kind": kind, "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides), "quote": quote,
            "defLinks": list(def_links), "amounts": [], "formula": None}


DATA = [
    rule("745.62(1)", "permission", "the applicant or the Attorney General",
         "The applicant or the Attorney General may appeal to the Court of Appeal from a determination or decision under section 745.61 on a question of law, fact, or mixed law and fact.",
         "The applicant or the Attorney General may appeal to the Court of Appeal from a determination or a decision made under section 745.61 on any question of law or fact or mixed law and fact",
         def_links=("CC-2-AG", "CC-2-COURT-OF-APPEAL")),
    rule("745.62(2)", "duty", "the Court of Appeal",
         "The Court of Appeal must determine the appeal on the documents presented to the Chief Justice or judge who made the determination or decision, any reasons for the determination or decision, and any other documents the Court requires. The English names documents presented to the Chief Justice or judge; the French names documents presented to the judge.",
         "The appeal shall be determined on the basis of the documents presented to the Chief Justice or judge who made the determination or decision, any reasons for the determination or decision and any other documents that the Court of Appeal requires",
         conditions=("An appeal under subsection 745.62(1) is before the Court of Appeal.",),
         def_links=("CC-2-COURT-OF-APPEAL",)),
    rule("745.62(3)", "applicationGate", "the Act",
         "Sections 673 to 696 apply to the appeal with the modifications required by the circumstances.",
         "Sections 673 to 696 apply, with such modifications as the circumstances require"),
    rule("745.63(1)", "duty", "the jury empanelled under subsection 745.61(5)",
         "The jury must consider the applicant's character, conduct while serving the sentence, the offence, victim information provided at sentencing or the hearing, and any other matter the judge considers relevant; it must determine whether the parole-ineligibility period ought to be reduced. In criterion (d), French says 'any other information' from a victim, while English says 'any information'; in (e), English says 'other matters' the judge considers relevant, while French says 'other information' the judge considers useful.",
         "The jury empanelled under subsection 745.61(5) to hear the application shall consider the following criteria and determine whether the applicant’s number of years of imprisonment without eligibility for parole ought to be reduced",
         conditions=("The application is heard by a jury empanelled under subsection 745.61(5).",),
         def_links=("CC-2-VICTIM",)),
    rule("745.63(1.1)", "permission", "the victim",
         "The victim may provide the information described in paragraph 745.63(1)(d) orally or in writing at the victim's discretion, or in another manner the judge considers appropriate.",
         "Information provided by a victim referred to in paragraph (1)(d) may be provided either orally or in writing, at the discretion of the victim, or in any other manner that the judge considers appropriate",
         conditions=("The information is provided by a victim referred to in paragraph 745.63(1)(d).",),
         def_links=("CC-2-VICTIM",)),
    rule("745.63(3)", "permission", "the jury hearing the application",
         "The jury may determine that the applicant's parole-ineligibility period ought to be reduced; that determination must be unanimous.",
         "The jury hearing an application under subsection (1) may determine that the applicant’s number of years of imprisonment without eligibility for parole ought to be reduced. The determination to reduce the number of years must be by unanimous vote",
         conditions=("A determination to reduce the period must be unanimous.",)),
    rule("745.63(4)(a)", "prohibition", "the jury and the applicant",
         "The applicant's parole-ineligibility period is not reduced when the jury determines it ought not to be reduced.",
         "the jury hearing an application under subsection (1) determines that the number of years ought not to be reduced",
         conditions=("The jury determines that the parole-ineligibility period ought not to be reduced.",)),
    rule("745.63(4)(b)", "prohibition", "the jury and the applicant",
         "The applicant's parole-ineligibility period is not reduced when the jury concludes it cannot unanimously determine that it ought to be reduced.",
         "the jury hearing an application under subsection (1) concludes that it cannot unanimously determine that the number of years ought to be reduced",
         conditions=("The jury concludes that it cannot unanimously determine that the period ought to be reduced.",)),
    rule("745.63(4)(c)", "prohibition", "the presiding judge and the applicant",
         "The applicant's parole-ineligibility period is not reduced when, after a reasonable period of jury deliberation, the presiding judge concludes that the jury cannot unanimously determine it ought to be reduced.",
         "the presiding judge, after the jury has deliberated for a reasonable period, concludes that the jury is unable to unanimously determine that the number of years ought to be reduced",
         conditions=("The jury has deliberated for a reasonable period.", "The presiding judge concludes that the jury is unable to unanimously determine that the period ought to be reduced.")),
    rule("745.63(5)(a)", "permission", "the jury",
         "After determining that the period ought to be reduced, the jury may substitute a lesser number of years of parole ineligibility, by a vote of at least two thirds of its members.",
         "substitute a lesser number of years of imprisonment without eligibility for parole than that then applicable",
         conditions=("The jury has determined under subsection 745.63(3) that the period ought to be reduced.", "At least two thirds of the jury members vote for the substitution.")),
    rule("745.63(5)(b)", "permission", "the jury",
         "After determining that the period ought to be reduced, the jury may terminate parole ineligibility, by a vote of at least two thirds of its members.",
         "terminate the ineligibility for parole",
         conditions=("The jury has determined under subsection 745.63(3) that the period ought to be reduced.", "At least two thirds of the jury members vote for termination.")),
    rule("745.63(6)", "permission", "the jury",
         "If the period is not reduced, the jury may set a time at or after which a new subsection 745.6(1) application may be made, no earlier than five years after the subsection (4) determination or conclusion.",
         "set a time, no earlier than five years after the date of the determination or conclusion under subsection (4), at or after which the applicant may make another application under subsection 745.6(1)", suffix="-a",
         conditions=("The parole-ineligibility period was not reduced.", "The time set is no earlier than five years after the subsection (4) determination or conclusion.")),
    rule("745.63(6)", "permission", "the jury",
         "If the period is not reduced, the jury may decide that the applicant may not make another subsection 745.6(1) application.",
         "decide that the applicant may not make another application under that subsection", suffix="-b",
         conditions=("The parole-ineligibility period was not reduced.",)),
    rule("745.63(7)", "duty", "the jury",
         "If the jury makes a decision under subsection (6)(a) or (b), it must do so by a vote of at least two thirds of its members.",
         "The decision of the jury under paragraph (6)(a) or (b) must be made by not less than two thirds of its members",
         conditions=("The jury makes a decision under subsection (6)(a) or (b).",)),
    rule("745.63(8)", "permission", "the applicant",
         "If the parole-ineligibility period was not reduced and the jury neither sets a time for nor bars a further application, the applicant may make another subsection 745.6(1) application no earlier than five years after the subsection (4) determination or conclusion.",
         "If the jury does not set a date on or after which another application may be made or decide that such an application may not be made, the applicant may make another application no earlier than five years after the date of the determination or conclusion under subsection (4)",
         conditions=("The parole-ineligibility period was not reduced.", "The jury did not set a date for a further application and did not decide that a further application may not be made.", "The further application is made no earlier than five years after the subsection (4) determination or conclusion.")),
    rule("745.64(1)", "power", "the appropriate Chief Justice in each province or territory",
         "The appropriate Chief Justice may make rules required for sections 745.6 to 745.63.",
         "may make such rules as are required for the purposes of sections 745.6 to 745.63"),
    rule("745.64(1.1)", "exemption", "the rules made under subsection 745.64(1)",
         "The Statutory Instruments Act does not apply to rules made under subsection (1).",
         "The Statutory Instruments Act does not apply to those rules",
         overrides=({"kind": "exception", "target": "Statutory Instruments Act",
                     "words": "The Statutory Instruments Act does not apply to those rules",
                     "targetEncoded": False,
                     "note": "Expressly excludes these rules from that Act's application."},)),
    rule("745.64(2)", "power", "the appropriate Chief Justice",
         "When designating a judge of the superior court of criminal jurisdiction for a conviction in Yukon, the Northwest Territories, or Nunavut, the appropriate Chief Justice may designate a judge from the Court of Appeal of Yukon, the Northwest Territories or Nunavut, or from the Supreme Court of Yukon or the Northwest Territories or the Nunavut Court of Justice, as the case may be, to make the judicial-screening decision or empanel the hearing jury.",
         "the appropriate Chief Justice may designate the judge from the Court of Appeal of Yukon, the Northwest Territories or Nunavut, or the Supreme Court of Yukon or the Northwest Territories or the Nunavut Court of Justice, as the case may be",
         conditions=("The appropriate Chief Justice is designating a judge of the superior court of criminal jurisdiction.", "The conviction took place in Yukon, the Northwest Territories, or Nunavut.", "The designation is for a judicial screening under subsection 745.61(1) or to empanel a jury under subsection 745.61(5)."),
         def_links=("CC-2-COURT-OF-APPEAL",)),
]

GOLDEN = [("appeal", "CC-745-62-1", "permission"),
          ("unanimous_reduction", "CC-745-63-3", "permission"),
          ("two_thirds_reduction", "CC-745-63-5-a", "permission"),
          ("five_year_fallback", "CC-745-63-8", "permission"),
          ("territorial_designation", "CC-745-64-2", "power")]
GOLDEN_CONDITIONS = [
    ("unanimous_vote", "CC-745-63-3", "A determination to reduce the period must be unanimous."),
    ("no_reduction_without_unanimity", "CC-745-63-4-b", "The jury concludes that it cannot unanimously determine that the period ought to be reduced."),
    ("two_thirds_vote", "CC-745-63-5-a", "At least two thirds of the jury members vote for the substitution."),
    ("judge_declares_inability", "CC-745-63-4-c", "The presiding judge concludes that the jury is unable to unanimously determine that the period ought to be reduced."),
    ("five_year_fallback_condition", "CC-745-63-8", "The further application is made no earlier than five years after the subsection (4) determination or conclusion.")]


def load_sections(path):
    body = ET.parse(path).getroot().find("Body")
    if body is None:
        raise ValueError(f"Missing Body in {path}")
    sections = {s.findtext("Label"): s for s in body.iter("Section") if s.findtext("Label") in SCOPE}
    if set(sections) != set(SCOPE):
        raise ValueError(f"Incomplete scope in {path}: {sorted(sections)}")
    return sections, {child: parent for parent in body.iter() for child in parent}


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def main():
    sources = {lang: load_sections(SOURCE / folder / "C-46.xml")
               for lang, folder in (("en", "eng/acts"), ("fr", "fra/lois"))}
    ids = [r["id"] for r in DATA]
    if len(ids) != len(set(ids)) or {r["section"] for r in DATA} != set(SCOPE):
        raise ValueError("Duplicate IDs or incomplete registry scope")
    for r in DATA:
        for sections, _ in sources.values():
            sec = sections[r["section"]]
            for part in re.findall(r"\(([^()]*)\)", r["provision"][len(r["section"]):]):
                found = find_labelled(sec, part)
                if found is None:
                    # Justice Canada's French paragraph labels use a closing
                    # parenthesis after the letter (for example, "a)").
                    found = find_labelled(sec, part + ")")
                sec = found
                if sec is None:
                    raise ValueError(f"Missing bilingual provision {r['provision']}")
        if any(link not in DEFINITION_PROVIDERS for link in r["defLinks"]):
            raise ValueError(f"Unknown definition link in {r['id']}")
        sections, parents = sources["en"]
        packet = packet_element(sections[r["section"]], parents, r)
        if packet is None or " ".join(r["quote"].split()) not in " ".join(" ".join(packet.itertext()).split()):
            raise ValueError(f"Quote not anchored in {r['provision']}: {r['quote']}")
        packet_text = " ".join(" ".join(packet.itertext()).split())
        for edge in r["overrides"]:
            if " ".join(edge["words"].split()) not in packet_text:
                raise ValueError(f"Override words not anchored in {r['provision']}: {edge['words']}")

    out = ["-- Generated by tools/rules_cc-parole-ineligibility-review-hearing.py.",
           "-- Claim #1472, parent statement hash stmt-eaea42af; Criminal Code ss. 745.62–745.64.",
           "import CaLaw.Rules.CcAppealsSupremeCourt", "", "set_option maxRecDepth 16384", "",
           f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
           "def definitionIds : List String := ["
           + ", ".join(provider + ".id" for provider in DEFINITION_PROVIDERS.values()) + "]", ""]
    for r in DATA:
        out += [f"def {lean_name(r['id'])} : Rule :=",
                f"  {{ id := {lean_str(r['id'])},", f"    provision := {lean_str(r['provision'])},",
                f"    sectionLabel := {lean_str(r['section'])},", f"    kind := .{r['kind']},",
                f"    actor := {lean_str(r['actor'])},", f"    statement := {lean_str(r['statement'])},",
                "    conditions := [" + ", ".join(map(lean_str, r["conditions"])) + "],",
        "    overrides := [" + ", ".join(
            "{ kind := ." + edge["kind"] + ", target := " + lean_str(edge["target"])
            + ", targetEncoded := false, words := " + lean_str(edge["words"])
            + ", note := " + lean_str(edge["note"]) + " }"
            for edge in r["overrides"]) + "],",
                "    quote := " + lean_str(r["quote"]) + ",", "    defLinks := [" + ", ".join(map(lean_str, r["defLinks"])) + "] }", ""]
    out += ["def sectionLabels : List String := [" + ", ".join(map(lean_str, SCOPE)) + "]",
            "def rules : List Rule := [" + ", ".join(lean_name(r["id"]) for r in DATA) + "]", "",
            "theorem ids_unique : idsUnique rules = true := by decide",
            "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
            "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
            "theorem quotes_present : quotesPresent rules = true := by decide",
            "theorem overrides_resolve : overridesResolve rules = true := by decide",
            "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for label, rid, kind in GOLDEN:
        out.append(f"theorem golden_{label} : {lean_name(rid)}.kind = .{kind} := by decide")
    for label, rid, condition in GOLDEN_CONDITIONS:
        out.append(f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_name(rid)}.conditions := by decide")
    out.append("theorem combo_statutory_instruments_exception : edgeExists rules \"CC-745-64-1-1\" \"Statutory Instruments Act\" .exception = true := by decide")
    out += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(out), encoding="utf-8")
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"C-46 {BLOCK}: {len(DATA)} rules; {sum(len(r['conditions']) for r in DATA)} prose conditions; {len(GOLDEN) + len(GOLDEN_CONDITIONS)} golden theorems")
    print("all bilingual section, quote and scope checks pass")


if __name__ == "__main__":
    main()

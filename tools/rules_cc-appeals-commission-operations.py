#!/usr/bin/env python3
"""Check and render the active C-46 ss. 696.8–696.87 operations rules."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-appeals-commission-operations"
MODULE = "CcAppealsCommissionOperations"
NAMESPACE = f"CaLaw.Rules.{MODULE}"
SCOPE = ("696.8", "696.81", "696.82", "696.83", "696.84", "696.85", "696.86", "696.87")
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
PROVIDER = "CcAppealsCommissionEstablishment"
FOUNDATIONS = "FoundationsGeneral"
APPEALS_DEFS = "CcAppealsSupremeCourt"
COMMISSION = "CC-696.7-COMMISSION"
APPLICANT = "CC-696.7-APPLICANT"
MINISTER = "CC-696.7-MINISTER"
ATTORNEY_GENERAL = "CC-2-AG"
VICTIM = "CC-2-VICTIM"
COURT_OF_APPEAL = "CC-2-COURT-OF-APPEAL"


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(),
         overrides=(), definitions=()):
    section = provision.partition("(")[0]
    return {
        "id": f"CC-{provision.replace('(', '-').replace(')', '')}{suffix}",
        "provision": provision,
        # `section` is consumed by accounting.py; `sectionLabel` mirrors the
        # CaLaw.Rules.Rule field and is rendered to the Lean record.
        "section": section,
        "sectionLabel": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "defLinks": list(definitions),
        "amounts": [],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


# Drafted before the rules: these cases check distinct operations duties,
# the policy power/duty distinction, support scope, and reporting timing.
DATA = [
    rule("696.8", "duty", "the Commission",
         "The Commission must ensure that applicants and potential applicants can readily communicate with it from anywhere in Canada. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure.",
         "The Commission must ensure that applicants and potential applicants are able to communicate readily with the Commission from any place in Canada",
         definitions=(COMMISSION, APPLICANT)),
    rule("696.81", "duty", "the Commission",
         "The Commission must publish information about its mandate on its website and provide the public, including potential applicants, information about its mandate and miscarriages of justice.",
         "The Commission must publish information about its mandate on its website and must provide the public, including potential applicants, with information about its mandate and about miscarriages of justice",
         definitions=(COMMISSION,)),
    rule("696.82(1)", "duty", "the Commission",
         "The Commission must carry out its mandate transparently.",
         "The Commission must carry out its mandate in a transparent manner",
         definitions=(COMMISSION,)),
    rule("696.82(2)", "duty", "the Commission",
         "The Commission must publish its decisions on its website in a manner that protects confidential information and is not likely to interfere with the proper administration of justice in a matter it directs to a court for a new trial or hearing or refers to a court of appeal for a hearing and determination.",
         "The Commission must publish its decisions on its website in a manner that (a) protects confidential information; and (b) is not likely to interfere with the proper administration of justice in relation to a matter that the Commission directs to a court for a new trial or hearing or a matter that the Commission refers to a court of appeal for a hearing and determination.",
         conditions=("The manner protects confidential information.",
                     "The manner is not likely to interfere with the proper administration of justice in relation to a matter the Commission directs to a court for a new trial or hearing or refers to a court of appeal for a hearing and determination."),
         definitions=(COMMISSION, COURT_OF_APPEAL)),
    rule("696.83(1)", "power", "the Commission",
         "The Commission may adopt policies generally to carry out its work and manage its affairs, including policies about its procedures and practices.",
         "The Commission may adopt policies generally for the carrying out of its work and the management of its affairs, including policies respecting its procedures and practices",
         definitions=(COMMISSION,)),
    rule("696.83(2)", "duty", "the Commission",
         "The Commission must adopt policies respecting applications; each review-process stage; applications made on behalf of persons; notices and other information to applicants, representatives, attorneys general and other interested persons including victims; and Commission meetings.",
         "The Commission must adopt policies respecting (a) the making of applications; (b) each stage of the review process; (c) applications that are made on behalf of persons; (d) the provision of notices and other information to applicants, to their representatives, to attorneys general and to other interested persons, including victims; and (e) meetings of the Commission.",
         conditions=("The policies address each subject listed in paragraphs 696.83(2)(a) to (e).",),
         definitions=(COMMISSION, APPLICANT, ATTORNEY_GENERAL, VICTIM)),
    rule("696.83(3)", "duty", "the Commission",
         "The Commission must publish its policies on its website.",
         "The Commission must publish its policies on its website",
         definitions=(COMMISSION,)),
    rule("696.83(4)", "exemption", "policies adopted by the Commission",
         "The Statutory Instruments Act does not apply to policies adopted by the Commission. The Act is not encoded here.",
         "The Statutory Instruments Act does not apply to policies adopted by the Commission",
         overrides=(edge("exception", "Statutory Instruments Act", "does not apply",
                         "The named external Act is outside this slice."),),
         definitions=(COMMISSION,)),
    rule("696.84(1)(a)", "power", "the Commission",
         "In carrying out its mandate, the Commission may direct employees to give applicants and potential applicants general information and guidance about applications and each stage of the review process. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure.",
         "direct employees to provide applicants and potential applicants with general information and guidance on applications and each stage of the review process",
         conditions=("The direction is given in carrying out the Commission's mandate.",),
         definitions=(COMMISSION, APPLICANT)),
    rule("696.84(1)(a.1)", "power", "the Commission",
         "In carrying out its mandate, the Commission may direct employees to notify the Correctional Service of Canada and the Parole Board of Canada of the importance of ensuring applicants and potential applicants do not face barriers to or exclusion from programs, services or conditional-release processes because they applied for miscarriage-of-justice review. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure.",
         "direct employees to notify the Correctional Service of Canada and the Parole Board of Canada of the importance of ensuring that applicants and potential applicants do not experience barriers to or exclusion from programs, services or conditional release processes as a result of making an application for a review on the grounds of a miscarriage of justice",
         conditions=("The direction is given in carrying out the Commission's mandate.",),
         definitions=(COMMISSION, APPLICANT)),
    rule("696.84(1)(b)", "power", "the Commission",
         "In carrying out its mandate, the Commission may enter into contracts in its own name.",
         "enter into contracts in its own name",
         conditions=("The contract is entered into in carrying out the Commission's mandate.",),
         definitions=(COMMISSION,)),
    rule("696.84(1)(c)", "power", "the Commission",
         "In carrying out its mandate, the Commission may provide supports to applicants in need, including by contracting with service providers to provide those supports.",
         "provide supports to applicants in need, including by entering into contracts with service providers for the provision of those supports",
         conditions=("The support is provided in carrying out the Commission's mandate.",
                     "The support is for an applicant in need."),
         definitions=(COMMISSION, APPLICANT)),
    rule("696.84(1)(d)", "power", "the Commission",
         "In carrying out its mandate, the Commission may contract with persons whose technical or specialized knowledge assists the Commission's work.",
         "enter into contracts with persons who have technical or specialized knowledge to assist in the Commission’s work",
         conditions=("The contract is entered into in carrying out the Commission's mandate.",),
         definitions=(COMMISSION,)),
    rule("696.84(2)(a)", "definition", "the Act",
         "For paragraph 696.84(1)(c), supports to applicants in need include directing them to community services for persons in need or helping them access those services.",
         "directing them to services in their communities for persons in need or helping them access those services",
         definitions=(APPLICANT,)),
    rule("696.84(2)(b)", "definition", "the Act",
         "For paragraph 696.84(1)(c), supports to applicants in need include translation and interpretation services.",
         "providing them with translation and interpretation services",
         definitions=(APPLICANT,)),
    rule("696.84(2)(c)", "definition", "the Act",
         "For paragraph 696.84(1)(c), supports to applicants in need include assisting applicants without means with necessities such as food and housing.",
         "assisting them, if they are without means, in relation to necessities such as food and housing",
         conditions=("The applicant is without means.",), definitions=(APPLICANT,)),
    rule("696.84(2)(d)", "definition", "the Act",
         "For paragraph 696.84(1)(c), supports to applicants in need include assisting applicants without means to obtain legal assistance for making an application or providing a written response to an investigation report prepared by the Commission.",
         "assisting them, if they are without means, in obtaining legal assistance in relation to making an application or providing a written response to an investigation report prepared by the Commission",
         conditions=("The applicant is without means.",), definitions=(APPLICANT, COMMISSION)),
    rule("696.85", "duty", "the Commission and its employees",
         "The Commission and its employees must follow established procedures and practices for secure handling, storage, transportation and transmission of information or documents, including applicable Treasury Board policy or directive requirements.",
         "The Commission and its employees must follow established procedures and practices, including any requirement found in a Treasury Board policy or directive, for the secure handling, storage, transportation and transmission of information or documents",
         definitions=(COMMISSION,)),
    rule("696.86", "duty", "not identified in the provision (passive appointment requirement)",
         "Employees necessary for the proper conduct of the Commission's work are to be appointed in accordance with the Public Service Employment Act; the provision does not identify the appointing actor. That Act is not encoded here.",
         "The employees necessary for the proper conduct of the work of the Commission are to be appointed in accordance with the Public Service Employment Act",
         definitions=(COMMISSION,)),
    rule("696.87(1)", "duty", "the Chief Commissioner",
         "Within five months after each fiscal year ends, the Chief Commissioner must submit to the Minister a report for that fiscal year stating the number of applications received; applicant statistics disaggregated, to the extent possible, by gender identity, age, race, ethnic origin, language, disability, income and other identity factors considered in gender-based analysis; investigations started and completed; matters directed to courts for new trials or hearings; matters referred to courts of appeal; applications dismissed; outcomes of directed and referred matters; average time from application receipt to final decision; applicants in need receiving supports; amounts paid to support service providers, disaggregated by support type to the extent possible; and other activity information the Chief Commissioner considers relevant.",
         "(1) The Chief Commissioner must, within five months after the end of each fiscal year, submit to the Minister a report that contains the following information for that fiscal year: (a) the number of applications received; (b) statistics on applicants that, to the extent possible, are disaggregated by gender identity, age, race, ethnic origin, language, disability, income and any other identity factor that is considered in the course of a gender-based analysis; (c) the number of investigations started and the number of investigations completed; (d) the number of matters that the Commission directed to courts for new trials or hearings; (e) the number of matters that the Commission referred to courts of appeal for hearings and determinations; (f) the number of applications dismissed; (g) the outcomes of matters that the Commission directed to courts for new trials or hearings; (h) the outcomes of matters that the Commission referred to courts of appeal for hearings and determinations; (i) the average length of time between the receipt of an application and the Commission’s final decision; (j) the number of applicants in need who received supports; (k) the amounts paid to service providers under paragraph 696.84(1)(c), disaggregated, to the extent possible, by the nature of the supports provided by the service providers; and (l) any other information on the Commission’s activities that the Chief Commissioner considers relevant.",
         definitions=(MINISTER, APPLICANT, COURT_OF_APPEAL)),
    rule("696.87(2)", "duty", "the Minister",
         "The Minister must cause the report to be laid before each House of Parliament on one of its first 30 sitting days after the day on which the Minister received the report.",
         "The Minister must cause the report to be laid before each House of Parliament on any of the first 30 days on which that House is sitting after the day on which the report is received",
         conditions=("The Minister has received the report.",),
         definitions=(MINISTER,)),
    rule("696.87(3)", "duty", "the Commission",
         "After the annual report has been tabled, the Commission must publish it on its website.",
         "The Commission must publish the annual report on its website after it has been tabled",
         conditions=("The annual report has been tabled.",), definitions=(COMMISSION,)),
]

GOLDEN = [
    ("golden_accessibility_duty",
     '(rule_CC_696_8.kind == .duty && rule_CC_696_8.actor == "the Commission" && rule_CC_696_8.statement == "The Commission must ensure that applicants and potential applicants can readily communicate with it from anywhere in Canada. The linked Criminal Code s. 696.7 definition applies to applicants in an application already made; potential applicants are not defined in the encoded closure.") = true'),
    ("golden_policy_power_and_mandatory_subjects",
     '(rule_CC_696_83_1.kind == .power && rule_CC_696_83_2.kind == .duty && rule_CC_696_83_2.conditions.length == 1) = true'),
    ("golden_support_without_means_limits",
     '(rule_CC_696_84_2_a.kind == .definition && rule_CC_696_84_2_c.conditions == ["The applicant is without means."] && rule_CC_696_84_2_d.conditions == ["The applicant is without means."]) = true'),
    ("golden_annual_report_deadlines",
     '(rule_CC_696_87_1.conditions.isEmpty && rule_CC_696_87_2.conditions == ["The Minister has received the report."] && rule_CC_696_87_1.kind == .duty && rule_CC_696_87_2.statement == "The Minister must cause the report to be laid before each House of Parliament on one of its first 30 sitting days after the day on which the Minister received the report.") = true'),
]

COMBINATIONS = (
    ("CC-696.83-4", "Statutory Instruments Act", "exception"),
)


def lean_str(value):
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_id(identifier):
    return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", identifier)


def text_of(element):
    parts = []

    def walk(node):
        if node.tag.rsplit("}", 1)[-1] == "MarginalNote":
            return
        if node.text:
            parts.append(node.text)
        for child in node:
            if child.tag.rsplit("}", 1)[-1] == "Label":
                parts.extend((" ", child.text or "", " "))
            else:
                walk(child)
            if child.tail:
                parts.append(child.tail)

    walk(element)
    return " ".join("".join(parts).split())


def load_body(path):
    root = ElementTree.parse(path).getroot()
    body = {section.findtext("Label"): section for section in root.findall("Body/Section")
            if section.findtext("Label") in SCOPE}
    if set(body) != set(SCOPE):
        raise ValueError(f"Incomplete active scope in {path}")
    for label, section in body.items():
        if section.get("{http://justice.gc.ca/lims}inforce-start-date") != "2025-03-06":
            raise ValueError(f"Unexpected in-force start for Body {label} in {path}")
    return body


def render(local_definitions, provider_ids):
    lines = ["-- Generated by tools/rules_cc-appeals-commission-operations.py. Do not edit by hand.",
             "-- Claim #1479, statement hash stmt-e0f39e28. Criminal Code ss. 696.8–696.87.",
             "import CaLaw.Rules", f"import CaLaw.Rules.{PROVIDER}",
             f"import CaLaw.Rules.{FOUNDATIONS}", f"import CaLaw.Rules.{APPEALS_DEFS}",
             "", "set_option maxRecDepth 16384",
             "set_option maxHeartbeats 0", "", f"namespace {NAMESPACE}", "", "open CaLaw.Rules", "",
             f"def sectionLabels : List String := [{', '.join(map(lean_str, SCOPE))}]", "",
             "def definitionIds : List String := [" + ", ".join(map(lean_str, sorted(local_definitions))) +
             f"] ++ {PROVIDER}.definitionIds ++ {FOUNDATIONS}.definitionIds ++ {APPEALS_DEFS}.definitionIds", ""]
    names = []
    for item in DATA:
        name = lean_id(item["id"])
        names.append(name)
        edges = ["{ kind := ." + e["kind"] + ", target := " + lean_str(e["target"]) +
                 ", targetEncoded := " + str(e["targetEncoded"]).lower() + ", words := " +
                 lean_str(e["words"]) + ", note := " + lean_str(e["note"]) + " }"
                 for e in item["overrides"]]
        lines.extend([f"def {name} : Rule :=", "  { " + f"id := {lean_str(item['id'])},",
                      f"    provision := {lean_str(item['provision'])},",
                      f"    sectionLabel := {lean_str(item['sectionLabel'])},",
                      f"    kind := .{item['kind']},", f"    actor := {lean_str(item['actor'])},",
                      f"    statement := {lean_str(item['statement'])},",
                      "    conditions := [" + ", ".join(map(lean_str, item["conditions"])) + "],",
                      "    overrides := [" + ", ".join(edges) + "],",
                      f"    quote := {lean_str(item['quote'])},", "    formula := none,", "    amounts := [],",
                      "    defLinks := [" + ", ".join(map(lean_str, item["defLinks"])) + "] }", ""])
    lines.extend([f"def rules : List Rule := [{', '.join(names)}]", "",
                  "theorem ids_unique : idsUnique rules = true := by decide",
                  "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
                  "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
                  "theorem quotes_present : quotesPresent rules = true := by decide",
                  "theorem overrides_resolve : overridesResolve rules = true := by decide",
                  "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""])
    for index, (rid, target, kind) in enumerate(COMBINATIONS, 1):
        lines.append(f"theorem combo_{index} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide")
    lines.append("")
    for name, expression in GOLDEN:
        lines.extend([f"theorem {name} : {expression} := by decide", ""])
    lines.extend([f"end {NAMESPACE}", ""])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    sources = [load_body(SOURCE / path) for path in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["sectionLabel"] for item in DATA} != set(SCOPE):
        raise ValueError("Rules must cover every section in the approved registry scope")
    if len({item["id"] for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule id")
    provisions = {item["provision"] for item in DATA}
    local_definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    provider_records = json.loads((ROOT / "results/cc-appeals-commission-establishment-rules.json").read_text())
    foundation_records = json.loads((ROOT / "results/cc-foundations-general-rules.json").read_text())
    appeals_records = json.loads((ROOT / "results/cc-appeals-supreme-court-rules.json").read_text())
    provider_ids = {item["id"] for item in provider_records + foundation_records + appeals_records
                    if item["kind"] == "definition"}
    for item in DATA:
        designations = re.findall(r"\(([^()]+)\)", item["provision"][len(item["sectionLabel"]):])
        matches = []
        for source in sources:
            node = source[item["sectionLabel"]]
            for designation in designations:
                node = find_labelled(node, designation)
                if node is None:
                    raise ValueError(f"Missing bilingual designation {item['provision']}")
            matches.append(node)
        english = text_of(matches[0])
        if item["quote"] not in english:
            raise ValueError(f"Quote missing from English source provision: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in english:
                raise ValueError(f"Override words missing from English source provision: {item['id']}")
            override["targetEncoded"] = override["kind"] != "deeming" and override["target"] in provisions
        if set(item["defLinks"]) - (local_definitions | provider_ids):
            raise ValueError(f"Unresolved definition link: {item['id']}")
    render(local_definitions, provider_ids)
    EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [e for item in DATA for e in item["overrides"]]
    print(f"C-46 {BLOCK}: {len(DATA)} rules ({sum(x['kind'] == 'definition' for x in DATA)} definitions); "
          f"{len(edges)} override edges ({sum(x['targetEncoded'] for x in edges)} internal); "
          f"{sum(len(x['defLinks']) for x in DATA)} definition links; "
          f"{sum(len(x['conditions']) for x in DATA)} prose conditions; 0 formulas; "
          f"{len(COMBINATIONS)} combination theorems; {len(GOLDEN)} golden cases")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

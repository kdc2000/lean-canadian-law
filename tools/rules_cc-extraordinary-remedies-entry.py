#!/usr/bin/env python3
"""Check and render Criminal Code ss. 774–776, split child of claim #1403."""

import json
import re
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path

from accounting import find_labelled, packet_element


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-extraordinary-remedies-entry"
MODULE = "ExtraordinaryRemediesEntry"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("774", "774.1", "775", "776")
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), overrides=()):
    return {
        "id": "CC-" + provision.replace("(", "-").replace(")", "") + suffix,
        "provision": provision,
        "section": provision.split("(")[0],
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "defLinks": [],
        "amounts": [],
        "formula": None,
    }


COURT = "the judge or court having jurisdiction"
CERTIORARI_COURT = "the judge or court considering certiorari removal"
INQUIRY = (
    "A proceeding to which Part XXVI applies has been instituted before a competent judge or court.",
    "The proceeding was brought by or in respect of a person in custody because they are charged with or convicted of an offence.",
    "The proceeding seeks a determination of the legality of the person's imprisonment.",
)
UNFINISHED_APPEAL = "An appeal of the conviction or order sought to be removed by certiorari was taken, regardless of whether it reached a conclusion."
AVAILABILITY = "An appeal might have been taken from the conviction or order sought to be removed by certiorari."
ACT_PRIORITY = "Despite any other provision of this Act"

DATA = [
    rule(
        "774", "definition", "the Act",
        "Part XXVI applies to proceedings in criminal matters by way of certiorari, habeas corpus, mandamus, procedendo and prohibition.",
        "This Part applies to proceedings in criminal matters",
        conditions=("The proceeding is in a criminal matter and uses one of the five listed routes.",),
    ),
    rule(
        "774.1", "duty", "the person to whom the habeas corpus proceeding relates",
        "The person within the statutory trigger must appear in court in person despite any other Criminal Code provision. English refers to the subject of a writ, and French to the person for whom an application for a writ has been made. An application without an issued writ is reserved.",
        "the person who is the subject of a writ of habeas corpus must appear in court in person",
        conditions=(
            "The person is the subject of a writ of habeas corpus within the English wording and a person in respect of whom an application for that writ was submitted within the French wording. Cases turning on the different triggers are reserved.",
        ),
        overrides=({
            "kind": "notwithstanding",
            "target": "any other provision of this Act",
            "words": ACT_PRIORITY,
            "note": "Gives this appearance duty priority over contrary provisions of the Criminal Code.",
        },),
    ),
    rule(
        "775", "power", COURT,
        "In exercising the combined interim power under section 775, the competent judge or court may order the person's further detention without determining the legality of the imprisonment and issue the accompanying direction recorded in CC-775-DIRECTION.",
        "without determining the question, make an order for the further detention of that person",
        suffix="-DETENTION",
        conditions=INQUIRY,
    ),
    rule(
        "775", "power", COURT,
        "In the exercise of the court's power under this section without determining legality of imprisonment, the judge or court may direct the judge, justice or provincial court judge under whose warrant the person is in custody, or any other judge, justice or provincial court judge, to take proceedings, hear evidence or otherwise act as, in the directing judge's or court's opinion, will best further the ends of justice.",
        "will best further the ends of justice",
        suffix="-DIRECTION",
        conditions=(
            *INQUIRY,
            "The direction accompanies exercise of the interim detention power without deciding legality of the imprisonment.",
            "The recipient is the judge, justice or provincial court judge under whose warrant the person is in custody, or another judge, justice or provincial court judge.",
            "The directing judge or court considers that the directed proceeding, evidence or act will best further the ends of justice.",
        ),
    ),
    rule(
        "776(a)", "prohibition", CERTIORARI_COURT,
        "The conviction or order cannot be removed by certiorari if an appeal was taken, whether or not it reached a conclusion.",
        "where an appeal was taken, whether or not the appeal has been carried to a conclusion",
        conditions=(UNFINISHED_APPEAL,),
    ),
    rule(
        "776(b)", "prohibition", CERTIORARI_COURT,
        "The conviction or order cannot be removed by certiorari when the defendant appeared and pleaded, the merits were tried, an appeal might have been taken and the defendant did not appeal.",
        "where the defendant appeared and pleaded and the merits were tried",
        conditions=("The defendant appeared and pleaded.", "The merits were tried.", AVAILABILITY, "The defendant did not appeal that conviction or order."),
    ),
]

TYPED_CONDITIONS = {
    "CC-774": "partScope",
    "CC-775-DETENTION": "furtherDetention",
    "CC-775-DIRECTION": "judicialDirection",
    "CC-776-a": "priorAppeal",
    "CC-776-b": "availableAppealNotTaken",
}

COMBINATIONS = [
    ("CC-774.1", "any other provision of this Act", "notwithstanding"),
]

GOLDEN_KINDS = [
    ("part_scope", "CC-774", "definition"),
    ("in_person", "CC-774.1", "duty"),
    ("further_detention", "CC-775-DETENTION", "power"),
    ("judicial_direction", "CC-775-DIRECTION", "power"),
    ("prior_appeal", "CC-776-a", "prohibition"),
    ("available_appeal_not_taken", "CC-776-b", "prohibition"),
]

GOLDEN_CONDITIONS = [
    ("unfinished_appeal", "CC-776-a", "An appeal of the conviction or order sought to be removed by certiorari was taken, regardless of whether it reached a conclusion."),
    ("possible_appeal", "CC-776-b", "An appeal might have been taken from the conviction or order sought to be removed by certiorari."),
    ("trial_of_merits", "CC-776-b", "The merits were tried."),
]


def load_operating_sections(xml_path):
    body = ET.parse(xml_path).getroot().find("Body")
    if body is None:
        raise ValueError(f"Missing operative Criminal Code Body in {xml_path}")
    sections = {}
    for section in body.iter("Section"):
        label = section.findtext("Label")
        if label not in SCOPE:
            continue
        if label in sections or section.get("in-force") == "no":
            raise ValueError(f"Duplicate or inactive Body section {label} in {xml_path}")
        sections[label] = section
    if set(sections) != set(SCOPE):
        raise ValueError(f"Incomplete operative scope in {xml_path}: {list(sections)}")
    parents = {child: parent for parent in body.iter() for child in parent}
    return sections, parents


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def words(value):
    return " ".join(value.split())


LEAN_LIFT_CASES = """
private def applies (r : Rule) (c : ExtraordinaryRemedyCase) : Bool :=
  (r.extraordinaryRemedyCond.map (ExtraordinaryRemedyCond.eval c)).getD false

private def inquiry : ExtraordinaryRemedyCase :=
  { route := some .habeasCorpus, criminalMatter := true
    institutedBeforeCompetentCourt := true, broughtByOrForDetainee := true
    custodyBecauseCharged := true, seeksReviewOfImprisonment := true }

example : applies rule_CC_774 inquiry = true := by decide
example : applies rule_CC_774 { inquiry with route := none } = false := by decide
example : applies rule_CC_774 { inquiry with criminalMatter := false } = false := by decide
example : rule_CC_774_dot_1.extraordinaryRemedyCond = none := by decide
example : applies rule_CC_775_DETENTION inquiry = true := by decide
example : applies rule_CC_775_DETENTION
    { inquiry with custodyBecauseCharged := false, custodyBecauseConvicted := true } = true := by decide
example : applies rule_CC_775_DETENTION
    { inquiry with custodyBecauseCharged := false } = false := by decide
example : applies rule_CC_775_DETENTION
    { inquiry with institutedBeforeCompetentCourt := false } = false := by decide
example : applies rule_CC_775_DETENTION
    { inquiry with broughtByOrForDetainee := false } = false := by decide
example : applies rule_CC_775_DETENTION
    { inquiry with seeksReviewOfImprisonment := false } = false := by decide
example : applies rule_CC_775_DETENTION
    { inquiry with legalityDetermined := true } = false := by decide

private def direction :=
  { inquiry with
    interimDetentionOrdered := true
    recipientIsJudgeOrJustice := true
    courtConsidersDirectionFurthersJustice := true }

example : applies rule_CC_775_DIRECTION direction = true := by decide
example : applies rule_CC_775_DIRECTION
    { direction with interimDetentionOrdered := false } = false := by decide
example : applies rule_CC_775_DIRECTION
    { direction with recipientIsJudgeOrJustice := false } = false := by decide
example : applies rule_CC_775_DIRECTION
    { direction with courtConsidersDirectionFurthersJustice := false } = false := by decide

private def certiorari : ExtraordinaryRemedyCase :=
  { route := some .certiorari, criminalMatter := true, defendantAppeared := true, defendantPleaded := true
    meritsTried := true, appealAvailable := true }

example : applies rule_CC_776_a { certiorari with appealTaken := true } = true := by decide
example : applies rule_CC_776_a certiorari = false := by decide
example : applies rule_CC_776_a
    { certiorari with criminalMatter := false, appealTaken := true } = false := by decide
example : applies rule_CC_776_b certiorari = true := by decide
example : applies rule_CC_776_b { certiorari with criminalMatter := false } = false := by decide
example : applies rule_CC_776_b { certiorari with appealTaken := true } = false := by decide
example : applies rule_CC_776_b { certiorari with defendantAppeared := false } = false := by decide
example : applies rule_CC_776_b { certiorari with defendantPleaded := false } = false := by decide
example : applies rule_CC_776_b { certiorari with meritsTried := false } = false := by decide
example : applies rule_CC_776_b { certiorari with appealAvailable := false } = false := by decide
example : applies rule_CC_776_b { certiorari with route := some .mandamus } = false := by decide
"""


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Retained claim #1403, stmt-18be3d27. Criminal Code ss. 774–776.",
        "import CaLaw.Rules",
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
        f"def definitionIds : List String := [{', '.join(map(lean_str, sorted(definitions)))}]",
        "",
    ]
    for item in rules:
        lines.append(f"def {lean_name(item['id'])} : Rule :=")
        lines.append(f"  {{ id := {lean_str(item['id'])},")
        lines.append(f"    provision := {lean_str(item['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(item['section'])},")
        lines.append(f"    kind := .{item['kind']},")
        for field in ("actor", "statement"):
            lines.append(f"    {field} := {lean_str(item[field])},")
        conditions = ", ".join(map(lean_str, item["conditions"]))
        lines.append(f"    conditions := [{conditions}],")
        if predicate := item.get("extraordinaryRemedyCond"):
            lines.append(f"    extraordinaryRemedyCond := some .{predicate},")
        edges = []
        for override in item["overrides"]:
            encoded = str(override["targetEncoded"]).lower()
            edges.append(
                f"{{ kind := .{override['kind']}, target := {lean_str(override['target'])}, "
                f"targetEncoded := {encoded}, words := {lean_str(override['words'])}, "
                f"note := {lean_str(override['note'])} }}"
            )
        lines.append(f"    overrides := [{', '.join(edges)}],")
        lines.append(f"    quote := {lean_str(item['quote'])},")
        links = ", ".join(map(lean_str, item["defLinks"]))
        lines.extend([f"    defLinks := [{links}] }}", ""])
    names = ", ".join(lean_name(item["id"]) for item in rules)
    lines.extend([
        f"def sectionLabels : List String := [{', '.join(map(lean_str, SCOPE))}]",
        f"def rules : List Rule := [{names}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])
    for i, (rule_id, target, kind) in enumerate(COMBINATIONS, 1):
        lines.append(
            f"theorem combo_{i} : edgeExists rules {lean_str(rule_id)} "
            f"{lean_str(target)} .{kind} = true := by decide"
        )
    for label, rule_id, kind in GOLDEN_KINDS:
        lines.append(f"theorem golden_{label} : {lean_name(rule_id)}.kind = .{kind} := by decide")
    for label, rule_id, condition in GOLDEN_CONDITIONS:
        lines.append(
            f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_name(rule_id)}.conditions := by decide"
        )
    lines.extend(LEAN_LIFT_CASES.strip().splitlines())
    lines.extend(["", f"end CaLaw.Rules.{MODULE}", ""])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    sources = {
        lang: load_operating_sections(SOURCE / folder / "C-46.xml")
        for lang, folder in (("en", "eng/acts"), ("fr", "fra/lois"))
    }
    rules = {item["id"]: item for item in DATA}
    if len(rules) != len(DATA) or len({lean_name(rid) for rid in rules}) != len(DATA):
        raise ValueError("Duplicate rule or Lean name")
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Rules do not cover the approved section labels")
    definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    for item in DATA:
        section = item["section"]
        subsections = re.findall(r"\(([\w.]+)\)", item["provision"][len(section):])
        for sections, _ in sources.values():
            element = sections[section]
            for component in subsections:
                element = find_labelled(element, component)
                if element is None:
                    raise ValueError(f"Missing bilingual provision: {item['provision']}")
        sections, parents = sources["en"]
        packet = packet_element(sections[section], parents, item)
        if packet is None:
            raise ValueError(f"No provision text for {item['id']}")
        text = words(" ".join(packet.itertext()))
        if words(item["quote"]) not in text:
            raise ValueError(f"Quote missing from {item['id']}: {item['quote']}")
        for override in item["overrides"]:
            if words(override["words"]) not in text:
                raise ValueError(f"Override words missing from {item['id']}: {override['words']}")
            override["targetEncoded"] = (
                override["kind"] != "deeming"
                and any(other is not item and other["provision"] == override["target"] for other in DATA)
            )
        if set(item["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition link: {item['id']}")
    for rid, target, kind in COMBINATIONS:
        if not any(o["target"] == target and o["kind"] == kind for o in rules[rid]["overrides"]):
            raise ValueError(f"Missing golden edge: {rid} -> {target}")
    for name, rid, kind in GOLDEN_KINDS:
        if rules[rid]["kind"] != kind:
            raise ValueError(f"Wrong golden kind: {name}")
    for name, rid, condition in GOLDEN_CONDITIONS:
        if condition not in rules[rid]["conditions"]:
            raise ValueError(f"Missing golden condition: {name}")
    for rule_id, predicate in TYPED_CONDITIONS.items():
        rules[rule_id]["extraordinaryRemedyCond"] = predicate
    render(DATA, definitions)
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [o for item in DATA for o in item["overrides"]]
    resolved = sum(o["targetEncoded"] for o in edges)
    kinds = Counter(item["kind"] for item in DATA)
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(kinds.items()))}; "
          f"{len(edges)} edges ({resolved} resolved, {len(edges)-resolved} marked unencoded); "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combinations; {len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS)} golden theorems")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

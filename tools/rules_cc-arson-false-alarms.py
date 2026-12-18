#!/usr/bin/env python3
"""Check and render operative Criminal Code ss. 433–437 (claim #1471)."""

import json
import re
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path

from accounting import find_labelled, packet_element


ROOT = Path(__file__).resolve().parents[1]


BLOCK = "cc-arson-false-alarms"
MODULE = "CcArsonFalseAlarms"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("433", "434", "434.1", "435", "436", "436.1", "437")
SOURCE_DATES = (
    "2003-01-01", "2003-01-01", "2003-01-01", "2003-01-01",
    "2003-01-01", "2019-09-19", "2003-01-01",
)
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"

PERSON = "CC-2-PERSON"
BODILY_HARM = "CC-2-BH"
PROPERTY = "CC-428"
WILFULNESS = "CC-429-1"
EXTERNAL_DEFINITIONS = {
    "cc-appeals-supreme-court": {PERSON},
    "cc-assaults": {BODILY_HARM},
    "cc-mischief-general": {PROPERTY, WILFULNESS},
}


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), overrides=(), definitions=()):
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
        "defLinks": list(definitions),
        "amounts": [],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


PERSON_ACTOR = "every person"
GUILT_COURT = "the court deciding the charge"
SENTENCING_COURT = "the sentencing court"
DAMAGE_AND_FAULT = "The person intentionally or recklessly causes damage to property by fire or explosion."
OCCUPATION_KNOWLEDGE = "The person knows the property is inhabited or occupied or is reckless about that fact."
BODILY_HARM_RESULT = "The fire or explosion causes bodily harm to another person."
NOT_WHOLLY_OWNED = "The person does not wholly own the property."
OWNS_IN_WHOLE_OR_PART = "The person owns the property, in whole or in part."
SERIOUS_THREAT = "The event seriously threatens another person’s health, safety or property in the shared case."
FRAUDULENT_INTENT = "The person intends to defraud another person."
QUALIFYING_POLICY = "The person was the holder or a named beneficiary of a fire insurance policy relating to the property identified in the charge."
MARKED_DEPARTURE = "The person markedly departs from the care a reasonably prudent person would use to prevent or control the spread of fires or prevent explosions."
NEGLIGENCE_RESULT = "The event causes bodily harm to another person or property damage."
SPECIFIED_POSSESSION = "The person possesses an incendiary material, incendiary device or explosive substance within section 436.1."
SPECIFIC_PURPOSE = "The person's purpose is to commit an offence under sections 433 to 436 within the shared scope."
NO_REASONABLE_CAUSE = "The person acts without reasonable cause."


def summary(provision, offence):
    return rule(
        provision, "penalty", SENTENCING_COURT,
        f"The offence under {offence} may be prosecuted on summary conviction. The general summary penalty provision applies where appropriate.",
        "an offence punishable on summary conviction",
        conditions=(f"The person is convicted summarily of the offence under {offence}.",),
    )


DATA = [
    rule(
        "433(a)", "prohibition", PERSON_ACTOR,
        "Intentionally or recklessly causing damage by fire or explosion to property is an offence where the actor knows it is inhabited or occupied or is reckless about whether it is inhabited or occupied. Ownership is immaterial to this branch.",
        "the person knows that or is reckless with respect to whether the property is inhabited or occupied",
        conditions=(DAMAGE_AND_FAULT, OCCUPATION_KNOWLEDGE),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "433(b)", "prohibition", PERSON_ACTOR,
        "Intentionally or recklessly causing damage by fire or explosion to property is an offence where that event causes bodily harm to another person. Ownership is immaterial to this branch.",
        "the fire or explosion causes bodily harm to another person",
        conditions=(DAMAGE_AND_FAULT, BODILY_HARM_RESULT),
        definitions=(PERSON, PROPERTY, BODILY_HARM),
    ),
    rule(
        "433", "penalty", SENTENCING_COURT,
        "The section 433 offence under either paragraph is indictable and punishable by life imprisonment as the maximum.",
        "is guilty of an indictable offence and liable to imprisonment for life",
        conditions=("The person is convicted of the section 433 offence.",),
    ),
    rule(
        "434", "prohibition", PERSON_ACTOR,
        "Intentionally or recklessly causing damage by fire or explosion to property the person does not wholly own constitutes an offence.",
        "property that is not wholly owned by that person",
        suffix="-OFFENCE",
        conditions=(DAMAGE_AND_FAULT, NOT_WHOLLY_OWNED),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "434", "penalty", SENTENCING_COURT,
        "The section 434 offence is indictable and punishable by imprisonment up to fourteen years.",
        "an indictable offence and liable to imprisonment for a term not exceeding fourteen years",
        suffix="-PENALTY",
        conditions=("The person is convicted of the section 434 offence.",),
    ),
    rule(
        "434.1", "prohibition", PERSON_ACTOR,
        "Intentionally or recklessly causing damage by fire or explosion to property the person owns in whole or in part constitutes an offence where the event seriously threatens another person’s health, safety or property. English uses the serious-threat wording for all three interests. French describes a grave threat to health or safety and a serious risk to property. A case turning on that wording difference is reserved.",
        "seriously threatens the health, safety or property of another person",
        suffix="-OFFENCE",
        conditions=(DAMAGE_AND_FAULT, OWNS_IN_WHOLE_OR_PART, SERIOUS_THREAT),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "434.1", "penalty", SENTENCING_COURT,
        "The section 434.1 offence is indictable and punishable by imprisonment up to fourteen years.",
        "an indictable offence and liable to imprisonment for a term not exceeding fourteen years",
        suffix="-PENALTY",
        conditions=("The person is convicted of the section 434.1 offence.",),
    ),
    rule(
        "435(1)", "prohibition", PERSON_ACTOR,
        "Causing damage by fire or explosion to property with intent to defraud another person constitutes an offence regardless of the actor’s whole or partial ownership of the property.",
        "with intent to defraud any other person",
        conditions=("The person causes damage to property by fire or explosion.", FRAUDULENT_INTENT),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "435(1)(a)", "penalty", SENTENCING_COURT,
        "On indictment, the subsection 435(1) offence is punishable by imprisonment up to ten years.",
        "liable to imprisonment for a term of not more than 10 years",
        conditions=("The person is convicted on indictment of the subsection 435(1) offence.",),
    ),
    summary("435(1)(b)", "subsection 435(1)"),
    rule(
        "435(2)", "permission", GUILT_COURT,
        "When deciding a subsection (1) charge, the court may infer intent to defraud from the person’s status as holder or named beneficiary of a fire insurance policy relating to the property at issue.",
        "is a fact from which intent to defraud may be inferred by the court",
        conditions=("The person is charged under subsection 435(1).", QUALIFYING_POLICY),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "436(1)", "prohibition", "the whole or partial owner or controller of the property in the shared case",
        "A whole or partial owner or controller of property commits the offence if a marked departure from the specified reasonably prudent standard causes or contributes to a fire or explosion in that property and the event causes bodily harm to another person or property damage. English names a controller and ‘is a cause’. French uses ‘responsable’ and ‘contribue à provoquer’. A case turning on the status or causal wording remains reserved.",
        "as a result of a marked departure from the standard of care",
        conditions=(
            "The person owns the property in whole or in part or controls it in the shared case.",
            MARKED_DEPARTURE,
            "As a result of that departure, the person is a cause of a fire or explosion in that property in the shared case.",
            NEGLIGENCE_RESULT,
        ),
        definitions=(PERSON, PROPERTY, BODILY_HARM),
    ),
    rule(
        "436(1)(a)", "penalty", SENTENCING_COURT,
        "On indictment, the subsection 436(1) offence is punishable by imprisonment up to five years.",
        "liable to imprisonment for a term of not more than five years",
        conditions=("The person is convicted on indictment of the subsection 436(1) offence.",),
    ),
    summary("436(1)(b)", "subsection 436(1)"),
    rule(
        "436(2)", "permission", GUILT_COURT,
        "On a subsection (1) charge, the court may infer the statutory marked departure from a failure to comply with a law respecting prevention or control of fires or explosions in that property. French expressly also names limiting consequences. A case turning on a mitigation-only law is reserved.",
        "a fact from which a marked departure from the standard of care referred to in that subsection may be inferred by the court",
        conditions=(
            "The person is charged under subsection 436(1).",
            "The person did not comply with a law governing prevention or control of fires or explosions in the property in the shared case.",
        ),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "436.1", "prohibition", PERSON_ACTOR,
        "Possessing an incendiary material, incendiary device or explosive substance constitutes an offence when the purpose is to commit an offence under sections 433 to 436. Explosive substance is defined in section 2. English refers to an offence and French to an ‘acte criminel’. The shared case covers a qualifying target that can proceed by indictment. A case turning on classification or prosecution mode is reserved, including the separate relevance of paragraph 34(1)(a) of the Interpretation Act.",
        "for the purpose of committing an offence under any of sections 433 to 436",
        conditions=(SPECIFIED_POSSESSION, SPECIFIC_PURPOSE),
        definitions=(PERSON,),
    ),
    rule(
        "436.1(a)", "penalty", SENTENCING_COURT,
        "On indictment, the section 436.1 offence is punishable by imprisonment up to five years.",
        "liable to imprisonment for a term of not more than five years",
        conditions=("The person is convicted on indictment of the section 436.1 offence.",),
    ),
    summary("436.1(b)", "section 436.1"),
    rule(
        "437", "prohibition", PERSON_ACTOR,
        "Wilfully making or circulating a fire alarm, or causing one to be made or circulated, constitutes an offence when done without reasonable cause. The provision covers an alarm made or circulated in any manner.",
        "makes or circulates or causes to be made or circulated an alarm of fire",
        conditions=("The person wilfully makes or circulates, or causes to be made or circulated, a fire alarm.", NO_REASONABLE_CAUSE),
        definitions=(PERSON, WILFULNESS),
    ),
    rule(
        "437(a)", "penalty", SENTENCING_COURT,
        "On indictment, the section 437 offence is punishable by imprisonment up to two years.",
        "liable to imprisonment for a term not exceeding two years",
        conditions=("The person is convicted on indictment of the section 437 offence.",),
    ),
    summary("437(b)", "section 437"),
]

COMBINATIONS = []

GOLDEN_KINDS = [
    ("occupation_route", "CC-433-a", "prohibition"),
    ("harm_route", "CC-433-b", "prohibition"),
    ("policy_inference", "CC-435-2", "permission"),
    ("law_inference", "CC-436-2", "permission"),
    ("purpose_possession", "CC-436.1", "prohibition"),
    ("alarm_offence", "CC-437", "prohibition"),
]

GOLDEN_CONDITIONS = [
    ("occupied_knowledge", "CC-433-a", OCCUPATION_KNOWLEDGE),
    ("other_person_harm", "CC-433-b", BODILY_HARM_RESULT),
    ("not_wholly_owned", "CC-434-OFFENCE", NOT_WHOLLY_OWNED),
    ("partly_owned", "CC-434.1-OFFENCE", OWNS_IN_WHOLE_OR_PART),
    ("serious_threat", "CC-434.1-OFFENCE", SERIOUS_THREAT),
    ("fraudulent_intent", "CC-435-1", FRAUDULENT_INTENT),
    ("named_insurance_status", "CC-435-2", QUALIFYING_POLICY),
    ("marked_departure", "CC-436-1", MARKED_DEPARTURE),
    ("negligence_result", "CC-436-1", NEGLIGENCE_RESULT),
    ("specific_target_purpose", "CC-436.1", SPECIFIC_PURPOSE),
    ("reasonable_cause_gate", "CC-437", NO_REASONABLE_CAUSE),
]

def load_operating_sections(xml_path):
    root = ET.parse(xml_path).getroot()
    body = root.find("Body")
    if body is None or root.get("{http://justice.gc.ca/lims}pit-date") != "2026-07-18":
        raise ValueError(f"Missing operative Criminal Code Body or wrong source pin in {xml_path}")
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
    dates = dict(zip(SCOPE, SOURCE_DATES, strict=True))
    for label, date in dates.items():
        if sections[label].get("{http://justice.gc.ca/lims}inforce-start-date") != date:
            raise ValueError(f"Incorrect source version for section {label} in {xml_path}")
    date_key = "{http://justice.gc.ca/lims}inforce-start-date"
    for label in ("435", "436"):
        changed = find_labelled(sections[label], "1")
        evidence = find_labelled(sections[label], "2")
        if changed is None or changed.get(date_key) != "2019-09-19":
            raise ValueError(f"Incorrect subsection {label}(1) date in {xml_path}")
        if evidence is None or evidence.get(date_key) != "2003-01-01":
            raise ValueError(f"Incorrect subsection {label}(2) edition in {xml_path}")
    parents = {child: parent for parent in body.iter() for child in parent}
    return sections, parents


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def words(value):
    return " ".join(value.split())


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim Claim #1471, parent stmt-671411fd. Criminal Code ss. 433–437.",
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
    for block, links in EXTERNAL_DEFINITIONS.items():
        export = json.loads((ROOT / "results" / f"{block}-rules.json").read_text(encoding="utf-8"))
        existing = {entry["id"] for entry in export if entry["kind"] == "definition"}
        if not links <= existing:
            raise ValueError(f"Missing external definitions in {block}: {sorted(links - existing)}")
        definitions.update(links)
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

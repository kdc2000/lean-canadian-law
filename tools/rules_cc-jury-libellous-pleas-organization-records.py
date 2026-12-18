#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 611–625.1 for claim #1577."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-libellous-pleas-organization-records"
MODULE = "CcJuryLibellousPleasOrganizationRecords"
SCOPE = ("611", "612", "613", "620", "621", "622", "623", "624", "625", "625.1")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
INDICTMENT = "CC-2-IND"
COUNT = "CC-2-COUNT"
ORGANIZATION = "CC-2-ORGANIZATION"
PROSECUTOR = "CC-2-PROSECUTOR"
CLERK = "CC-2-CLERK"
COUNSEL = "CC-2-COUNSEL"
PROVINCIAL_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
LIBEL = "CC-298-1"
PUBLICATION = "CC-299"
JURY_DEFINITIONS = "CcJuryQualificationsEmpanelling"
PROVIDERS = (JURY_DEFINITIONS, "CcAppealsSupremeCourt", "DefamatoryLibel")
EXTERNAL = {
    "cc-jury-qualifications-empanelling-rules.json": {
        identifier: f"{JURY_DEFINITIONS}.rule_{identifier.replace('-', '_')}.id"
        for identifier in (INDICTMENT, COUNT, ORGANIZATION, PROSECUTOR, CLERK, COUNSEL)
    },
    "cc-appeals-supreme-court-rules.json": {
        PROVINCIAL_JUDGE: "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id",
    },
    "cc-defamatory-libel-rules.json": {
        LIBEL: "DefamatoryLibel.rule_CC_298_1.id",
        PUBLICATION: "DefamatoryLibel.rule_CC_299.id",
    },
}

JUSTIFICATION = "A plea of justification under section 611 is made."
ORG_INDICTED = "An indictment is filed against the organization."
NOTICE = "The document is a notice of indictment under subsection 621(1)."
ENTERED = "A not-guilty plea is entered under section 622 by order of the judge."
TRIAL_TRIGGER = ("The organization appears and pleads to the indictment, or a not-guilty plea "
                 "has been entered by court order under section 622.")


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(),
         overrides=(), definitions=(), amounts=()):
    designation = provision.replace("(", "-").replace(")", "")
    identifier = f"CC-{designation}-{limb}" if limb else f"CC-{designation}"
    return {
        "id": identifier,
        "provision": provision,
        "section": provision.partition("(")[0],
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "defLinks": list(definitions),
        "amounts": list(amounts),
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule("611(1)", "permission", "the accused",
         "An accused charged with publishing a defamatory libel may plead both that the published defamatory matter was true and that it was for the public benefit for it to be published in the manner and at the time it was published.",
         "may plead that the defamatory matter published by him was true",
         conditions=("The accused is charged with publishing a defamatory libel.",),
         definitions=(LIBEL, PUBLICATION)),
    rule("611(2)", "permission", "the accused pleading justification",
         "A subsection (1) plea may justify the defamatory matter in any sense specified in the count or the sense it bears without specification.",
         "may justify the defamatory matter in any sense in which it is specified in the count",
         conditions=(JUSTIFICATION,), definitions=(LIBEL, COUNT)),
    rule("611(2)", "permission", "the accused pleading justification",
         "Separate pleas may justify the matter separately in each sense and may be pleaded separately to each count, as if two libels were charged in separate counts.",
         "separate pleas justifying the defamatory matter in each sense may be pleaded separately to each count",
         limb="SEPARATE-SENSES", conditions=(JUSTIFICATION,),
         overrides=(edge("deeming", "separate pleas justifying separately pleaded senses",
                         "as if two libels had been charged in separate counts",
                         "Separate justifications are treated as if two libels had been charged in separate counts."),),
         definitions=(LIBEL, COUNT)),
    rule("611(3)", "duty", "the accused pleading justification",
         "The justification plea must be in writing within the Code section 2 meaning.",
         "shall be in writing", conditions=(JUSTIFICATION,)),
    rule("611(3)", "duty", "the accused pleading justification",
         "The justification plea must state the particular facts supporting the allegation that publication was for the public good.",
         "shall set out the particular facts", limb="FACTS", conditions=(JUSTIFICATION,)),
    rule("611(4)", "permission", "the prosecutor",
         "The prosecutor may deny generally the truth of the section 611 plea in the reply.",
         "may in his reply deny generally the truth of a plea",
         conditions=(JUSTIFICATION,), definitions=(PROSECUTOR,)),
    rule("612(1)", "prohibition", "the trier considering the alleged libel",
         "The truth of the matters charged in the alleged libel may not be examined in the absence of a section 611 plea of justification, except in the case of a charge of publishing the libel knowing it was false.",
         "The truth of the matters charged in an alleged libel shall not be inquired into",
         conditions=("There is no plea of justification under section 611.",
                     "The accused is not charged with publishing the libel knowing it was false."),
         definitions=(LIBEL, PUBLICATION)),
    rule("612(1)", "permission", "the accused relying on evidence of truth",
         "Evidence of truth may be given to negate the allegation of knowledge of falsity where the accused is charged with publishing the libel knowing it was false. This exception reaches the absence of a justification plea.",
         "evidence of the truth may be given to negative the allegation",
         limb="KNOWLEDGE",
         conditions=("The accused is charged with publishing the libel knowing it was false.",
                     "The evidence addresses the allegation that the accused knew the libel was false."),
         overrides=(edge("exception", "612(1)", "unless the accused is charged with publishing the libel knowing it to be false",
                         "Exception to the no-justification truth-inquiry bar in the same subsection."),),
         definitions=(LIBEL, PUBLICATION)),
    rule("612(2)", "permission", "the accused",
         "The accused may plead not guilty in addition to a plea under section 611.",
         "The accused may, in addition to a plea that is made under section 611, plead not guilty",
         conditions=(JUSTIFICATION,)),
    rule("612(2)", "duty", "the trier hearing both pleas",
         "The section 611 plea and the not-guilty plea must be examined together when both are made.",
         "the pleas shall be inquired into together", limb="JOINT-HEARING",
         conditions=(JUSTIFICATION, "The accused also pleads not guilty.")),
    rule("612(3)", "power", "the sentencing court",
         "In pronouncing sentence the court may consider whether a plea of justification aggravates or mitigates the accused's guilt.",
         "may, in pronouncing sentence, consider whether the guilt of the accused is aggravated or mitigated by the plea",
         conditions=("A plea of justification was made.", "The accused was convicted.")),
    rule("613", "permission", "the accused",
         "A ground of defence for which the Criminal Code provides no special plea may be relied on under a plea of not guilty.",
         "Any ground of defence for which a special plea is not provided by this Act may be relied on under the plea of not guilty",
         conditions=("The Criminal Code supplies no special plea for this ground of defence.",
                     "The accused relies on the ground under a plea of not guilty.")),
    rule("620", "duty", "the organization",
         "An organization against which an indictment is filed must appear and plead by counsel or agent.",
         "Every organization against which an indictment is filed shall appear and plead by counsel or agent",
         conditions=(ORG_INDICTED,), definitions=(ORGANIZATION, INDICTMENT, COUNSEL)),
    rule("621(1)", "power", "the clerk of the court or the prosecutor",
         "The clerk of the court or the prosecutor may cause notice of the indictment to be served on the indicted organization.",
         "cause a notice of the indictment to be served on the organization",
         conditions=(ORG_INDICTED,), definitions=(CLERK, PROSECUTOR, ORGANIZATION, INDICTMENT)),
    rule("621(2)", "duty", "the authority responsible for the subsection 621(1) notice",
         "The notice must set out the nature and purport of the indictment.",
         "shall set out the nature and purport of the indictment",
         conditions=(NOTICE,), definitions=(CLERK, PROSECUTOR, INDICTMENT)),
    rule("621(2)", "duty", "the authority responsible for the subsection 621(1) notice",
         "The notice must advise that the court will enter a not-guilty plea for the accused and the trial will proceed as if the organization appeared and pleaded unless both requirements are met. The organization must appear on the date in the notice or the alternative date fixed under subsection 548(2.1), and it must enter a plea.",
         "unless the organization appears on the date set out in the notice or the date fixed under subsection 548(2.1), and enters a plea",
         limb="WARNING", conditions=(NOTICE,), definitions=(CLERK, PROSECUTOR, ORGANIZATION, INDICTMENT)),
    rule("622", "power", "the presiding judge",
         "On proof of service, the presiding judge may order the clerk to enter a not-guilty plea on behalf of the organization. English requires default of appearance in accordance with the notice. French states failure to comply with the notice more generally.",
         "the presiding judge may, on proof of service of the notice, order the clerk of the court to enter a plea of not guilty on behalf of the organization",
         conditions=("Service of the section 621 notice is proved.",
                     "English: the organization does not appear in accordance with the notice. French: it does not comply with the notice."),
         definitions=(CLERK, ORGANIZATION)),
    rule("622", "definition", "the Act",
         "A not-guilty plea entered under section 622 has the same force and effect as if the organization had appeared by its counsel or agent and pleaded not guilty.",
         "the plea has the same force and effect as if the organization had appeared by its counsel or agent and pleaded that plea",
         limb="EFFECT", conditions=(ENTERED,),
         overrides=(edge("deeming", "the court-ordered not-guilty plea",
                         "the plea has the same force and effect as if the organization had appeared by its counsel or agent and pleaded that plea",
                         "Equal legal effect without a factual finding of appearance."),),
         definitions=(ORGANIZATION, COUNSEL)),
    rule("623", "duty", "the court",
         "The court must proceed with trial of the indictment if the organization appears and pleads to it or the not-guilty plea is entered by court order under section 622.",
         "the court shall proceed with the trial of the indictment",
         conditions=(TRIAL_TRIGGER,), definitions=(ORGANIZATION, INDICTMENT)),
    rule("623", "applicationGate", "the sentencing court",
         "Section 735 applies if the organization is convicted in the section 623 proceeding.",
         "where the organization is convicted, section 735 applies",
         limb="SENTENCING", conditions=(TRIAL_TRIGGER, "The organization is convicted."),
         definitions=(ORGANIZATION, INDICTMENT)),
    rule("624(1)", "permission", "the person making up the record",
         "To make up the record of conviction or acquittal on an indictment, copying the indictment and the plea pleaded is sufficient without a formal caption or heading.",
         "to copy the indictment and the plea that was pleaded, without a formal caption or heading",
         conditions=("The record concerns conviction or acquittal on an indictment.",), definitions=(INDICTMENT,)),
    rule("624(2)", "duty", "the court",
         "The court must keep a record of every arraignment and the proceedings subsequent to arraignment.",
         "The court shall keep a record of every arraignment and of proceedings subsequent to arraignment"),
    rule("625", "duty", "the authority preparing the formal record",
         "Draw up the necessary formal record in the form the indictment had after amendment, without referring to the fact of amendment.",
         "the record shall be drawn up in the form in which the indictment remained after the amendment",
         conditions=("The proceeding requires a formal record.", "The indictment was amended."), definitions=(INDICTMENT,)),
    rule("625.1(1)", "power", "the court or a judge of that court, or the judge, provincial court judge or justice before whom proceedings will be held",
         "Subject to subsection (2), the applicable forum may order a conference to be held before the proceedings and chaired by the court, judge, provincial court judge or justice within the Code section 2 meaning, as applicable. It considers matters better decided before the proceedings to promote a fair and expeditious hearing, and similar matters, and arranges decisions. English names the prosecutor and the accused or defence counsel as participants. French refers to the parties or their counsel.",
         "Subject to subsection (2), on application by the prosecutor or the accused or on its own motion",
         conditions=("The prosecutor or accused applies, or the authority acts on its own motion.",
                     "The designated authority is the court before which the proceedings will be held, a judge of that court, or the judge, provincial court judge or justice before whom the proceedings will be held."),
         overrides=(edge("subjectTo", "625.1(2)", "Subject to subsection (2)",
                         "The jury-case duty in subsection (2) has priority."),),
         definitions=(PROSECUTOR, COUNSEL, PROVINCIAL_JUDGE)),
    rule("625.1(2)", "duty", "a judge of the court before which the accused is to be tried",
         "Before a jury trial the judge must order a conference presided over by a judge of that court, held in accordance with rules under sections 482 and 482.1, to consider matters that would promote a fair and expeditious trial. English names the prosecutor and the accused or defence counsel as participants. French refers to the parties or their counsel.",
         "a judge of the court before which the accused is to be tried shall, before the trial, order that a conference",
         conditions=("The case is to be tried with a jury.",), definitions=(PROSECUTOR, COUNSEL)),
]

COMBINATIONS = (
    ("CC-611-2-SEPARATE-SENSES", "separate pleas justifying separately pleaded senses", "deeming"),
    ("CC-612-1-KNOWLEDGE", "612(1)", "exception"),
    ("CC-622-EFFECT", "the court-ordered not-guilty plea", "deeming"),
    ("CC-625.1-1", "625.1(2)", "subjectTo"),
)
GOLDEN = {
    "CC-611-1": "permission",
    "CC-611-3-FACTS": "duty",
    "CC-612-1": "prohibition",
    "CC-612-1-KNOWLEDGE": "permission",
    "CC-612-2-JOINT-HEARING": "duty",
    "CC-612-3": "power",
    "CC-613": "permission",
    "CC-621-2-WARNING": "duty",
    "CC-622": "power",
    "CC-622-EFFECT": "definition",
    "CC-623-SENTENCING": "applicationGate",
    "CC-624-2": "duty",
    "CC-625": "duty",
    "CC-625.1-1": "power",
    "CC-625.1-2": "duty",
}


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_id(value):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value)


def lean_strings(values):
    return "[" + ", ".join(map(lean_str, values)) + "]"


def text_of(element):
    return " ".join("".join(element.itertext()).split())


def provision_node(source, provision):
    section = provision.partition("(")[0]
    node = source[section]
    for subdivision in re.findall(r"\(([a-zA-Z0-9.]+)\)", provision[len(section):]):
        child = find_labelled(node, subdivision)
        if child is None:
            raise ValueError(f"Missing official designation {provision}")
        node = child
    return node


def load_body(path):
    statute = ElementTree.parse(path).getroot()
    rows = {label: [section for section in statute.findall("Body/Section") if section.findtext("Label") == label]
            for label in SCOPE}
    if any(len(nodes) != 1 for nodes in rows.values()):
        raise ValueError(f"Expected exactly one Body entry per scoped label in {path}")
    for schedule in statute.findall("Schedule"):
        overlap = {section.findtext("Label") for section in schedule.findall(".//Section")} & set(SCOPE)
        # The Related Provisions schedule reproduces s. 613 of a different Act.
        # The target Criminal Code s. 613 is the Body provision.
        if overlap and (schedule.get("id"), overlap) != ("RelatedProvs", {"613"}):
            raise ValueError(f"Unexpected parallel section labels {overlap} in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    if any(node.find("Text/Repealed") is not None for node in body.values()):
        raise ValueError(f"Unexpected section repeal in {path}")
    marker_label = "614 to 619" if path.parent.name == "acts" else "614 à 619"
    markers = [section for section in statute.findall("Body/Section") if section.findtext("Label") == marker_label]
    if len(markers) != 1 or markers[0].find("Text/Repealed") is None:
        raise ValueError(f"Missing grouped repeal marker {marker_label} in {path}")
    for label in ("620", "621", "622", "623"):
        if body[label].get(LIMS + "inforce-start-date") != "2004-03-31":
            raise ValueError(f"Unexpected organization provision source interval for {label} in {path}")
    return body


def check():
    sources = [load_body(SOURCE / source) for source in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Incomplete operative scope")
    if len({lean_id(item["id"]) for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule identifier")
    provisions = {item["provision"] for item in DATA}
    available = {item["id"] for item in DATA if item["kind"] == "definition"}
    for export, links in EXTERNAL.items():
        records = json.loads((ROOT / "results" / export).read_text(encoding="utf-8"))
        if not links.keys() <= {item["id"] for item in records if item["kind"] == "definition"}:
            raise ValueError(f"Missing linked definition in {export}")
        available.update(links)
    for item in DATA:
        english, french = [provision_node(source, item["provision"]) for source in sources]
        if not text_of(french):
            raise ValueError(f"Missing French text for {item['id']}")
        operative = text_of(english)
        if item["quote"] not in operative:
            raise ValueError(f"Quote missing from its active English provision: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in operative:
                raise ValueError(f"Override words missing from active English provision: {item['id']}")
            override["targetEncoded"] = override["kind"] != "deeming" and override["target"] in provisions
        if set(item["defLinks"]) - available:
            raise ValueError(f"Unresolved definition link for {item['id']}")


def render():
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Criminal Code Part XX ss. 611–625.1. Claim #1577, statement hash stmt-7a29a4b2.",
        "import CaLaw.Rules",
        *(f"import CaLaw.Rules.{provider}" for provider in PROVIDERS),
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
    ]
    for item in DATA:
        lines.extend([
            f"def {lean_id(item['id'])} : Rule :=",
            f"  {{ id := {lean_str(item['id'])},",
            f"    provision := {lean_str(item['provision'])},",
            f"    sectionLabel := {lean_str(item['section'])},",
            f"    kind := .{item['kind']},",
            f"    actor := {lean_str(item['actor'])},",
            f"    statement := {lean_str(item['statement'])},",
            f"    conditions := {lean_strings(item['conditions'])},",
        ])
        edges = [
            f"{{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
            f"targetEncoded := {str(edge['targetEncoded']).lower()}, words := {lean_str(edge['words'])}, "
            f"note := {lean_str(edge['note'])} }}"
            for edge in item["overrides"]
        ]
        amounts = ", ".join(
            f"({lean_str(label)}, ⟨{numerator}, {denominator}⟩)"
            for label, numerator, denominator in item["amounts"]
        )
        lines.extend([
            f"    amounts := [{amounts}],",
            f"    overrides := [{', '.join(edges)}],",
            f"    quote := {lean_str(item['quote'])},",
            f"    defLinks := {lean_strings(item['defLinks'])} }}",
            "",
        ])
    local_names = [lean_id(item["id"]) for item in DATA if item["kind"] == "definition"]
    imported_names = [name for refs in EXTERNAL.values() for name in refs.values()]
    names = ", ".join([*(f"{name}.id" for name in local_names), *imported_names])
    lines.extend([
        f"def sectionLabels : List String := {lean_strings(SCOPE)}",
        f"def definitionIds : List String := [{names}]",
        f"def rules : List Rule := [{', '.join(lean_id(item['id']) for item in DATA)}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])

    for index, (rid, target, kind) in enumerate(COMBINATIONS, 1):
        lines.append(f"theorem combo_{index} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide")
    for rid, kind in GOLDEN.items():
        name = lean_id(rid)
        lines.append(f"theorem golden_{name} : {name}.kind = .{kind} := by decide")



    lines.extend([
        "",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    check()
    render()
    EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [override for item in DATA for override in item["overrides"]]
    kinds = dict(sorted(Counter(item["kind"] for item in DATA).items()))
    print(f"C-46 {BLOCK}: {len(DATA)} rules {kinds}; {len(edges)} edges with "
          f"{sum(override['targetEncoded'] for override in edges)} internal; "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combination and {len(GOLDEN)} Lean golden checks")
    print("all bilingual designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

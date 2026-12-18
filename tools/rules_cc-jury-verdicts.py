#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 660–663 for claim #1571."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-verdicts"
MODULE = "CcJuryVerdicts"
SCOPE = ("660", "661", "662", "663")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
def linked(module, ids):
    return {rid: module + ".rule_" + rid.replace("-", "_") + ".id" for rid in ids}


EXTERNAL = {
    "f6-rules.json": {"CC-2-IND": '"CC-2-IND"'},
    "cc-parties-defences-rules.json": linked("PartiesDefences", ("CC-24-1",)),
    "cc-murder-manslaughter-rules.json": linked("MurderManslaughter", ("CC-229-a-i", "CC-229-a-ii", "CC-229-b", "CC-229-c", "CC-231-1", "CC-231-7", "CC-233", "CC-234")),
}
PROVIDERS = ("PartiesDefences", "MurderManslaughter")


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


ATTEMPT = ("CC-24-1",)
INDICTMENT = ("CC-2-IND",)
DEGREES = ("CC-231-1", "CC-231-7")
HOMICIDE = ("CC-233", "CC-234")
MURDER_DEFINITION = ("CC-229-a-i", "CC-229-a-ii", "CC-229-b", "CC-229-c")
JURY = "the jury"
ACCUSED = "the accused"
JUDGE = "the judge presiding at the trial"
FULL_PROVED = ("The charge is an attempt to commit an offence.",
               "The evidence establishes commission of the complete offence.")
INCLUDED = ("The count charges an offence that includes another offence by the creating enactment or as charged in the count.",)
MURDER = ("The count charges murder.", "The evidence does not prove murder.",
          "The evidence proves manslaughter or infanticide.")
DIRECTION = "discharges the jury from giving a verdict and directs that the accused be indicted for the complete offence"

DATA = [
    rule("660", "permission", ACCUSED, "The accused may be convicted of the attempt.",
         "the accused may be convicted of the attempt",
         conditions=("The evidence does not prove complete commission of the charged offence.",
                     "The evidence establishes an attempt to commit that offence."), definitions=ATTEMPT),
    rule("661(1)", "prohibition", ACCUSED, "Proof of the complete offence on an attempt charge does not entitle the accused to acquittal.",
         "the accused is not entitled to be acquitted", limb="ACQUIT", conditions=FULL_PROVED, definitions=ATTEMPT),
    rule("661(1)", "permission", JURY, "The jury may convict of the attempt unless the presiding judge discharges it from giving a verdict and directs a fresh indictment for the complete offence.",
         "the jury may convict him of the attempt", limb="VERDICT",
         conditions=(*FULL_PROVED, "The presiding judge has not both discharged the jury from giving a verdict and directed that the accused be indicted for the complete offence."),
         definitions=ATTEMPT),
    rule("661(1)", "power", JUDGE, "The presiding judge may in their discretion discharge the jury from giving a verdict and direct that the accused be indicted for the complete offence.",
         "in his discretion, " + DIRECTION, limb="DIRECT", conditions=FULL_PROVED, definitions=(*ATTEMPT, *INDICTMENT)),
    rule("661(2)", "prohibition", "the prosecution", "A conviction under section 661 bars a second trial for the offence the accused was charged with attempting.",
         "is not liable to be tried again for the offence that he was charged with attempting to commit",
         conditions=("The accused has been convicted under this section.",), definitions=ATTEMPT),
    rule("662(1)", "definition", "the court", "A count in an indictment is divisible.",
         "A count in an indictment is divisible", definitions=INDICTMENT),
    rule("662(1)(a)", "permission", ACCUSED, "The accused may be convicted of the proved included offence, whether punishable by indictment or on summary conviction, despite failure to prove the whole charged offence.",
         "of an offence so included that is proved, notwithstanding that the whole offence that is charged is not proved",
         conditions=(*INCLUDED, "The included offence is proved."),
         overrides=(edge("notwithstanding", "proof of the whole offence that is charged",
                         "notwithstanding that the whole offence that is charged is not proved",
                         "The included-offence verdict does not depend on proof of the full charge."),),
         definitions=INDICTMENT),
    rule("662(1)(b)", "permission", ACCUSED, "The accused may be convicted of an attempt to commit the included offence, whether punishable by indictment or on summary conviction.",
         "of an attempt to commit an offence so included",
         conditions=(*INCLUDED, "An attempt to commit the included offence is proved."), definitions=(*INDICTMENT, *ATTEMPT)),
    rule("662(2)", "permission", JURY, "The jury may acquit of first degree murder and find guilt of second degree murder or attempted second degree murder, according to the evidence.",
         "the jury may find the accused not guilty of first degree murder but guilty of second degree murder or an attempt to commit second degree murder, as the case may be",
         conditions=("The count charges first degree murder.", "The evidence does not prove first degree murder.",
                     "The evidence proves second degree murder or an attempt to commit it."),
         overrides=(edge("forGreaterCertainty", "662(1)", "For greater certainty and without limiting the generality of subsection (1)"),),
         definitions=(*MURDER_DEFINITION, *DEGREES, *ATTEMPT)),
    rule("662(3)", "permission", JURY, "Subject to subsection (4), the jury may acquit of murder and find guilt of manslaughter or infanticide.",
         "the jury may find the accused not guilty of murder but guilty of manslaughter or infanticide",
         limb="VERDICT", conditions=MURDER, overrides=(edge("subjectTo", "662(4)", "Subject to subsection (4)"),), definitions=(*MURDER_DEFINITION, *HOMICIDE)),
    rule("662(3)", "prohibition", JURY, "Subject to subsection (4), the jury cannot find guilt of another offence on that count.",
         "shall not on that count find the accused guilty of any other offence",
         limb="BAR", conditions=MURDER, overrides=(edge("subjectTo", "662(4)", "Subject to subsection (4)"),), definitions=(*MURDER_DEFINITION, *HOMICIDE)),
    rule("662(4)", "permission", JURY, "The jury may acquit of murder or infanticide as charged and find guilt of an offence under section 243.",
         "the jury may find the accused not guilty of murder or infanticide, as the case may be, but guilty of an offence under section 243",
         conditions=("The count charges murder of a child or infanticide.", "The evidence proves an offence under section 243.",
                     "The evidence proves neither murder nor infanticide."), definitions=(*MURDER_DEFINITION, "CC-233")),
    rule("662(5)", "permission", ACCUSED, "The accused may be convicted of the proved offence under section 320.13.",
         "the accused may be convicted of an offence under that section",
         conditions=("The count charges an offence under section 220, 221 or 236 arising out of operating a conveyance.",
                     "The evidence does not prove that charged offence and proves an offence under section 320.13.")),
    rule("662(5.1)", "permission", ACCUSED, "The accused may be found guilty of the proved included offence.",
         "the accused may be found guilty of the offence that is proved",
         conditions=("The count charges an offence under subsection 263.1(1).",
                     "The evidence does not prove the charged offence but proves an included offence.")),
    rule("662(6)", "permission", ACCUSED, "The accused may be convicted under paragraph 98(1)(a) on an unproved charge under paragraph 98(1)(b).",
         "the accused may be convicted of an offence under that latter paragraph",
         limb="98", conditions=("The count charges an offence under paragraph 98(1)(b).",
                                 "The evidence does not prove that offence but proves an offence under paragraph 98(1)(a).")),
    rule("662(6)", "permission", ACCUSED, "The accused may be convicted under paragraph 348(1)(a) on an unproved charge under paragraph 348(1)(b).",
         "the accused may be convicted of an offence under that latter paragraph",
         limb="348", conditions=("The count charges an offence under paragraph 348(1)(b).",
                                  "The evidence does not prove that offence but proves an offence under paragraph 348(1)(a).")),
    rule("662(7)", "permission", ACCUSED, "The accused may be found guilty of the proved included offence.",
         "the accused may be found guilty of the offence that is proved",
         conditions=("The count charges an offence under subsection 320.1001(1).",
                     "The evidence does not prove the charged offence but proves an included offence.")),
    rule("663", "permission", "a female person accused of infanticide", "Conviction of infanticide remains available unless the evidence establishes that the act or omission was not wilful.",
         "she may be convicted unless the evidence establishes that the act or omission was not wilful",
         conditions=("The evidence establishes that the accused caused the death of her child.",
                     "The evidence does not establish the conjunction of incomplete recovery from childbirth or consequent lactation and disturbance of the balance of her mind for either reason, both at the time of the causative act or omission.",
                     "The evidence does not establish that the act or omission was not wilful."),
         definitions=("CC-233",)),
]
COMBINATIONS = (
    ("CC-662-2", "662(1)", "forGreaterCertainty"),
    ("CC-662-3-BAR", "662(4)", "subjectTo"),
)
GOLDEN = {
    "CC-660": "permission",
    "CC-661-1-ACQUIT": "prohibition",
    "CC-661-1-VERDICT": "permission",
    "CC-661-1-DIRECT": "power",
    "CC-661-2": "prohibition",
    "CC-662-1": "definition",
    "CC-662-1-a": "permission",
    "CC-662-1-b": "permission",
    "CC-662-2": "permission",
    "CC-662-3-VERDICT": "permission",
    "CC-662-3-BAR": "prohibition",
    "CC-662-4": "permission",
    "CC-662-5": "permission",
    "CC-662-5.1": "permission",
    "CC-662-6-98": "permission",
    "CC-662-6-348": "permission",
    "CC-662-7": "permission",
    "CC-663": "permission",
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
    if any(section.findtext("Label") in SCOPE for section in statute.findall("Schedule//Section")):
        raise ValueError(f"Unexpected prospective parallel entry in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    if {label for label, node in body.items() if node.find("Text/Repealed") is not None}:
        raise ValueError(f"Unexpected repeal inventory in {path}")
    for provision, date in (("662(5.1)", "2026-07-17"), ("662(7)", "2026-07-18")):
        if provision_node(body, provision).get(LIMS + "inforce-start-date") != date:
            raise ValueError(f"Unexpected commencement for {provision} in {path}")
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
        if export == "f6-rules.json":
            records = records["C-46"]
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
            override["targetEncoded"] = override["target"] in provisions
        if set(item["defLinks"]) - available:
            raise ValueError(f"Unresolved definition link for {item['id']}")


def render():
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Criminal Code Part XX ss. 660–663. Claim #1571, statement hash stmt-a7d095f6.",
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
        "theorem section_662_4_requires_neither_offence_proved :",
        '  rule_CC_662_4.conditions.contains "The evidence proves neither murder nor infanticide." = true := by decide',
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
          f"{len(COMBINATIONS)} combination and {len(GOLDEN) + 1} Lean golden checks")
    print("all bilingual designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

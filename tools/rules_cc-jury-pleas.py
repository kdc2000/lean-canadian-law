#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 606–610 for claim #1553."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-pleas"
MODULE = "CcJuryPleas"
SCOPE = ("606", "607", "608", "609", "610")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
INDICTMENT = "CC-2-IND"
PERSON = "CC-2-PERSON"
PROSECUTOR = "CC-2-PROSECUTOR"
VICTIM = "CC-2-VICTIM"
MURDER = ("CC-229-a-i", "CC-229-a-ii", "CC-229-b", "CC-229-c")
FIRST_DEGREE = "CC-231-1"
MANSLAUGHTER = "CC-234"
INFANTICIDE = "CC-233"
LIBEL = "CC-298-1"
PROVIDERS = ("CcAppealsSupremeCourt", "FoundationsGeneral", "MurderManslaughter", "DefamatoryLibel")
EXTERNAL = {
    "f6-rules.json": {INDICTMENT: '"CC-2-IND"'},
    "cc-appeals-supreme-court-rules.json": {
        PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        PROSECUTOR: "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
    },
    "cc-foundations-general-rules.json": {VICTIM: "FoundationsGeneral.rule_CC_2_VICTIM.id"},
    "cc-defamatory-libel-rules.json": {LIBEL: "DefamatoryLibel.rule_CC_298_1.id"},
    "cc-murder-manslaughter-rules.json": {
        **{rid: "MurderManslaughter.rule_" + rid.replace("-", "_") + ".id" for rid in MURDER},
        FIRST_DEGREE: "MurderManslaughter.rule_CC_231_1.id",
        MANSLAUGHTER: "MurderManslaughter.rule_CC_234.id",
        INFANTICIDE: "MurderManslaughter.rule_CC_233.id",
    },
}

CALLED = "The accused is called on to plead."
PAIR = ("The accused or defendant pleads not guilty of the charged offence.",
        "The accused or defendant pleads guilty of another offence arising out of the same transaction, "
        "whether or not it is included.")
PAIR_ACCEPTED = "The court has accepted the other-offence guilty plea under subsection 606(4)."
PLEA_AGREEMENT = ("The accused and prosecutor agree to a guilty plea to the charge, or to not guilty of "
                  "the charge and guilty of another offence arising out of the same transaction, "
                  "whether or not included.")
ACCEPTED = "The court has accepted the guilty plea."
NOTICE_CLASS = ("The charge is an offence as defined in section 2 of the Canadian Victims Bill of Rights, "
                "is indictable with a maximum of at least five years' imprisonment and is outside subsection 606(4.1).")
NOTICE_SAVING = ("Neither the failure of the court to inquire of the prosecutor, nor the failure of the prosecutor "
                 "to take reasonable steps to inform the victims of the agreement, affects the validity of the plea")
POST_NOTICE = ("Subsection 606(4.1) or (4.2) applies and the guilty plea has been accepted.",
               "The victim was not informed of the agreement before acceptance.")
SPECIAL = "The plea is autrefois acquit, autrefois convict, pardon or an expungement order under the named Act."
FORMER_PLEA = "There is a plea of autrefois acquit or autrefois convict."
PLEA_ISSUE = "An issue on a plea of autrefois acquit or autrefois convict to the count is being tried."
FOREIGN = ("The act or omission is alleged to have been committed outside Canada.",
           "It is an offence in Canada under any of subsections 7(2) to (3.1) or (3.7), or under the "
           "Crimes Against Humanity and War Crimes Act. The French cross-reference uses ‘et’ before subsection 7(3.7).",
           "The person was tried and convicted outside Canada in respect of the act or omission.",
           "At that trial the person was absent and lacked counsel acting on their instructions.",
           "The person was not punished in accordance with the sentence imposed for the act or omission.")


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
    rule("606(1)", "permission", "the accused",
         "An accused called on to plead may plead guilty, not guilty, or a special plea authorized by Part XX.",
         "may plead guilty or not guilty, or the special pleas authorized by this Part", conditions=(CALLED,)),
    rule("606(1)", "prohibition", "the accused",
         "An accused called on to plead may use only the ordinary pleas and the special pleas authorized by Part XX.",
         "the special pleas authorized by this Part and no others", limb="OTHER-PLEAS",
         conditions=(CALLED, "The proposed plea is outside the list authorized by Part XX.")),
    rule("606(1.1)", "power", "the court",
         "A court may accept a guilty plea only if it is satisfied the plea is voluntary, the accused understands "
         "the three matters in paragraph (b), and the facts support the charge.",
         "A court may accept a plea of guilty only if it is satisfied that",
         conditions=("The court is satisfied that the accused makes the plea voluntarily.",
                     "The court is satisfied that the accused understands that the plea admits the essential elements of the offence.",
                     "The court is satisfied that the accused understands the nature and consequences of the plea.",
                     "The court is satisfied that the accused understands that the court is not bound by any agreement with the prosecutor.",
                     "The court is satisfied that the facts support the charge."), definitions=(PROSECUTOR,)),
    rule("606(1.2)", "saving", "the court",
         "The court's failure to inquire fully into whether the conditions in subsection 606(1.1) are met "
         "does not affect the validity of the plea.",
         "does not affect the validity of the plea",
         conditions=("The court failed to inquire fully into whether the subsection 606(1.1) conditions were met.",),
         overrides=(edge("exception", "validity of the plea after a deficient inquiry",
                         "does not affect the validity of the plea", "The saving concerns failure to inquire fully."),)),
    rule("606(2)", "duty", "the court",
         "Order the clerk of the court to enter a not-guilty plea if the accused refuses to plead or does not answer directly.",
         "the court shall order the clerk of the court to enter a plea of not guilty",
         conditions=("The accused refuses to plead or does not answer directly.",)),
    rule("606(3)", "prohibition", "the accused",
         "The accused has no entitlement as of right to postponement of the trial.",
         "An accused is not entitled as of right to have his trial postponed"),
    rule("606(3)", "power", "the court",
         "If the court considers further time appropriate for pleading, moving to quash, preparing the defence or any "
         "other reason, it may adjourn within the session or sittings or to a subsequent session or sittings, on proper terms.",
         "adjourn the trial to a later time in the session or sittings of the court", limb="ADJOURN",
         conditions=("The court considers that the accused should be allowed further time to plead, move to quash, "
                     "prepare the defence or for another reason.",)),
    rule("606(4)", "power", "the court",
         "Despite other provisions of the Code, the court may accept the guilty plea to the other same-transaction offence "
         "with prosecutor consent when the accused or defendant pleads not guilty to the charged offence.",
         "the court may, with the consent of the prosecutor, accept that plea of guilty",
         conditions=(*PAIR, "The prosecutor consents."), definitions=(PROSECUTOR,),
         overrides=(edge("notwithstanding", "other provisions of the Criminal Code",
                         "Notwithstanding any other provision of this Act"),)),
    rule("606(4)", "duty", "the court",
         "After accepting the other-offence plea, find the accused or defendant not guilty of the charged offence.",
         "the court shall find the accused or defendant not guilty of the offence charged",
         limb="NOT-GUILTY", conditions=(PAIR_ACCEPTED,)),
    rule("606(4)", "duty", "the court",
         "After accepting the other-offence plea, find the accused or defendant guilty of the offence for which it was accepted.",
         "find him guilty of the offence in respect of which the plea of guilty was accepted",
         limb="GUILTY", conditions=(PAIR_ACCEPTED,)),
    rule("606(4)", "duty", "the court",
         "Enter both findings required by subsection 606(4) in the court record.",
         "enter those findings in the record of the court", limb="ENTER", conditions=(PAIR_ACCEPTED,)),
    rule("606(4.1)", "duty", "the court",
         "After accepting the agreed guilty plea on the specified serious-personal-injury or murder route, ask the prosecutor "
         "whether reasonable steps were taken to inform the victims of the agreement.",
         "the court shall, after accepting the plea of guilty, inquire of the prosecutor if reasonable steps were taken to inform the victims",
         conditions=("The accused is charged with murder or a serious personal injury offence as defined in section 752.",
                     PLEA_AGREEMENT, ACCEPTED), definitions=(PROSECUTOR, VICTIM, *MURDER)),
    rule("606(4.2)", "duty", "the court",
         "After accepting the agreed guilty plea in the subsection's other indictable class, ask the prosecutor whether any "
         "victim had requested notice if such an agreement were entered into.",
         "whether any of the victims had advised the prosecutor of their desire to be informed",
         conditions=(NOTICE_CLASS, PLEA_AGREEMENT, ACCEPTED), definitions=(PROSECUTOR, VICTIM),
         amounts=(("maximum imprisonment threshold (years)", 5, 1),)),
    rule("606(4.2)", "duty", "the court",
         "If a victim made the specified advance request, ask also whether reasonable steps were taken to inform that victim of the agreement.",
         "whether reasonable steps were taken to inform that victim of the agreement", limb="FOLLOW-UP",
         conditions=(NOTICE_CLASS, PLEA_AGREEMENT, ACCEPTED,
                     "A victim had advised the prosecutor of their desire to be informed if such an agreement were made."),
         definitions=(PROSECUTOR, VICTIM)),
    rule("606(4.3)", "duty", "the prosecutor",
         "As soon as feasible, take reasonable steps to inform the victim of the agreement and acceptance of the guilty plea.",
         "as soon as feasible, take reasonable steps to inform the victim of the agreement and the acceptance of the plea",
         conditions=POST_NOTICE, definitions=(PROSECUTOR, VICTIM)),
    rule("606(4.4)", "saving", "the court",
         "Failure by the court to make the specified inquiry of the prosecutor does not affect the validity of the guilty plea.",
         "the failure of the court to inquire of the prosecutor", limb="INQUIRY",
         conditions=("The court omitted the victim-notice inquiry of the prosecutor.",), definitions=(PROSECUTOR,),
         overrides=(edge("exception", "validity of the guilty plea after the notice inquiry omission",
                         NOTICE_SAVING),)),
    rule("606(4.4)", "saving", "the court",
         "Failure by the prosecutor to take reasonable steps to inform victims of the agreement does not affect the validity of the guilty plea.",
         "the failure of the prosecutor to take reasonable steps to inform the victims of the agreement", limb="NOTICE",
         conditions=("The prosecutor omitted reasonable steps to inform the victims of the agreement.",),
         definitions=(PROSECUTOR, VICTIM),
         overrides=(edge("exception", "validity of the guilty plea after the victim-notification omission",
                         NOTICE_SAVING),)),
    rule("607(1)(a)", "permission", "the accused", "The accused may plead autrefois acquit.", "autrefois acquit"),
    rule("607(1)(b)", "permission", "the accused", "The accused may plead autrefois convict.", "autrefois convict"),
    rule("607(1)(c)", "permission", "the accused", "The accused may plead pardon.", "pardon"),
    rule("607(1)(d)", "permission", "the accused",
         "The accused may plead an expungement order under the Expungement of Historically Unjust Convictions Act.",
         "an expungement order under the Expungement of Historically Unjust Convictions Act"),
    rule("607(2)", "permission", "the accused",
         "An accused charged with defamatory libel may plead in accordance with sections 611 and 612.",
         "may plead in accordance with sections 611 and 612",
         conditions=("The accused is charged with defamatory libel.",), definitions=(LIBEL,)),
    rule("607(3)", "duty", "the judge",
         "Dispose of the four listed special pleas without a jury before the accused is called on to plead further.",
         "shall be disposed of by the judge without a jury before the accused is called on to plead further",
         conditions=(SPECIAL,)),
    rule("607(4)", "permission", "the accused",
         "Where the plea listed in subsection 607(3) was disposed of against the accused, the accused may plead guilty or not guilty.",
         "he may plead guilty or not guilty",
         conditions=(SPECIAL, "The plea was disposed of against the accused.")),
    rule("607(5)", "saving", "the accused",
         "On autrefois acquit or autrefois convict, the required statement is sufficient if it identifies the lawful acquittal, "
         "conviction or subsection 730(1) discharge on the offence charged in the count, as applicable, and its time and place.",
         "Where an accused pleads autrefois acquit or autrefois convict, it is sufficient if he",
         conditions=(FORMER_PLEA,
                     "The accused states the lawful acquittal, conviction or applicable subsection 730(1) discharge of the offence in the count.",
                     "The accused gives the time and place of that disposition. French specifies date and place."),
         overrides=(edge("exception", "pleading sufficiency when both statutory particulars are stated",
                         "it is sufficient if he", "The sufficiency rule is limited to the two specified pleas."),)),
    rule("607(6)", "prohibition", "the person tried abroad",
         "The person may not plead autrefois convict on the count charging the same statutory offence when the foreign trial, absence, "
         "lack of mandated counsel and nonpunishment predicates all hold. The named domestic deeming provisions do not remove the bar.",
         "may not plead autrefois convict with respect to a count that charges that offence",
         conditions=FOREIGN, definitions=(PERSON,),
         overrides=(edge("notwithstanding", "7(6)", "notwithstanding that the person is deemed by virtue of subsection 7(6)"),
                    edge("notwithstanding", "Crimes Against Humanity and War Crimes Act 12(1)",
                         "notwithstanding that the person is deemed by virtue of subsection 7(6), or subsection 12(1) of the Crimes Against Humanity and War Crimes Act"))),
    rule("608", "permission", "the court hearing the issue",
         "The former trial's evidence and adjudication and the judge's and official stenographer's notes are admissible to prove or disprove charge identity.",
         "the evidence and adjudication and the notes of the judge and official stenographer on the former trial",
         conditions=("An issue on autrefois acquit or autrefois convict is being tried.", "The purpose is to prove or disprove charge identity.")),
    rule("608", "permission", "the court hearing the issue",
         "The record transmitted under section 551 on the pending charge is admissible to prove or disprove charge identity.",
         "the record transmitted to the court pursuant to section 551 on the charge that is pending before that court",
         limb="RECORD", conditions=("An issue on autrefois acquit or autrefois convict is being tried.",
                                    "The purpose is to prove or disprove charge identity.")),
    rule("609(1)", "duty", "the judge",
         "Give judgment discharging the accused on the count when the matter previously given in charge is wholly or partly the same "
         "as the matter proposed to be given in charge and all offences available on the current count could have resulted in conviction "
         "at the former trial after all then-possible proper amendments.",
         "the judge shall give judgment discharging the accused in respect of that count",
         conditions=(PLEA_ISSUE, "It appears the matter actually given in charge on the former trial is wholly or partly the same as the "
                     "one proposed to be given in charge. French refers to committal to the competent authority.",
                     "With all then-possible proper amendments, the former trial could have convicted the accused of every offence available on the current count.")),
    rule("609(2)(a)", "duty", "the judge",
         "If the accused might have been convicted at the former trial of an offence available on the current count, direct that the accused "
         "may not be found guilty of any offence of which the accused might have been convicted at that former trial.",
         "the judge shall direct that the accused shall not be found guilty",
         conditions=(PLEA_ISSUE, "It appears that the accused might have been convicted at the former trial of an offence available on the current count.")),
    rule("609(2)(b)", "duty", "the accused",
         "Plead guilty or not guilty to an offence available on the current count of which the accused could not have been convicted at the former trial.",
         "the accused shall plead guilty or not guilty with respect to that offence",
         conditions=(PLEA_ISSUE, "It appears the accused may be convicted on the current count of an offence of which the accused could not have been convicted at the former trial.")),
    rule("610(1)", "prohibition", "the authority applying the indictment bar",
         "A prior conviction or acquittal bars a later indictment for substantially the same offence if the later indictment "
         "adds a statement of intent or aggravating circumstances that, if proved, tend to increase punishment.",
         "the previous conviction or acquittal bars the subsequent indictment",
         conditions=("A prior indictment for substantially the same offence resulted in conviction or acquittal.",
                     "The later indictment adds a statement of intention or aggravating circumstances tending, if proved, to increase punishment."),
         definitions=(INDICTMENT,)),
    rule("610(2)", "prohibition", "the authority applying the indictment bar",
         "A conviction or acquittal on a murder indictment bars a later manslaughter or infanticide indictment for the same homicide.",
         "a subsequent indictment for the same homicide charging it as manslaughter or infanticide", limb="FROM-MURDER",
         conditions=("A murder indictment ended in conviction or acquittal.", "The later indictment charges manslaughter or infanticide for the same homicide."),
         definitions=(INDICTMENT, *MURDER, MANSLAUGHTER, INFANTICIDE)),
    rule("610(2)", "prohibition", "the authority applying the indictment bar",
         "A conviction or acquittal on a manslaughter or infanticide indictment bars a later murder indictment for the same homicide.",
         "a conviction or acquittal on an indictment for manslaughter or infanticide", limb="TO-MURDER",
         conditions=("A manslaughter or infanticide indictment ended in conviction or acquittal.", "The later indictment charges murder for the same homicide."),
         definitions=(INDICTMENT, *MURDER, MANSLAUGHTER, INFANTICIDE)),
    rule("610(3)", "prohibition", "the authority applying the indictment bar",
         "A conviction or acquittal on a first-degree murder indictment bars a later second-degree murder indictment for the same homicide.",
         "charging it as second degree murder", limb="FROM-FIRST",
         conditions=("A first-degree murder indictment ended in conviction or acquittal.", "The later indictment charges second-degree murder for the same homicide."),
         definitions=(INDICTMENT, FIRST_DEGREE)),
    rule("610(3)", "prohibition", "the authority applying the indictment bar",
         "A conviction or acquittal on a second-degree murder indictment bars a later first-degree murder indictment for the same homicide.",
         "charging it as first degree murder", limb="FROM-SECOND",
         conditions=("A second-degree murder indictment ended in conviction or acquittal.", "The later indictment charges first-degree murder for the same homicide."),
         definitions=(INDICTMENT, FIRST_DEGREE)),
    rule("610(4)", "prohibition", "the authority applying the indictment bar",
         "A conviction or acquittal on an infanticide indictment bars a later manslaughter indictment for the same homicide.",
         "A conviction or an acquittal on an indictment for infanticide", limb="FROM-INFANTICIDE",
         conditions=("An infanticide indictment ended in conviction or acquittal.", "The later indictment charges manslaughter for the same homicide."),
         definitions=(INDICTMENT, INFANTICIDE, MANSLAUGHTER)),
    rule("610(4)", "prohibition", "the authority applying the indictment bar",
         "A conviction or acquittal on a manslaughter indictment bars a later infanticide indictment for the same homicide.",
         "a conviction or acquittal on an indictment for manslaughter", limb="FROM-MANSLAUGHTER",
         conditions=("A manslaughter indictment ended in conviction or acquittal.", "The later indictment charges infanticide for the same homicide."),
         definitions=(INDICTMENT, INFANTICIDE, MANSLAUGHTER)),
]

COMBINATIONS = (
    ("CC-606-4", "other provisions of the Criminal Code", "notwithstanding"),
    ("CC-607-6", "7(6)", "notwithstanding"),
)
GOLDEN = {
    "CC-606-1.1": "power",
    "CC-606-1.2": "saving",
    "CC-606-2": "duty",
    "CC-606-4-ENTER": "duty",
    "CC-606-4.2-FOLLOW-UP": "duty",
    "CC-607-1-d": "permission",
    "CC-607-3": "duty",
    "CC-607-6": "prohibition",
    "CC-608-RECORD": "permission",
    "CC-609-1": "duty",
    "CC-610-4-FROM-MANSLAUGHTER": "prohibition",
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
    if any(node.find("Text/Repealed") is not None for node in body.values()):
        raise ValueError(f"Unexpected section repeal in {path}")
    repeal = provision_node(body, "606(5)")
    if repeal.find("Text/Repealed") is None or repeal.get(LIMS + "inforce-start-date") != "2023-01-14":
        raise ValueError(f"Missing exact section 606(5) repeal marker in {path}")
    if provision_node(body, "607(1)(d)").get(LIMS + "inforce-start-date") != "2018-06-21":
        raise ValueError(f"Unexpected expungement plea commencement in {path}")
    return body


def check():
    sources = [load_body(SOURCE / source) for source in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Incomplete operative scope")
    if any(item["provision"] == "606(5)" for item in DATA):
        raise ValueError("A repeal marker cannot supply an operative rule")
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
        "-- Criminal Code Part XX ss. 606–610. Claim #1553, statement hash stmt-0592509f.",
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
        "theorem acceptance_and_entry_are_separate :",
        "  rule_CC_606_4.kind = .power ∧ rule_CC_606_4_ENTER.kind = .duty := by decide",
        "",
        "theorem notice_threshold_has_five_years :",
        '  rule_CC_606_4_2.amounts = [("maximum imprisonment threshold (years)", ⟨5, 1⟩)] := by decide',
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
          f"{len(COMBINATIONS)} combination and {len(GOLDEN) + 2} Lean golden checks")
    print("all bilingual designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

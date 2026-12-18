#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 810 and 810.01, claim #1591."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-peace-bond-general"
MODULE = "CcSummaryPeaceBondGeneral"
SCOPE = ("810", "810.01")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"

INFO = "CC-785-INFORMATION"
INFORMANT = "CC-785-INFORMANT"
COURT = "CC-785-SUMMARY-CONVICTION-COURT"
ORDER = "CC-785-ORDER"
PROCEEDINGS = "CC-785-PROCEEDINGS"
PERSON = "CC-2-PERSON"
JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
AG = "CC-810.01-8-AG"

PROVIDERS = ("CcSummaryConvictionCommencement", "CcAppealsSupremeCourt")
EXTERNAL = {
    "cc-summary-conviction-commencement-rules.json": {
        link: f"CcSummaryConvictionCommencement.rule_{link.replace('-', '_')}.id"
        for link in (INFO, INFORMANT, COURT, ORDER, PROCEEDINGS)
    },
    "cc-appeals-supreme-court-rules.json": {
        link: f"CcAppealsSupremeCourt.rule_{link.replace('-', '_')}.id"
        for link in (PERSON, JUDGE)
    },
}
JUSTICE_OR_COURT = "the justice or the summary conviction court"
PROVINCIAL_JUDGE = "the provincial court judge"
ORDINARY_GROUNDS = "Evidence satisfies the adjudicator that the person on whose behalf the information was laid has reasonable grounds for the listed fear."
SPECIAL_GROUNDS = "Evidence satisfies the provincial court judge that the informant has reasonable grounds for the fear under subsection 810.01(1)."
NON_ENTRY = "The defendant fails or refuses to enter the recognizance."
ORDINARY_ADULT_ROUTE = (
    "The Criminal Code committal route applies subject to YCJA sections 14(2) and 20(2), "
    "which supply the youth justice court sanction and the ordinary peace bond referral."
)
SPECIAL_ADULT_ROUTE = (
    "The Criminal Code committal route applies subject to the YCJA section 14(2) "
    "youth justice court sanction."
)
YOUTH_ORDINARY = "For a young defendant, the separate YCJA ss. 14(2) and 20(2) forum rules apply. A justice acting under s. 20(2) refers failure or refusal to the youth justice court. This slice records those provisions as dependencies."
YOUTH_SPECIAL = "For a young defendant, YCJA s. 14(2) gives the youth justice court exclusive jurisdiction and supplies a separate disposition on refusal or failure to enter. The justice route under YCJA s. 20(2) only names s. 810."
WEAPONS = (
    "a firearm, cross-bow, prohibited weapon, restricted weapon, prohibited device, firearm part, "
    "ammunition, prohibited ammunition or explosive substance, or all of those things"
)
DEMAND_QUOTE = "on the demand of a peace officer, a probation officer or someone designated under paragraph 810.3(2)(a)"
SCHEDULE_QUOTE = "in a notice in Form 51 served on the defendant"
ABSTINENCE = "An abstinence condition applies to consumption of drugs, alcohol or other intoxicating substances."
DEMAND_TRIGGER = "The authorized demander has reasonable grounds to believe the defendant breached the abstinence condition."
FORM_51 = "A Form 51 notice specifying regular intervals is served on the defendant."
SAMPLE_DEMAND = (
    "Require a prescribed bodily sample for analysis on demand by a peace officer, probation officer "
    "or person designated under paragraph 810.3(2)(a), at the place, time and day the demander specifies. "
    "The sampling designations and prescribed samples depend on section 810.3 and SOR/2014-304."
)
SAMPLE_SCHEDULE = (
    "Require a prescribed bodily sample for analysis at regular intervals specified by a probation officer "
    "or person designated under paragraph 810.3(2)(b) in a Form 51 notice served on the defendant. "
    "The sampling designations and prescribed samples depend on section 810.3 and SOR/2014-304."
)
NO_DRUGS = (
    "Require abstinence from drugs unless taken under a medical prescription, from alcohol, "
    "or from any other intoxicating substance."
)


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
    rule("810(1)", "permission", "the person who fears harm or their representative",
         "A person with reasonable grounds for a fear specified in paragraph (a) or (b) may lay an information before a justice, personally or through another person. The external definition in Code section 2 applies, including a justice of the peace, a provincial court judge or multiple justices where authorized by law.",
         "An information may be laid before a justice by or on behalf of any person",
         conditions=("There are reasonable grounds for at least one fear specified in paragraph (a) or (b).",),
         definitions=(INFO, PERSON)),
    rule("810(1)(a)", "applicationGate", "the person who fears harm",
         "The harm branch concerns fear that another person will cause personal injury to the person who fears the harm, that person's intimate partner or child, or damage that person's property. The intimate-partner definition is external under section 2.",
         "will cause personal injury to them or to their intimate partner or child or will damage their property",
         conditions=("The person has reasonable grounds for the fear of at least one of those outcomes.",),
         definitions=(INFO, PERSON)),
    rule("810(1)(b)", "applicationGate", "the person who fears the offence",
         "The offence branch concerns fear that another person will commit an offence under section 162.1. Section 162.1 supplies the offence elements. The French operative wording was replaced on July 18, 2026, with the reference to the same section.",
         "will commit an offence under section 162.1",
         conditions=("The person has reasonable grounds for the fear of that offence.",),
         definitions=(INFO, PERSON)),
    rule("810(2)", "duty", "the justice receiving the information",
         "The justice must cause the parties to appear before that justice or before a summary conviction court with jurisdiction in the same territorial division. Section 2 defines territorial division; the applicable division depends on the context.",
         "shall cause the parties to appear before him or before a summary conviction court having jurisdiction in the same territorial division",
         conditions=("The justice receives an information laid under subsection 810(1).",),
         definitions=(INFO, COURT)),
    rule("810(3)", "power", JUSTICE_OR_COURT,
         "The justice or summary conviction court before whom the parties appear may order a recognizance, with or without sureties, to keep the peace and be of good behaviour for up to 12 months. Section 2 defines a recognizance by reference to Form 32. " + YOUTH_ORDINARY,
         "with or without sureties, to keep the peace and be of good behaviour for a period of not more than 12 months",
         conditions=(ORDINARY_GROUNDS,),
         definitions=(INFO, COURT, ORDER)),
    rule("810(3.01)", "power", JUSTICE_OR_COURT,
         "The justice or summary conviction court may commit the defendant to prison for up to 12 months. Section 2 supplies the meaning of prison. YCJA ss. 14(2) and 20(2) supply separate youth sanctions or referral on non-entry.",
         "may commit the defendant to prison for a term of not more than 12 months",
         conditions=(NON_ENTRY, ORDINARY_ADULT_ROUTE), definitions=(COURT,)),
    rule("810(3.02)", "power", JUSTICE_OR_COURT,
         "The justice or summary conviction court may add any reasonable conditions considered desirable to secure the defendant's good conduct, including the conditions in paragraphs (a) through (c).",
         "may add any reasonable conditions to the recognizance",
         conditions=("The justice or court considers the condition desirable to secure the good conduct of the defendant.",),
         definitions=(COURT,)),
    rule("810(3.02)(a)", "power", JUSTICE_OR_COURT, NO_DRUGS,
         "except in accordance with a medical prescription",
         conditions=("The condition meets subsection 810(3.02).",), definitions=(COURT,)),
    rule("810(3.02)(b)", "power", JUSTICE_OR_COURT, SAMPLE_DEMAND, DEMAND_QUOTE,
         conditions=("The condition meets subsection 810(3.02).", ABSTINENCE, DEMAND_TRIGGER),
         definitions=(COURT,)),
    rule("810(3.02)(c)", "power", JUSTICE_OR_COURT, SAMPLE_SCHEDULE, SCHEDULE_QUOTE,
         conditions=("The condition meets subsection 810(3.02).", ABSTINENCE, FORM_51),
         definitions=(COURT,)),
    rule("810(3.1)", "duty", JUSTICE_OR_COURT,
         "Under the English wording, before making a subsection (3) order, the justice or court must consider whether safety of the defendant or another person makes it desirable to prohibit possession of " + WEAPONS + ". The French wording states the safety finding and consequent duty for an adjudicator making the order. Firearm parts appear in both versions from September 1, 2024.",
         "Before making an order under subsection (3), the justice or the summary conviction court shall consider whether it is desirable",
         conditions=("The adjudicator is making an order under subsection 810(3).",),
         definitions=(COURT, ORDER)),
    rule("810(3.1)", "duty", JUSTICE_OR_COURT,
         "If the justice or court decides on safety grounds that the prohibition is desirable, it must add a condition prohibiting possession of the selected things for the period specified in the recognizance. Relevant definitions are recorded as external dependencies under sections 2 and 84. Section 84(1) defines terms for Part III.",
         "shall add such a condition to the recognizance", limb="ADD-CONDITION",
         conditions=("The justice or court making the subsection (3) order decides the condition is desirable for the safety of the defendant or another person.",),
         definitions=(COURT, ORDER)),
    rule("810(3.11)", "duty", JUSTICE_OR_COURT,
         "When imposing the possession condition, the adjudicator must specify in the order the manner and method of handling the covered things and surrendering the documents in the following paragraphs. French expresses both requirements together without separate paragraph labels.",
         "shall specify in the order the manner and method by which",
         conditions=("The adjudicator adds the condition described in subsection 810(3.1).",),
         definitions=(COURT, ORDER)),
    rule("810(3.11)(a)", "duty", JUSTICE_OR_COURT,
         "Specify how the things described in subsection (3.1) which the person possesses are to be surrendered, disposed of, detained or stored. English also provides for the things to be otherwise dealt with and describes the person as the accused. French uses defendant.",
         "shall be surrendered, disposed of, detained, stored or dealt with",
         conditions=("The adjudicator adds the condition described in subsection 810(3.1).",),
         definitions=(COURT, ORDER)),
    rule("810(3.11)(b)", "duty", JUSTICE_OR_COURT,
         "Specify how the authorizations, licences and registration certificates held by the person are to be surrendered.",
         "the authorizations, licences and registration certificates held by the person shall be surrendered",
         conditions=("The adjudicator adds the condition described in subsection 810(3.1).",),
         definitions=(COURT, ORDER)),
    rule("810(3.12)", "duty", JUSTICE_OR_COURT,
         "Give reasons for omitting the subsection (3.1) condition and include the reasons in the record of the proceeding.",
         "shall include in the record a statement of the reasons for not adding the condition",
         conditions=("The adjudicator makes a recognizance order without the condition described in subsection 810(3.1).",),
         definitions=(COURT, ORDER)),
    rule("810(3.2)", "duty", JUSTICE_OR_COURT,
         "The adjudicator must consider whether safety of the informant, the person represented, or the represented person's intimate partner or child makes either or both supplementary conditions desirable. English places the consideration before making the order, while French states the duty for an adjudicator making it. The intimate-partner definition is external under section 2.",
         "shall consider whether it is desirable, in the interests of the safety of the informant",
         conditions=("The adjudicator is making an order under subsection 810(3).",),
         definitions=(COURT, ORDER, INFORMANT, INFO)),
    rule("810(3.2)(a)", "power", JUSTICE_OR_COURT,
         "The location condition allows the adjudicator to prohibit the defendant from being at or within a specified distance of a specified place regularly frequented by the person represented or that person's intimate partner or child.",
         "a condition prohibiting the defendant from being at, or within a distance specified in the recognizance from, a place specified in the recognizance",
         conditions=("The location condition is considered under subsection 810(3.2).",),
         definitions=(COURT, INFO)),
    rule("810(3.2)(b)", "power", JUSTICE_OR_COURT,
         "The contact condition allows the adjudicator to prohibit direct or indirect communication with the person represented or that person's intimate partner or child. English expressly includes communication in whole or in part, while French states direct or indirect communication.",
         "prohibiting the defendant from communicating, in whole or in part, directly or indirectly",
         conditions=("The contact condition is considered under subsection 810(3.2).",),
         definitions=(COURT, INFO)),
    rule("810(4)", "permission", "the authority issuing the warrant of committal",
         "A warrant of committal to prison for failure or refusal to enter the subsection (3) recognizance may be in Form 23. The form itself is outside the slice.",
         "may be in Form 23",
         conditions=("The warrant concerns failure or refusal to enter the subsection 810(3) recognizance.",)),
    rule("810(4.1)", "power", JUSTICE_OR_COURT,
         "The justice or summary conviction court may vary the recognizance conditions on application of the informant or defendant.",
         "may, on application of the informant or the defendant, vary the conditions",
         conditions=("The informant or defendant applies for a variation.",), definitions=(COURT, INFORMANT)),
    rule("810(5)", "applicationGate", "the authority conducting the proceeding",
         "Part XXVII applies to proceedings under section 810 with any modifications the circumstances require.",
         "The provisions of this Part apply, with such modifications as the circumstances require",
         conditions=("The proceeding is under section 810.",), definitions=(PROCEEDINGS,)),
    rule("810.01(1)", "permission", "the person who fears the offence",
         "With the consent of the Attorney General as defined in subsection (8), the person may lay an information before a provincial court judge. For the offences, consult section 423.1 and the section 2 definition of criminal organization offence.",
         "may, with the Attorney General’s consent, lay an information before a provincial court judge",
         conditions=("The person reasonably fears another person will commit a section 423.1 offence or a criminal organization offence.",
                     "The Attorney General as defined in subsection 810.01(8) consents."),
         definitions=(INFO, PERSON, JUDGE, AG)),
    rule("810.01(2)", "power", PROVINCIAL_JUDGE,
         "A provincial court judge who receives the information may cause the parties to appear before a provincial court judge.",
         "may cause the parties to appear before a provincial court judge",
         conditions=("The judge receives an information under subsection 810.01(1).",), definitions=(INFO, JUDGE)),
    rule("810.01(3)", "power", PROVINCIAL_JUDGE,
         "The provincial court judge before whom the parties appear may order a recognizance to keep the peace and be of good behaviour for up to 12 months. Section 2 defines a recognizance by reference to Form 32. " + YOUTH_SPECIAL,
         "a recognizance to keep the peace and be of good behaviour for a period of not more than 12 months",
         conditions=(SPECIAL_GROUNDS,), definitions=(INFORMANT, JUDGE, ORDER)),
    rule("810.01(3.1)", "power", PROVINCIAL_JUDGE,
         "The judge may order a recognizance for up to two years when also satisfied the defendant has previously been convicted of an offence referred to in subsection (1).",
         "the judge may order that the defendant enter into the recognizance for a period of not more than two years",
         conditions=(SPECIAL_GROUNDS,
                     "The judge is also satisfied the defendant was previously convicted of an offence described in subsection 810.01(1)."),
         overrides=(edge("exception", "810.01(3)", "However, if the provincial court judge is also satisfied",
                         "The additional prior conviction finding opens the longer ceiling for this recognizance."),),
         definitions=(JUDGE, ORDER)),
    rule("810.01(4)", "power", PROVINCIAL_JUDGE,
         "The judge may commit the defendant to prison for up to 12 months. Section 2 supplies the meaning of prison. YCJA s. 14(2) supplies a separate disposition for a young defendant.",
         "may commit the defendant to prison for a term not exceeding twelve months",
         conditions=(NON_ENTRY, SPECIAL_ADULT_ROUTE), definitions=(JUDGE,)),
    rule("810.01(4.1)", "power", PROVINCIAL_JUDGE,
         "The judge may add any reasonable conditions considered desirable to prevent an offence referred to in subsection (1), including the conditions in paragraphs (a) through (g).",
         "may add any reasonable conditions to the recognizance",
         conditions=("The judge considers the condition desirable to prevent a subsection 810.01(1) offence.",),
         definitions=(JUDGE, AG)),
    rule("810.01(4.1)(a)", "power", PROVINCIAL_JUDGE,
         "The judge may require participation in a treatment program.",
         "participate in a treatment program",
         conditions=("The condition meets subsection 810.01(4.1).",), definitions=(JUDGE,)),
    rule("810.01(4.1)(b)", "power", PROVINCIAL_JUDGE,
         "The judge may require the defendant to wear an electronic monitoring device when the locally defined Attorney General requests it.",
         "wear an electronic monitoring device, if the Attorney General makes the request",
         conditions=("The condition meets subsection 810.01(4.1).",
                     "The Attorney General as defined in subsection 810.01(8) requests electronic monitoring."),
         definitions=(JUDGE, AG)),
    rule("810.01(4.1)(c)", "power", PROVINCIAL_JUDGE,
         "The judge may require the defendant to remain within a specified geographic area, except when the judge gives written permission to leave.",
         "remain within a specified geographic area unless written permission to leave that area is obtained from the judge",
         conditions=("The condition meets subsection 810.01(4.1).",), definitions=(JUDGE,)),
    rule("810.01(4.1)(d)", "power", PROVINCIAL_JUDGE,
         "The judge may require the defendant to return to and remain at their residence at specified times.",
         "return to and remain at their place of residence at specified times",
         conditions=("The condition meets subsection 810.01(4.1).",), definitions=(JUDGE,)),
    rule("810.01(4.1)(e)", "power", PROVINCIAL_JUDGE, NO_DRUGS,
         "except in accordance with a medical prescription",
         conditions=("The condition meets subsection 810.01(4.1).",), definitions=(JUDGE,)),
    rule("810.01(4.1)(f)", "power", PROVINCIAL_JUDGE, SAMPLE_DEMAND, DEMAND_QUOTE,
         conditions=("The condition meets subsection 810.01(4.1).", ABSTINENCE, DEMAND_TRIGGER),
         definitions=(JUDGE,)),
    rule("810.01(4.1)(g)", "power", PROVINCIAL_JUDGE, SAMPLE_SCHEDULE, SCHEDULE_QUOTE,
         conditions=("The condition meets subsection 810.01(4.1).", ABSTINENCE, FORM_51),
         definitions=(JUDGE,)),
    rule("810.01(5)", "duty", PROVINCIAL_JUDGE,
         "English requires the judge to consider whether safety of the defendant or another person makes it desirable to prohibit possession of " + WEAPONS + ". French expressly requires the judge to decide whether that prohibition is desirable. Firearm parts appear in both versions from September 1, 2024.",
         "shall consider whether it is desirable, in the interests of the defendant’s safety or that of any other person",
         conditions=("The judge is making a recognizance under section 810.01.",), definitions=(JUDGE,)),
    rule("810.01(5)", "duty", PROVINCIAL_JUDGE,
         "If the judge decides on safety grounds that a possession prohibition is desirable, the judge must add the condition and specify how long it applies. Relevant definitions are recorded as external dependencies under sections 2 and 84. Section 84(1) defines terms for Part III.",
         "shall add that condition to the recognizance and specify the period during which the condition applies",
         limb="ADD-CONDITION",
         conditions=("The judge decides that the prohibition is desirable for the safety of the defendant or another person.",),
         definitions=(JUDGE,)),
    rule("810.01(5.1)", "duty", PROVINCIAL_JUDGE,
         "Specify in the recognizance how the things referred to in subsection 810.01(5) that the defendant possesses must be surrendered, disposed of, detained or stored. The English list also includes how those things are to be otherwise dealt with. Separately specify how the authorizations, licences and registration certificates held by the defendant must be surrendered.",
         "the judge shall specify in the recognizance how the things referred to in that subsection that are in the defendant’s possession shall be surrendered, disposed of, detained, stored or dealt with and how the authorizations, licences and registration certificates that are held by the defendant shall be surrendered",
         conditions=("The judge adds the condition described in subsection 810.01(5).",), definitions=(JUDGE,)),
    rule("810.01(5.2)", "duty", PROVINCIAL_JUDGE,
         "Give reasons for omitting the subsection (5) possession condition and include those reasons in the record.",
         "shall include in the record a statement of the reasons for not adding the condition",
         conditions=("The judge makes a recognizance without the condition described in subsection 810.01(5).",),
         definitions=(JUDGE,)),
    rule("810.01(6)", "power", "a provincial court judge",
         "A provincial court judge may vary conditions on application of the informant, the Attorney General as defined in subsection (8), or the defendant.",
         "on application of the informant, the Attorney General or the defendant",
         conditions=("An eligible applicant seeks a variation of conditions.",), definitions=(INFORMANT, JUDGE, AG)),
    rule("810.01(7)", "applicationGate", "the authority administering the recognizance",
         "Apply only subsections 810(4) and (5) under this express incorporation, adapting them as the circumstances require.",
         "Subsections 810(4) and (5) apply, with any modifications that the circumstances require",
         conditions=("The recognizance was made under section 810.01.",), definitions=(PROCEEDINGS,)),
    rule("810.01(8)", "definition", "the Act",
         "For section 810.01 proceedings, Attorney General means the Attorney General of Canada or of the province where the proceedings are taken, including the lawful deputy of either.",
         "Attorney General means either the Attorney General of Canada or the Attorney General of the province in which those proceedings are taken and includes the lawful deputy of any of them",
         limb="AG", conditions=("The proceedings are under section 810.01.",), definitions=(PROCEEDINGS,)),
]

COMBINATIONS = (("CC-810.01-3.1", "810.01(3)", "exception"),)
GOLDEN_KINDS = {
    "CC-810-2": "duty",
    "CC-810.01-2": "power",
    "CC-810-3.1-ADD-CONDITION": "duty",
    "CC-810.01-5.2": "duty",
    "CC-810.01-7": "applicationGate",
    "CC-810.01-8-AG": "definition",
}
GOLDEN_CONDITIONS = (
    ("ordinary_evidence", "CC-810-3", ORDINARY_GROUNDS),
    ("special_evidence", "CC-810.01-3.1", SPECIAL_GROUNDS),
    ("separate_non_entry", "CC-810.01-4", NON_ENTRY),
    ("demand_reason", "CC-810-3.02-b", DEMAND_TRIGGER),
    ("interval_notice", "CC-810.01-4.1-g", FORM_51),
)


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_id(value):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value)


def lean_strings(values):
    return "[" + ", ".join(map(lean_str, values)) + "]"


def operative(element):
    """Return normalized provision text, omitting marginal and editorial material."""
    if element.tag in {"Label", "MarginalNote", "HistoricalNote"}:
        return ""
    text = [element.text or ""]
    for child in element:
        text.extend((operative(child), child.tail or ""))
    return "".join(text)


def text_of(element):
    return " ".join(operative(element).split())


def provision_node(source, provision):
    section = provision.partition("(")[0]
    node = source[section]
    for subdivision in re.findall(r"\(([a-zA-Z0-9.]+)\)", provision[len(section):]):
        child = find_labelled(node, subdivision)
        if child is None:
            raise ValueError(f"Missing official designation {provision}")
        node = child
    return node


def load_body(relative, digest):
    raw = (SOURCE / relative).read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Unexpected bilingual source digest for {relative}")
    root = ElementTree.fromstring(raw)
    body = {node.findtext("Label"): node for node in root.findall("Body/Section")
            if node.findtext("Label") in SCOPE}
    if set(body) != set(SCOPE):
        raise ValueError(f"Incomplete active Part XXVII scope in {relative}")
    return body


def designations(body):
    labels = set()
    for section, node in body.items():
        for subsection in node.findall("Subsection"):
            name = section + subsection.findtext("Label")
            if subsection.find(".//Repealed") is not None:
                raise ValueError(f"Unexpected repeal in {name}")
            labels.add(name)
            for paragraph in subsection.findall("Paragraph"):
                labels.add(f"{name}({paragraph.findtext('Label').strip('().')})")
    return labels


def check():
    english, french = [load_body(*pin) for pin in PINS]
    bilingual_inventory = designations(english) | designations(french)
    if {item["provision"] for item in DATA} != bilingual_inventory:
        raise ValueError("Rule designations do not match the full printed bilingual scope")
    for source in (english, french):
        for provision in ("810(3.1)", "810.01(5)"):
            if provision_node(source, provision).get(LIMS + "inforce-start-date") != "2024-09-01":
                raise ValueError(f"Unexpected firearm-part dates in {provision}")
    if provision_node(french, "810(1)(b)").get(LIMS + "inforce-start-date") != "2026-07-18":
        raise ValueError("Missing July 2026 French amendment to 810(1)(b)")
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
        en_node = provision_node(english, item["provision"])
        # French (3.11) carries both English paragraphs in one unit.
        fr_citation = "810(3.11)" if item["provision"].startswith("810(3.11)(") else item["provision"]
        if not text_of(provision_node(french, fr_citation)):
            raise ValueError(f"Missing French text for {item['id']}")
        operative = text_of(en_node)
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
        "-- Criminal Code Part XXVII, ss. 810 and 810.01. Claim #1591, statement hash stmt-1c42026e.",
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
    for rid, kind in GOLDEN_KINDS.items():
        name = lean_id(rid)
        lines.append(f"theorem golden_{name} : {name}.kind = .{kind} := by decide")



    for label, rid, condition in GOLDEN_CONDITIONS:
        lines.append(
            f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_id(rid)}.conditions := by decide"
        )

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
          f"{len(COMBINATIONS)} combination and {len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS)} Lean golden checks")
    print("all bilingual designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

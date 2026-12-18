#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 581–587 for claim #1519."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-counts-particulars"
MODULE = "CcJuryCountsParticulars"
SCOPE = ("581", "582", "583", "584", "585", "586", "587")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
INDICTMENT = "CC-2-IND"
PERSON = "CC-2-PERSON"
PROPERTY = "CC-2-PROP"
PROSECUTOR = "CC-2-PROSECUTOR"
COUNSELLING = "CC-22-3"
DEFAMATORY_LIBEL = "CC-298-1"
FALSE_PRETENCE = "CC-361-1"
COURT = "the court"
DRAFTER = "the authority framing the count in the indictment"
APPLY = "the authority applying the sufficiency or trial rule"
FORM = "The statement is the allegation of the specified offence required by subsection 581(1)."
SECTION_581_SATISFIED = "In the court's opinion, the count otherwise fulfils the requirements of section 581."
FAIR_TRIAL = "The court is satisfied that obtaining these particulars is necessary for a fair trial."
DELIVERY = "A particular has been delivered under section 587."
SECTION_581_SAVING = (
    "Nothing in this Part relating to matters that do not render a count insufficient shall be deemed "
    "to restrict or limit the application of this section"
)
SECTION_581_APPLICATION = "continued application of section 581"
LIBEL_OBSCENITY_SAVING = (
    "No count for publishing a seditious or defamatory libel, or for selling or exhibiting an obscene book, "
    "pamphlet, newspaper or other written matter, is insufficient by reason only that it does not set out "
    "the words that are alleged to be libellous or the writing that is alleged to be obscene"
)

EXTERNAL = {
    "f6-rules.json": {INDICTMENT: '"CC-2-IND"', COUNSELLING: '"CC-22-3"'},
    "cc-appeals-supreme-court-rules.json": {
        PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        PROSECUTOR: "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
    },
    "cc-foundations-general-rules.json": {PROPERTY: "FoundationsGeneral.rule_CC_2_PROP.id"},
    "cc-defamatory-libel-rules.json": {DEFAMATORY_LIBEL: "DefamatoryLibel.rule_CC_298_1.id"},
    "cc-false-pretences-rules.json": {FALSE_PRETENCE: "FalsePretences.rule_CC_361_1.id"},
}
PROVIDERS = ("CcAppealsSupremeCourt", "FoundationsGeneral", "DefamatoryLibel", "FalsePretences")


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), overrides=(), definitions=()):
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
        "amounts": [],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule(
        "581(1)", "duty", DRAFTER,
        "Each count in an indictment must in general apply to a single transaction and must allege in "
        "substance that the accused or defendant committed the specified offence. The single-transaction "
        "wording is general and acts alongside the applicable rules for alternatives and joinder. The French "
        "uses une seule affaire; reserve any outcome turning on how the particular transaction is bounded.",
        "Each count in an indictment shall in general apply to a single transaction",
        conditions=("A count is framed in an indictment.",),
        definitions=(INDICTMENT,),
    ),
    rule(
        "581(2)(a)", "permission", DRAFTER,
        "The subsection (1) allegation may be made in popular language without technical averments or "
        "allegations of matters whose proof is nonessential. The section's substantive content and notice "
        "requirements still apply.",
        "in popular language without technical averments or allegations of matters that are not essential to be proved",
        conditions=(FORM,),
    ),
    rule(
        "581(2)(b)", "permission", DRAFTER,
        "The subsection (1) allegation may use the words of the enactment describing the offence or declaring "
        "the matters charged to be an indictable offence.",
        "in the words of the enactment that describes the offence or declares the matters charged to be an indictable offence",
        conditions=(FORM,),
    ),
    rule(
        "581(2)(c)", "permission", DRAFTER,
        "The subsection (1) allegation may be made in words sufficient to give the accused notice of the "
        "offence charged.",
        "in words that are sufficient to give to the accused notice of the offence with which he is charged",
        conditions=(FORM, "The words are sufficient to give the accused notice of the offence charged."),
    ),
    rule(
        "581(3)", "duty", DRAFTER,
        "A count must state enough circumstances of the alleged offence to give the accused reasonable "
        "information about the act or omission to be proved against them and to identify the transaction. "
        "The French uses affaire for the transaction; the exact boundary remains case dependent.",
        "A count shall contain sufficient detail of the circumstances of the alleged offence",
        conditions=("A count is framed for an alleged offence.",),
    ),
    rule(
        "581(3)", "saving", APPLY,
        "An absence or insufficiency of details outside the required description of the act or omission "
        "and identification of the transaction does not vitiate the count.",
        "but otherwise the absence or insufficiency of details does not vitiate the count",
        limb="OTHER-DETAILS",
        conditions=("The incompleteness concerns details beyond the requirements in subsection (3).",),
        overrides=(edge("exception", "continued validity of the count despite missing or insufficient other details",
                        "but otherwise the absence or insufficiency of details does not vitiate the count"),),
    ),
    rule(
        "581(4)", "duty", DRAFTER,
        "When the accused is charged with an offence under section 47 or any of sections 50 through 53, "
        "every overt act on which reliance is intended must be stated in the indictment. The operative "
        "December 13, 2018 text lists no section 49. Subsection 601(9) has its own distinct scope for amendment.",
        "every overt act that is to be relied on shall be stated in the indictment",
        conditions=("The accused is charged under section 47 or one of sections 50 through 53.",),
        definitions=(INDICTMENT,),
    ),
    rule(
        "581(5)", "permission", DRAFTER,
        "A count may refer to any section, subsection, paragraph or subparagraph of the enactment that "
        "creates the offence charged.",
        "A count may refer to any section, subsection, paragraph or subparagraph",
        conditions=("The referenced provision is in the enactment that creates the charged offence.",),
    ),
    rule(
        "581(5)", "duty", APPLY,
        "In deciding whether a count is sufficient, give consideration to any reference in the count to "
        "a section, subsection, paragraph or subparagraph of the enactment creating the offence charged.",
        "for the purpose of determining whether a count is sufficient, consideration shall be given to any such reference",
        limb="CONSIDER",
        conditions=("The sufficiency of a count containing a reference authorized by subsection (5) is being decided.",),
    ),
    rule(
        "581(6)", "saving", APPLY,
        "The Part XX rules on matters that do not render a count insufficient leave the operation of "
        "section 581 in force.",
        SECTION_581_SAVING,
        overrides=(edge("exception", SECTION_581_APPLICATION, SECTION_581_SAVING,
                        "The text excludes a restrictive reading and preserves section 581."),),
    ),
    rule(
        "582", "prohibition", "the authority deciding whether to convict",
        "Do not convict a person of high treason or first-degree murder unless the indictment specifically "
        "charges that person with that offence. Offence classification and "
        "the law on lesser included verdicts apply separately.",
        "No person shall be convicted for the offence of high treason or first degree murder unless",
        conditions=("Conviction of high treason or first-degree murder is contemplated.",
                    "The indictment does not specifically charge the person with the contemplated offence."),
        overrides=(edge("exception", "bar to conviction for high treason or first-degree murder",
                        "unless in the indictment charging the offence he is specifically charged with that offence"),),
        definitions=(PERSON, INDICTMENT),
    ),
    rule(
        "583", "saving", COURT,
        "Absence of details does not make a count in an indictment insufficient if, in the court's opinion, "
        "the count otherwise fulfils section 581. Paragraphs (a) to (h) give nonexclusive examples of omissions "
        "that do not by themselves make a count insufficient.",
        "No count in an indictment is insufficient by reason of the absence of details",
        conditions=(SECTION_581_SATISFIED,),
        overrides=(edge("exception", "continued sufficiency of an otherwise section 581-compliant count despite missing detail",
                        "No count in an indictment is insufficient by reason of the absence of details"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "583(a)", "saving", COURT,
        "Failure to name the injured person, the person intended to be injured, or the person whom there "
        "was an attempt to injure is not by itself a ground of insufficiency under section 583.",
        "it does not name the person injured or intended or attempted to be injured",
        conditions=(SECTION_581_SATISFIED,
                    "The asserted omission is failure to name the injured, intended, or attempted injury target."),
        definitions=(PERSON,),
    ),
    rule(
        "583(b)", "saving", COURT,
        "Failure to name the owner or a person who has a special property or interest in property mentioned "
        "in the count is not by itself a ground of insufficiency under section 583.",
        "it does not name the person who owns or has a special property or interest in property mentioned in the count",
        conditions=(SECTION_581_SATISFIED,
                    "The asserted omission is failure to name the owner or other holder of the specified interest."),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "583(c)", "saving", COURT,
        "If the count charges an intent to defraud, omitting the name or description of the intended target "
        "is not by itself a ground of insufficiency under section 583.",
        "it charges an intent to defraud without naming or describing the person whom it was intended to defraud",
        conditions=(SECTION_581_SATISFIED,
                    "The count alleges intent to defraud and omits the intended target's name or description."),
        definitions=(PERSON,),
    ),
    rule(
        "583(d)", "saving", COURT,
        "Failure to set out a writing that is the subject of the charge is not by itself a ground of "
        "insufficiency under section 583.",
        "it does not set out any writing that is the subject of the charge",
        conditions=(SECTION_581_SATISFIED, "The asserted omission is the writing that is the subject of the charge."),
    ),
    rule(
        "583(e)", "saving", COURT,
        "Where allegedly used words are the subject of the charge, failure to set out the words used is "
        "not by itself a ground of insufficiency under section 583.",
        "it does not set out the words used where words that are alleged to have been used are the subject of the charge",
        conditions=(SECTION_581_SATISFIED, "The allegedly used words are the subject of the charge and are omitted."),
    ),
    rule(
        "583(f)", "saving", COURT,
        "Failure to specify the means by which the alleged offence was committed is not by itself a ground "
        "of insufficiency under section 583.",
        "it does not specify the means by which the alleged offence was committed",
        conditions=(SECTION_581_SATISFIED, "The asserted omission is the alleged means of commission."),
    ),
    rule(
        "583(g)", "saving", COURT,
        "Failure to name or describe with precision a person, place or thing is not by itself a ground "
        "of insufficiency under section 583.",
        "it does not name or describe with precision any person, place or thing",
        conditions=(SECTION_581_SATISFIED, "The asserted omission concerns naming or precisely describing a person, place or thing."),
        definitions=(PERSON,),
    ),
    rule(
        "583(h)", "saving", COURT,
        "Where a person, official or authority must consent before proceedings for the offence may be "
        "instituted, failure to state in the count that consent was obtained is not by itself a ground of "
        "insufficiency under section 583. The external requirement to obtain consent still applies.",
        "state that the consent has been obtained",
        conditions=(SECTION_581_SATISFIED,
                    "Prior consent is required and the count omits the statement that it has been obtained."),
        definitions=(PERSON,),
    ),
    rule(
        "584(1)", "saving", APPLY,
        "For a count charging publication of seditious or defamatory libel, omission of the allegedly "
        "libellous words alone does not make the count insufficient. The French describes mots allégués "
        "comme diffamatoires; reserve outcomes turning on that word choice for the seditious branch. "
        "The classification, publication elements and validity of the underlying charge remain independent.",
        "No count for publishing a seditious or defamatory libel",
        limb="LIBEL",
        conditions=("The count charges publishing seditious or defamatory libel.",
                    "The sole asserted ground of insufficiency is that the count omits the allegedly libellous words."),
        overrides=(edge("exception", "continued sufficiency of the libel count despite omission of the allegedly libellous words",
                        LIBEL_OBSCENITY_SAVING,
                        "The protected status concerns an omission asserted as the sole defect in this branch."),),
        definitions=(DEFAMATORY_LIBEL,),
    ),
    rule(
        "584(1)", "saving", APPLY,
        "For a count charging sale or exhibition of an obscene book, pamphlet, newspaper or other written "
        "matter, omission of the writing alleged to be obscene alone does not make the count insufficient.",
        "or for selling or exhibiting an obscene book, pamphlet, newspaper or other written matter",
        limb="OBSCENE-WRITING",
        conditions=("The count charges selling or exhibiting an obscene book, pamphlet, newspaper or other written matter.",
                    "The sole asserted ground of insufficiency is omission of the writing alleged to be obscene."),
        overrides=(edge("exception", "continued sufficiency of the obscenity count despite omission of the allegedly obscene writing",
                        LIBEL_OBSCENITY_SAVING,
                        "The protected status concerns an omission asserted as the sole defect in this branch."),),
    ),
    rule(
        "584(2)", "permission", DRAFTER,
        "A count for publishing a libel may allege that the published matter was written in a sense whose "
        "innuendo made publication criminal. It may specify that sense without an introductory assertion "
        "explaining how the matter was written in that sense.",
        "may specify that sense without any introductory assertion",
        conditions=("The count charges publishing a libel and pleads a sense making the publication criminal by innuendo.",),
    ),
    rule(
        "584(3)", "applicationGate", "the authority applying the trial proof rule",
        "At trial of a count for publishing libel, the proof rule as to the libellous character of the "
        "published matter is satisfied by proving that character with or without innuendo. The independent "
        "requirements of the charged offence remain applicable.",
        "It is sufficient, on the trial of a count for publishing a libel, to prove that the matter published was libellous",
        conditions=("A count for publishing a libel is being tried.",),
    ),
    rule(
        "585", "saving", APPLY,
        "For a count charging perjury, a false oath or false statement, fabricating evidence, or procuring "
        "commission of one of those offences, the omission alone of the relevant tribunal authority, "
        "subject of inquiry, words used, fabricated evidence, or express denial of the truth of the words "
        "does not make the count insufficient. The French uses incitation for procuring and témoignage "
        "fabriqué for the omitted fabricated material. Reserve results affected by those wordings and keep "
        "the substantive elements and any applicable counselling rules separate.",
        "is insufficient by reason only that it does not state the nature of the authority of the tribunal",
        conditions=(
            "The count charges one of the offences or procurement forms in paragraphs (a) to (d), "
            "with the French incitation wording reserved where material.",
            "The asserted deficiency is solely an omission named in section 585.",
        ),
        overrides=(edge("exception", "continued sufficiency of a covered count despite a section 585 omission",
                        "is insufficient by reason only that it does not state"),),
    ),
    rule(
        "586", "saving", APPLY,
        "If a count alleges false pretences, fraud or an attempt or conspiracy by fraudulent means, failure "
        "to detail the nature of the false pretence, fraud or fraudulent means does not by itself make "
        "the count insufficient. Particulars may still be ordered under the different section 587 test.",
        "is insufficient by reason only that it does not set out in detail the nature of the false pretence, fraud or fraudulent means",
        conditions=("The count alleges false pretences, fraud, or an attempt or conspiracy by fraudulent means.",
                    "The sole asserted defect is missing details about the nature of the alleged pretence, fraud or means."),
        overrides=(edge("exception", "continued sufficiency of a covered count despite missing detail on the pretence, fraud or means",
                        "is insufficient by reason only that it does not set out in detail"),),
        definitions=(FALSE_PRETENCE,),
    ),
    rule(
        "587(1)", "power", COURT,
        "If satisfied that particulars are necessary for a fair trial, the court may order the prosecutor "
        "to provide them. Paragraphs (a) to (g) illustrate the scope of this power without exhausting it.",
        "A court may, where it is satisfied that it is necessary for a fair trial, order the prosecutor to furnish particulars",
        conditions=(FAIR_TRIAL,),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "587(1)(a)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to provide particulars of "
        "what is relied on to support a charge of perjury, making a false oath or false statement, fabricating "
        "evidence or counselling commission of one of those offences.",
        "of what is relied on in support of a charge of perjury",
        conditions=(FAIR_TRIAL, "The sought particulars concern the basis of one of the charges described in paragraph (a)."),
        definitions=(PROSECUTOR, COUNSELLING),
    ),
    rule(
        "587(1)(b)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to provide particulars of "
        "an alleged false pretence or fraud.",
        "of any false pretence or fraud that is alleged",
        conditions=(FAIR_TRIAL, "The sought particulars concern an alleged false pretence or fraud."),
        definitions=(PROSECUTOR, FALSE_PRETENCE),
    ),
    rule(
        "587(1)(c)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to provide particulars of "
        "an alleged attempt or conspiracy by fraudulent means.",
        "of any alleged attempt or conspiracy by fraudulent means",
        conditions=(FAIR_TRIAL, "The sought particulars concern an alleged attempt or conspiracy by fraudulent means."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "587(1)(d)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to set out the passages "
        "of a book, pamphlet, newspaper, other printing or writing relied on in support of a charge of "
        "selling or exhibiting the obscene material named in paragraph (d).",
        "setting out the passages in a book, pamphlet, newspaper or other printing or writing",
        conditions=(FAIR_TRIAL, "The sought particulars are passages relied on for the described obscenity sale or exhibition charge."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "587(1)(e)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to give further particulars "
        "describing a writing or words that are the subject of a charge.",
        "further describing any writing or words that are the subject of a charge",
        conditions=(FAIR_TRIAL, "The sought particulars describe writing or words that are the subject of a charge."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "587(1)(f)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to provide particulars "
        "further describing the means by which an offence is alleged to have been committed.",
        "further describing the means by which an offence is alleged to have been committed",
        conditions=(FAIR_TRIAL, "The sought particulars concern the alleged means of commission."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "587(1)(g)", "power", COURT,
        "On subsection (1)'s fair-trial test the court may order the prosecutor to provide particulars "
        "further describing a person, place or thing referred to in an indictment.",
        "further describing a person, place or thing referred to in an indictment",
        conditions=(FAIR_TRIAL, "The sought description concerns a person, place or thing referred to in an indictment."),
        definitions=(PROSECUTOR, PERSON, INDICTMENT),
    ),
    rule(
        "587(2)", "permission", COURT,
        "To decide whether a particular is required, the court may consider any evidence that has been taken.",
        "the court may give consideration to any evidence that has been taken",
        conditions=("The court is deciding whether a particular is required.",),
    ),
    rule(
        "587(3)(a)", "duty", "the authority responsible for giving the copy",
        "When a particular is delivered under section 587, a copy must be given without charge to the accused "
        "or the accused's counsel.",
        "a copy shall be given without charge to the accused or his counsel",
        conditions=(DELIVERY,),
    ),
    rule(
        "587(3)(b)", "duty", "the authority responsible for the court record",
        "When a particular is delivered under section 587, the particular must be entered in the record.",
        "the particular shall be entered in the record",
        conditions=(DELIVERY,),
    ),
    rule(
        "587(3)(c)", "duty", "the authority conducting the trial",
        "When a particular is delivered under section 587, the trial must proceed in every respect as if "
        "the indictment had been amended to conform with the particular. This is the trial treatment "
        "specified by subsection (3), with formal amendments under their separate authority.",
        "the trial shall proceed in all respects as if the indictment had been amended to conform with the particular",
        conditions=(DELIVERY,),
        overrides=(edge("deeming", "indictment treated at trial as amended to conform with the delivered particular",
                        "as if the indictment had been amended to conform with the particular"),),
        definitions=(INDICTMENT,),
    ),
]

COMBINATIONS = (
    ("CC-581-3-OTHER-DETAILS", "continued validity of the count despite missing or insufficient other details", "exception"),
    ("CC-581-6", SECTION_581_APPLICATION, "exception"),
    ("CC-582", "bar to conviction for high treason or first-degree murder", "exception"),
    ("CC-583", "continued sufficiency of an otherwise section 581-compliant count despite missing detail", "exception"),
    ("CC-587-3-c", "indictment treated at trial as amended to conform with the delivered particular", "deeming"),
)
GOLDEN = {
    "CC-581-4": "duty",
    "CC-582": "prohibition",
    "CC-583-h": "saving",
    "CC-584-1-LIBEL": "saving",
    "CC-585": "saving",
    "CC-586": "saving",
    "CC-587-1": "power",
    "CC-587-2": "permission",
    "CC-587-3-c": "duty",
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
        raise ValueError(f"Expected exactly one Body entry per scoped section in {path}")
    if any(section.findtext("Label") in SCOPE for section in statute.findall("Schedule//Section")):
        raise ValueError(f"Unexpected prospective parallel entry in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    if any(node.find("Text/Repealed") is not None for node in body.values()):
        raise ValueError(f"Unexpected repeal marker within the scope in {path}")
    for provision in ("581(4)", "584(1)"):
        if provision_node(body, provision).get(LIMS + "inforce-start-date") != "2018-12-13":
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
        "-- Criminal Code Part XX ss. 581–587. Claim #1519, statement hash stmt-f318c88c.",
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
        lines.extend([
            "    amounts := [],",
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
        "theorem delivered_particular_activates_three_trial_duties :",
        f"  rule_CC_587_3_a.conditions = {lean_strings((DELIVERY,))} ∧",
        f"  rule_CC_587_3_b.conditions = {lean_strings((DELIVERY,))} ∧",
        f"  rule_CC_587_3_c.conditions = {lean_strings((DELIVERY,))} := by decide",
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

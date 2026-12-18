#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 574–580 for claim #1510."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-indictment-preferral"
MODULE = "CcJuryIndictmentPreferral"
SCOPE = ("574", "575", "576", "577", "578", "579", "579.001", "579.01", "579.1", "580")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
AG = "CC-2-AG"
PERSON = "CC-2-PERSON"
PROSECUTOR = "CC-2-PROSECUTOR"
INDICTMENT = "CC-2-IND"
AGREEMENT = "CC-579.001-5"
COURT = "the court before which proceedings commence or recommence"
CLERK = "the clerk or other proper officer of the court"
APPLY = "the authority applying the provision"
AG_OR_COUNSEL = "the Attorney General or counsel instructed for that purpose"
FEDERAL_INTERVENER = "the Attorney General of Canada, the appointed Director of Public Prosecutions, or counsel instructed for that purpose"
PRIVATE_NON_INTERVENTION = "A prosecutor other than the Attorney General conducts the prosecution and the Attorney General does not intervene."
ORDERED_FOR_TRIAL = "The person has been ordered to stand trial."
PRE_CLEARANCE_STOP = "The clerk or other proper court officer enters the stay directed under subsection (1)."
ORDINARY_ENTRY = "The stay direction under subsection (1) is entered on the record."
ADDED_OFFENCE_TREATMENT = "ordinary treatment of the added offence under subsection 574(2)"
COURT_ATTENDANCE = (
    "Notice of recommencement was given under subsection 579(2), or the indictment was filed with this court.",
    "The court considers compelling attendance necessary.",
)
EXTERNAL = {
    "cc-foundations-general-rules.json": {AG: "FoundationsGeneral.rule_CC_2_AG.id"},
    "cc-appeals-supreme-court-rules.json": {
        PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        PROSECUTOR: "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
    },
    "f6-rules.json": {INDICTMENT: '"CC-2-IND"'},
}
PROVIDERS = ("FoundationsGeneral", "CcAppealsSupremeCourt")


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), overrides=(), definitions=(), amounts=()):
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
    rule(
        "574(1)", "power", "the prosecutor",
        "Subject to subsection (3), the prosecutor may prefer an indictment against a person ordered to stand trial. "
        "The available charges are those in paragraph (a) or (b), whether or not the charges were in one information. "
        "Read the independently authorized direct-indictment routes in section 577 separately.",
        "the prosecutor may, whether the charges were included in one information or not, prefer an indictment",
        conditions=(ORDERED_FOR_TRIAL,),
        overrides=(edge("subjectTo", "574(3)", "Subject to subsection (3)"),),
        definitions=(PROSECUTOR, PERSON, INDICTMENT),
    ),
    rule(
        "574(1)(a)", "power", "the prosecutor",
        "Under subsection (1), the prosecutor may include any charge on which the person was ordered to stand trial.",
        "any charge on which that person was ordered to stand trial",
        conditions=(ORDERED_FOR_TRIAL, "The charge is one on which the person was ordered to stand trial."),
        definitions=(PROSECUTOR, PERSON),
    ),
    rule(
        "574(1)(b)", "power", "the prosecutor",
        "Under subsection (1), the prosecutor may include a charge founded on facts disclosed by evidence taken "
        "on the preliminary inquiry, in addition to or in substitution for a charge on which the person was "
        "ordered to stand trial.",
        "any charge founded on the facts disclosed by the evidence taken on the preliminary inquiry",
        conditions=(ORDERED_FOR_TRIAL, "The preliminary inquiry evidence disclosed facts founding this charge."),
        definitions=(PROSECUTOR, PERSON),
    ),
    rule(
        "574(1.1)", "power", "the prosecutor",
        "Subject to subsection (3), the prosecutor may prefer an indictment for a charge set out in one or more "
        "informations, or an included charge, after the person has elected, re-elected or been deemed to elect "
        "on those informations, under the no-request or no-entitlement condition. The English describes the "
        "person's lack of a request or entitlement under subsection 536(4) or 536.1(3). The French describes "
        "neither party having requested or having the right to request. Reserve outcomes turning on an inquiry "
        "request or entitlement of the other party.",
        "after the person has made an election, re-election or deemed election",
        conditions=(
            "The English condition is that the person did not request a preliminary inquiry into the charge "
            "under subsection 536(4) or 536.1(3) or was not entitled to request one. The French addresses the "
            "request or entitlement of the parties. Apply the two texts with the incorporated inquiry provisions.",
            "The person has made an election, re-election or deemed election on the information or informations.",
            "The charge was set out in the information or informations or is an included charge.",
        ),
        overrides=(edge("subjectTo", "574(3)", "subject to subsection (3)"),),
        definitions=(PROSECUTOR, PERSON, INDICTMENT),
    ),
    rule(
        "574(1.2)", "power", "the prosecutor",
        "If the available preferrals include charges under both subsections (1) and (1.1), the prosecutor may "
        "combine one or more subsection (1) charges and one or more subsection (1.1) charges, including included "
        "charges, in one indictment. Subsection (3) governs private non-intervened preferral on this route.",
        "the prosecutor may prefer a single indictment",
        conditions=("An indictment may be preferred under each of subsections (1) and (1.1).",),
        definitions=(PROSECUTOR, INDICTMENT),
    ),
    rule(
        "574(2)", "permission", "the prosecutor",
        "An indictment preferred under any of subsections (1) to (1.2) may include a charge outside those "
        "subsections with the accused's consent. The added offence may be dealt with, tried, determined and "
        "punished as though the accused had been ordered to stand trial on it. The distinct subsection 478(3) "
        "rule applies where the offence was committed wholly in another province.",
        "may, if the accused consents, include a charge that is not referred to in those subsections",
        conditions=(
            "An indictment is preferred under subsection (1), (1.1) or (1.2).",
            "The added charge is outside those subsections and the accused consents to its inclusion.",
        ),
        overrides=(edge("deeming", "added offence treated as one on which the accused was ordered to stand trial",
                        "as if it were an offence in respect of which the accused had been ordered to stand trial",
                        "The fiction governs dealing with, trying, determining and punishing the added offence."),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "574(2)", "applicationGate", APPLY,
        "Subsection 478(3) applies to the otherwise eligible additional charge where the offence was committed "
        "wholly in a province other than the one in which the accused is before the court. The French refers "
        "to the province where the trial occurs. Reserve outcomes depending on that forum distinction. "
        "The incorporated procedure retains its own consent, guilty plea, jurisdiction and offence conditions.",
        "However, if the offence was committed wholly in a province other than that in which the accused is before the court",
        limb="OTHER-PROVINCE",
        conditions=(
            "The additional charge falls within the consent and preferral predicate of subsection 574(2).",
            "The offence was committed wholly in a province other than the operative forum province, "
            "with the English appearance and French trial wording reserved where material.",
        ),
        overrides=(edge("exception", ADDED_OFFENCE_TREATMENT, "However, if the offence was committed wholly",
                        "Subsection 478(3) qualifies the ordinary deemed treatment where the territorial "
                        "predicate applies. Consent under subsection 574(2) still governs the addition."),),
    ),
    rule(
        "574(3)", "prohibition", "the prosecutor other than the Attorney General",
        "For a prosecution conducted by a prosecutor other than the Attorney General in which the Attorney General "
        "does not intervene, preferral before a court under any of subsections (1) to (1.2) requires a written "
        "order. The English names a judge of that court. The French names the court or a judge of that court. "
        "Reserve outcomes turning on that issuer difference.",
        "without the written order of a judge of that court",
        conditions=(PRIVATE_NON_INTERVENTION,
                    "The contemplated preferral before a court is under subsection (1), (1.1) or (1.2)."),
        overrides=(edge("exception", "private non-intervened indictment preferral bar",
                        "without the written order of a judge of that court"),),
        definitions=(PROSECUTOR, AG, INDICTMENT),
    ),
    rule(
        "576(1)", "prohibition", "anyone proposing to prefer an indictment",
        "An indictment may be preferred only as provided in the Criminal Code.",
        "Except as provided in this Act, no indictment shall be preferred",
        overrides=(edge("exception", "prohibition on preferring an indictment", "Except as provided in this Act"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "576(2)", "prohibition", "anyone proposing to lay or grant a criminal information",
        "A criminal information may not be laid or granted. The provision's other prohibition concerns bills of "
        "indictment before a grand jury. The French expressly names the historical criminal information instrument.",
        "No criminal information shall be laid or granted",
        limb="CRIMINAL-INFORMATION",
    ),
    rule(
        "576(2)", "prohibition", "anyone proposing to prefer a bill of indictment before a grand jury",
        "A bill of indictment may not be preferred before a grand jury.",
        "no bill of indictment shall be preferred before a grand jury",
        limb="GRAND-JURY",
        definitions=(INDICTMENT,),
    ),
    rule(
        "576(3)", "prohibition", "the authority conducting the trial",
        "No person may be tried on a coroner's inquisition.",
        "No person shall be tried on a coroner’s inquisition",
        definitions=(PERSON,),
    ),
    rule(
        "577", "power", "the prosecutor preferring the direct indictment",
        "Despite section 574, an indictment may be preferred upon the applicable authorization under paragraph "
        "(a) or (b). This power extends to an accused who lacked an opportunity to request a preliminary inquiry, "
        "an inquiry that began and was unfinished, or an inquiry that was held and resulted in discharge. "
        "The three examples are nonexclusive.",
        "Despite section 574, an indictment may be preferred",
        conditions=("The authorization in paragraph (a) or (b) for this prosecution is met.",),
        overrides=(edge("notwithstanding", "574", "Despite section 574",
                        "The override addresses section 574 as a whole, including its ordinary preferral restrictions."),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "577(a)", "applicationGate", "the Attorney General or Deputy Attorney General",
        "For section 577, in a prosecution conducted by or intervened in by the Attorney General, the personal "
        "written consent of the Attorney General or Deputy Attorney General must be filed in court.",
        "the personal consent in writing of the Attorney General or Deputy Attorney General is filed in court",
        conditions=("The Attorney General conducts the prosecution or intervenes in it.",),
        definitions=(AG,),
    ),
    rule(
        "577(b)", "applicationGate", "a judge of the court",
        "For section 577, in the other prosecutions outside paragraph (a), a judge of the court must order "
        "the direct preferral.",
        "in any other case, a judge of the court so orders",
        conditions=("The Attorney General neither conducts the prosecution nor intervenes in it.",),
        definitions=(AG,),
    ),
    rule(
        "578(1)", "power", COURT,
        "After notice of recommencement under subsection 579(2) or filing the indictment with the court where "
        "proceedings commence or recommence, that court may, if it considers it necessary, issue a summons under "
        "paragraph (a) or arrest warrant under paragraph (b) for the accused or defendant. The purpose is to "
        "compel attendance before that court to answer the charge described in the indictment.",
        "to compel him to attend before the court to answer the charge described in the indictment",
        conditions=COURT_ATTENDANCE,
        definitions=(INDICTMENT,),
    ),
    rule(
        "578(1)(a)", "power", COURT,
        "If the subsection (1) prerequisites are met, the court may issue a summons to the accused or defendant "
        "to compel attendance to answer the indictment charge.",
        "a summons addressed to",
        conditions=COURT_ATTENDANCE,
        definitions=(INDICTMENT,),
    ),
    rule(
        "578(1)(b)", "power", COURT,
        "If the subsection (1) prerequisites are met, the court may issue an arrest warrant for the accused or "
        "defendant to compel attendance to answer the indictment charge.",
        "a warrant for the arrest of",
        conditions=COURT_ATTENDANCE,
        definitions=(INDICTMENT,),
    ),
    rule(
        "578(2)", "applicationGate", APPLY,
        "When a summons or warrant is issued under subsection (1), Part XVI applies with the modifications the "
        "circumstances require.",
        "The provisions of Part XVI apply with such modifications as the circumstances require",
        conditions=("A summons or warrant is issued under subsection (1).",),
    ),
    rule(
        "579(1)", "power", AG_OR_COUNSEL,
        "For the December 18, 2019 text in force at the source pin, the Attorney General or counsel instructed "
        "for that purpose may, after proceedings relating to an accused or defendant commence and before judgment, "
        "direct the clerk or other proper court officer to enter a stay by the Attorney General's or counsel's "
        "direction, as applicable. The separate preclearance stay in section 579.001 has its own predicates.",
        "may, at any time after any proceedings in relation to an accused or a defendant are commenced and before judgment",
        conditions=("Proceedings relating to an accused or defendant have commenced and judgment has not been given.",),
        definitions=(AG,),
    ),
    rule(
        "579(1)", "duty", CLERK,
        "The clerk or other proper court officer must make the stay entry when so directed under this subsection. "
        "The French expressly specifies immediate entry.",
        "the entry shall then be made",
        limb="ENTRY",
        conditions=("The Attorney General or instructed counsel issues the subsection (1) direction.",),
        definitions=(AG,),
    ),
    rule(
        "579(1)", "applicationGate", APPLY,
        "Upon the subsection (1) entry, the proceedings stay and any undertaking or release order relating to "
        "those proceedings is vacated.",
        "the proceedings shall be stayed accordingly and any undertaking or release order relating to the proceedings is vacated",
        limb="EFFECT",
        conditions=(ORDINARY_ENTRY,),
        overrides=(edge("exception", "undertaking or release order relating to the stayed proceedings",
                        "is vacated"),),
    ),
    rule(
        "579(2)", "permission", AG_OR_COUNSEL,
        "Proceedings stayed under subsection (1) may be recommenced through notice from the Attorney General "
        "or counsel instructed for that purpose to the clerk of the court that entered the stay. No new "
        "information or indictment is required. The governing deadline is the earlier of the one-year "
        "post-entry limit and expiry of the original time within which proceedings could have commenced.",
        "without laying a new information or preferring a new indictment",
        conditions=(
            "The proceedings were stayed under subsection (1).",
            "The Attorney General or instructed counsel gives the specified clerk notice within one year after "
            "the stay entry or before expiry of the time for commencing the proceedings, whichever is earlier.",
        ),
        definitions=(AG, INDICTMENT),
        amounts=(("outer notice time (years after stay entry)", 1, 1),),
    ),
    rule(
        "579(2)", "applicationGate", APPLY,
        "Proceedings stayed under subsection (1) are deemed never to have commenced if no subsection (2) notice "
        "is given within one year after entry or before expiry of the time in which they could have commenced, "
        "whichever occurs earlier. This is the general stay deadline.",
        "the proceedings shall be deemed never to have been commenced",
        limb="LATE-NOTICE",
        conditions=(
            "The proceedings were stayed under subsection (1).",
            "The earlier applicable notice limit passes with no notice under subsection (2).",
        ),
        overrides=(edge("deeming", "commencement of proceedings stayed under subsection 579(1)",
                        "shall be deemed never to have been commenced"),),
        amounts=(("outer notice time (years after stay entry)", 1, 1),),
    ),
    rule(
        "579.001(1)", "duty", AG_OR_COUNSEL,
        "After proceedings relating to an act or omission of a preclearance officer within section 5 of the "
        "Preclearance Act, 2016 commence and before judgment, the Attorney General or instructed counsel must "
        "direct the clerk or other proper court officer to record a stay by the Attorney General's direction "
        "if the United States government supplied Article X(14) notice of exercising primary criminal jurisdiction.",
        "shall, at any time after proceedings in relation to an act or omission of a preclearance officer",
        conditions=(
            "The proceedings concern an act or omission of a preclearance officer as defined in section 5 of "
            "the Preclearance Act, 2016 and have commenced but judgment has not been given.",
            "The United States government gave Article X(14) notice exercising primary criminal jurisdiction.",
        ),
        definitions=(AG, AGREEMENT),
    ),
    rule(
        "579.001(2)", "duty", CLERK,
        "The clerk or other court officer must enter the subsection (1) stay immediately upon that direction.",
        "shall make the entry immediately after being so directed",
        conditions=("A stay entry is directed under subsection (1).",),
    ),
    rule(
        "579.001(2)", "applicationGate", APPLY,
        "On entry of the preclearance stay, the proceedings are stayed and any recognizance relating to "
        "them is vacated.",
        "the proceedings are stayed and any recognizance relating to the proceedings is vacated",
        limb="EFFECT",
        conditions=(PRE_CLEARANCE_STOP,),
        overrides=(edge("exception", "recognizance relating to the preclearance proceedings", "is vacated"),),
    ),
    rule(
        "579.001(3)", "permission", AG_OR_COUNSEL,
        "Proceedings stayed under section 579.001 may recommence without a new information or indictment "
        "if the Attorney General or instructed counsel notifies the clerk or other court officer of an "
        "event in paragraph (a) or (b). Subsection (4) gives the inclusive first-anniversary notice limit.",
        "The proceedings may be recommenced without laying a new information or preferring a new indictment",
        conditions=(
            "A stay was entered under section 579.001.",
            "The Attorney General or instructed counsel gives the clerk or other court officer notice of a "
            "paragraph (a) or (b) event on or before the first anniversary of the stay entry.",
        ),
        definitions=(AG, INDICTMENT),
    ),
    rule(
        "579.001(3)(a)", "applicationGate", AG_OR_COUNSEL,
        "The first notice route under subsection (3) concerns notice of waiver from the United States government "
        "under Article X(15) of the Agreement.",
        "the Government of the United States has provided notice of waiver",
        conditions=("The United States government has given Article X(15) notice of waiver.",),
        definitions=(AGREEMENT,),
    ),
    rule(
        "579.001(3)(b)", "applicationGate", AG_OR_COUNSEL,
        "The alternate notice route under subsection (3) requires both that the United States government has "
        "declined or is unable to prosecute the accused and that the accused has returned to Canada.",
        "the Government of the United States has declined, or is unable, to prosecute the accused",
        conditions=("The United States government has declined or is unable to prosecute the accused.",
                    "The accused has returned to Canada."),
    ),
    rule(
        "579.001(4)", "applicationGate", APPLY,
        "If the Attorney General or counsel does not give subsection (3) notice on or before the first "
        "anniversary of the stay entry, the proceedings are deemed never to have commenced.",
        "on or before the first anniversary of the day on which the stay of proceedings was entered",
        conditions=("A preclearance stay was entered.",
                    "No subsection (3) notice was given on or before the first anniversary of its entry."),
        overrides=(edge("deeming", "commencement of proceedings stayed under section 579.001",
                        "the proceedings are deemed never to have been commenced"),),
        amounts=(("inclusive stay-entry anniversary (years)", 1, 1),),
    ),
    rule(
        "579.001(5)", "definition", "the Criminal Code",
        "For section 579.001, Agreement means the Canadian and United States governments' Agreement on Land, "
        "Rail, Marine, and Air Transport Preclearance, done in Washington on March 16, 2015.",
        "Agreement means the Agreement on Land, Rail, Marine, and Air Transport Preclearance",
        conditions=("The term Agreement is used in section 579.001.",),
    ),
    rule(
        "579.01", "permission", "the intervening Attorney General",
        "An Attorney General who intervenes and does not stay the proceedings under section 579 may, without "
        "conducting them, call witnesses, examine and cross-examine witnesses, submit evidence and make submissions. "
        "The French uses a disjunctive join before the evidence and submissions phrase. Reserve an outcome "
        "turning on that enumeration.",
        "without conducting the proceedings, call witnesses, examine and cross-examine witnesses",
        conditions=("The Attorney General intervenes and does not stay the proceedings under section 579.",),
        definitions=(AG,),
    ),
    rule(
        "579.1(1)", "power", FEDERAL_INTERVENER,
        "The Attorney General of Canada, Director of Public Prosecutions appointed under subsection 3(1) of "
        "the Director of Public Prosecutions Act, or counsel instructed for that purpose may intervene only "
        "when all four conditions are met. The power relates to an offence for which the identified authority "
        "may commence or conduct proceedings. A general statutory power to prosecute is the French wording "
        "for this condition.",
        "or counsel instructed by him or her for that purpose, may intervene in proceedings",
        conditions=(
            "The proceeding concerns an offence for which the identified federal authority has the power to "
            "commence or conduct a proceeding.",
            "The proceedings were not instituted by an Attorney General.",
            "Judgment has not been rendered.",
            "The provincial Attorney General where proceedings were taken has not intervened.",
        ),
        definitions=(AG,),
    ),
    rule(
        "579.1(2)", "applicationGate", APPLY,
        "Sections 579 and 579.01 apply with the adaptations the circumstances require to proceedings in "
        "which the Attorney General of Canada or Director of Public Prosecutions intervenes under this section.",
        "Sections 579 and 579.01 apply, with any modifications that the circumstances require",
        conditions=("The Attorney General of Canada or the Director of Public Prosecutions intervenes under section 579.1.",),
        definitions=(AG,),
    ),
    rule(
        "580", "applicationGate", APPLY,
        "An indictment on paper in Form 4 is sufficient on the face of section 580. The French describes "
        "an indictment in writing according to Form 4. Reserve any case turning on the paper/writing "
        "distinction or an alternative sufficiency route such as the general forms rule in subsection 849(1).",
        "An indictment is sufficient if it is on paper and is in Form 4",
        conditions=("The indictment is on paper in Form 4, with the French written-form wording reserved where material.",),
        definitions=(INDICTMENT,),
    ),
]

COMBINATIONS = (
    ("CC-574-1", "574(3)", "subjectTo"),
    ("CC-574-1.1", "574(3)", "subjectTo"),
    ("CC-574-2-OTHER-PROVINCE", ADDED_OFFENCE_TREATMENT, "exception"),
    ("CC-577", "574", "notwithstanding"),
    ("CC-579-2-LATE-NOTICE", "commencement of proceedings stayed under subsection 579(1)", "deeming"),
    ("CC-579.001-4", "commencement of proceedings stayed under section 579.001", "deeming"),
)
GOLDEN = {
    "CC-574-1.2": "power",
    "CC-574-3": "prohibition",
    "CC-577-a": "applicationGate",
    "CC-579-1": "power",
    "CC-579.001-1": "duty",
    "CC-579.001-5": "definition",
    "CC-579.1-1": "power",
    "CC-580": "applicationGate",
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
    root = ElementTree.parse(path).getroot()
    rows = {label: [section for section in root.findall("Body/Section") if section.findtext("Label") == label]
            for label in SCOPE}
    if any(len(nodes) != 1 for nodes in rows.values()):
        raise ValueError(f"Expected exactly one Body entry per scoped section in {path}")
    if any(section.findtext("Label") in SCOPE for section in root.findall("Schedule//Section")):
        raise ValueError(f"Unexpected prospective parallel entry in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    if {label for label, node in body.items() if node.find("Text/Repealed") is not None} != {"575"}:
        raise ValueError(f"Unexpected repeal inventory in {path}")
    amendments = {"574": "2019-09-19", "577": "2004-06-01", "579": "2019-12-18",
                  "579.001": "2019-08-15", "579.1": "2019-09-19"}
    for label, date in amendments.items():
        if body[label].get(LIMS + "lastAmendedDate") != date:
            raise ValueError(f"Unexpected amendment date for {label} in {path}")
    return body


def check():
    sources = [load_body(SOURCE / source) for source in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["section"] for item in DATA} != set(SCOPE) - {"575"}:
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
        "-- Criminal Code Part XX ss. 574–580. Claim #1510, statement hash stmt-fac3c78f.",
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
        "theorem preclearance_uses_local_agreement :",
        "  rule_CC_579_001_1.defLinks.contains rule_CC_579_001_5.id = true ∧",
        "  rule_CC_579_001_3_a.defLinks.contains rule_CC_579_001_5.id = true := by decide",
        "",
        "theorem separate_notice_deadlines :",
        '  rule_CC_579_2_LATE_NOTICE.amounts = [("outer notice time (years after stay entry)", ⟨1, 1⟩)] ∧',
        '  rule_CC_579_001_4.amounts = [("inclusive stay-entry anniversary (years)", ⟨1, 1⟩)] := by decide',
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
          f"{sum(len(item['amounts']) for item in DATA)} exact literals; "
          f"{len(COMBINATIONS)} combination and {len(GOLDEN) + 2} Lean golden checks")
    print("all bilingual designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

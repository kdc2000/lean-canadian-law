#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 588–598 for claim #1524."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-joinder-bench-warrants"
MODULE = "CcJuryJoinderBenchWarrants"
SCOPE = ("588", "589", "590", "591", "592", "593", "597", "598")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
INDICTMENT = "CC-2-IND"
PERSON = "CC-2-PERSON"
PROPERTY = "CC-2-PROP"
ACCESSORY = "CC-23-1"
AG = "CC-2-AG"
PROVINCIAL_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
MURDER = ("CC-229-a-i", "CC-229-a-ii", "CC-229-b", "CC-229-c")
COURT = "the court"
DRAFTER = "the authority framing the indictment or counts"
APPLY = "the authority applying the procedural rule"
SEVERANCE = "The court is satisfied that the interests of justice require the severance."
DURING_TRIAL = "The court makes a subsection (3) order during the trial."
ALTERNATIVE_COUNT = (
    "The count charges different matters, acts or omissions as alternatives taken from the enactment "
    "describing the offence or declaring those matters, acts or omissions indictable."
)
DEFENCE_APPLICATION = (
    "The application is made at a stage of the accused's trial.",
    "The accused relies on embarrassment of the defence from the way the count is framed.",
)
MURDER_JOINDER = "Joinder of an indictable count other than murder with a murder count is proposed."
MURDER_EXCEPTION = "the bar to joinder of an indictable count other than murder with a murder count"
JOINT_PROPERTY_COUNT = "The same indictment charges an offence under section 354 or 355.4 or paragraph 356(1)(b)."
JURY_ELECTION = (
    "The person comes within subsection 597(1).",
    "The person has elected or is deemed to have elected trial before a court composed of a judge and jury.",
    "At the time of the trial attendance failure, the person had not re-elected trial by a court composed "
    "of a judge without a jury or by a provincial court judge without a jury.",
)
JURY_BAR = "bar to trial by judge and jury under subsection 598(1)"
NO_JURY = "By operation of subsection 598(1), the accused may not be tried by a court composed of a judge and jury."

EXTERNAL = {
    "f6-rules.json": {INDICTMENT: '"CC-2-IND"'},
    "cc-appeals-supreme-court-rules.json": {
        PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        PROVINCIAL_JUDGE: "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id",
    },
    "cc-foundations-general-rules.json": {
        AG: "FoundationsGeneral.rule_CC_2_AG.id",
        PROPERTY: "FoundationsGeneral.rule_CC_2_PROP.id",
    },
    "cc-parties-defences-rules.json": {ACCESSORY: "PartiesDefences.rule_CC_23_1.id"},
    "cc-murder-manslaughter-rules.json": {
        "CC-229-a-i": "MurderManslaughter.rule_CC_229_a_i.id",
        "CC-229-a-ii": "MurderManslaughter.rule_CC_229_a_ii.id",
        "CC-229-b": "MurderManslaughter.rule_CC_229_b.id",
        "CC-229-c": "MurderManslaughter.rule_CC_229_c.id",
    },
}
PROVIDERS = ("CcAppealsSupremeCourt", "FoundationsGeneral", "PartiesDefences", "MurderManslaughter")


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
        "588", "applicationGate", APPLY,
        "For an indictment or proceeding against another person for an offence on or in respect of real or "
        "personal property, deem it to be the property of the person having by law its management, control "
        "or custody. The deemed ownership operates for that indictment or proceeding.",
        "be deemed to be the property of the person who has the management, control or custody of it",
        conditions=(
            "A person has by law management, control or custody of the real or personal property.",
            "The indictment or proceeding is against another person for an offence on or in respect of that property.",
        ),
        overrides=(edge("deeming", "property treated as that of its lawful manager, controller or custodian",
                        "be deemed to be the property of the person who has the management, control or custody of it"),),
        definitions=(INDICTMENT, PERSON, PROPERTY),
    ),
    rule(
        "589", "prohibition", DRAFTER,
        "Do not join an indictable count other than murder with a murder count in an indictment unless the "
        "non-murder count arises from the same transaction as a murder count or the accused signifies "
        "consent to joinder. The general joinder permission in subsection 591(1) is subject to this restriction.",
        "No count that charges an indictable offence other than murder shall be joined",
        conditions=(MURDER_JOINDER, "Neither paragraph (a) nor paragraph (b) is satisfied."),
        overrides=(edge("exception", MURDER_EXCEPTION, "unless",
                        "Each of paragraphs (a) and (b) supplies a separate exception to the joinder restriction."),),
        definitions=(INDICTMENT, *MURDER),
    ),
    rule(
        "589(a)", "exemption", APPLY,
        "A non-murder indictable count arising from the same transaction as a murder count falls within the "
        "paragraph (a) exception to the section 589 restriction. The French speaks of the same affaire.",
        "arises out of the same transaction as a count that charges murder",
        conditions=(MURDER_JOINDER, "The non-murder indictable count and a murder count arise from the same transaction."),
        definitions=MURDER,
    ),
    rule(
        "589(b)", "exemption", APPLY,
        "The accused's signified consent to joinder satisfies the paragraph (b) exception to the section "
        "589 restriction. It is an alternative to the same-transaction exception.",
        "the accused signifies consent to the joinder of the counts",
        conditions=(MURDER_JOINDER, "The accused signifies consent to joinder of the counts."),
    ),
    rule(
        "590(1)", "saving", APPLY,
        "A count remains protected against an objection based only on the statutory alternative framing "
        "in paragraph (a), or against an objection based only on being double or multifarious in paragraph "
        "(b). The separate defence application under subsection (2) remains available.",
        "A count is not objectionable by reason only that",
        conditions=("The sole asserted ground of objection is the paragraph (a) or (b) circumstance.",),
        overrides=(edge("exception", "continued validity of the count against either specified sole ground of objection",
                        "A count is not objectionable by reason only that"),),
    ),
    rule(
        "590(1)(a)", "saving", APPLY,
        "A count is not objectionable on the sole ground that it alleges several different matters, acts "
        "or omissions in the alternative when the enactment describes those same alternatives as an "
        "indictable offence. Subsection (2) supplies the distinct defence application.",
        "it charges in the alternative several different matters, acts or omissions",
        conditions=(
            "The objection rests only on the count alleging multiple alternative matters, acts or omissions.",
            "Those alternatives appear as alternatives in an enactment describing them as an indictable offence.",
        ),
    ),
    rule(
        "590(1)(b)", "saving", APPLY,
        "A count is not objectionable solely because it is double or multifarious. The distinct defence "
        "application under subsection (2) remains available.",
        "it is double or multifarious",
        conditions=("The sole ground of objection is that the count is double or multifarious.",),
    ),
    rule(
        "590(2)(a)", "permission", "the accused",
        "At any stage of trial, the accused may ask the court to amend or divide a statutory-alternatives "
        "count on the ground that its framing embarrasses the defence. The court's order has its own "
        "subsection (3) threshold.",
        "charges in the alternative different matters, acts or omissions",
        conditions=(*DEFENCE_APPLICATION, ALTERNATIVE_COUNT),
    ),
    rule(
        "590(2)(b)", "permission", "the accused",
        "At any stage of trial, the accused may ask the court to amend or divide a count that is double "
        "or multifarious on the ground that its framing embarrasses the defence.",
        "is double or multifarious",
        conditions=(*DEFENCE_APPLICATION, "The count is double or multifarious."),
    ),
    rule(
        "590(3)", "power", COURT,
        "The court may order amendment of the count or its division into two or more counts if satisfied "
        "that the ends of justice require it.",
        "The court may, where it is satisfied that the ends of justice require it",
        conditions=("The court is satisfied that the ends of justice require amendment or division of the count.",),
    ),
    rule(
        "590(3)", "permission", DRAFTER,
        "When the court divides the count under subsection (3), a formal commencement may be inserted "
        "before each resulting count.",
        "a formal commencement may be inserted before each of the counts into which it is divided",
        limb="FORMAL-COMMENCEMENT",
        conditions=("The court orders division of the count into two or more counts under subsection (3).",),
    ),
    rule(
        "591(1)", "permission", DRAFTER,
        "Subject to section 589's restriction on joinder with murder counts, any number of counts for any "
        "number of offences may be joined in the same indictment. Counts in that indictment must be "
        "distinguished as shown in Form 4.",
        "any number of counts for any number of offences may be joined in the same indictment",
        overrides=(edge("subjectTo", "589", "Subject to section 589"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "591(1)", "duty", DRAFTER,
        "Distinguish the counts joined in the same indictment in the manner shown in Form 4.",
        "the counts shall be distinguished in the manner shown in Form 4",
        limb="FORM-4",
        conditions=("The indictment contains joined counts under subsection (1).",),
        definitions=(INDICTMENT,),
    ),
    rule(
        "591(2)", "permission", APPLY,
        "When an indictment has more than one count, each count may be treated as a separate indictment.",
        "each count may be treated as a separate indictment",
        conditions=("The indictment has more than one count.",),
        overrides=(edge("deeming", "treatment of each count as a separate indictment",
                        "each count may be treated as a separate indictment",
                        "This procedural treatment is permitted under the stated multiple-count predicate."),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "591(3)(a)", "power", COURT,
        "If satisfied the interests of justice require it, the court may order that the accused or defendant "
        "be tried separately on one or more counts.",
        "that the accused or defendant be tried separately on one or more of the counts",
        conditions=(SEVERANCE,),
    ),
    rule(
        "591(3)(b)", "power", COURT,
        "Where there is more than one accused or defendant and the interests of justice require it to the "
        "court's satisfaction, the court may order separate trials for one or more of them on one or more "
        "counts. The French uses an inclusive plural referring to the accused or defendants, and an "
        "outcome turning on the grouping wording is reserved.",
        "that one or more of them be tried separately on one or more of the counts",
        conditions=(SEVERANCE, "There is more than one accused or defendant."),
    ),
    rule(
        "591(4)", "power", COURT,
        "The court may make an order under subsection (3) before or during trial. During trial, the "
        "resulting jury discharge on the specified counts follows separately.",
        "An order under subsection (3) may be made before or during the trial",
        conditions=("The timing concerns a subsection (3) severance order.",),
    ),
    rule(
        "591(4)(a)", "duty", "the authority governing the jury's verdict duties",
        "For a subsection (3) order made during trial, the jury is discharged from giving a verdict on "
        "the counts on which the trial does not proceed.",
        "on which the trial does not proceed",
        conditions=(DURING_TRIAL, "The counts are ones on which the trial does not proceed."),
    ),
    rule(
        "591(4)(b)", "duty", "the authority governing the jury's verdict duties",
        "For a subsection (3) order made during trial, the jury is discharged from giving a verdict on "
        "the counts in respect of the accused or defendant granted a separate trial.",
        "in respect of the accused or defendant who has been granted a separate trial",
        conditions=(DURING_TRIAL,
                    "The counts concern the accused or defendant granted a separate trial."),
    ),
    rule(
        "591(4.1)", "power", COURT,
        "The court may make its subsection (3) order effective on a specified later date or on a specified "
        "event if satisfied that doing so is in the interests of justice. It takes into account the need for "
        "consistent decisions, among other considerations.",
        "takes effect either at a specified later date or on the occurrence of a specified event",
        conditions=(
            "The court is making a subsection (3) order.",
            "Taking account of the need for consistent decisions among other considerations, the court is "
            "satisfied that delayed effect is in the interests of justice.",
        ),
    ),
    rule(
        "591(4.2)", "saving", APPLY,
        "A decision about disclosure or admissibility of evidence or the Canadian Charter of Rights and "
        "Freedoms that was made before the subsection (3) order takes effect continues to bind the parties "
        "if the decision was made, or could have been made, before the evidence-on-the-merits stage. "
        "This rule preserving binding effect does not apply if the court is satisfied that continued binding effect "
        "would not be in the interests of justice.",
        "the decisions relating to the disclosure or admissibility of evidence or the Canadian Charter of Rights and Freedoms",
        conditions=(
            "The decision concerns disclosure or admissibility of evidence or the Charter.",
            "The decision was made before the subsection (3) order took effect.",
            "The decision was made or could have been made before the evidence-on-the-merits stage.",
            "The court is not satisfied that continued binding effect would be contrary to the interests of justice.",
        ),
        overrides=(edge("exception", "continued binding effect of qualified prior decisions on the parties",
                        "Unless the court is satisfied that it would not be in the interests of justice",
                        "Preserves only the named decisions meeting both temporal criteria, subject to this exception."),),
    ),
    rule(
        "591(5)", "permission", APPLY,
        "Counts on which the jury was discharged under paragraph (4)(a) may later proceed in every "
        "respect as if they were on a separate indictment.",
        "as if they were contained in a separate indictment",
        conditions=("The jury was discharged in respect of the counts under paragraph (4)(a).",),
        overrides=(edge("deeming", "counts covered by paragraph (4)(a) treated as in a separate indictment for later proceedings",
                        "as if they were contained in a separate indictment"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "591(6)", "permission", APPLY,
        "Where a paragraph (3)(b) order was made for an accused or defendant, that person may be tried "
        "separately on the counts covered by the order as if those counts were on a separate indictment.",
        "may be tried separately on the counts in relation to which the order was made",
        conditions=("A paragraph (3)(b) order was made in respect of the accused or defendant and these counts.",),
        overrides=(edge("deeming", "counts covered by the paragraph (3)(b) order treated as in a separate indictment for separate trial",
                        "as if they were contained in a separate indictment"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "592", "permission", "the authority deciding on preferral",
        "Anyone charged as an accessory after the fact to an offence may be indicted regardless of whether "
        "the principal or another party has been indicted or convicted or is amenable to justice. The "
        "substantive accessory charge has its separate statutory criteria.",
        "Any one who is charged with being an accessory after the fact to any offence may be indicted",
        conditions=("The person is charged as an accessory after the fact to an offence.",),
        definitions=(PERSON, ACCESSORY, INDICTMENT),
    ),
    rule(
        "593(1)", "permission", DRAFTER,
        "Any number of persons may be charged in one indictment with an offence under section 354 or "
        "355.4 or paragraph 356(1)(b). The circumstances identified in paragraphs (a) and (b) do not "
        "remove that permission.",
        "Any number of persons may be charged in the same indictment",
        conditions=(JOINT_PROPERTY_COUNT,),
        overrides=(edge("exception", "continued joint-charging permission for the named property offences",
                        "even though",
                        "The saved permission extends to the circumstances in paragraphs (a) and (b)."),),
        definitions=(PERSON, INDICTMENT),
    ),
    rule(
        "593(1)(a)", "saving", APPLY,
        "Different times of possession of the property by the jointly charged persons do not defeat "
        "the joint-charging permission under subsection (1). The French expressly ties the possession to those persons.",
        "the property was had in possession at different times",
        conditions=(JOINT_PROPERTY_COUNT, "The jointly charged persons possessed the property at different times."),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "593(1)(b)(i)", "saving", APPLY,
        "The person who obtained the property need not be indicted with the other persons for subsection "
        "(1)'s joint-charging permission to apply.",
        "is not indicted with them",
        conditions=(JOINT_PROPERTY_COUNT, "The person who obtained the property is not indicted jointly."),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "593(1)(b)(ii)", "saving", APPLY,
        "The joint-charging permission under subsection (1) remains available despite the person who "
        "obtained the property being outside custody or not amenable to justice.",
        "is not in custody or is not amenable to justice",
        conditions=(JOINT_PROPERTY_COUNT, "The person who obtained the property is not in custody or is not amenable to justice."),
        definitions=(PERSON, PROPERTY),
    ),
    rule(
        "593(2)", "permission", "the authority determining individual guilt",
        "When two or more persons are jointly charged under subsection (1), any one or more may be "
        "convicted who separately committed the offence concerning the property or any part of it.",
        "any one or more of those persons who separately committed the offence",
        conditions=(
            "Two or more persons are charged in the same indictment under subsection (1).",
            "Each person whose conviction is considered separately committed the offence concerning the property or any part of it.",
        ),
        definitions=(PERSON, PROPERTY, INDICTMENT),
    ),
    rule(
        "597(1)", "power", "the court before which attendance was required",
        "If an indictment has been preferred against a person at large and the person did not appear or "
        "remain in attendance for trial, the court where attendance was required may issue a Form 7 warrant for arrest.",
        "the court before which the accused should have appeared or remained in attendance may issue a warrant in Form 7",
        conditions=(
            "An indictment has been preferred against a person who is at large.",
            "The person did not appear or did not remain in attendance for trial.",
        ),
        definitions=(INDICTMENT, PERSON),
    ),
    rule(
        "597(2)", "permission", "the authority applying the territorial reach of the warrant",
        "A subsection (1) warrant has nationwide territorial reach for execution, subject to the "
        "court's applicable order and other statutory requirements.",
        "A warrant issued under subsection (1) may be executed anywhere in Canada",
        conditions=("The warrant was issued under subsection (1).",),
    ),
    rule(
        "597(3)", "power", "a judge of the issuing court",
        "Under the December 18, 2019 text a judge of the court issuing the subsection (1) warrant may make "
        "a release order referred to in section 515. The English expressly makes this power contingent on "
        "arrest under that warrant. The French identifies the issuing court's judge and release order "
        "without repeating the arrest condition. Reserve an outcome turning on that difference.",
        "a judge of the court that issued the warrant may make a release order referred to in section 515",
        conditions=(
            "The warrant was issued under subsection (1).",
            "The English requires that the accused has been arrested under that warrant. The French does not state this "
            "separately, so reserve any outcome turning on that difference.",
        ),
    ),
    rule(
        "597(4)", "power", "the issuing judge or court as named by the applicable text",
        "The issuing authority may specify a deferral period in the warrant, during which it may not "
        "be executed. The statutory purpose is voluntary appearance before the authority with jurisdiction "
        "in the issuing territorial division. The English names a judge in both roles, while the French "
        "names the court. Reserve an outcome turning on that distinction.",
        "A judge who issues a warrant may specify in the warrant the period before which the warrant shall not be executed",
        conditions=("The authority is issuing a warrant and the specified period has the statutory voluntary-appearance purpose.",),
    ),
    rule(
        "597(5)", "applicationGate", APPLY,
        "Voluntary appearance for the charged offence gives the warrant the legal status of having been "
        "executed. The French describes the voluntary appearance of the accused subject to the warrant. "
        "Reserve an outcome turning on that exact relationship.",
        "the warrant is deemed to be executed",
        conditions=("The accused appears voluntarily for the charged offence in the scope of the warrant provision.",),
        overrides=(edge("deeming", "the warrant treated as executed upon the scoped voluntary appearance",
                        "the warrant is deemed to be executed"),),
    ),
    rule(
        "598(1)", "prohibition", "the authority applying the mode of trial",
        "Despite other provisions of the Criminal Code, a person within subsection 597(1) who elected or "
        "is deemed to have elected a jury trial and had not re-elected either named non-jury route by "
        "the time of trial-attendance failure must not be tried by judge and jury unless paragraph (a) "
        "or paragraph (b) applies.",
        "he shall not be tried by a court composed of a judge and jury unless",
        conditions=(*JURY_ELECTION, "Neither paragraph (a) nor paragraph (b) applies."),
        overrides=(edge("notwithstanding", "ordinary Code trial-mode rules where this special jury-election bar applies",
                        "Notwithstanding anything in this Act"),
                   edge("exception", JURY_BAR, "he shall not be tried by a court composed of a judge and jury unless",
                        "Paragraph (a) or paragraph (b) can independently displace the bar.")),
        definitions=(PERSON, PROVINCIAL_JUDGE),
    ),
    rule(
        "598(1)(a)", "exemption", "a judge of the court where the person is indicted",
        "The paragraph (a) exception to the bar in subsection (1) applies if the person establishes a "
        "legitimate excuse for the trial-attendance failure to the satisfaction of a judge of the court "
        "where the person is indicted.",
        "he establishes to the satisfaction of a judge of the court in which he is indicted",
        conditions=(*JURY_ELECTION,
                    "The person establishes a legitimate excuse for the trial-attendance failure to the satisfaction of that judge."),
        definitions=(PERSON,),
    ),
    rule(
        "598(1)(b)", "exemption", "the Attorney General",
        "The paragraph (b) exception to the bar in subsection (1) applies if the Attorney General requires "
        "trial by judge and jury under section 568 or 569.",
        "the Attorney General requires pursuant to section 568 or 569",
        conditions=(*JURY_ELECTION,
                    "The Attorney General requires a trial by judge and jury pursuant to section 568 or 569."),
        definitions=(AG,),
    ),
    rule(
        "598(2)", "applicationGate", APPLY,
        "An accused who may not be tried by judge and jury under subsection (1) is deemed to have elected "
        "under section 536 or 536.1 to be tried without a jury by a judge of the court where the "
        "accused was indicted.",
        "is deemed to have elected under section 536 or 536.1",
        conditions=(NO_JURY,),
        overrides=(edge("deeming", "election under section 536 or 536.1 of trial without jury by a judge of the indicting court",
                        "is deemed to have elected under section 536 or 536.1"),),
    ),
    rule(
        "598(2)", "applicationGate", APPLY,
        "For the accused who may not be tried by judge and jury under subsection (1), section 561 or "
        "561.1, as applicable, does not apply.",
        "section 561 or 561.1, as the case may be, does not apply in respect of the accused",
        limb="REELECTION",
        conditions=(NO_JURY,),
        overrides=(edge("exception", "561", "section 561 or 561.1, as the case may be, does not apply",
                        "Excludes whichever of sections 561 and 561.1 would otherwise apply."),
                   edge("exception", "561.1", "section 561 or 561.1, as the case may be, does not apply")),
    ),
]

COMBINATIONS = (
    ("CC-588", "property treated as that of its lawful manager, controller or custodian", "deeming"),
    ("CC-591-1", "589", "subjectTo"),
    ("CC-591-4.2", "continued binding effect of qualified prior decisions on the parties", "exception"),
    ("CC-597-5", "the warrant treated as executed upon the scoped voluntary appearance", "deeming"),
    ("CC-598-2-REELECTION", "561", "exception"),
    ("CC-598-2-REELECTION", "561.1", "exception"),
)
GOLDEN = {
    "CC-589": "prohibition",
    "CC-590-2-a": "permission",
    "CC-590-3": "power",
    "CC-591-4-b": "duty",
    "CC-592": "permission",
    "CC-593-2": "permission",
    "CC-597-1": "power",
    "CC-598-1": "prohibition",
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


def load_body(path, repeal_label):
    statute = ElementTree.parse(path).getroot()
    scope = (*SCOPE, repeal_label)
    rows = {label: [section for section in statute.findall("Body/Section") if section.findtext("Label") == label]
            for label in scope}
    if any(len(nodes) != 1 for nodes in rows.values()):
        raise ValueError(f"Expected exactly one Body entry per scoped label in {path}")
    if any(section.findtext("Label") in scope for section in statute.findall("Schedule//Section")):
        raise ValueError(f"Unexpected prospective parallel entry in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    if {label for label, node in body.items() if node.find("Text/Repealed") is not None} != {repeal_label}:
        raise ValueError(f"Unexpected repeal inventory in {path}")
    dates = {"591(4.1)": "2011-08-15", "591(4.2)": "2011-08-15", "593(1)": "2011-04-29",
             "597(3)": "2019-12-18", "598(2)": "2004-06-01"}
    for provision, date in dates.items():
        if provision_node(body, provision).get(LIMS + "inforce-start-date") != date:
            raise ValueError(f"Unexpected commencement for {provision} in {path}")
    return body


def check():
    sources = [load_body(SOURCE / source, repeal) for source, repeal in
               (("eng/acts/C-46.xml", "594 to 596"), ("fra/lois/C-46.xml", "594 à 596"))]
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
        "-- Criminal Code Part XX ss. 588–598. Claim #1524, statement hash stmt-d32e0add.",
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
        "theorem severance_and_recommencement_paths_are_distinct :",
        '  rule_CC_591_5.conditions ≠ rule_CC_591_6.conditions := by decide',
        "",
        "theorem jury_election_exceptions_are_distinct :",
        '  rule_CC_598_1_a.conditions ≠ rule_CC_598_1_b.conditions := by decide',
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

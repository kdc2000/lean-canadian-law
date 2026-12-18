#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 599–605 for claim #1531."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-venue-amendment-records"
MODULE = "CcJuryVenueAmendmentRecords"
SCOPE = ("599", "600", "601", "602", "603", "604", "605")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
INDICTMENT = "CC-2-IND"
PERSON = "CC-2-PERSON"
PROSECUTOR = "CC-2-PROSECUTOR"
AG = "CC-2-AG"
VICTIM = "CC-2-VICTIM"
PEACE_OFFICER = "CC-2-PO"
PROVINCIAL_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
COURT_601 = "CC-601-10"
VENUE_COURT = ("the court before which the accused is or may be indicted at any term or sittings, "
               "or a judge who may hold or sit in it")
COURT = "the court as defined for section 601"
APPLY = "the authority applying the procedural rule"
RULING_COURT = "a judge of a superior court of criminal jurisdiction or of a court of criminal jurisdiction"
VENUE_APPLICATION = (
    "The application is by the prosecutor or the accused.",
    "The proposed venue is another territorial division within the province of the otherwise lawful trial location.",
)
VENUE_ORDER = "An actual change-of-venue order has been made under subsection 599(1)."
UNRETURNED_RECORD = "At the time the venue order was made, the writings and exhibits were not returned to the originally designated trial court."
FACIAL_DEFECT = "The objection is to an indictment preferred under Part XX or a count therein for a defect apparent on its face."
DURING_TRIAL = "The court is trying an indictment and there is a qualifying variance with the evidence."
NECESSARY_AMENDMENT = "The correction is necessary under subsection 601(3), subject to the other requirements of section 601."
SUBSTANCE_EVIDENCE = "The preliminary inquiry evidence or trial evidence discloses the matters to be alleged in the proposed amendment."
CONSIDERATION = "The court is considering whether to amend the indictment or one of its counts."
PREJUDICE = "The court is of the opinion that a variance, error or omission in the indictment or count misled or prejudiced the accused in the defence."
CAN_ADJOURN = "The court is of the opinion that an adjournment may remove the misleading or prejudice."
AMENDMENT_ORDER = "An order amends the indictment or one of its counts."
RECORD_RIGHT = "The accused has been ordered to stand trial or is at trial."
COPY_FEE = "A reasonable fee is paid under a tariff fixed or approved by the Attorney General of the province."
EXHIBIT_NOTICE = "Three days' notice has been given to the accused or prosecutor, as applicable to the other side of the summary application."

EXTERNAL = {
    "f6-rules.json": {INDICTMENT: '"CC-2-IND"'},
    "cc-appeals-supreme-court-rules.json": {
        PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        PROSECUTOR: "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
        PROVINCIAL_JUDGE: "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id",
    },
    "cc-foundations-general-rules.json": {
        AG: "FoundationsGeneral.rule_CC_2_AG.id",
        VICTIM: "FoundationsGeneral.rule_CC_2_VICTIM.id",
    },
    "cc-assaults-rules.json": {PEACE_OFFICER: "CcAssaults.rule_CC_2_PO.id"},
}
PROVIDERS = ("CcAppealsSupremeCourt", "FoundationsGeneral", "CcAssaults")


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
    rule(
        "599(1)", "power", VENUE_COURT,
        "A court before which the accused is or may be indicted at any term or sittings, or a judge who "
        "may hold or sit in it, may at any time before or after indictment order trial in a different "
        "territorial division in the same province "
        "on application by the prosecutor or accused if paragraph (a) or (b) is satisfied.",
        "order the trial to be held in a territorial division in the same province other than that in which the offence would otherwise be tried",
        conditions=(*VENUE_APPLICATION, "The circumstance in paragraph (a) or paragraph (b) is established."),
        definitions=(PROSECUTOR, INDICTMENT),
    ),
    rule(
        "599(1)(a)", "applicationGate", VENUE_COURT,
        "One basis for the subsection (1) discretion is that the change appears expedient to the ends of "
        "justice. The illustrations include promoting a fair and efficient trial and ensuring the safety "
        "and security of a victim or witness or protecting their interests and those of society. These "
        "illustrations are nonexclusive. The French names victims and witnesses together, and the community. "
        "Reserve an outcome turning on that wording.",
        "it appears expedient to the ends of justice, including",
        conditions=(*VENUE_APPLICATION, "The change appears expedient to the ends of justice."),
        definitions=(PROSECUTOR, VICTIM),
    ),
    rule(
        "599(1)(b)", "applicationGate", VENUE_COURT,
        "Another basis for the subsection (1) discretion is that a competent authority directed that a jury "
        "not be summoned at the appointed time in the territorial division where the trial would otherwise "
        "lawfully be held.",
        "a competent authority has directed that a jury is not to be summoned at the time appointed",
        conditions=(*VENUE_APPLICATION,
                    "A competent authority directs that a jury not be summoned at the appointed time in the otherwise lawful division."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "599(3)", "power", "the court or judge making the venue order",
        "In a subsection (1) order made on the prosecutor's application, the court or judge may prescribe "
        "appropriate conditions for payment of additional expenses caused to the accused by the change of venue.",
        "prescribe conditions that he thinks proper with respect to the payment of additional expenses",
        conditions=("The subsection (1) order is made on the prosecutor's application.",
                    "The conditions concern additional expenses caused to the accused by the venue change."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "599(4)", "duty", "the officer having custody of the prosecution records",
        "Following a subsection (1) order, the officer who holds the indictment, if any, and the writings "
        "and exhibits relating to the prosecution must forthwith transmit them to the clerk of the court "
        "where the order directs that the trial be held.",
        "shall transmit them forthwith to the clerk of the court before which the trial is ordered to be held",
        conditions=(VENUE_ORDER, "The officer has custody of the specified materials."),
        definitions=(INDICTMENT,),
    ),
    rule(
        "599(4)", "duty", "the authority conducting the proceedings",
        "Following a subsection (1) order, all proceedings in the case are held in the court to which the "
        "order assigns trial, or continued there if they had already commenced.",
        "all proceedings in the case shall be held or, if previously commenced, shall be continued in that court",
        limb="PROCEEDINGS",
        conditions=(VENUE_ORDER,),
    ),
    rule(
        "599(5)", "duty", "the person who obtains the order",
        "If the specified writings and exhibits have not been returned to the original trial court by "
        "the making of the venue order, the person obtaining the order must serve a true copy on "
        "the holder of those materials.",
        "the person who obtains the order shall serve a true copy thereof on the person in whose custody they are",
        conditions=(VENUE_ORDER, UNRETURNED_RECORD),
        definitions=(PERSON,),
    ),
    rule(
        "599(5)", "duty", "the person having custody of the unreturned writings and exhibits",
        "On service of a true copy of the venue order under subsection (5), the person with custody of "
        "the unreturned writings and exhibits must then transmit them to the clerk of the court where "
        "trial is to be held under the venue order.",
        "that person shall thereupon transmit them to the clerk of the court",
        limb="TRANSMIT",
        conditions=(VENUE_ORDER, UNRETURNED_RECORD, "The person having custody is served with a true copy of the order."),
        definitions=(PERSON,),
    ),
    rule(
        "600", "applicationGate", "sheriffs, keepers of prisons and peace officers",
        "An actual section 599 order supplies statutory warrant, justification and authority to sheriffs, "
        "keepers of prisons and peace officers for the accused's removal, custody disposition and reception "
        "in accordance with its terms.",
        "is sufficient warrant, justification and authority to all sheriffs, keepers of prisons and peace officers",
        conditions=(VENUE_ORDER, "The custody disposition is governed by the terms of that order."),
        definitions=(PEACE_OFFICER,),
    ),
    rule(
        "600", "power", "the sheriff",
        "Under the section 599 order, the sheriff may appoint and authorize a peace officer for conveyance "
        "of the accused to a prison in the territorial division assigned to the trial by that order.",
        "the sheriff may appoint and authorize any peace officer",
        limb="APPOINTMENT",
        conditions=(VENUE_ORDER, "The authorization concerns a prison in the territorial division the order assigns to the trial."),
        definitions=(PEACE_OFFICER,),
    ),
    rule(
        "601(1)", "duty", "the party taking the objection",
        "A facial defect objection to a Part XX indictment or count is made by motion to quash the indictment "
        "or count before the accused pleads. After plea, it may proceed only with leave of the court "
        "where the proceedings take place. The French uses facial vice de forme. Reserve any "
        "outcome turning on whether a particular facial defect falls within that description.",
        "shall be taken by motion to quash the indictment or count before the accused enters a plea",
        conditions=(FACIAL_DEFECT,),
        overrides=(edge("exception", "pre-plea timing requirement for facial-defect objection",
                        "after the accused has entered a plea, only by leave of the court before which the proceedings take place"),),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(1)", "power", COURT,
        "The court hearing an objection under section 601 may, if it considers correction necessary, "
        "order amendment of the indictment or count to cure the defect.",
        "may, if it considers it necessary, order the indictment or count to be amended to cure the defect",
        limb="CURE",
        conditions=("The objection is taken before the court under section 601.",
                    "The court considers amendment necessary to cure the defect."),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(2)", "power", COURT,
        "Subject to section 601, on trial of an indictment the court may amend the indictment, a count or "
        "a particular furnished under section 587 to conform it to the evidence. The variance must be "
        "with a count in one of the forms described in paragraph (a) or (b).",
        "amend the indictment or a count therein or a particular that is furnished under section 587",
        conditions=(DURING_TRIAL,),
        overrides=(edge("subjectTo", "other requirements of section 601", "Subject to this section"),),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(2)(a)", "applicationGate", COURT,
        "A variance between the trial evidence and a count as preferred satisfies the variance branch "
        "in paragraph (a) for the permissive power in subsection (2).",
        "a count in the indictment as preferred",
        conditions=("The court is trying an indictment and the evidence varies from a count as preferred.",),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(2)(b)(i)", "applicationGate", COURT,
        "A variance between the trial evidence and a count as amended satisfies the corresponding "
        "variance branch in subsection (2).",
        "as amended",
        conditions=("The court is trying an indictment and the evidence varies from a count as amended.",),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(2)(b)(ii)", "applicationGate", COURT,
        "A variance between the trial evidence and the count as it would stand if amended in accordance "
        "with a particular furnished under section 587 satisfies this variance branch.",
        "as it would have been if it had been amended in conformity with any particular",
        conditions=("The court is trying an indictment and the evidence varies from the count as it would stand "
                    "if amended in conformity with a particular furnished under section 587.",),
        overrides=(edge("deeming", "count considered in its hypothetical section 587-conforming form for assessing variance",
                        "as it would have been if it had been amended in conformity with any particular"),),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(3)", "duty", COURT,
        "Subject to the other requirements of section 601, at any stage of proceedings the court must "
        "amend the indictment or a count as necessary where a paragraph (a), (b) or (c) ground appears. "
        "The evidentiary trigger in paragraph (b) attaches to that paragraph's three defects.",
        "a court shall, at any stage of the proceedings, amend the indictment or a count therein as may be necessary",
        conditions=(NECESSARY_AMENDMENT, "One of the paragraph (a), (b) or (c) grounds appears."),
        overrides=(edge("subjectTo", "other requirements of section 601", "Subject to this section"),),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(3)(a)", "applicationGate", COURT,
        "Subject to section 601, subsection (3) requires a necessary amendment where it appears that the "
        "indictment was preferred under one Act of Parliament instead of another.",
        "the indictment has been preferred under a particular Act of Parliament instead of another Act of Parliament",
        conditions=(NECESSARY_AMENDMENT, "It appears that the indictment was preferred under the wrong Act of Parliament."),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(3)(b)", "applicationGate", COURT,
        "For any of the three defects in paragraph (b), the subsection (3) amendment duty applies only "
        "if the proposed allegations are disclosed by the evidence at the preliminary inquiry or trial.",
        "the matters to be alleged in the proposed amendment are disclosed by the evidence taken",
        conditions=(NECESSARY_AMENDMENT, "One of subparagraphs (i), (ii) and (iii) appears applicable.", SUBSTANCE_EVIDENCE),
        definitions=(COURT_601,),
    ),
    rule(
        "601(3)(b)(i)", "applicationGate", COURT,
        "The first paragraph (b) ground is that it appears the indictment or count omits or defectively "
        "states something required to constitute the offence. Its shared preliminary inquiry or trial "
        "evidence predicate remains required.",
        "fails to state or states defectively anything that is requisite to constitute the offence",
        conditions=(NECESSARY_AMENDMENT, "The indictment or count omits or defectively states something required "
                    "to constitute the offence.", SUBSTANCE_EVIDENCE),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(3)(b)(ii)", "applicationGate", COURT,
        "The second paragraph (b) ground is that it appears the indictment or count does not negative "
        "an exception that should be negatived. The shared evidence predicate remains required.",
        "does not negative an exception that should be negatived",
        conditions=(NECESSARY_AMENDMENT, "The indictment or count does not negative a required exception.", SUBSTANCE_EVIDENCE),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(3)(b)(iii)", "applicationGate", COURT,
        "The third paragraph (b) ground is that it appears the indictment or count is defective in substance. "
        "The shared evidence predicate remains required.",
        "is in any way defective in substance",
        conditions=(NECESSARY_AMENDMENT, "The indictment or count is defective in substance.", SUBSTANCE_EVIDENCE),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(3)(c)", "applicationGate", COURT,
        "Subject to section 601, subsection (3) requires a necessary amendment where it appears that the "
        "indictment or count is defective in form.",
        "the indictment or a count thereof is in any way defective in form",
        conditions=(NECESSARY_AMENDMENT, "It appears that the indictment or count is defective in form."),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(4)(a)", "duty", COURT,
        "In considering an amendment, consider the matters disclosed in evidence taken on the preliminary inquiry.",
        "the matters disclosed by the evidence taken on the preliminary inquiry",
        conditions=(CONSIDERATION,),
        definitions=(COURT_601,),
    ),
    rule(
        "601(4)(b)", "duty", COURT,
        "In considering an amendment, consider the evidence taken at trial, if any.",
        "the evidence taken on the trial, if any",
        conditions=(CONSIDERATION,),
        definitions=(COURT_601,),
    ),
    rule(
        "601(4)(c)", "duty", COURT,
        "In considering an amendment, consider the circumstances of the case.",
        "the circumstances of the case",
        conditions=(CONSIDERATION,),
        definitions=(COURT_601,),
    ),
    rule(
        "601(4)(d)", "duty", COURT,
        "In considering an amendment, consider whether the accused was misled or prejudiced in the "
        "defence by a variance, error or omission described in subsection (2) or (3).",
        "whether the accused has been misled or prejudiced in his defence",
        conditions=(CONSIDERATION,),
        definitions=(COURT_601,),
    ),
    rule(
        "601(4)(e)", "duty", COURT,
        "In considering an amendment, consider whether, having regard to the merits, the proposed "
        "amendment can be made without injustice.",
        "the proposed amendment can be made without injustice being done",
        conditions=(CONSIDERATION,),
        definitions=(COURT_601,),
    ),
    rule(
        "601(4.1)", "saving", APPLY,
        "A variance between the indictment or count and the evidence is immaterial on the statutory time "
        "or place ground when the corresponding condition in paragraph (a) or (b) is proved.",
        "A variance between the indictment or a count therein and the evidence taken is not material",
        conditions=("The variance satisfies the time or place ground, with the corresponding evidentiary "
                    "predicate in paragraph (a) or (b).",),
        overrides=(edge("exception", "immateriality of the variance when the corresponding time or place ground is proved",
                        "A variance between the indictment or a count therein and the evidence taken is not material"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(4.1)(a)", "saving", APPLY,
        "A variance between the indictment or count and the evidence about the time of the alleged "
        "offence is immaterial when it is proved the indictment was preferred within the prescribed "
        "limitation period, if any.",
        "it is proved that the indictment was preferred within the prescribed period of limitation, if any",
        conditions=(
            "The variance between the indictment or count and the evidence concerns alleged offence time.",
            "Preferral within the prescribed limitation period is proved where such a period exists.",
        ),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(4.1)(b)", "saving", APPLY,
        "A variance between the indictment or count and the evidence about the place where the subject "
        "matter allegedly arose is immaterial when it is proved that it arose within the court's "
        "territorial jurisdiction.",
        "it is proved that it arose within the territorial jurisdiction of the court",
        conditions=(
            "The variance between the indictment or count and the evidence concerns the alleged place of the subject matter.",
            "It is proved that the subject matter arose within the court's territorial jurisdiction.",
        ),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(5)", "power", COURT,
        "When the court finds the accused was misled or prejudiced in the defence by a variance, error or "
        "omission in the indictment or count, it may adjourn to a specified day or sittings if it thinks "
        "an adjournment could remove the misleading or prejudice.",
        "adjourn the proceedings to a specified day or sittings of the court",
        conditions=(PREJUDICE, CAN_ADJOURN),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(5)", "power", COURT,
        "In the circumstances prescribed by subsection (5), the court may make any order it considers "
        "desirable on payment of costs resulting from the need for amendment.",
        "such an order with respect to the payment of costs resulting from the necessity for amendment",
        limb="COSTS",
        conditions=(PREJUDICE, CAN_ADJOURN, "The costs arise from the necessity for amendment."),
        definitions=(COURT_601,),
    ),
    rule(
        "601(6)", "applicationGate", APPLY,
        "Whether to grant or refuse an order to amend an indictment or a count is a question of law.",
        "is a question of law",
        conditions=("The question is whether to grant or refuse an order amending an indictment or count.",),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(7)", "duty", "the authority responsible for the court record",
        "Endorse the order amending the indictment or count on the indictment as part of the record.",
        "shall be endorsed on the indictment as part of the record",
        conditions=(AMENDMENT_ORDER,),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(7)", "duty", "the authority conducting the proceedings",
        "After an order amends the indictment or a count, continue the proceedings as if the indictment "
        "or count had originally been preferred in its amended form.",
        "the proceedings shall continue as if the indictment or count had been originally preferred as amended",
        limb="CONTINUATION",
        conditions=(AMENDMENT_ORDER,),
        overrides=(edge("deeming", "indictment or count treated as originally preferred in its amended form",
                        "as if the indictment or count had been originally preferred as amended"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(8)", "duty", "the authority responsible for the indictment heading",
        "Correct a mistake in the heading of an indictment as soon as it is discovered.",
        "A mistake in the heading of an indictment shall be corrected as soon as it is discovered",
        conditions=("A mistake in the indictment heading is discovered.",),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(8)", "saving", APPLY,
        "An indictment heading mistake is immaterial whether or not it has been corrected.",
        "whether corrected or not, is not material",
        limb="IMMATERIAL",
        conditions=("The matter is a mistake in the heading of an indictment.",),
        overrides=(edge("exception", "continued immateriality of the indictment heading mistake regardless of correction",
                        "whether corrected or not, is not material"),),
        definitions=(INDICTMENT,),
    ),
    rule(
        "601(9)", "prohibition", COURT,
        "The statutory power to amend indictments does not authorize adding to the overt acts stated in "
        "an indictment for high treason, treason or an offence under section 50, 51 or 53. Section "
        "581(4) has its own list and indictment duty.",
        "does not authorize the court to add to the overt acts stated in an indictment",
        conditions=("The proposed amendment adds to overt acts stated in an indictment for high treason, "
                    "treason or an offence under section 50, 51 or 53.",),
        overrides=(edge("exception", "general amendment power over an indictment for the stated offence classes",
                        "does not authorize the court to add to the overt acts"),),
        definitions=(INDICTMENT, COURT_601),
    ),
    rule(
        "601(10)", "definition", "the Criminal Code",
        "In section 601, court means a court, judge, justice or provincial court judge acting in "
        "summary conviction proceedings or proceedings on indictment.",
        "court means a court, judge, justice or provincial court judge",
        conditions=("Court is used for purposes of section 601.",),
        definitions=(PROVINCIAL_JUDGE, INDICTMENT),
    ),
    rule(
        "601(11)", "applicationGate", APPLY,
        "Section 601 applies to all proceedings, including preliminary inquiries, with the modifications "
        "the circumstances require.",
        "This section applies to all proceedings, including preliminary inquiries",
    ),
    rule(
        "603(a)", "permission", "the accused",
        "After being ordered to stand trial or at trial, the accused is entitled to inspect without "
        "charge the indictment, their own statement, the evidence and the exhibits, if any.",
        "to inspect without charge the indictment, his own statement, the evidence and the exhibits, if any",
        conditions=(RECORD_RIGHT,),
        definitions=(INDICTMENT,),
    ),
    rule(
        "603(b)", "permission", "the accused",
        "After being ordered to stand trial or at trial, the accused is entitled to receive copies "
        "of the evidence, their own statement if any, and the indictment, on paying the reasonable fee "
        "set in accordance with a tariff fixed or approved by the Attorney General of the province.",
        "on payment of a reasonable fee determined in accordance with a tariff of fees fixed or approved",
        conditions=(RECORD_RIGHT, COPY_FEE),
        definitions=(AG, INDICTMENT),
    ),
    rule(
        "603", "prohibition", "the trial court",
        "Do not postpone trial to enable the accused to obtain copies unless the court is satisfied that "
        "the failure to obtain them before trial is not attributable to a lack of diligence by the accused. "
        "The statutory exception opens consideration of postponement.",
        "the trial shall not be postponed to enable the accused to secure copies",
        limb="POSTPONEMENT",
        conditions=("Postponement is sought to enable the accused to obtain copies.",
                    "The court is not satisfied that failure to obtain the copies before trial was unconnected "
                    "to lack of diligence by the accused."),
        overrides=(edge("exception", "bar to postponing trial to enable the accused to secure copies",
                        "unless the court is satisfied that the failure of the accused to secure them before the trial is not attributable to lack of diligence"),),
    ),
    rule(
        "605(1)", "power", RULING_COURT,
        "A judge of either named criminal jurisdiction may order release of an exhibit for scientific "
        "or other testing or examination on a summary application on behalf of the accused or prosecutor "
        "and after three days' notice to the accused or prosecutor, as applicable. The order is subject "
        "to terms appearing necessary or desirable to safeguard the exhibit and preserve it for trial use. "
        "The French formulates the terms as estimated useful. Reserve any outcome turning on that difference.",
        "after three days notice to the accused or prosecutor, as the case may be",
        conditions=("A summary application is made on behalf of the accused or prosecutor.",
                    EXHIBIT_NOTICE, "The exhibit is sought for scientific or other testing or examination."),
        overrides=(edge("subjectTo", "terms necessary or desirable for safeguarding and preserving the exhibit for trial",
                        "subject to such terms as appear to be necessary or desirable",
                        "The terms belong to the exhibit release order and its safeguarding and preservation purposes."),),
        definitions=(PROSECUTOR,),
        amounts=(("exhibit-release notice interval (days)", 3, 1),),
    ),
    rule(
        "605(2)", "applicationGate", APPLY,
        "Failure to comply with the terms of an exhibit-release order made under subsection (1) "
        "constitutes contempt of court.",
        "Every one who fails to comply with the terms of an order made under subsection (1) is guilty of contempt of court",
        conditions=("A person fails to comply with terms of an order made under subsection (1).",),
        definitions=(PERSON,),
    ),
    rule(
        "605(2)", "power", "the judge or provincial court judge who made the order or before whom the accused's trial occurs",
        "A person who fails to comply with the exhibit-release order terms may be dealt with summarily "
        "by the judge or provincial court judge who made the order or before whom the accused's trial takes place.",
        "may be dealt with summarily by the judge or provincial court judge",
        limb="SUMMARY",
        conditions=("A person fails to comply with terms of an order made under subsection (1).",),
        definitions=(PERSON, PROVINCIAL_JUDGE),
    ),
]

COMBINATIONS = (
    ("CC-601-1", "pre-plea timing requirement for facial-defect objection", "exception"),
    ("CC-601-2", "other requirements of section 601", "subjectTo"),
    ("CC-601-7-CONTINUATION", "indictment or count treated as originally preferred in its amended form", "deeming"),
    ("CC-603-POSTPONEMENT", "bar to postponing trial to enable the accused to secure copies", "exception"),
    ("CC-605-1", "terms necessary or desirable for safeguarding and preserving the exhibit for trial", "subjectTo"),
)
GOLDEN = {
    "CC-599-1": "power",
    "CC-599-5-TRANSMIT": "duty",
    "CC-601-2": "power",
    "CC-601-3": "duty",
    "CC-601-4.1-a": "saving",
    "CC-601-9": "prohibition",
    "CC-603-a": "permission",
    "CC-603-POSTPONEMENT": "prohibition",
    "CC-605-2-SUMMARY": "power",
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
    if {label for label, node in body.items() if node.find("Text/Repealed") is not None} != {"602", "604"}:
        raise ValueError(f"Unexpected repeal inventory in {path}")
    if provision_node(body, "599(2)").find("Text/Repealed") is None:
        raise ValueError(f"Missing repeal marker for subsection 599(2) in {path}")
    for provision, date in (("599(1)(a)", "2019-09-19"), ("601(9)", "2018-12-13")):
        if provision_node(body, provision).get(LIMS + "inforce-start-date") != date:
            raise ValueError(f"Unexpected commencement for {provision} in {path}")
    return body


def check():
    sources = [load_body(SOURCE / source) for source in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["section"] for item in DATA} != set(SCOPE) - {"602", "604"}:
        raise ValueError("Incomplete operative scope")
    if any(item["provision"] == "599(2)" for item in DATA):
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
        "-- Criminal Code Part XX ss. 599–605. Claim #1531, statement hash stmt-42b5e09e.",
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
        "theorem section_601_uses_its_own_court_definition :",
        "  rule_CC_601_2.defLinks.contains rule_CC_601_10.id = true := by decide",
        "",
        "theorem exhibit_notice_has_three_day_literal :",
        '  rule_CC_605_1.amounts = [("exhibit-release notice interval (days)", ⟨3, 1⟩)] := by decide',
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

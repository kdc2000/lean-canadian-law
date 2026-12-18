#!/usr/bin/env python3
"""Check and render operative Criminal Code Part XXVII, ss. 798–803.

Drafter: OpenAI Codex GPT-6.
Reader: separate OpenAI Codex GPT-6 Steward.
Source: Justice Canada laws-lois-xml 855cdfc65207a6906c414e09a77d7f93267c5356.
"""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET

from accounting import find_labelled, norm


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-conviction-trials"
MODULE = "CcSummaryConvictionTrials"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("798", "799", "800", "801", "802", "802.1", "803")
SOURCE_DATES = ("2003-01-01", "2003-01-01", "2004-03-31", "2003-01-01", "2003-01-01", "2019-09-19", "2008-05-29")
LIMS = "{http://justice.gc.ca/lims}"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
     "2004-03-31", "FORM 7"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
     "2023-01-14", "FORMULE 7"),
)
AMENDED = (
    ("en/2019/2019-c25_E.xml", "c49e501565b9d3e4f50efbc7c7a7cfc71d55217c57d8a67d3ccc78c77566395b", {"317", "317.1", "406"}),
    ("fr/2019/2019-c25_F.xml", "777bc90b3bd40abc05ce3c3f87703027833b212eaa27bc05048770635bd6746f", {"317", "317.1", "406"}),
    ("en/2022/2022-c17_E.xml", "f0f44b483463bb612942646bcd8f8067079fdf46e971deb8ff4453b24e4dc9e0", {"53", "76", "77", "78", "79"}),
    ("fr/2022/2022-c17_F.xml", "2e1269cc17937a7f4c05191e114d45c386a86d91ecad029ea3a827b421e530ab", {"53", "76", "77", "78", "79"}),
)
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"

INFO = "CC-785-INFORMATION"
ORDER = "CC-785-ORDER"
COURT = "CC-785-SUMMARY-CONVICTION-COURT"
PROC = "CC-785-PROCEEDINGS"
PROS = "CC-785-PROSECUTOR"
TRIAL = "CC-785-TRIAL"
PERSON = "CC-2-PERSON"
ORG = "CC-2-ORGANIZATION"
AG = "CC-2-AG"
VICTIM = "CC-2-VICTIM"
PROVIDERS = {
    "CcSummaryConvictionCommencement": ("cc-summary-conviction-commencement", (INFO, ORDER, COURT, PROC, PROS, TRIAL)),
    "CcAppealsSupremeCourt": ("cc-appeals-supreme-court", (PERSON, ORG)),
    "FoundationsGeneral": ("cc-foundations-general", (AG, VICTIM)),
}
COURT_ACTOR = "the summary conviction court"
DEFENDANT = "the defendant"
PROSECUTOR = "the prosecutor under Part XXVII"
PART = "The proceeding is governed by Part XXVII."
DEF_APPEARS = "The defendant appears for the trial."
PROS_ABSENT = "The prosecutor had due notice and does not appear."
BOTH_APPEAR = "The prosecutor and the defendant appear for the trial."
OFFENCE_CASE = "The proceeding concerns an offence punishable on summary conviction."
ORDER_CASE = "The proceeding concerns a matter in which a justice is authorized by law to make an order."
DISPUTED = "In the summary offence proceeding the defendant pleads not guilty, or in the authorized order proceeding the defendant states that there is cause why the order should not be made."
ORGANIZATION = "The defendant is an organization."
EXPOSURE = "On summary conviction, the applicable maximum for the offence is imprisonment for more than six months."
NO_AGENT_EXCEPTION = "None of paragraphs 802.1(a), (b) and (c) applies to the proposed use of an agent."
ABSENCE = "The defendant, whether tried alone or with others, was notified of the appointed trial time and place and fails to appear there, or fails to appear at the resumption of a trial adjourned in accordance with subsection 803(1)."
ADJOURN = "The court is deciding whether to adjourn the trial under subsection 803(1)."
ONGOING = "Section 108 of S.C. 2026, c. 19 includes matters or proceedings ongoing on July 18, 2026."
VICTIM_INFORMATION = "Information about the interests of a victim of the offence is readily available in the shared case."


NOTICE_RESERVATION = "For an appointed trial, the English text refers to time and place and the French text names date, time and place. Cases turning on that notification wording are reserved."

def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), definitions=(), overrides=(), amounts=()):
    return {
        "id": "CC-" + provision.replace("(", "-").replace(")", "") + suffix,
        "section": provision.split("(")[0],
        "provision": provision,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "defLinks": list(definitions),
        "amounts": [list(amount) for amount in amounts],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule(
        "798", "applicationGate", COURT_ACTOR,
        "A summary conviction court has jurisdiction to try, determine and adjudge Part XXVII proceedings in the territorial division over which the person constituting the court has jurisdiction.",
        "in the territorial division over which the person who constitutes that court has jurisdiction",
        conditions=(PART, "The person constituting the court has jurisdiction over the territorial division in which the proceeding is to be tried, determined and adjudged."),
        definitions=(COURT, PROC, PERSON),
    ),
    rule(
        "799", "power", COURT_ACTOR,
        "In a Part XXVII proceeding, if the defendant appears for trial and the duly notified prosecutor fails to appear, the summary conviction court may dismiss the information.",
        "the summary conviction court may dismiss the information",
        suffix="-DISMISS", conditions=(PART, DEF_APPEARS, PROS_ABSENT), definitions=(COURT, INFO, PROC, PROS, TRIAL),
    ),
    rule(
        "799", "power", COURT_ACTOR,
        "In a Part XXVII proceeding, if the defendant appears for trial and the duly notified prosecutor fails to appear, the summary conviction court may instead adjourn the trial to another time on terms it considers proper.",
        "may adjourn the trial to some other time on such terms as it considers proper",
        suffix="-ADJOURN", conditions=(PART, DEF_APPEARS, PROS_ABSENT), definitions=(COURT, PROC, PROS, TRIAL),
    ),
    rule(
        "800(1)", "duty", COURT_ACTOR,
        "When the prosecutor and the defendant appear for the trial, the summary conviction court must proceed to hold it. English expressly says ‘for the trial’. French states the parties’ attendance in the provision about holding the trial. A case turning solely on attendance at another hearing remains reserved.",
        "the summary conviction court shall proceed to hold the trial",
        conditions=(PART, BOTH_APPEAR), definitions=(COURT, PROC, PROS, TRIAL),
    ),
    rule(
        "800(2)", "permission", DEFENDANT,
        "In a Part XXVII proceeding a defendant may appear personally, subject to the special organizational appearance rule where applicable.",
        "A defendant may appear personally or by counsel or agent",
        suffix="-PERSONAL", conditions=(PART,), definitions=(PROC,),
    ),
    rule(
        "800(2)", "permission", DEFENDANT,
        "In a Part XXVII proceeding a defendant may appear by counsel, subject to the court’s power to require personal appearance.",
        "A defendant may appear personally or by counsel or agent",
        suffix="-COUNSEL", conditions=(PART,), definitions=(PROC,),
    ),
    rule(
        "800(2)", "permission", DEFENDANT,
        "In a Part XXVII proceeding a defendant may appear by agent where permitted. The court may require personal appearance, and section 802.1 limits the use of an agent within its own scope.",
        "A defendant may appear personally or by counsel or agent",
        suffix="-AGENT", conditions=(PART,), definitions=(PROC,),
    ),
    rule(
        "800(2)", "power", COURT_ACTOR,
        "In a Part XXVII proceeding, despite the ordinary availability of representation, the summary conviction court may require the defendant to appear personally.",
        "but the summary conviction court may require the defendant to appear personally",
        suffix="-REQUIRE", conditions=(PART,), definitions=(COURT, PROC),
        overrides=(edge("exception", "the ordinary option of appearance by counsel or agent under subsection 800(2)",
                        "but the summary conviction court may require the defendant to appear personally",
                        "The court’s power displaces the option of representation for the required personal appearance."),),
    ),
    rule(
        "800(2)", "power", COURT_ACTOR,
        "In connection with requiring the defendant’s personal appearance under subsection 800(2), if the summary conviction court thinks fit it may issue a Form 7 arrest warrant for the defendant and adjourn the trial to await appearance under the warrant.",
        "may, if it thinks fit, issue a warrant in Form 7 for the arrest of the defendant and adjourn the trial",
        suffix="-WARRANT", conditions=(PART, "The court considers the warrant and related adjournment appropriate in connection with personal appearance."),
        definitions=(COURT, PROC, TRIAL),
    ),
    rule(
        "800(3)", "duty", "the organization that is the defendant",
        "An organization that is the defendant must appear by counsel or agent.",
        "Where the defendant is an organization, it shall appear by counsel or agent",
        suffix="-REPRESENTATION", conditions=(PART, ORGANIZATION,), definitions=(ORG, PROC),
    ),
    rule(
        "800(3)", "power", COURT_ACTOR,
        "If the organization that is the defendant fails to appear, the summary conviction court may on proof of service of the summons proceed ex parte to hold the trial.",
        "on proof of service of the summons, proceed ex parte to hold the trial",
        suffix="-ABSENT", conditions=(PART, ORGANIZATION, "The organization does not appear.", "Service of the summons is proved."),
        definitions=(COURT, ORG, PROC, TRIAL),
    ),
    rule(
        "801(1)", "duty", "the authority arraigning the defendant at trial",
        "When the defendant appears for trial, the substance of the information laid against the defendant must be stated to them.",
        "the substance of the information laid against him shall be stated to him",
        suffix="-INFORMATION", conditions=(PART, DEF_APPEARS), definitions=(INFO, PROC, TRIAL),
    ),
    rule(
        "801(1)(a)", "duty", "the authority arraigning the defendant at trial",
        "When the defendant appears for trial in proceedings for an offence punishable on summary conviction, the defendant must be asked whether they plead guilty or not guilty to the information.",
        "whether he pleads guilty or not guilty to the information",
        conditions=(PART, DEF_APPEARS, OFFENCE_CASE), definitions=(INFO, PROC, TRIAL),
    ),
    rule(
        "801(1)(b)", "duty", "the authority arraigning the defendant at trial",
        "When the defendant appears for trial in proceedings where a justice is authorized by law to make an order, the defendant must be asked whether they have cause to show why the order should not be made against them.",
        "whether he has cause to show why an order should not be made against him",
        conditions=(PART, DEF_APPEARS, ORDER_CASE), definitions=(ORDER, PROC, TRIAL),
    ),
    rule(
        "801(2)", "duty", COURT_ACTOR,
        "On a guilty plea in the summary offence proceeding, the summary conviction court must convict the defendant or discharge the defendant under section 730, as applicable.",
        "the summary conviction court shall convict the defendant, discharge the defendant under section 730",
        suffix="-GUILTY", conditions=(PART, OFFENCE_CASE, "The defendant pleads guilty."), definitions=(COURT, PROC),
    ),
    rule(
        "801(2)", "duty", COURT_ACTOR,
        "In the authorized order proceeding, if the defendant does not show sufficient cause why an order should not be made against them, the summary conviction court must make the order against them accordingly.",
        "or make an order against the defendant accordingly",
        suffix="-ORDER", conditions=(PART, ORDER_CASE, "The defendant does not show sufficient cause why an order should not be made against them."),
        definitions=(COURT, ORDER, PROC),
    ),
    rule(
        "801(3)", "duty", COURT_ACTOR,
        "The summary conviction court must proceed with the trial if the defendant pleads not guilty in the summary offence proceeding or states that they have cause to show why an order should not be made in the authorized order proceeding.",
        "the summary conviction court shall proceed with the trial",
        suffix="-TRIAL", conditions=(PART, DISPUTED), definitions=(COURT, ORDER, PROC, TRIAL),
    ),
    rule(
        "801(3)", "duty", COURT_ACTOR,
        "After a not-guilty plea in the summary offence proceeding or a statement of cause in the authorized order proceeding, the court must take the evidence of witnesses for both the prosecutor and the defendant in accordance with the Part XVIII provisions relating to preliminary inquiries.",
        "shall take the evidence of witnesses for the prosecutor and the defendant in accordance with the provisions of Part XVIII relating to preliminary inquiries",
        suffix="-EVIDENCE", conditions=(PART, DISPUTED), definitions=(COURT, ORDER, PROC, PROS),
    ),
    rule(
        "802(1)", "permission", PROSECUTOR,
        "The prosecutor is entitled to conduct the Part XXVII case personally.",
        "The prosecutor is entitled personally to conduct his case",
        suffix="-PROSECUTOR", conditions=(PART,), definitions=(PROC, PROS),
    ),
    rule(
        "802(1)", "permission", DEFENDANT,
        "The defendant is entitled to make full answer and defence in Part XXVII proceedings.",
        "the defendant is entitled to make his full answer and defence",
        suffix="-DEFENCE", conditions=(PART,), definitions=(PROC,),
    ),
    rule(
        "802(2)", "permission", PROSECUTOR,
        "The prosecutor may examine and cross-examine witnesses personally or by counsel or agent, as applicable in the Part XXVII proceeding.",
        "may examine and cross-examine witnesses personally or by counsel or agent",
        suffix="-PROSECUTOR", conditions=(PART,), definitions=(PROC, PROS),
    ),
    rule(
        "802(2)", "permission", DEFENDANT,
        "The defendant may examine and cross-examine witnesses personally or by counsel, as applicable in the Part XXVII proceeding.",
        "may examine and cross-examine witnesses personally or by counsel or agent",
        suffix="-PERSONAL-OR-COUNSEL", conditions=(PART,), definitions=(PROC,),
    ),
    rule(
        "802(2)", "permission", DEFENDANT,
        "The defendant may examine and cross-examine witnesses by agent, subject to the particular limitation in section 802.1.",
        "may examine and cross-examine witnesses personally or by counsel or agent",
        suffix="-AGENT", conditions=(PART,), definitions=(PROC,),
    ),
    rule(
        "802(3)", "duty", "the authority taking evidence at the trial",
        "Every witness at a trial in Part XXVII proceedings must be examined under oath.",
        "Every witness at a trial in proceedings to which this Part applies shall be examined under oath",
        conditions=(PART, "The person is a witness at the trial."), definitions=(PROC, TRIAL),
    ),
    rule(
        "802.1", "prohibition", DEFENDANT,
        "Despite subsections 800(2) and 802(2), a defendant may not appear or examine or cross-examine witnesses by agent where the applicable liability on summary conviction exceeds six months of imprisonment, unless one of paragraphs 802.1(a) to (c) applies. The threshold concerns the applicable exposure for the offence rather than a sentence ultimately imposed.",
        "a defendant may not appear or examine or cross-examine witnesses by agent",
        conditions=(PART, EXPOSURE, "The defendant proposes to appear or examine or cross-examine witnesses by agent.", NO_AGENT_EXCEPTION),
        definitions=(PROC,),
        overrides=(
            edge("notwithstanding", "800(2)", "Despite subsections 800(2) and 802(2)", "The restriction concerns only the defendant’s appearance by agent under subsection 800(2) and examination or cross-examination by agent under subsection 802(2)."),
            edge("notwithstanding", "802(2)", "Despite subsections 800(2) and 802(2)"),
            edge("exception", "the default restriction on using an agent under section 802.1", "unless",
                 "Paragraphs (a), (b) and (c) supply three alternative exceptions for organization, appearance to seek an adjournment or provincial authorization."),
        ), amounts=(("imprisonment threshold in months", 6, 1),),
    ),
    rule(
        "802.1(a)", "permission", "the organization that is the defendant",
        "The restriction in section 802.1 does not prevent agent representation under this paragraph where the defendant is an organization. The organizational appearance rule and other applicable requirements remain in effect.",
        "the defendant is an organization",
        conditions=(PART, EXPOSURE, ORGANIZATION), definitions=(ORG, PROC),
    ),
    rule(
        "802.1(b)", "permission", DEFENDANT,
        "The restriction in section 802.1 does not prevent the defendant from appearing by agent to request an adjournment. French expressly names appearance through an agent for that request. This exception covers that appearance and does not assign wider trial functions to that agent.",
        "the defendant is appearing to request an adjournment of the proceedings",
        conditions=(PART, EXPOSURE, "The defendant is appearing by agent to request an adjournment of the proceeding."), definitions=(PROC,),
    ),
    rule(
        "802.1(c)", "permission", DEFENDANT,
        "The restriction in section 802.1 does not prevent using an agent who is authorized for the act in question under a program approved or criteria established by the lieutenant governor in council of the province.",
        "the agent is authorized to do so under a program approved — or criteria established — by the lieutenant governor in council of the province",
        conditions=(PART, EXPOSURE, "The agent is authorized for the proposed act under a program approved or criteria established by the lieutenant governor in council of the province."),
        definitions=(PROC,),
    ),
    rule(
        "803(1)", "power", COURT_ACTOR,
        "Before or during the trial the summary conviction court may in its discretion adjourn to an appointed time and place to be stated in the presence of the parties or their counsel or agents. French uses lieu et date and joins the parties and their counsel or representatives with et. A case turning on that wording about time or required attendance is reserved.",
        "adjourn the trial to a time and place to be appointed and stated in the presence of the parties or their counsel or agents",
        conditions=(PART, "The decision occurs before or during the trial."), definitions=(COURT, PROC, TRIAL),
    ),
    rule(
        "803(1.1)", "duty", COURT_ACTOR,
        "In deciding whether to adjourn the trial under subsection (1), the court must consider the interests of justice. " + ONGOING,
        "the summary conviction court shall consider the interests of justice",
        suffix="-JUSTICE", conditions=(PART, ADJOURN), definitions=(COURT, PROC, TRIAL),
    ),
    rule(
        "803(1.1)", "duty", COURT_ACTOR,
        "In deciding whether to adjourn under subsection (1), the court must include a victim’s interests in its consideration of the interests of justice where related information is readily available. French describes related information at the court’s disposal. A case turning on ready availability versus information at its disposal remains reserved. " + ONGOING,
        "the interests of any victim of the offence in question if information related to the victim’s interests is readily available",
        suffix="-VICTIM", conditions=(PART, ADJOURN, VICTIM_INFORMATION), definitions=(COURT, PROC, TRIAL, VICTIM),
    ),
    rule(
        "803(2)(a)", "power", COURT_ACTOR,
        "If the notified defendant fails to appear at the appointed trial time and place, or fails to appear at the resumption of a trial duly adjourned under subsection (1), the court may hear and determine the proceedings ex parte in that defendant’s absence as if they had appeared. This also covers a defendant tried with others. " + NOTICE_RESERVATION,
        "may proceed ex parte to hear and determine the proceedings in the absence of that defendant as if they had appeared",
        conditions=(PART, ABSENCE), definitions=(COURT, PROC, TRIAL),
        overrides=(edge("deeming", "the absent defendant as having appeared for ex parte determination under paragraph 803(2)(a)", "as if they had appeared"),),
    ),
    rule(
        "803(2)(b)", "power", COURT_ACTOR,
        "On the notified defendant’s failure to appear at the appointed trial time and place, or failure to appear at the resumption of a trial duly adjourned under subsection (1), the court may if it thinks fit issue a Form 7 warrant for that defendant and adjourn the trial to await appearance under the warrant. This also covers a defendant tried with others. " + NOTICE_RESERVATION,
        "may, if it thinks fit, issue a warrant in Form 7 for the arrest of that defendant and adjourn the trial",
        conditions=(PART, ABSENCE, "The court thinks fit to issue the warrant and adjourn."), definitions=(COURT, PROC, TRIAL),
    ),
    rule(
        "803(3)", "prohibition", "the person instituting or continuing section 145 proceedings",
        "If the summary conviction court proceeds ex parte under paragraph (2)(a), no proceedings under section 145 arising from that defendant’s failure to appear for the appointed trial or resumed trial may be instituted or continued without the Attorney General’s consent.",
        "no proceedings under section 145 arising out of the defendant’s failure to appear at the time and place appointed for the trial or for the resumption of the trial shall, without the consent of the Attorney General, be instituted or be proceeded with",
        conditions=("The underlying trial is governed by Part XXVII.", "The summary conviction court has proceeded in the manner described in paragraph 803(2)(a).", "The proposed section 145 proceedings arise from the same defendant’s failure to appear at the appointed trial or its resumption.", "The Attorney General has not consented."),
        definitions=(COURT, PROC, TRIAL, AG, PERSON),
        overrides=(edge("exception", "the bar on instituting or continuing the specified section 145 proceedings",
                        "without the consent of the Attorney General",
                        "The consent gate attaches to the absence that led to the ex parte route in paragraph 803(2)(a)."),),
    ),
    rule(
        "803(4)", "power", COURT_ACTOR,
        "When the prosecutor does not appear at the time and place appointed for resumption of an adjourned trial, the summary conviction court may dismiss the information with or without costs.",
        "the summary conviction court may dismiss the information with or without costs",
        conditions=(PART, "The prosecutor does not appear at the appointed time and place for resumption of an adjourned trial."),
        definitions=(COURT, INFO, PROC, PROS, TRIAL),
    ),
]


# These structural proofs project the independently sealed fact groups onto the
# prose rule fields and the one exact statutory threshold.
COMBINATIONS = (
    ("CC-802.1", "800(2)", "notwithstanding"),
    ("CC-802.1", "802(2)", "notwithstanding"),
    ("CC-802.1", "the default restriction on using an agent under section 802.1", "exception"),
    ("CC-803-2-a", "the absent defendant as having appeared for ex parte determination under paragraph 803(2)(a)", "deeming"),
    ("CC-803-3", "the bar on instituting or continuing the specified section 145 proceedings", "exception"),
)
GOLDEN_KINDS = (
    ("territorial_jurisdiction", "CC-798", "applicationGate"),
    ("prosecutor_absence_dismiss_discretion", "CC-799-DISMISS", "power"),
    ("prosecutor_absence_adjourn_discretion", "CC-799-ADJOURN", "power"),
    ("both_parties_appear_trial_duty", "CC-800-1", "duty"),
    ("organization_uses_representative", "CC-800-3-REPRESENTATION", "duty"),
    ("disputed_trial_proceeds", "CC-801-3-TRIAL", "duty"),
    ("oath_required", "CC-802-3", "duty"),
    ("absence_ex_parte_option", "CC-803-2-a", "power"),
    ("absence_warrant_option", "CC-803-2-b", "power"),
)
GOLDEN_CONDITIONS = (
    ("ordinary_absence_requires_due_notice", "CC-799-DISMISS", PROS_ABSENT),
    ("organization_ex_parte_requires_proof_of_service", "CC-800-3-ABSENT", "Service of the summons is proved."),
    ("summary_offence_uses_plea_question", "CC-801-1-a", OFFENCE_CASE),
    ("authorized_order_uses_cause_question", "CC-801-1-b", ORDER_CASE),
    ("statutory_exposure_exceeds_six_months", "CC-802.1", EXPOSURE),
    ("organization_agent_exception", "CC-802.1-a", ORGANIZATION),
    ("adjournment_request_agent_exception", "CC-802.1-b", "The defendant is appearing by agent to request an adjournment of the proceeding."),
    ("authorized_agent_exception", "CC-802.1-c", "The agent is authorized for the proposed act under a program approved or criteria established by the lieutenant governor in council of the province."),
    ("readily_available_victim_information", "CC-803-1.1-VICTIM", VICTIM_INFORMATION),
    ("section_145_gate_begins_with_actual_ex_parte", "CC-803-3", "The summary conviction court has proceeded in the manner described in paragraph 803(2)(a)."),
    ("resumption_uses_its_own_absence_rule", "CC-803-4", "The prosecutor does not appear at the appointed time and place for resumption of an adjourned trial."),
)
GOLDEN_AMOUNTS = (("agent_threshold", "CC-802.1", ("imprisonment threshold in months", 6, 1)),)


def pinned_xml(path, digest):
    raw = path.read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Incorrect pinned source for {path}")
    return ET.fromstring(raw)


def text(node):
    if node.tag in {"MarginalNote", "HistoricalNote", "Label"}:
        return ""
    chunks = [node.text or ""]
    for child in node:
        chunks.extend([text(child), child.tail or ""])
    return "".join(chunks)


def operative(node):
    return norm(text(node))


def load_sources():
    languages = []
    for path, digest, date_800, form_label in PINS:
        root = pinned_xml(SOURCE / path, digest)
        if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
            raise ValueError(f"Unexpected consolidation for {path}")
        sections = {n.findtext("Label"): n for n in root.findall("Body/Section") if n.findtext("Label") in SCOPE}
        if tuple(sections) != SCOPE or tuple(n.get(LIMS + "inforce-start-date") for n in sections.values()) != SOURCE_DATES:
            raise ValueError(f"Unexpected Part XXVII source inventory for {path}")
        changed = (("800", "2", date_800), ("800", "2.1", "2023-01-14"), ("803", "1.1", "2026-07-18"))
        for section, sub, date in changed:
            if find_labelled(sections[section], sub).get(LIMS + "inforce-start-date") != date:
                raise ValueError(f"Unexpected subsection date for {section}({sub}) in {path}")
        for section, expected in (("800", {"2", "1"}), ("801", {"4", "5"}), ("803", {"5", "8"})):
            markers = [n for n in sections[section].findall("Subsection") if n.find("Text/Repealed") is not None]
            if len(markers) != 1 or set(re.findall(r"\d", markers[0].findtext("Label") or "")) != expected:
                raise ValueError(f"Missing repeal marker for {section} in {path}")
        if not any(n.findtext("ScheduleFormHeading/Label") == form_label for n in root.findall("Schedule")):
            raise ValueError(f"Missing Form 7 in {path}")
        languages.append(sections)
    for path, digest, needed in AMENDED:
        root = pinned_xml(SOURCE / "annual-statutes-lois-annuelles" / path, digest)
        labels = {n.findtext("Label") for n in root.findall("Body/Section")}
        if not needed <= labels:
            raise ValueError(f"Missing amendments or commencement authority in {path}")
    return languages


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def render(rules):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1525, stmt-987a3e72. Criminal Code Part XXVII, ss. 798–803.",
        *[f"import CaLaw.Rules.{provider}" for provider in PROVIDERS],
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
        "def definitionIds : List String := [" + ", ".join(
            f"{provider}.{lean_name(id)}.id" for provider, (_, ids) in PROVIDERS.items() for id in ids
        ) + "]",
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
        amounts = ", ".join(f"({lean_str(label)}, ⟨{num}, {den}⟩)" for label, num, den in item["amounts"])
        lines.append(f"    amounts := [{amounts}],")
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
    for label, rule_id, (name, value, denominator) in GOLDEN_AMOUNTS:
        lines.append(
            f"theorem golden_{label} : amountEq "
            f"(({lean_name(rule_id)}.amounts.find? (fun pair => pair.1 == {lean_str(name)})).getD "
            f'("", Amount.ofInt 0)).2 ⟨{value}, {denominator}⟩ = true := by decide'
        )
    lines.extend(["", f"end CaLaw.Rules.{MODULE}", ""])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    sources = load_sources()
    if {r["section"] for r in DATA} != set(SCOPE) or len({r["id"] for r in DATA}) != len(DATA):
        raise ValueError("Rule scope or identifiers do not match the approved child")
    definitions = set()
    for block, ids in PROVIDERS.values():
        export = json.loads((ROOT / "results" / f"{block}-rules.json").read_text(encoding="utf-8"))
        if not set(ids) <= {r["id"] for r in export if r["kind"] == "definition"}:
            raise ValueError(f"Missing landed definition in {block}")
        definitions.update(ids)
    for item in DATA:
        section = item["section"]
        parts = re.findall(r"\(([^()]+)\)", item["provision"][len(section):])
        nodes = []
        for sections in sources:
            node = sections[section]
            for part in parts:
                node = find_labelled(node, part)
                if node is None or node.find("Text/Repealed") is not None:
                    raise ValueError(f"Missing live paired provision: {item['id']}")
            nodes.append(node)
        en, fr = map(operative, nodes)
        if norm(item["quote"]) not in en or not fr:
            raise ValueError(f"Missing paired body or operative quote: {item['id']} {item['quote']}")
        edge_body = operative(sources[0][section]) if section == "802.1" else en
        for override in item["overrides"]:
            if norm(override["words"]) not in edge_body:
                raise ValueError(f"Missing override words for {item['id']}")
            override["targetEncoded"] = (
                override["kind"] != "deeming"
                and any(other is not item and other["provision"] == override["target"] for other in DATA)
            )
        if set(item["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition for {item['id']}")
    render(DATA)
    RULE_JSON.write_text(json.dumps(DATA, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    edges = [o for item in DATA for o in item["overrides"]]
    kinds = Counter(item["kind"] for item in DATA)
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(kinds.items()))}; "
          f"{len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved); "
          f"{sum(len(r['defLinks']) for r in DATA)} definition links; "
          f"{sum(len(r['conditions']) for r in DATA)} prose conditions; {len(COMBINATIONS)} combinations; "
          f"{len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS) + len(GOLDEN_AMOUNTS)} golden theorems")
    print("All paired scope, repeal, version, quote and override-words checks passed.")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 810.21–811.1, claim #1612."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-recognizance-administration"
MODULE = "CcSummaryRecognizanceAdministration"
SCOPE = ("810.21", "810.22", "810.3", "810.4", "810.5", "811", "811.1")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"

REGULATION_PINS = (
    ("eng/regulations/SOR-2014-304.xml", "dee05360f4d9ec62b7f6a3743508a61f2572b64110057df6926f9e371e5377ba"),
    ("fra/reglements/DORS-2014-304.xml", "f628473b7c263748321e305dad3510a2a38db8573905dce96242de1e18e48b76"),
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


INFO = "CC-785-INFORMATION"
ORDER = "CC-785-ORDER"
PROCEEDINGS = "CC-785-PROCEEDINGS"
PROSECUTOR = "CC-785-PROSECUTOR"
PERSON = "CC-2-PERSON"
JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
AG = "CC-2-AG"
PEACE_OFFICER = "CC-2-PO"
ANALYST = "CC-811.1-2"

PROVIDERS = {
    "cc-summary-conviction-commencement": ("CcSummaryConvictionCommencement", (INFO, ORDER, PROCEEDINGS, PROSECUTOR)),
    "cc-appeals-supreme-court": ("CcAppealsSupremeCourt", (PERSON, JUDGE)),
    "cc-foundations-general": ("FoundationsGeneral", (AG,)),
    "cc-assaults": ("CcAssaults", (PEACE_OFFICER,)),
}
AUTHORITY = "the Attorney General of a province or the minister of justice of a territory"
PROVINCIAL_JUDGE = "a provincial court judge"
ORIGINS = "The originating provision is one of section 83.3 and sections 810 to 810.2."
SAMPLE_ORIGINS = "The measure is for the purposes of section 810, 810.01, 810.011, 810.03, 810.1 or 810.2."
REFERRED_SAMPLES = "The sample is referred to in one of sections 810, 810.01, 810.011, 810.03, 810.1 and 810.2."
COVERED_SAMPLE = "The bodily substance was provided under a recognizance made under section 810, 810.01, 810.011, 810.03, 810.1 or 810.2."
COVERED_RESULTS = "The analysis results come from a bodily substance provided under a recognizance made under section 810, 810.01, 810.011, 810.03, 810.1 or 810.2."
REGULATIONS = "The authority is subject to the applicable regulations."
LOCAL_SCOPE = "Only the authority's province or territory is concerned."
ISSUING_CONSENT = "The two territorial divisions are not in the same province."
FEDERAL_CONSENT = "The originating information was laid with the consent of the Attorney General of Canada."
PERIODIC_NOTICE = ("The defendant was served with a periodic-sampling notice for a condition under a paragraph listed "
                   "in section 810.3(6). The printed section 810.03(7)(h) route remains unresolved.")
FIRST_SAMPLE = "The first sample would be taken fewer than 24 hours after service of the notice on the defendant."
LATER_SAMPLES = "A subsequent sample is to be taken under the periodic notice."
RESULT_CONCERNED = "The disclosure is to the defendant to whom the results relate."
RESULT_PROCEEDING = "The use or disclosure is in an investigation of, or a proceeding for, an offence under section 811."
RESULT_RESEARCH = "The results have been made anonymous and are used or disclosed for statistical or other research purposes."
CERTIFICATE = "The certificate purports to be signed by an analyst and records that analyst's analysis and result for a bodily substance sample in the covered prosecution."
ABSTINENCE_PROSECUTION = ("The prosecution alleges breach of a condition in a recognizance under section 810, 810.01, "
                         "810.011, 810.03, 810.1 or 810.2 requiring the defendant to abstain from drugs, alcohol or other intoxicating substances.")
DEMAND_REFS = "810(3.02)(b), 810.01(4.1)(f), 810.011(6)(e), 810.03(7)(g), 810.1(3.02)(h) and 810.2(4.1)(f)"
INTERVAL_REFS = "810(3.02)(c), 810.01(4.1)(g), 810.011(6)(f), 810.03(7)(h), 810.1(3.02)(i) and 810.2(4.1)(g)"
NOTICE_REFS = "810(3.02)(c), 810.01(4.1)(g), 810.011(6)(f), 810.03(7)(h), 810.1(3.02)(i) or 810.2(4.1)(g)"
DEMAND_GAP = "The printed section 810.03(7)(g) is unresolved. Its numbering differs from the actual section 810.03(6)(g) sampling condition. Application through the printed paragraph is unresolved."
INTERVAL_GAP = "The printed section 810.03(7)(h) is unresolved. Its numbering differs from the actual section 810.03(6)(h) interval condition. Application through the printed paragraph is unresolved."
REG_SCOPE_GAP = "SOR/2014-304 sections 16 and 18 omit the section 810.011 and 810.03 routes from their express coverage and prescription lists."


DATA = [
    rule("810.21(1)", "power", PROVINCIAL_JUDGE,
         "Order the defendant to appear by audioconference or videoconference.",
         "order that the defendant appear by audioconference or videoconference",
         conditions=(ORIGINS, "The defendant is required to appear under the originating provision.", "The prosecutor applies."),
         definitions=(JUDGE, PROSECUTOR)),
    rule("810.21(2)", "applicationGate", "the authority conducting the proceeding",
         "Apply sections 714.1 to 714.8 and Part XXII.01, with any necessary modifications, to proceedings under section 810.21 despite section 769.",
         "Despite section 769, sections 714.1 to 714.8 and Part XXII.01 apply, with any necessary modifications",
         conditions=("The proceeding is under section 810.21.",),
         overrides=(edge("notwithstanding", "769", "Despite section 769",
                         "Section 769 deals with adapted judicial interim release after surety surrender and committal. The referenced procedure remains outside this block."),),
         definitions=(PROCEEDINGS,)),
    rule("810.22(1)", "power", PROVINCIAL_JUDGE,
         "On application, transfer the order to a provincial court judge in the other territorial division, subject to the consent triggers in subsection (2).",
         "on application of a peace officer or the Attorney General, a provincial court judge may, subject to subsection (2), transfer the order",
         conditions=(ORIGINS, "The person is bound by the order.",
                     "In a territorial division other than the one where the order was made, the person becomes resident, is charged with or convicted of an offence, or is discharged under section 730 in respect of an offence. This includes a section 811 offence.",
                     "A peace officer or the Attorney General applies."),
         overrides=(edge("subjectTo", "810.22(2)", "subject to subsection (2)"),),
         definitions=(PERSON, ORDER, AG, PEACE_OFFICER, JUDGE)),
    rule("810.22(1)", "power", "the provincial court judge receiving the transfer",
         "Deal with and enforce the transferred order in all respects as if that judge had made it.",
         "the order may then be dealt with and enforced by the provincial court judge to whom it is transferred in all respects as if that provincial court judge had made the order",
         limb="ENFORCE", conditions=("The order has been transferred to the judge under subsection (1).",),
         overrides=(edge("deeming", "transferee as maker of the order", "as if that provincial court judge had made the order"),),
         definitions=(ORDER, JUDGE)),
    rule("810.22(2)", "applicationGate", "the provincial court judge deciding the transfer",
         "Apply the consent requirements under paragraphs (a) and (b) according to their respective factual triggers. The English list uses ‘or’ and each French limb states its own necessary consent.",
         "The transfer may be granted only with",
         conditions=("The transfer is considered under subsection (1).",),
         definitions=(JUDGE, ORDER)),
    rule("810.22(2)(a)", "applicationGate", "the provincial court judge deciding the transfer",
         "Require consent from the Attorney General of the province where the order was made.",
         "the consent of the Attorney General of the province in which the order was made, if the two territorial divisions are not in the same province",
         conditions=(ISSUING_CONSENT,), definitions=(AG, JUDGE, ORDER)),
    rule("810.22(2)(b)", "applicationGate", "the provincial court judge deciding the transfer",
         "Require the consent of the Attorney General of Canada.",
         "the consent of the Attorney General of Canada, if the information that led to the issuance of the order was laid with the consent of the Attorney General of Canada",
         conditions=(FEDERAL_CONSENT,), definitions=(AG, INFO, JUDGE, ORDER)),
    rule("810.22(3)", "power", "another judge of the same court",
         "Exercise the unavailable issuing or transferee judge's powers concerning the order.",
         "the powers of that judge in relation to the order may be exercised by any other judge of the same court",
         conditions=("The judge who made the order or to whom the order was transferred is unable to act for any reason.",),
         definitions=(ORDER, JUDGE)),
    rule("810.3(1)", "applicationGate", AUTHORITY,
         f"Apply the mandatory provincial or territorial designations and specifications in paragraphs (a) to (h) to the listed Code routes. {REG_SCOPE_GAP}",
         "subject to the regulations, the Attorney General of a province or the minister of justice of a territory shall",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE),
         overrides=(edge("subjectTo", "the regulations", "subject to the regulations",
                         "Regulatory coverage, written capability notice and provincial or territorial implementation are external."),),
         definitions=(AG,)),
    rule("810.3(1)(a)", "duty", AUTHORITY, "Designate the persons or classes of persons allowed to take the samples.",
         "designate the persons or classes of persons that may take samples of bodily substances",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG, PERSON)),
    rule("810.3(1)(b)", "duty", AUTHORITY, "Designate the places or classes of places at which samples are taken.",
         "designate the places or classes of places at which the samples are to be taken",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG,)),
    rule("810.3(1)(c)", "duty", AUTHORITY, "Specify how samples are taken.", "specify the manner in which the samples are to be taken",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG,)),
    rule("810.3(1)(d)", "duty", AUTHORITY, "Specify how samples are analyzed.", "specify the manner in which the samples are to be analyzed",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG,)),
    rule("810.3(1)(e)", "duty", AUTHORITY, "Specify how samples are stored, handled and destroyed.",
         "specify the manner in which the samples are to be stored, handled and destroyed",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG,)),
    rule("810.3(1)(f)", "duty", AUTHORITY, "Specify how records of sample analysis results are protected and destroyed.",
         "specify the manner in which the records of the results of the analysis of the samples are to be protected and destroyed",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG,)),
    rule("810.3(1)(g)", "duty", AUTHORITY, "Designate the persons or classes of persons allowed to destroy samples.",
         "designate the persons or classes of persons that may destroy the samples",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG, PERSON)),
    rule("810.3(1)(h)", "duty", AUTHORITY, "Designate the persons or classes of persons allowed to destroy records of the sample analysis results.",
         "designate the persons or classes of persons that may destroy the records of the results of the analysis of the samples",
         conditions=(SAMPLE_ORIGINS, LOCAL_SCOPE, REGULATIONS), definitions=(AG, PERSON)),
    rule("810.3(2)", "power", AUTHORITY,
         "Exercise the separate discretionary provincial or territorial designation powers in paragraphs (a) and (b).",
         "Subject to the regulations, the Attorney General of a province or the minister of justice of a territory may",
         conditions=(LOCAL_SCOPE,),
         overrides=(edge("subjectTo", "the regulations", "Subject to the regulations"),),
         definitions=(AG, PERSON)),
    rule("810.3(2)(a)", "power", AUTHORITY,
         f"Designate persons or classes of persons to make sample demands under the printed paragraphs {DEMAND_REFS}. {DEMAND_GAP} {REG_SCOPE_GAP}",
         "to make a demand for a sample of a bodily substance",
         conditions=(LOCAL_SCOPE, REGULATIONS, "The designation concerns sample demands for a paragraph printed in subsection (2)(a)."),
         definitions=(AG, PERSON)),
    rule("810.3(2)(b)", "power", AUTHORITY,
         f"Designate persons or classes of persons to specify a defendant's regular sampling intervals under the printed paragraphs {INTERVAL_REFS}. {INTERVAL_GAP} {REG_SCOPE_GAP}",
         "to specify the regular intervals at which a defendant must provide a sample of a bodily substance",
         conditions=(LOCAL_SCOPE, REGULATIONS, "The designation concerns intervals for a paragraph printed in subsection (2)(b)."),
         definitions=(AG, PERSON)),
    rule("810.3(3)", "prohibition", "a person performing covered acts on samples or result records",
         "Take, analyze, store, handle or destroy samples, and protect or destroy records of their analysis results, only in accordance with the designations and specifications made under subsection (1).",
         "except in accordance with the designations and specifications made under subsection (1)",
         conditions=(REFERRED_SAMPLES,),
         overrides=(edge("exception", "prohibition on handling samples or records under section 810.3(3)", "except in accordance with the designations and specifications made under subsection (1)",
                         "Compliance with the subsection (1) designations and specifications is the exception to the prohibition."),),
         definitions=(PERSON,)),
    rule("810.3(4)", "duty", AUTHORITY + " or a person they authorize",
         "Cause all samples to be destroyed within the period prescribed by regulation, except where they are reasonably expected to be used as evidence in a section 811 offence proceeding. The regulation's one-year period is checked only within its express scope.",
         "shall cause all samples of bodily substances provided under a recognizance",
         conditions=(COVERED_SAMPLE,),
         overrides=(edge("exception", "duty to destroy samples under section 810.3(4)", "unless the samples are reasonably expected to be used as evidence in a proceeding for an offence under section 811",
                         "The exception depends on reasonably expected use as evidence. The section 811 reference identifies the offence and remains in force."),),
         definitions=(AG, PERSON, PROCEEDINGS)),
    rule("810.3(5)", "power", "the Governor in Council",
         "Make regulations on the sampling subjects in paragraphs (a) to (d).",
         "The Governor in Council may make regulations"),
    rule("810.3(5)(a)", "power", "the Governor in Council",
         f"Prescribe bodily substances for the six listed Code routes. {REG_SCOPE_GAP}",
         "prescribing bodily substances for the purposes of sections 810, 810.01, 810.011, 810.03, 810.1 and 810.2",
         conditions=(SAMPLE_ORIGINS,)),
    rule("810.3(5)(b)", "power", "the Governor in Council",
         "Make regulations respecting the designations and specifications under subsections (1) and (2). English joins those subsections with ‘and’ and French with ‘ou’.",
         "respecting the designations and specifications referred to in subsections (1) and (2)"),
    rule("810.3(5)(c)", "power", "the Governor in Council",
         "Prescribe the periods within which samples must be destroyed under subsection (4).",
         "prescribing the periods within which samples of bodily substances are to be destroyed under subsection (4)"),
    rule("810.3(5)(d)", "power", "the Governor in Council",
         "Make regulations on any other matters relating to the samples.",
         "respecting any other matters relating to the samples of bodily substances"),
    rule("810.3(6)", "duty", "the officer or designated person specifying intervals in the notice",
         f"Specify the collection places, times and dates in the notice. The printed notice paragraphs are {NOTICE_REFS}. {INTERVAL_GAP} Form 51 repeats the printed citation.",
         "must specify the places and times at which and the days on which the defendant must provide samples",
         conditions=("The notice concerns periodic sampling for a condition in the quoted list.",)),
    rule("810.3(6)", "prohibition", "the person taking the first sample",
         "Take the first sample only after at least 24 hours have elapsed since the defendant was served with the notice.",
         "The first sample may not be taken earlier than 24 hours after the defendant is served with the notice",
         limb="FIRST", conditions=(PERIODIC_NOTICE, FIRST_SAMPLE)),
    rule("810.3(6)", "duty", "the person taking subsequent samples",
         "When carrying out subsequent periodic sampling, follow regular intervals of at least seven days.",
         "subsequent samples must be taken at regular intervals of at least seven days",
         limb="LATER", conditions=(PERIODIC_NOTICE, LATER_SAMPLES)),
    rule("810.4(1)", "prohibition", "any person",
         "Use a bodily substance sample only to determine whether the defendant complies with a recognizance condition requiring abstinence from drugs, alcohol or other intoxicating substances.",
         "except for the purpose of determining whether a defendant is complying with a condition in the recognizance",
         conditions=(COVERED_SAMPLE,),
         overrides=(edge("exception", "prohibition on raw-sample use under section 810.4(1)", "except for the purpose of determining whether a defendant is complying with a condition in the recognizance",
                         "The exception qualifies the raw-sample prohibition in this same subsection."),),
         definitions=(PERSON,)),
    rule("810.4(2)", "prohibition", "any person",
         "Do not use, disclose or allow disclosure of sample analysis results, subject to subsection (3).",
         "Subject to subsection (3), no person shall use, disclose or allow the disclosure of the results",
         conditions=(COVERED_RESULTS,),
         overrides=(edge("subjectTo", "810.4(3)", "Subject to subsection (3)"),), definitions=(PERSON,)),
    rule("810.4(3)", "permission", "a person disclosing analysis results",
         "Disclose the analysis results to the defendant to whom they relate.",
         "may be disclosed to the defendant to whom they relate",
         conditions=(COVERED_RESULTS, RESULT_CONCERNED), definitions=(PERSON,)),
    rule("810.4(3)", "permission", "a person using or disclosing analysis results",
         "Use or disclose the analysis results during an investigation of, or a proceeding for, a section 811 offence.",
         "may also be used or disclosed in the course of an investigation of, or in a proceeding for, an offence under section 811",
         limb="BREACH", conditions=(COVERED_RESULTS, RESULT_PROCEEDING), definitions=(PERSON, PROCEEDINGS)),
    rule("810.4(3)", "permission", "a person using or disclosing analysis results",
         "Use or disclose the analysis results for statistical or other research purposes if made anonymous.",
         "if the results are made anonymous, for statistical or other research purposes",
         limb="RESEARCH", conditions=(COVERED_RESULTS, RESULT_RESEARCH), definitions=(PERSON,)),
    rule("810.4(4)", "penalty", "a person who contravenes subsection (1) or (2)",
         "Contravention of the sample-use prohibition or the result-use and disclosure prohibition is an offence punishable on summary conviction.",
         "Every person who contravenes subsection (1) or (2) is guilty of an offence punishable on summary conviction",
         definitions=(PERSON,)),
    rule("810.5(1)", "applicationGate", "the authority conducting the proceeding",
         "Apply sections 486 to 486.5 and section 486.7 with any necessary modifications in the listed proceedings.",
         "Sections 486 to 486.5 and 486.7 apply, with any necessary modifications",
         conditions=(ORIGINS,), definitions=(PROCEEDINGS,)),
    rule("810.5(2)", "penalty", "a person who fails to comply with the listed publication order",
         "Failure to comply with an order under subsection 486.4(1), (2) or (3) or subsection 486.5(1) or (2) in the proceedings referred to in subsection (1) is an offence under section 486.6.",
         "in proceedings referred to in subsection (1) is guilty of an offence under section 486.6",
         conditions=(ORIGINS, "The relevant publication order was made in the proceeding under one of the five listed subsections.",
                     "The person fails to comply with that order."),
         definitions=(PERSON, ORDER, PROCEEDINGS)),
    rule("811", "prohibition", "a person bound by a listed recognizance",
         "A breach of the recognizance constitutes the offence with the alternative prosecution branches under paragraphs (a) and (b).",
         "who commits a breach of the recognizance is guilty of",
         conditions=(ORIGINS, "The person is bound by the recognizance and breaches it."),
         definitions=(PERSON,)),
    rule("811(a)", "penalty", "a person prosecuted by indictment for the breach",
         "The indictable offence carries a maximum term of four years' imprisonment.",
         "an indictable offence and is liable to imprisonment for a term of not more than four years",
         conditions=(ORIGINS, "The person is bound by the recognizance and breaches it.", "The breach is prosecuted on indictment."),
         definitions=(PERSON,), amounts=(("maximum imprisonment years", 4, 1),)),
    rule("811(b)", "penalty", "a person prosecuted summarily for the breach",
         "The alternative branch is an offence punishable on summary conviction. The general summary penalty under section 787 remains external to this slice.",
         "an offence punishable on summary conviction",
         conditions=(ORIGINS, "The person is bound by the recognizance and breaches it.", "The breach is prosecuted summarily."),
         definitions=(PERSON,)),
    rule("811.1(1)", "applicationGate", "the court determining admissibility",
         "A qualifying analyst certificate is admissible for the listed abstinence-breach prosecution. Subsection (3) sets the additional pretrial notice and copy requirement.",
         "the analyst has analyzed a sample of a bodily substance and that states the result of the analysis is admissible in evidence",
         conditions=(ABSTINENCE_PROSECUTION, CERTIFICATE, "The pretrial notice and copy requirement in subsection (3) is met."),
         definitions=(ANALYST,)),
    rule("811.1(1)", "applicationGate", "the court assessing the certificate's evidentiary effect",
         "Treat the admitted certificate as proof of its statements without proof of signature or the signer's official character, absent evidence to the contrary.",
         "in the absence of evidence to the contrary, is proof of the statements contained in the certificate without proof of the signature or official character",
         limb="PROOF", conditions=(ABSTINENCE_PROSECUTION, CERTIFICATE, "The certificate is admitted and no evidence to the contrary appears."),
         overrides=(edge("exception", "rebuttable proof effect of the admitted certificate",
                         "in the absence of evidence to the contrary",
                         "Contrary evidence qualifies the proof effect of the statements. It does not make the certificate inadmissible."),),
         definitions=(ANALYST,)),
    rule("811.1(2)", "definition", "the Act",
         "For section 811.1, use the analyst definition in section 320.11. The designation under paragraph 320.4(b)(ii) or (c) is an external requirement.",
         "analyst has the same meaning as in section 320.11",
         conditions=("The term is used in section 811.1.",)),
    rule("811.1(3)", "applicationGate", "the party intending to produce the certificate",
         "Admissibility requires the intending party to give the opposing party both reasonable pretrial notice of intended production and a copy before trial.",
         "before the trial, given reasonable notice and a copy of the certificate to the party against whom it is to be produced",
         conditions=("The party intends to produce an analyst certificate in the prosecution.",),
         overrides=(edge("exception", "811.1(1)", "unless the party intending to produce it has, before the trial, given reasonable notice and a copy of the certificate",
                         "Without both pretrial notice and copy, the certificate is inadmissible despite subsection (1)."),)),
    rule("811.1(4)", "power", "the party against whom the analyst certificate is produced",
         "With leave of the court, require the analyst to attend for cross-examination.",
         "may, with leave of the court, require the attendance of the analyst for cross-examination",
         conditions=("The certificate is produced against that party.", "The court gives leave."),
         definitions=(ANALYST,)),
]

COMBINATIONS = (
    ("CC-810.21-2", "769", "notwithstanding"),
    ("CC-810.22-1", "810.22(2)", "subjectTo"),
    ("CC-810.4-2", "810.4(3)", "subjectTo"),
    ("CC-811.1-3", "811.1(1)", "exception"),
)
GOLDEN_KINDS = {
    "CC-810.21-1": "power",
    "CC-810.3-1-a": "duty",
    "CC-810.3-2-a": "power",
    "CC-810.4-3-RESEARCH": "permission",
    "CC-811.1-3": "applicationGate",
}
GOLDEN_CONDITIONS = (
    ("prosecutor_application", "CC-810.21-1", "The prosecutor applies."),
    ("issuing_province", "CC-810.22-2-a", ISSUING_CONSENT),
    ("federal_consent", "CC-810.22-2-b", FEDERAL_CONSENT),
    ("first_sample_timing", "CC-810.3-6-FIRST", FIRST_SAMPLE),
    ("first_sample_notice", "CC-810.3-6-FIRST", PERIODIC_NOTICE),
    ("subsequent_sample_notice", "CC-810.3-6-LATER", PERIODIC_NOTICE),
    ("subsequent_sampling", "CC-810.3-6-LATER", LATER_SAMPLES),
    ("identified_recipient", "CC-810.4-3", RESULT_CONCERNED),
    ("research_anonymity", "CC-810.4-3-RESEARCH", RESULT_RESEARCH),
    ("analyst_leave", "CC-811.1-4", "The court gives leave."),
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
            if node.findtext("Label") in (*SCOPE, "810.03")}
    if set(body) != {*SCOPE, "810.03"}:
        raise ValueError(f"Incomplete active Part XXVII scope in {relative}")
    return body


def designations(body):
    direct = set()
    paragraphs = set()
    for section in SCOPE:
        node = body[section]
        if node.find(".//Repealed") is not None:
            raise ValueError(f"Unexpected repeal in {section}")
        subsections = node.findall("Subsection")
        if not subsections:
            direct.add(section)
        for parent, name in [(node, section), *((s, section + s.findtext("Label")) for s in subsections)]:
            if parent is not node:
                direct.add(name)
            for paragraph in parent.findall("Paragraph"):
                paragraphs.add(f"{name}({paragraph.findtext('Label').strip('().')})")
    if len(direct) != 22 or len(paragraphs) != 18:
        raise ValueError("Expected 22 operative units and 18 lettered branches")
    return direct | paragraphs


def check_sampling_attestations(source, french):
    references = (
        ("810.3(2)(a)", "g"),
        ("810.3(2)(b)", "h"),
        ("810.3(6)", "h"),
    )
    for provision, letter in references:
        printed = f"810.03(7){letter})" if french else f"810.03(7)({letter})"
        node = provision_node(source, provision)
        if printed not in text_of(node) or node.get(LIMS + "inforce-start-date") != "2025-04-08":
            raise ValueError(f"Unexpected domestic-violence reference or date in {provision}")
        firearms = provision_node(source, "810.03(7)")
        if find_labelled(firearms, letter) is not None:
            raise ValueError(f"Expected the printed reference {printed} to remain unresolved")
        if not text_of(provision_node(source, f"810.03(6)({letter})")):
            raise ValueError(f"Missing actual domestic-violence sampling limb {letter}")
    regulatory_file, digest = REGULATION_PINS[french]
    regulatory_xml = (SOURCE / regulatory_file).read_bytes()
    if sha256(regulatory_xml).hexdigest() != digest:
        raise ValueError(f"Unexpected regulation digest for {regulatory_file}")
    root = ElementTree.fromstring(regulatory_xml)
    for section in ("16", "18"):
        regulation = next(s for s in root.findall("Body/Section") if s.findtext("Label") == section)
        text = text_of(regulation)
        expected = ("810(3.02)", "810.01(4.1)", "810.1(3.02)", "810.2(4.1)")
        if any(reference not in text for reference in expected) or any(reference in text for reference in ("810.011", "810.03")):
            raise ValueError(f"Unexpected regulatory route list in {regulatory_file} section {section}")


def check():
    english, french = [load_body(*pin) for pin in PINS]
    inventory = {item["provision"] for item in DATA}
    if designations(english) != inventory or designations(french) != inventory:
        raise ValueError("Rule designations do not match the full pinned bilingual scope")
    for is_french, source in enumerate((english, french)):
        check_sampling_attestations(source, is_french)
    if len({lean_id(item["id"]) for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule identifier")
    available = {item["id"] for item in DATA if item["kind"] == "definition"}
    for exporter, (_, identifiers) in PROVIDERS.items():
        records = json.loads((ROOT / "results" / f"{exporter}-rules.json").read_text(encoding="utf-8"))
        if not set(identifiers) <= {item["id"] for item in records if item["kind"] == "definition"}:
            raise ValueError(f"Missing linked definition in {exporter}")
        available.update(identifiers)
    for item in DATA:
        en_text = text_of(provision_node(english, item["provision"]))
        if not text_of(provision_node(french, item["provision"])):
            raise ValueError(f"Missing French source for {item['id']}")
        if item["quote"] not in en_text:
            raise ValueError(f"Quote missing from its active English provision: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in en_text:
                raise ValueError(f"Override words missing from active English provision: {item['id']}")
            override["targetEncoded"] = override["kind"] != "deeming" and override["target"] in inventory
        if set(item["defLinks"]) - available:
            raise ValueError(f"Unresolved definition link for {item['id']}")
        if item["amounts"] and "four years" not in en_text:
            raise ValueError(f"Missing source for imprisonment ceiling: {item['id']}")


def render():
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Criminal Code Part XXVII, ss. 810.21–811.1. Claim #1612, statement hash stmt-e8ffc574.",
        "import CaLaw.Rules",
        *(f"import CaLaw.Rules.{provider}" for provider, _ in PROVIDERS.values()),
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
    imported_names = [f"{provider}.{lean_id(identifier)}.id"
                      for provider, identifiers in PROVIDERS.values() for identifier in identifiers]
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

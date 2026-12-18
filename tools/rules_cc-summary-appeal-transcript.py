#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 829–838.

Drafting agent: OpenAI Codex (GPT-6 Luna), 2026-12-17.
Independent second reading: OpenAI Codex (GPT-6 Luna), blind fresh run, 2026-12-17.
Source: Justice Canada laws-lois-xml commit 855cdfc65207a6906c414e09a77d7f93267c5356, C-46 EN/FR point-in-time 2026-07-18/current-to 2026-07-21.
"""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET

from accounting import find_labelled, norm


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-appeal-transcript"
MODULE = "CcSummaryAppealTranscript"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = tuple(str(n) for n in range(829, 839))
ACTIVE = set(SCOPE)
LIMS = "{http://justice.gc.ca/lims}"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
TRANSITION_PINS = (
    ("annual-statutes-lois-annuelles/en/2019/2019-c25_E.xml", "c49e501565b9d3e4f50efbc7c7a7cfc71d55217c57d8a67d3ccc78c77566395b"),
    ("annual-statutes-lois-annuelles/fr/2019/2019-c25_F.xml", "777bc90b3bd40abc05ce3c3f87703027833b212eaa27bc05048770635bd6746f"),
)
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"

PROCEEDINGS = "CC-785-PROCEEDINGS"
SUMMARY_COURT = "CC-785-SUMMARY-CONVICTION-COURT"
PROSECUTOR = "CC-785-PROSECUTOR"
AG = "CC-2-AG"
PERSON = "CC-2-PERSON"
JUSTICE = "CC-2-JUSTICE"
COUNSEL = "CC-2-COUNSEL"
MENTAL_DISORDER = "CC-2-MENTAL-DISORDER"
UNFIT = "CC-2-UNFIT-TO-STAND-TRIAL"
DEFINITION_IDS = {
    "CcSummaryConvictionCommencement": (
        "cc-summary-conviction-commencement",
        (PROCEEDINGS, SUMMARY_COURT, PROSECUTOR),
    ),
    "CcAppealsSupremeCourt": (
        "cc-appeals-supreme-court",
        (PERSON, MENTAL_DISORDER, UNFIT),
    ),
    "FoundationsGeneral": ("cc-foundations-general", (AG,)),
    "CcJuryPriorConvictionsJurisdiction": ("cc-jury-prior-convictions-jurisdiction", (JUSTICE,)),
    "CcJuryQualificationsEmpanelling": ("cc-jury-qualifications-empanelling", (COUNSEL,)),
}

PART = "The proceeding is within the proceedings to which Part XXVII applies."
NOTICE = "A notice of appeal is filed under section 830."
FALLBACK_DIVERGENCE = ("The statutory fallback is available. English refers to the absence of applicable rules otherwise providing for the appeal period and manner. "
                       "French refers to the absence of such rules. A case where applicable rules exist but leave a detail unaddressed is reserved.")
AG_EXCLUSION = "The appellant is not the Attorney General or counsel acting on the Attorney General's behalf."


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), definitions=(), overrides=()):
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
        "amounts": [],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


APPEAL_COURT = "CC-829-1-APPEAL-COURT"
APPEAL_COURT_NUNAVUT = "CC-829-2-APPEAL-COURT-NUNAVUT"

DATA = [
    rule(
        "829(1)", "definition", "the Act",
        "For sections 830 to 838, appeal court means the superior court of criminal jurisdiction for the province, subject to the special Nunavut branch in subsection 829(2). Under Interpretation Act sections 3 and 35, province includes Yukon, the Northwest Territories and Nunavut unless a contrary intention appears. Criminal Code section 2 identifies the Supreme Court in Yukon and the Northwest Territories and the Nunavut Court of Justice in Nunavut for the general superior-court definition.",
        "appeal court means, in any province, the superior court of criminal jurisdiction for the province",
        suffix="-APPEAL-COURT", conditions=("The definition is used for sections 830 to 838 in a province within Interpretation Act sections 3 and 35.",),
        overrides=(edge("subjectTo", "829(2)", "Subject to subsection (2)",
                        "Subsection (2) supplies the special Nunavut appeal-court definition."),),
    ),
    rule(
        "829(2)", "definition", "the Act",
        "For the Nunavut branch, appeal court means a judge of the Court of Appeal of Nunavut. English describes the trigger as an appeal from a conviction, judgment, verdict or other final order or determination of a summary conviction court constituted by a judge of the Nunavut Court of Justice. French describes an appeal from a conviction, judgment or acquittal verdict, or another final order or determination of a summary conviction court constituted by a judge of the Nunavut Court of Justice. Application where those descriptions differ is reserved.",
        "appeal court means a judge of the Court of Appeal of Nunavut",
        suffix="-APPEAL-COURT-NUNAVUT",
        conditions=("English trigger: the appeal is from a conviction, judgment, verdict or other final order or determination of a summary conviction court constituted by a judge of the Nunavut Court of Justice.", "French trigger: the appeal is from a conviction, judgment or acquittal verdict, or another final order or determination of a summary conviction court constituted by a judge of the Nunavut Court of Justice. A case within only one wording is reserved."),
        definitions=(SUMMARY_COURT,),
    ),
    rule(
        "830(1)", "permission", "a party to Part XXVII proceedings or the Attorney General",
        "A party to proceedings to which Part XXVII applies or the Attorney General may appeal against a conviction, judgment, verdict of acquittal, verdict of not criminally responsible on account of mental disorder, verdict of unfit to stand trial, or other final order or determination of a summary conviction court on one of the listed grounds: error in point of law, excess of jurisdiction, or refusal or failure to exercise jurisdiction. The legal tests for those grounds remain case-law debt.",
        "may appeal against a conviction",
        suffix="-APPEAL", conditions=(PART,
            "The challenged disposition is a conviction, judgment, verdict of acquittal, verdict of not criminally responsible on account of mental disorder, verdict of unfit to stand trial, or other final order or determination of a summary conviction court.",
            "At least one ground applies: error in point of law; excess of jurisdiction; or refusal or failure to exercise jurisdiction."),
        definitions=(PROCEEDINGS, AG, MENTAL_DISORDER, UNFIT, SUMMARY_COURT),
    ),
    rule(
        "830(2)", "duty", "the appellant",
        "An appeal under section 830 must be based on a transcript of the proceedings appealed from, subject to the agreed-statement alternative in subsection 830(2).",
        "shall be based on a transcript of the proceedings appealed from",
        suffix="-TRANSCRIPT", conditions=("The appeal is brought under section 830.",),
        definitions=(PROCEEDINGS, APPEAL_COURT),
    ),
    rule(
        "830(2)", "permission", "the appellant",
        "The appellant may use a written statement of facts agreed to by the respondent in place of the transcript if the appellant files it with the appeal court within fifteen days after filing the notice of appeal. The French text describes the parties filing a joint statement; whether filing by the appellant alone suffices is reserved.",
        "unless the appellant files with the appeal court, within fifteen days of the filing of the notice of appeal, a statement of facts agreed to in writing by the respondent",
        suffix="-AGREED-FACTS",
        conditions=("The appeal is brought under section 830.", "The statement of facts is agreed to in writing by the respondent.", "English says the appellant files the statement with the appeal court within fifteen days after filing the notice of appeal. French says the parties file a joint statement within fifteen days. An appellant-only filing case is reserved."),
        definitions=(PROCEEDINGS, APPEAL_COURT),
        overrides=(edge("exception", "830(2)", "unless",
                        "The agreed written statement is an alternative to the ordinary transcript basis; the bilingual filing formulation is reserved."),),
    ),
    rule(
        "830(3)", "duty", "the appellant",
        "An appeal under section 830 must be made within the period and in the manner directed by applicable rules of court.",
        "shall be made within the period and in the manner directed by any applicable rules of court",
        suffix="-COURT-RULES", conditions=("The appeal is brought under section 830.", "Applicable rules of court direct the appeal period and manner."), definitions=(APPEAL_COURT,),
    ),
    rule(
        "830(3)", "duty", "the appellant",
        "Under the legally available statutory fallback, serve a written notice of appeal on the respondent. File a copy of the notice and proof of service with the appeal court within thirty days after the date of the conviction, judgment, verdict of acquittal or other final order or determination that is the subject of the appeal.",
        "a notice of appeal in writing shall be served on the respondent and a copy thereof, together with proof of service, shall be filed with the appeal court within thirty days",
        suffix="-STATUTORY-FALLBACK", conditions=("The appeal is brought under section 830.", FALLBACK_DIVERGENCE),
        definitions=(APPEAL_COURT,),
    ),
    rule(
        "830(4)", "permission", "the Attorney General of Canada",
        "In proceedings instituted at the instance of the Government of Canada and conducted by or on its behalf, the Attorney General of Canada has the same rights of appeal under section 830 as a provincial Attorney General.",
        "has the same rights of appeal in proceedings instituted at the instance of the Government of Canada",
        suffix="-FEDERAL-AG", conditions=("The proceedings were instituted at the instance of the Government of Canada and are conducted by or on its behalf.",),
        definitions=(AG, PROCEEDINGS),
    ),
    rule(
        "831", "applicationGate", "Part XXVII of the Criminal Code",
        "For an appeal under section 830, the provisions of sections 816, 817, 819 and 825 apply with the modifications required by the circumstances. The custody expedition rule qualifies section 819’s hearing-date procedure. The other incorporated procedures continue to apply with the modifications the circumstances require.",
        "The provisions of sections 816, 817, 819 and 825 apply, with such modifications as the circumstances require",
        suffix="-INCORPORATED-PROCEDURE", conditions=("The appeal is brought under section 830.", "The referenced provisions are applied with modifications required by the circumstances."),
    ),
    rule(
        "831", "duty", "the appeal court",
        "On an application by the custodian of an appellant described in section 819 to appoint a hearing date, the appeal court must, after giving the prosecutor a reasonable opportunity to be heard, give the directions it considers necessary to expedite the hearing.",
        "the appeal court shall, after giving the prosecutor a reasonable opportunity to be heard, give such directions as it thinks necessary for expediting the hearing of the appeal",
        suffix="-EXPEDITE-CUSTODY-APPEAL", conditions=("The appeal is brought under section 830.", "An application is received from the person having custody of an appellant described in section 819.", "The application seeks appointment of a date for the appeal hearing.", "The prosecutor has a reasonable opportunity to be heard."),
        definitions=(APPEAL_COURT, PERSON, PROSECUTOR),
        overrides=(edge("exception", "819", "except that",
                        "The expedited custody procedure qualifies the hearing-date process under section 819. It does not displace the imports of sections 816, 817 and 825."),),
    ),
    rule(
        "832(1)", "power", "the appeal court",
        "After a notice of appeal is filed under section 830, the appeal court may make a release order as provided in section 816 if the defendant is the appellant, subject to subsection 832(2).",
        "may, if the defendant is the appellant, make a release order as provided in section 816",
        suffix="-DEFENDANT-RELEASE", conditions=(NOTICE, "The defendant is the appellant."), definitions=(APPEAL_COURT,),
    ),
    rule(
        "832(1)", "power", "the appeal court",
        "After a notice of appeal is filed under section 830, the appeal court may order an appellant other than the defendant to appear before a justice and enter into a recognizance as provided in section 817, subject to subsection 832(2). Criminal Code section 2 and Form 32 supply the recognizance definition and form as external dependencies.",
        "in any other case, order that the appellant appear before a justice and enter into a recognizance as provided in section 817",
        suffix="-OTHER-RECOGNIZANCE", conditions=(NOTICE, "The appellant is not the defendant."), definitions=(APPEAL_COURT, JUSTICE),
    ),
    rule(
        "832(2)", "applicationGate", "the subsection 832(1) authority",
        "Subsection 832(1) does not apply where the appellant is the Attorney General or counsel acting on behalf of the Attorney General.",
        "Subsection (1) does not apply where the appellant is the Attorney General or counsel acting on behalf of the Attorney General",
        suffix="-AG-EXCLUSION", conditions=("The appellant is the Attorney General or counsel acting on behalf of the Attorney General.",),
        overrides=(edge("exception", "832(1)", "does not apply",
                        "The exception removes either subsection 832(1) authority when the appellant is the Attorney General or counsel acting for that Attorney General."),),
        definitions=(AG, COUNSEL),
    ),
    rule(
        "833", "exemption", "a person seeking the judgment, determination or opinion of the appeal court",
        "A writ of certiorari or other writ is not required to remove a conviction, judgment, verdict or other final order or determination of a summary conviction court for the purpose of obtaining the appeal court's judgment, determination or opinion.",
        "No writ of certiorari or other writ is required to remove any conviction",
        suffix="-NO-WRIT", conditions=("The object is to obtain the judgment, determination or opinion of the appeal court concerning a disposition of a summary conviction court.",),
        definitions=(SUMMARY_COURT, APPEAL_COURT),
    ),
    rule(
        "834(1)", "duty", "the appeal court",
        "When a notice of appeal is filed under section 830, the appeal court must hear and determine the grounds of appeal.",
        "the appeal court shall hear and determine the grounds of appeal",
        suffix="-HEAR-AND-DETERMINE", conditions=(NOTICE,), definitions=(APPEAL_COURT,),
    ),
    rule(
        "834(1)", "power", "the appeal court",
        "In determining the appeal, the appeal court may affirm, reverse or modify the conviction, judgment, verdict or other final order or determination.",
        "affirm, reverse or modify the conviction, judgment, verdict or other final order or determination",
        suffix="-AFFIRM-REVERSE-MODIFY", conditions=(NOTICE,), definitions=(APPEAL_COURT,),
    ),
    rule(
        "834(1)", "power", "the appeal court",
        "In determining the appeal, the appeal court may remit the matter to the summary conviction court with the appeal court's opinion.",
        "remit the matter to the summary conviction court with the opinion of the appeal court",
        suffix="-REMIT", conditions=(NOTICE,), definitions=(SUMMARY_COURT, APPEAL_COURT),
    ),
    rule(
        "834(1)", "power", "the appeal court",
        "In determining the appeal, the appeal court may make any other order in relation to the matter or with respect to costs that it considers proper.",
        "may make any other order in relation to the matter or with respect to costs that it considers proper",
        suffix="-OTHER-ORDER-COSTS", conditions=(NOTICE,), definitions=(APPEAL_COURT,),
    ),
    rule(
        "834(2)", "permission", "a judge of the appeal court",
        "Where the appeal court's authority and jurisdiction may be exercised by a judge of that court, the judge may exercise it while sitting in chambers during vacation or term time, subject to applicable rules of court.",
        "may, subject to any applicable rules of court, be exercised by a judge of the court sitting in chambers as well in vacation as in term time",
        suffix="-JUDGE-IN-CHAMBERS", conditions=("The authority and jurisdiction of the appeal court may be exercised by one of its judges.",),
        definitions=(APPEAL_COURT,),
        overrides=(edge("subjectTo", "any applicable rules of court", "subject to any applicable rules of court",
                        "Applicable rules of court may constrain exercise of the authority in chambers."),),
    ),
    rule(
        "835(1)", "power", "the summary conviction court from which the appeal was taken or a justice exercising the same jurisdiction",
        "After the appeal court renders its decision, either the originating summary conviction court or a justice exercising the same jurisdiction may enforce a conviction, order or determination that the appeal court affirmed, modified or made. For either actor the authority is what the originating summary conviction court would have had if no appeal had been taken.",
        "has the same authority to enforce a conviction, order or determination that has been affirmed, modified or made by the appeal court",
        suffix="-ORIGINATING-ENFORCEMENT", conditions=("The appeal court has rendered its decision.", "The conviction, order or determination was affirmed, modified or made by the appeal court."),
        definitions=(SUMMARY_COURT, APPEAL_COURT, JUSTICE),
    ),
    rule(
        "835(2)", "power", "the appeal court",
        "An order of the appeal court may be enforced by its own process.",
        "An order of the appeal court may be enforced by its own process",
        suffix="-OWN-PROCESS", definitions=(APPEAL_COURT,),
    ),
    rule(
        "836", "definition", "the Act",
        "A person who appeals under section 830 from a disposition for which they are entitled to appeal under section 813 is taken to have abandoned all their rights of appeal under section 813. Whether that wording reaches rights tied to a different disposition is reserved.",
        "shall be taken to have abandoned all the person’s rights of appeal under section 813",
        suffix="-ABANDON-SUPERIOR-COURT-APPEAL",
        conditions=("The person appeals under section 830 from a conviction, judgment, verdict or other final order or determination for which that person is entitled to appeal under section 813.",),
        definitions=(PERSON,),
        overrides=(edge("deeming", "all of the person’s rights of appeal under section 813",
                        "shall be taken to have abandoned",
                        "Section 836 deems the person’s section 813 appeal rights abandoned on this trigger. Its effect on rights tied to a different disposition is reserved."),),
    ),
    rule(
        "837", "prohibition", "a person seeking to appeal under section 830",
        "No appeal under section 830 lies from a conviction or order where the law provides that no appeal lies from that conviction or order.",
        "no appeal under section 830 lies from such a conviction or order",
        suffix="-EXTERNAL-APPEAL-BAR", conditions=("The law provides that no appeal lies from the conviction or order.",),
    ),
    rule(
        "838", "power", "the appeal court or a judge of that court",
        "The appeal court or one of its judges may at any time extend any time period referred to in sections 830, 831 or 832.",
        "may at any time extend any time period referred to in section 830, 831 or 832",
        suffix="-EXTEND-TIME", conditions=("The period to be extended is referred to in section 830, 831 or 832.",), definitions=(APPEAL_COURT,),
    ),
]

GOLDEN_KINDS = (
    ("nunavut_appeal_court_definition", APPEAL_COURT_NUNAVUT, "definition"),
    ("transcript_default", "CC-830-2-TRANSCRIPT", "duty"),
    ("agreed_facts_alternative", "CC-830-2-AGREED-FACTS", "permission"),
    ("appeal_hearing_duty", "CC-834-1-HEAR-AND-DETERMINE", "duty"),
    ("appeal_order_discretion", "CC-834-1-OTHER-ORDER-COSTS", "power"),
    ("custody_expedited_hearing", "CC-831-EXPEDITE-CUSTODY-APPEAL", "duty"),
    ("no_writ_requirement", "CC-833-NO-WRIT", "exemption"),
    ("section_813_rights_abandoned", "CC-836-ABANDON-SUPERIOR-COURT-APPEAL", "definition"),
    ("external_appeal_bar", "CC-837-EXTERNAL-APPEAL-BAR", "prohibition"),
    ("extension_of_time", "CC-838-EXTEND-TIME", "power"),
)
GOLDEN_CONDITIONS = (
    ("nunavut_origin_and_disposition", APPEAL_COURT_NUNAVUT,
     "English trigger: the appeal is from a conviction, judgment, verdict or other final order or determination of a summary conviction court constituted by a judge of the Nunavut Court of Justice."),
    ("agreed_statement_15_days", "CC-830-2-AGREED-FACTS",
     "English says the appellant files the statement with the appeal court within fifteen days after filing the notice of appeal. French says the parties file a joint statement within fifteen days. An appellant-only filing case is reserved."),
    ("fallback_no_rules", "CC-830-3-STATUTORY-FALLBACK", FALLBACK_DIVERGENCE),
    ("appeal_requires_listed_ground", "CC-830-1-APPEAL",
     "At least one ground applies: error in point of law; excess of jurisdiction; or refusal or failure to exercise jurisdiction."),
    ("custody_application", "CC-831-EXPEDITE-CUSTODY-APPEAL",
     "An application is received from the person having custody of an appellant described in section 819."),
    ("prosecutor_opportunity", "CC-831-EXPEDITE-CUSTODY-APPEAL",
     "The prosecutor has a reasonable opportunity to be heard."),
    ("defendant_appellant_release", "CC-832-1-DEFENDANT-RELEASE",
     "The defendant is the appellant."),
    ("other_appellant_recognizance", "CC-832-1-OTHER-RECOGNIZANCE",
     "The appellant is not the defendant."),
    ("attorney_general_exclusion", "CC-832-2-AG-EXCLUSION",
     "The appellant is the Attorney General or counsel acting on behalf of the Attorney General."),
    ("disposition_requires_notice", "CC-834-1-OTHER-ORDER-COSTS", NOTICE),
    ("external_law_appeal_bar", "CC-837-EXTERNAL-APPEAL-BAR",
     "The law provides that no appeal lies from the conviction or order."),
    ("s813_appeal_rights", "CC-836-ABANDON-SUPERIOR-COURT-APPEAL",
     "The person appeals under section 830 from a conviction, judgment, verdict or other final order or determination for which that person is entitled to appeal under section 813."),
    ("extension_reaches_s831", "CC-838-EXTEND-TIME",
     "The period to be extended is referred to in section 830, 831 or 832."),
)

GOLDEN_EDGES = (
    ("custody_expedition_targets_hearing_date", "CC-831-EXPEDITE-CUSTODY-APPEAL", "819", "exception", "true"),
    ("custody_expedition_preserves_other_imports", "CC-831-EXPEDITE-CUSTODY-APPEAL", "sections 816, 817, 819 and 825", "exception", "false"),
)


def pinned_xml(path, digest):
    raw = path.read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Incorrect pinned source for {path}")
    return ET.fromstring(raw)


def text(node):
    if node.tag in {"MarginalNote", "HistoricalNote", "HistoricalNoteSubItem", "Label"}:
        return ""
    return (node.text or "") + "".join(text(child) + (child.tail or "") for child in node)


def operative(node):
    return norm(text(node))


def load_sources():
    languages = []
    for path, digest in TRANSITION_PINS:
        pinned_xml(SOURCE / path, digest)
    for path, digest in PINS:
        root = pinned_xml(SOURCE / path, digest)
        if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
            raise ValueError(f"Unexpected pinned consolidation date in {path}")
        sections = {s.findtext("Label"): s for s in root.findall("Body/Section") if s.findtext("Label") in SCOPE}
        if tuple(sections) != SCOPE:
            raise ValueError(f"Incomplete scope in {path}: {tuple(sections)}")
        for label in ACTIVE:
            sec = sections[label]
            if any(ss.find("Text/Repealed") is not None for ss in sec.findall("Subsection")):
                raise ValueError(f"Unexpected repealed subsection in live section {label}")
            if any(node.tag == "Repealed" for node in sec.iter()):
                raise ValueError(f"Unexpected repeal marker in live section {label}")
        languages.append(sections)
    return languages


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1633, stmt-4860c964. Criminal Code Part XXVII, ss. 829–838.",
        "-- Restores the contributed draft originally recorded on claim #1576.",
        *(f"import CaLaw.Rules.{provider}" for provider in DEFINITION_IDS),
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
        f"def definitionIds : List String := [{', '.join(map(lean_str, sorted(definitions)))}]",
        "",
    ]
    for item in rules:
        lines += [f"def {lean_name(item['id'])} : Rule :=", f"  {{ id := {lean_str(item['id'])},",
        f"    provision := {lean_str(item['provision'])},", f"    sectionLabel := {lean_str(item['section'])},",
                  f"    kind := .{item['kind']},", f"    actor := {lean_str(item['actor'])},",
                  f"    statement := {lean_str(item['statement'])},"]
        lines.append(f"    conditions := [{', '.join(map(lean_str, item['conditions']))}],")
        edges = []
        for ov in item["overrides"]:
            edges.append(f"{{ kind := .{ov['kind']}, target := {lean_str(ov['target'])}, targetEncoded := {str(ov['targetEncoded']).lower()}, words := {lean_str(ov['words'])}, note := {lean_str(ov['note'])} }}")
        lines.append(f"    overrides := [{', '.join(edges)}],")
        lines.append(f"    amounts := [], quote := {lean_str(item['quote'])},")
        lines.append(f"    defLinks := [{', '.join(map(lean_str, item['defLinks']))}] }}")
        lines.append("")
    names = ", ".join(lean_name(item["id"]) for item in rules)
    lines += [f"def sectionLabels : List String := [{', '.join(map(lean_str, SCOPE))}]",
              f"def rules : List Rule := [{names}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for label, rule_id, kind in GOLDEN_KINDS:
        lines.append(f"theorem golden_{label} : {lean_name(rule_id)}.kind = .{kind} := by decide")
    for label, rule_id, condition in GOLDEN_CONDITIONS:
        lines.append(f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_name(rule_id)}.conditions := by decide")
    for label, rule_id, target, kind, expected in GOLDEN_EDGES:
        lines.append(f"theorem golden_{label} : edgeExists rules {lean_str(rule_id)} {lean_str(target)} .{kind} = {expected} := by decide")
    lines += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    sources = load_sources()
    ids = {item["id"] for item in DATA}
    if len(ids) != len(DATA) or {item["section"] for item in DATA} != ACTIVE:
        raise ValueError("Duplicate rules or active section coverage mismatch")
    definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    for block, (file_id, required) in DEFINITION_IDS.items():
        exported = json.loads((ROOT / "results" / f"{file_id}-rules.json").read_text(encoding="utf-8"))
        available = {item["id"] for item in exported if item["kind"] == "definition"}
        if not set(required) <= available:
            raise ValueError(f"Missing reused definitions from {file_id}: {set(required) - available}")
        definitions.update(required)
    for item in DATA:
        sec = item["section"]
        parts = re.findall(r"\(([^()]+)\)", item["provision"][len(sec):])
        nodes = []
        for sections in sources:
            node = sections[sec]
            for part in parts:
                node = find_labelled(node, part)
                if node is None or node.find("Text/Repealed") is not None:
                    raise ValueError(f"Missing live source provision {item['provision']}")
            nodes.append(node)
        en, fr = map(operative, nodes)
        if norm(item["quote"]) not in en or not fr:
            raise ValueError(f"Quote missing or paired French provision empty: {item['id']} {item['quote']}")
        for ov in item["overrides"]:
            if norm(ov["words"]) not in en:
                raise ValueError(f"Override words missing for {item['id']}: {ov['words']}")
            ov["targetEncoded"] = any(other is not item and other["provision"] == ov["target"] for other in DATA)
        missing = set(item["defLinks"]) - definitions
        if missing:
            raise ValueError(f"Unresolved definition links for {item['id']}: {missing}")
    render(DATA, definitions)
    RULE_JSON.write_text(json.dumps(DATA, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    edges = [ov for item in DATA for ov in item["overrides"]]
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(Counter(item['kind'] for item in DATA).items()))}; "
          f"{len(edges)} edges ({sum(ov['targetEncoded'] for ov in edges)} resolved); "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS) + len(GOLDEN_EDGES)} golden theorems")
    print("Pinned bilingual scope, repeal, transition, quote, override-word, definition and section checks passed.")


if __name__ == "__main__":
    main()
